package controller;

import dal.OrderDetailsDAO;
import entity.Accounts;
import entity.OrderDetails;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

public class OrderCompeleteController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        OrderDetailsDAO orderDetailsDAO = new OrderDetailsDAO();

        HttpSession session = request.getSession();

        Accounts account = (Accounts) session.getAttribute("acc");

        if (account == null) {
            // Nếu chưa đăng nhập, chuyển về trang shop (hoặc trang login tuỳ bạn)
            request.getRequestDispatcher("shop").forward(request, response);
            return; // quan trọng để không chạy tiếp phía dưới
        }

        String statusFeedbackParam = request.getParameter("statusFeedback");
        int statusFeedback = 1; // Mặc định "Đã đánh giá"
        try {
            if (statusFeedbackParam != null) {
                statusFeedback = Integer.parseInt(statusFeedbackParam);
            }
        } catch (NumberFormatException e) {
            statusFeedback = 1; // Mặc định nếu param sai định dạng
        }

        List<OrderDetails> orderDetailsList = orderDetailsDAO.getOrderDetailByAccountIDAndStatusFeedbackID(account.getAccount_id(), statusFeedback);

        request.setAttribute("statusFeedback", statusFeedback);
        request.setAttribute("orderDetailsList", orderDetailsList);

        request.getRequestDispatcher("view/orders/order-complete.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Nếu chưa có xử lý POST, để trống hoặc chuyển hướng GET
        doGet(request, response);
    }

    @Override
    public String getServletInfo() {
        return "Order Complete Controller";
    }
}
