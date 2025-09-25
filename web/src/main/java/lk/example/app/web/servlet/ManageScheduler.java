package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.service.TransactionService;

import java.io.IOException;


@WebServlet("/manage-scheduler")
public class ManageScheduler extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        Long taskId = Long.parseLong(req.getParameter("id"));
        transactionService.toggleScheduledTaskStatus(taskId);

        resp.sendRedirect(req.getContextPath() + "/load-schedulers");

    }

}
