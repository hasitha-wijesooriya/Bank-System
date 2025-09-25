package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.service.UserService;

import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/admin-view")
public class AdminView extends HttpServlet {

    @EJB
    private UserService userService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Long userCount = userService.getUserCount();
        Long schedulerCount = userService.getSchedulerCount();
        Double totalAmount = userService.getTotalBalance();

        req.getSession().setAttribute("userCount", userCount);
        req.getSession().setAttribute("schedulerCount", schedulerCount);
        req.getSession().setAttribute("totalAmount", totalAmount);

        resp.sendRedirect(req.getContextPath() + "/admin/index.jsp");

    }
}
