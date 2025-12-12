package controller;

import dal.AdminDAO;
import entity.Accounts;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;

public class SearchShipperController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String search = request.getParameter("search");

        AdminDAO dao = new AdminDAO();
        List<Accounts> searchShipper = dao.searchShipper(search);

        request.setAttribute("listShipper", searchShipper);
        request.getRequestDispatcher("./view/dashboard/admin/shipperManagement.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response); // xử lý POST giống GET
    }
}
