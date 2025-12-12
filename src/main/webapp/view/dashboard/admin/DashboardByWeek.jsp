<%@page import="java.text.SimpleDateFormat"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>Dashboard Theo Tuần - Admin</title> <%-- Sửa Title --%>
    <link href="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/style.min.css" rel="stylesheet" />
    <link href="css/styles.css" rel="stylesheet" />
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
</head>
<body class="sb-nav-fixed">
<nav class="sb-topnav navbar navbar-expand navbar-dark bg-dark">
    <!-- Navbar Brand-->
    <a class="navbar-brand ps-3" href="ShowChart">Admin</a>
    <!-- Sidebar Toggle-->
    <button class="btn btn-link btn-sm order-1 order-lg-0 me-4 me-lg-0" id="sidebarToggle" href="#!"><i class="fas fa-bars"></i></button>
    <!-- Navbar Search-->
    <form class="d-none d-md-inline-block form-inline ms-auto me-0 me-md-3 my-2 my-md-0">
        <div class="input-group">
        </div>
    </form>
    <!-- Navbar-->
    <ul class="navbar-nav ms-auto ms-md-0 me-3 me-lg-4">
        <li class="nav-item dropdown">
            <a class="nav-link dropdown-toggle" id="navbarDropdown" href="#" role="button" data-bs-toggle="dropdown" aria-expanded="false">
                <i class="fas fa-user fa-fw"></i>
                <c:if test="${not empty sessionScope.account.fullName}">
                    ${sessionScope.account.fullName}
                </c:if>
                <c:if test="${empty sessionScope.account.fullName}">
                    Tài khoản
                </c:if>
            </a>
            <ul class="dropdown-menu dropdown-menu-end" aria-labelledby="navbarDropdown">
                <li><a class="dropdown-item" href="ManageOrder">Order List</a></li>
                <li><a class="dropdown-item" href="home">Home</a></li>
                <li><hr class="dropdown-divider" /></li>
                <li><a class="dropdown-item" href="logout">Logout</a></li>
            </ul>
        </li>
    </ul>
</nav>
<div id="layoutSidenav">
    <jsp:include page="../../common/admin/sidebarAdmin.jsp"></jsp:include>
    <div id="layoutSidenav_content">
        <main>
            <div class="container-fluid px-4">
                <h1 class="mt-4">Dashboard Theo Tuần</h1> <%-- Sửa tiêu đề trang --%>

                <div class="my-3" >
                    <a href="chartorderday" class="btn btn-secondary me-2">Theo ngày</a> <%-- Đổi class cho nút không active --%>
                    <a href="chartorderweek" class="btn btn-primary">Theo tuần</a> <%-- Đổi class cho nút active --%>
                </div>

                <div class="row">
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-chart-bar me-1"></i>
                                Tỉ lệ lượng đơn thành công theo tuần
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myOrderChart"></canvas></div>
                        </div>
                    </div>
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-chart-area me-1"></i>
                                Doanh thu theo tuần
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myRevenuesChart"></canvas></div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-chart-line me-1"></i>
                                Quản lí quỹ theo tuần
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myFundChart"></canvas></div>
                        </div>
                    </div>
                </div>

            </div>
        </main>
        <footer class="py-4 bg-light mt-auto">
            <div class="container-fluid px-4">
                <div class="d-flex align-items-center justify-content-between small">
                    <div class="text-muted">Shopping © Website 2024</div>
                </div>
            </div>
        </footer>
    </div>
</div>

<%-- SCRIPT FILES --%>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
<script src="js/scripts.js"></script>

<%-- SỬ DỤNG CHART.JS V2.8.0 --%>
<%-- <script src="https://cdn.jsdelivr.net/npm/chart.js"></script> --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>

<%-- Cân nhắc bỏ các file demo này nếu chúng không cần thiết hoặc gây xung đột --%>
<%-- <script src="assets/demo/chart-area-demo.js"></script> --%>
<%-- <script src="assets/demo/chart-bar-demo.js"></script> --%>

<script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
<script src="js/datatables-simple-demo.js"></script>

