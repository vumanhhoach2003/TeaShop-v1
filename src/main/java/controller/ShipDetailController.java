package controller;

import dal.OrderDetailsDAO;
import dal.OrdersDAO;
import entity.OrderDetails;
import entity.Orders;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.sql.Timestamp;
import java.util.List;

public class ShipDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        OrdersDAO orderDAO = new OrdersDAO();
        OrderDetailsDAO orderDetailsDAO = new OrderDetailsDAO();

        int order_id = Integer.parseInt(request.getParameter("order_id"));
        List<OrderDetails> listOrderDetails = orderDetailsDAO.findByOrderId(order_id);
        Orders orders = orderDAO.findByOrderId(order_id);

        HttpSession session = request.getSession();
        session.setAttribute("listOrderDetails", listOrderDetails);
        session.setAttribute("orders", orders);
        request.getRequestDispatcher("view/dashboard/shipper/order-detail.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        int orderId = Integer.parseInt(request.getParameter("order_id"));
        String deliveryTimeStr = request.getParameter("deliveryTime");

        OrdersDAO ordersDAO = new OrdersDAO();

        // Cập nhật thời gian giao hàng (nếu có)
        if (deliveryTimeStr != null && !deliveryTimeStr.isEmpty()) {
            Timestamp deliveryTime = Timestamp.valueOf(deliveryTimeStr.replace("T", " ") + ":00");
            ordersDAO.updateDeliveryTime(orderId, deliveryTime);
        }

        // Cập nhật trạng thái đơn hàng thành "Hoàn thành" (id = 4)
        ordersDAO.updateOrderStatus(orderId, 4);

        // Lưu thời gian giao hàng vào session
        HttpSession session = request.getSession();
        session.setAttribute("savedTime", deliveryTimeStr);

        // Redirect về trang chi tiết đơn hàng
        response.sendRedirect("shipdetail?order_id=" + orderId);
    }
}
