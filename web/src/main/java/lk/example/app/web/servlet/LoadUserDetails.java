package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.User;
import lk.example.app.core.service.TransactionService;

import java.io.IOException;

@WebServlet("/loadUserDetails")
public class LoadUserDetails extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        if (user != null) {
            try {

                Account account = transactionService.getAccountByUserNic(user.getNic());

                if (account != null) {
                    request.setAttribute("balance", account.getBalance());
                } else {
                    request.setAttribute("balance", "Account not found");
                }
            } catch (Exception e) {
                e.printStackTrace();
                request.setAttribute("balance", "Error retrieving balance");
            }
        } else {
            response.sendRedirect("login.jsp"); 
            return;
        }

        // Forward to JSP
        request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);

    }
}
