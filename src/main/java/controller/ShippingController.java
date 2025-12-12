package controller;

import dal.OrderDetailsDAO;
import dal.OrdersDAO;
import dal.ProductDAO;
import dal.StatusDAO;
import entity.Accounts;
import entity.OrderDetails;
import entity.Orders;
import entity.PageControl;
import entity.Status;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Timestamp;
import java.util.List;

public class ShippingController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        StatusDAO statusDAO = new StatusDAO();
        PageControl pageControl = new PageControl();

        String statusOrderParam = request.getParameter("statusOrder");
        int statusOrder = (statusOrderParam != null) ? Integer.parseInt(statusOrderParam) : 3;

        List<Orders> listOrders = findOrdersDoGet(request, pageControl);
        List<Status> listStatus = statusDAO.statusShipper();
        HttpSession session = request.getSession();
        request.setAttribute("statusOrder", statusOrder);
        request.setAttribute("pageControl", pageControl);
        session.setAttribute("listOrders", listOrders);
        session.setAttribute("listStatus", listStatus);
        request.getRequestDispatcher("view/dashboard/shipper/order-list.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        OrdersDAO orderDAO = new OrdersDAO();
        OrderDetailsDAO orderDetailsDAO = new OrderDetailsDAO();
        ProductDAO productDAO = new ProductDAO();

        String action = request.getParameter("action");
        if ("updateStatus".equals(action)) {
            int orderId = Integer.parseInt(request.getParameter("orderId"));
            int statusId = Integer.parseInt(request.getParameter("statusId"));

            // Cập nhật trạng thái đơn hàng
            orderDAO.updateOrderStatus(orderId, statusId);

            if (statusId == 4) { // Nếu trạng thái là "Hoàn thành"
                Timestamp currentTime = new Timestamp(System.currentTimeMillis());
                List<OrderDetails> listOrderDetails = orderDetailsDAO.findByOrderId(orderId);
                for (OrderDetails od : listOrderDetails) {
                    productDAO.updateSalesNumber(od.product.product_id, od.quantity);
                }
                orderDAO.updateShipperDeliveryTime(orderId, currentTime);
            }

            HttpSession session = request.getSession();
            session.setAttribute("successMessage", "Cập nhật trạng thái đơn hàng #" + orderId + " thành công.");
            response.sendRedirect("ship");
        } else {
            doGet(request, response);
        }
    }

    private List<Orders> findOrdersDoGet(HttpServletRequest request, PageControl pageControl) {
        HttpSession session = request.getSession(true);
        Accounts acc = (Accounts) session.getAttribute("acc");
        int shiper_id = acc.getAccount_id();

        String statusOrderParam = request.getParameter("statusOrder");
        int statusOrder = (statusOrderParam != null) ? Integer.parseInt(statusOrderParam) : 3;

        String pageRaw = request.getParameter("page");
        int page;
        try {
            page = Integer.parseInt(pageRaw);
            if (page <= 0) {
                page = 1;
            }
        } catch (NumberFormatException e) {
            page = 1;
        }

        String searchType = request.getParameter("searchType") == null
                ? "default"
                : request.getParameter("searchType");

        OrdersDAO orderDAO = new OrdersDAO();
        int totalRecord = 0;
        String requestURL = request.getRequestURI().toString();
        List<Orders> listOrders;
        String key_word = request.getParameter("keyword");

        switch (searchType) {
            case "searchByOrderId":
                listOrders = orderDAO.findOrdersOrderId(key_word, shiper_id);
                totalRecord = 1;
                pageControl.setUrlPattern(requestURL + "?search=searchByOrderId&orderId=" + key_word + "&");
                break;

            case "searchByUsername":
                listOrders = orderDAO.findOrdersUserName(key_word, page, shiper_id);
                totalRecord = orderDAO.findTotalRecordByUserName(key_word);
                pageControl.setUrlPattern(requestURL + "?search=searchByUsername&userName=" + key_word + "&");
                break;

            default:
                listOrders = orderDAO.findOrdersStatusId(statusOrder, page, shiper_id);
                totalRecord = orderDAO.findTotalRecordByStatusId(statusOrder);
                pageControl.setUrlPattern(requestURL + "?statusOrder=" + statusOrder + "&");
        }

        int totalPage = (totalRecord % 6) == 0
                ? (totalRecord / 6)
                : (totalRecord / 6) + 1;
        pageControl.setPage(page);
        pageControl.setTotalPage(totalPage);
        pageControl.setTotalRecord(totalRecord);
        return listOrders;
    }
}
