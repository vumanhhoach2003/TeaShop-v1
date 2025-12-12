<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <meta http-equiv="X-UA-Compatible" content="IE=edge" />
    <meta name="viewport" content="width=device-width, initial-scale=1, shrink-to-fit=no" />
    <meta name="description" content="" />
    <meta name="author" content="" />
    <title>Marketing Dashboard</title>
    <link href="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/style.min.css" rel="stylesheet" />
    <link href="css/styles.css" rel="stylesheet" /> <%-- Đảm bảo đường dẫn css/styles.css chính xác --%>
    <script src="https://use.fontawesome.com/releases/v6.3.0/js/all.js" crossorigin="anonymous"></script>
</head>
<body class="sb-nav-fixed">
<nav class="sb-topnav navbar navbar-expand navbar-dark bg-dark">
    <!-- Navbar Brand-->
    <a class="navbar-brand ps-3" href="manageCustomer">Marketing</a> <%-- Sửa href nếu cần --%>
    <!-- Sidebar Toggle-->
    <button class="btn btn-link btn-sm order-1 order-lg-0 me-4 me-lg-0" id="sidebarToggle" href="#!"><i class="fas fa-bars"></i></button>
    <!-- Navbar Search-->
    <form class="d-none d-md-inline-block form-inline ms-auto me-0 me-md-3 my-2 my-md-0">
        <div class="input-group">
            <%-- Search bar nếu có --%>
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
                <li><a class="dropdown-item" href="home">Home</a></li> <%-- Sửa href nếu cần --%>
                <li><hr class="dropdown-divider" /></li>
                <li><a class="dropdown-item" href="logout">Logout</a></li>
            </ul>
        </li>
    </ul>
</nav>
<div id="layoutSidenav">
    <%-- Giả sử sidebarAdmin.jsp phù hợp với Marketing hoặc bạn có sidebarMarketing.jsp --%>
    <jsp:include page="../../common/admin/sidebarAdmin.jsp"></jsp:include>
    <div id="layoutSidenav_content">
        <main>
            <div class="container-fluid px-4">
                <h1 class="mt-4">Marketing Dashboard</h1>
                <ol class="breadcrumb mb-4">
                    <li class="breadcrumb-item active">Dashboard</li>
                </ol>
                <div class="my-3">
                    <%-- Xác định timeframe hiện tại để đổi class cho button --%>
                    <% String timeframe = request.getParameter("timeframe") == null ? "day" : request.getParameter("timeframe"); %>
                    <a href="chart<%= timeframe.equals("day") ? "" : "?timeframe=day" %>" <%-- Sửa URL mapping cho chart marketing theo ngày --%>
                       class="btn <%= timeframe.equals("day") ? "btn-primary" : "btn-secondary" %> me-2">
                        By Day
                    </a>
                    <a href="chartbyweek<%= timeframe.equals("week") ? "" : "?timeframe=week" %>" <%-- Sửa URL mapping cho chart marketing theo tuần --%>
                       class="btn <%= timeframe.equals("week") ? "btn-primary" : "btn-secondary" %>">
                        By Week
                    </a>
                </div>

                <div class="row">
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-users me-1"></i> New Customer
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myCustomerChart"></canvas></div>
                        </div>
                    </div>
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-file-alt me-1"></i> Post
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myPostChart"></canvas></div>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-leaf me-1"></i> Product By Season
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="mySeasonChart"></canvas></div>
                        </div>
                    </div>
                    <div class="col-xl-6">
                        <div class="card mb-4">
                            <div class="card-header">
                                <i class="fas fa-heart me-1"></i> Top 7 Favourite Products
                            </div>
                            <div class="card-body" style="height: 300px;"><canvas id="myFavouriteChart"></canvas></div>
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
<script src="js/scripts.js"></script> <%-- Đảm bảo file này tồn tại và đúng đường dẫn --%>

<%-- SỬ DỤNG CHART.JS V2.8.0 --%>
<%-- <script src="https://cdn.jsdelivr.net/npm/chart.js"></script> --%> <%-- ĐÃ BÌNH LUẬN --%>
<script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/2.8.0/Chart.min.js" crossorigin="anonymous"></script>

