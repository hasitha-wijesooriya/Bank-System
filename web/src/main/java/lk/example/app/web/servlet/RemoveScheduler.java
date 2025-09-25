package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.service.TransactionService;

import java.io.IOException;

@WebServlet("/remove-scheduler")
public class RemoveScheduler extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        Long taskId = Long.parseLong(request.getParameter("id"));

        transactionService.removeScheduledTask(taskId);

        response.sendRedirect(request.getContextPath() + "/load-schedulers");

    }
}
