package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.service.TransferService;

import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/userTransfer")
public class UserTransfer extends HttpServlet {

    @EJB
    private TransferService transferService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String sourceAccountNumber = request.getParameter("sourceAccountNo");
        String destinationAccountNumber = request.getParameter("destinationAccountNo");
        String amount = request.getParameter("amount");

        boolean success = false;

        success = transferService.transferAmount(sourceAccountNumber,destinationAccountNumber,Double.parseDouble(amount));


        if (success) {
            String message = URLEncoder.encode("Fund Transfer successfully!", "UTF-8");
            response.sendRedirect(request.getContextPath() + "/user/index.jsp?message=" + message);

        } else {
            String message = URLEncoder.encode("Fund Transfer Failed. Please try again!", "UTF-8");
            response.sendRedirect(request.getContextPath() + "/user/index.jsp?message=" + message);

        }
    }

}