<%-- Bỏ các file demo nếu không sử dụng --%>
<%-- <script src="assets/demo/chart-area-demo.js"></script> --%>
<%-- <script src="assets/demo/chart-bar-demo.js"></script> --%>

<script src="https://cdn.jsdelivr.net/npm/simple-datatables@7.1.2/dist/umd/simple-datatables.min.js" crossorigin="anonymous"></script>
<script src="js/datatables-simple-demo.js"></script> <%-- Đảm bảo đường dẫn đúng --%>

<script type="text/javascript">
    // Biến xác định khoảng thời gian (day/week) - cần được đặt từ JSP/Servlet
    // Ví dụ: var chartTimeframe = "${requestScope.timeframe}"; // Servlet cần đặt attribute "timeframe"
    // Để đơn giản, ta sẽ mặc định là 'day' cho các biểu đồ có time unit
    // Nếu bạn có cách xác định timeframe từ URL hoặc một biến khác, hãy dùng nó
    var currentUrl = window.location.href;
    var chartTimeframe = currentUrl.includes('chartbyweek') ? 'week' : 'day';

    // Biểu đồ Khách hàng mới
    if (document.getElementById("myCustomerChart")) {
        var ctxCustomer = document.getElementById("myCustomerChart");
        var customerLabels = [ <c:forEach items="${list1}" var="customer"> '<c:out value="${customer.date}" />', </c:forEach> ];
        var customerData = [ <c:forEach items="${list1}" var="customer"> <c:out value="${customer.number_User}" />, </c:forEach> ];

        new Chart(ctxCustomer, {
            type: 'bar',
            data: {
                labels: customerLabels,
                datasets: [{
                    label: "Khách hàng mới",
                    backgroundColor: "rgba(0, 123, 255, 0.7)", // Màu Bootstrap primary
                    borderColor: "rgba(0, 123, 255, 1)",
                    borderWidth: 1,
                    data: customerData
                }]
            },
            options: {
                responsive: true, maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        scaleLabel: { display: true, labelString: chartTimeframe === 'week' ? 'Tuần' : 'Ngày' },
                        gridLines: { display: false },
                        ticks: { maxTicksLimit: chartTimeframe === 'week' ? 8 : 7 }
                    }],
                    yAxes: [{
                        scaleLabel: { display: true, labelString: 'Số lượng khách hàng' },
                        ticks: { min: 0, beginAtZero: true },
                        gridLines: { display: true }
                    }]
                },
                legend: { display: true, position: 'top' },
                tooltips: { callbacks: { label: function(tooltipItem, data) {
                            return (data.datasets[tooltipItem.datasetIndex].label || '') + ': ' + tooltipItem.yLabel;
                        }}}
            }
        });
    }

    // Biểu đồ Bài post
    if (document.getElementById("myPostChart")) {
        var ctxPost = document.getElementById("myPostChart");
        var postLabels = [ <c:forEach items="${list2}" var="post"> '<c:out value="${post.postdate}" />', </c:forEach> ];
        var postData = [ <c:forEach items="${list2}" var="post"> <c:out value="${post.number_Post}" />, </c:forEach> ];

        new Chart(ctxPost, {
            type: 'line', // Có thể đổi thành 'line' cho số lượng post
            data: {
                labels: postLabels,
                datasets: [{
                    label: "Số lượng bài post",
                    backgroundColor: "rgba(23, 162, 184, 0.5)", // Màu Bootstrap info
                    borderColor: "rgba(23, 162, 184, 1)",
                    borderWidth: 1,
                    fill: true,
                    data: postData
                }]
            },
            options: {
                responsive: true, maintainAspectRatio: false,
                scales: {
                    xAxes: [{
                        scaleLabel: { display: true, labelString: chartTimeframe === 'week' ? 'Tuần' : 'Ngày' },
                        gridLines: { display: false },
                        ticks: { maxTicksLimit: chartTimeframe === 'week' ? 8 : 7 }
                    }],
                    yAxes: [{
                        scaleLabel: { display: true, labelString: 'Số lượng bài post' },
                        ticks: { min: 0, beginAtZero: true, stepSize: Math.max(1, Math.ceil(Math.max(...postData, 0) / 5)) }, // Tự tính stepSize
                        gridLines: { display: true }
                    }]
                },
                legend: { display: true, position: 'top' },
                tooltips: { callbacks: { label: function(tooltipItem, data) {
                            return (data.datasets[tooltipItem.datasetIndex].label || '') + ': ' + tooltipItem.yLabel;
                        }}}
            }
        });
    }

    // Biểu đồ Sản phẩm theo mùa
    if (document.getElementById("mySeasonChart")) {
        var ctxSeason = document.getElementById("mySeasonChart");
        var seasonLabels = [ <c:forEach items="${list3}" var="season"> '<c:out value="${season.season}" />', </c:forEach> ];
        var seasonData = [ <c:forEach items="${list3}" var="season"> <c:out value="${season.number_Product}" />, </c:forEach> ];

        new Chart(ctxSeason, {
            type: 'pie', // Pie chart hợp lý cho category
            data: {
                labels: seasonLabels, // "Xuân", "Hạ", "Thu", "Đông"
                datasets: [{
                    label: "Sản phẩm theo mùa",
                    backgroundColor: ["#007bff", "#28a745", "#ffc107", "#dc3545"], // Màu cho từng mùa
                    data: seasonData
                }]
            },
            options: {
                responsive: true, maintainAspectRatio: false,
                title: { // Thêm title cho Pie chart
                    display: true,
                    text: 'Phân bổ sản phẩm theo mùa'
                },
                legend: { display: true, position: 'right' }, // Legend bên phải cho Pie
                tooltips: { callbacks: { label: function(tooltipItem, data) {
                            var dataset = data.datasets[tooltipItem.datasetIndex];
                            var currentValue = dataset.data[tooltipItem.index];
                            var label = data.labels[tooltipItem.index] || '';
                            return label + ': ' + currentValue;
                        }}}
            }
        });
    }

    // Biểu đồ Top 7 sản phẩm yêu thích
    if (document.getElementById("myFavouriteChart")) {
        var ctxFavourite = document.getElementById("myFavouriteChart");
        var favouriteLabels = [ <c:forEach items="${list4}" var="favourite"> '<c:out value="${favourite.name}" />', </c:forEach> ];
        var favouriteData = [ <c:forEach items="${list4}" var="favourite"> <c:out value="${favourite.number_Product}" />, </c:forEach> ];

        new Chart(ctxFavourite, {
            type: 'horizontalBar', // Horizontal bar cho top list
            data: {
                labels: favouriteLabels, // Tên sản phẩm
                datasets: [{
                    label: "Số lượt yêu thích/bán",
                    backgroundColor: "rgba(40, 167, 69, 0.7)", // Màu Bootstrap success
                    borderColor: "rgba(40, 167, 69, 1)",
                    borderWidth: 1,
                    data: favouriteData
                }]
            },
            options: {
                responsive: true, maintainAspectRatio: false,
                scales: {
                    xAxes: [{ // Trục X giờ là giá trị
                        scaleLabel: { display: true, labelString: 'Số lượt' },
                        ticks: { min: 0, beginAtZero: true }
                    }],
                    yAxes: [{ // Trục Y giờ là category (tên sản phẩm)
                        scaleLabel: { display: true, labelString: 'Sản phẩm' },
                        gridLines: { display: false }
                    }]
                },
                legend: { display: false }, // Có thể ẩn legend nếu label của dataset đã đủ
                tooltips: { callbacks: { label: function(tooltipItem, data) {
                            // Cho horizontalBar, yLabel là category, xLabel là value
                            return (data.datasets[tooltipItem.datasetIndex].label || '') + ': ' + tooltipItem.xLabel;
                        }}}
            }
        });
    }
</script>
</body>
</html>