<script type="text/javascript">
    // Biểu đồ Tỉ lệ lượng đơn thành công theo TUẦN
    if (document.getElementById("myOrderChart")) {
        var ctxOrder = document.getElementById("myOrderChart");
        var orderLabels = [
            <c:forEach items="${list}" var="order">
            // Giả sử order.date giờ đây là đại diện cho tuần, ví dụ: "Tuần 15/2023" hoặc "03/04-09/04"
            // Hoặc nếu nó vẫn là một ngày trong tuần (ví dụ ngày đầu tuần), thì Chart.js sẽ hiển thị ngày đó.
            '<c:out value="${order.date}" />',
            </c:forEach>
        ];
        var orderData = [
            <c:forEach items="${list}" var="order">
            <c:out value="${order.success_rate}" />,
            </c:forEach>
        ];
        new Chart(ctxOrder, {
            type: 'bar',
            data: {
                labels: orderLabels,
                datasets: [{
                    label: "Tỷ lệ thành công (%)",
                    backgroundColor: "rgba(2,117,216,1)",
                    borderColor: "rgba(2,117,216,1)",
                    data: orderData
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        // type: 'time',
                        // time: {
                        //    unit: 'week' // Đơn vị là tuần nếu dùng type: 'time'
                        // },
                        scaleLabel: {
                            display: true,
                            labelString: 'Tuần' // Sửa nhãn trục
                        },
                        gridLines: { display: false },
                        ticks: { maxTicksLimit: 8 } // Hiển thị cho 8 tuần
                    }],
                    yAxes: [{
                        scaleLabel: { display: true, labelString: 'Tỷ lệ (%)' },
                        ticks: {
                            min: 0,
                            max: 100,
                            stepSize: 20,
                            callback: function(value) { return value + "%"; }
                        },
                        gridLines: { display: true }
                    }]
                },
                legend: { display: true, position: 'top' },
                tooltips: {
                    callbacks: {
                        label: function(tooltipItem, data) {
                            var label = data.datasets[tooltipItem.datasetIndex].label || '';
                            if (label) { label += ': '; }
                            label += tooltipItem.yLabel + '%';
                            return label;
                        }
                    }
                }
            }
        });
    }

    // Biểu đồ Doanh thu theo TUẦN
    if (document.getElementById("myRevenuesChart")) {
        var ctxRevenue = document.getElementById("myRevenuesChart");
        var revenueLabels = [
            <c:forEach items="${list}" var="order">
            '<c:out value="${order.date}" />', // Tương tự, đây là nhãn tuần
            </c:forEach>
        ];
        var revenueData = [
            <c:forEach items="${list}" var="order">
            <c:out value="${order.revenue}" />,
            </c:forEach>
        ];
        new Chart(ctxRevenue, {
            type: 'line',
            data: {
                labels: revenueLabels,
                datasets: [{
                    label: "Doanh thu (VND)",
                    lineTension: 0.3,
                    backgroundColor: "rgba(75,192,75,0.2)",
                    borderColor: "rgba(75,192,75,1)",
                    pointRadius: 5,
                    pointBackgroundColor: "rgba(75,192,75,1)",
                    pointBorderColor: "rgba(255,255,255,0.8)",
                    pointHoverRadius: 7,
                    pointHoverBackgroundColor: "rgba(75,192,75,1)",
                    pointHitRadius: 50,
                    pointBorderWidth: 2,
                    data: revenueData,
                }]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        // type: 'time',
                        // time: { unit: 'week' },
                        scaleLabel: { display: true, labelString: 'Tuần' }, // Sửa nhãn trục
                        gridLines: { display: false },
                        ticks: { maxTicksLimit: 8 }
                    }],
                    yAxes: [{
                        scaleLabel: { display: true, labelString: 'Doanh thu (VND)' },
                        ticks: {
                            min: 0,
                            callback: function(value) { return new Intl.NumberFormat('vi-VN').format(value); }
                        },
                        gridLines: { color: "rgba(0, 0, 0, .125)" }
                    }]
                },
                legend: { display: true, position: 'top' },
                tooltips: {
                    callbacks: {
                        label: function(tooltipItem, data) {
                            var label = data.datasets[tooltipItem.datasetIndex].label || '';
                            if (label) { label += ': '; }
                            label += new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(tooltipItem.yLabel);
                            return label;
                        }
                    }
                }
            }
        });
    }

    // Biểu đồ Quản lí quỹ theo TUẦN
    if (document.getElementById("myFundChart")) {
        var ctxFund = document.getElementById("myFundChart");
        var fundLabels = [
            <c:forEach items="${listf}" var="fund">
            // Giả sử fund.getDay() giờ đây là đại diện cho tuần
            '<c:out value="${fund.getDay()}" />',
            </c:forEach>
        ];
        var fundInputData = [ <c:forEach items="${listf}" var="fund"> <c:out value="${fund.getInput_money()}" />, </c:forEach> ];
        var fundCloseData = [ <c:forEach items="${listf}" var="fund"> <c:out value="${fund.getClose_money()}" />, </c:forEach> ];
        var fundProfitData = [ <c:forEach items="${listf}" var="fund"> <c:out value="${fund.getProfit_loss()}" />, </c:forEach> ];

        new Chart(ctxFund, {
            type: 'bar',
            data: {
                labels: fundLabels,
                datasets: [
                    { label: "Tiền nhập quỹ (VND)", type: 'bar', backgroundColor: "rgba(54, 162, 235, 0.7)", borderColor: "rgba(54, 162, 235, 1)", borderWidth: 1, data: fundInputData },
                    { label: "Tiền tồn quỹ (VND)", type: 'bar', backgroundColor: "rgba(255, 206, 86, 0.7)", borderColor: "rgba(255, 206, 86, 1)", borderWidth: 1, data: fundCloseData },
                    { label: "Lãi/Lỗ (VND)", type: 'line', backgroundColor: "rgba(255, 99, 132, 0.2)", borderColor: "rgba(255, 99, 132, 1)", borderWidth: 2, fill: true, lineTension: 0.1, data: fundProfitData }
                ]
            },
            options: {
                responsive: true,
                maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        // type: 'time',
                        // time: { unit: 'week' },
                        scaleLabel: { display: true, labelString: 'Tuần' }, // Sửa nhãn trục
                        gridLines: { display: false },
                        ticks: { maxTicksLimit: 8 }
                    }],
                    yAxes: [{
                        scaleLabel: { display: true, labelString: 'Số tiền (VND)' },
                        ticks: {
                            min: 0,
                            callback: function(value) { return new Intl.NumberFormat('vi-VN').format(value); }
                        },
                        gridLines: { color: "rgba(0, 0, 0, .125)" }
                    }]
                },
                legend: { display: true, position: 'top' },
                tooltips: {
                    callbacks: {
                        label: function(tooltipItem, data) {
                            var label = data.datasets[tooltipItem.datasetIndex].label || '';
                            if (label) { label += ': '; }
                            label += new Intl.NumberFormat('vi-VN', { style: 'currency', currency: 'VND' }).format(tooltipItem.yLabel);
                            return label;
                        }
                    }
                }
            }
        });
    }
</script>
</body>
</html>