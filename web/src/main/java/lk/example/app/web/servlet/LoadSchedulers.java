package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import lk.example.app.core.model.Scheduler;
import lk.example.app.core.model.User;
import lk.example.app.core.service.TransactionService;

import java.io.IOException;
import java.util.List;

@WebServlet("/load-schedulers")
public class LoadSchedulers extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {


        User currentUser = (User) request.getSession().getAttribute("user");

        if (currentUser == null) {
            response.sendRedirect("index.jsp");

        }

        List<Scheduler> schedulers = transactionService.getAllSchedulers();
        request.setAttribute("scheduler", schedulers);

        String userType = currentUser.getUserRole();

        if(userType.equals("ADMIN")){

            RequestDispatcher dispatcher = request.getRequestDispatcher("admin/tsManager.jsp");
            dispatcher.forward(request, response);

        }else if(userType.equals("USER")){

            response.sendRedirect("user/index.jsp");

//            RequestDispatcher dispatcher = request.getRequestDispatcher("user/index.jsp");
//            dispatcher.forward(request, response);

        }


    }

}
