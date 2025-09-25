package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.security.enterprise.AuthenticationStatus;
import jakarta.security.enterprise.SecurityContext;
import jakarta.security.enterprise.authentication.mechanism.http.AuthenticationParameters;
import jakarta.security.enterprise.credential.UsernamePasswordCredential;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import lk.example.app.core.exception.LoginFailedException;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.User;
import lk.example.app.core.service.TransactionService;
import lk.example.app.core.util.Encryption;

import java.io.IOException;

@WebServlet("/login")
public class Login extends HttpServlet {

    @Inject
    private SecurityContext securityContext;

    @PersistenceContext
    private EntityManager em;

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String nic = request.getParameter("nic");
        String password = request.getParameter("password");

        System.out.println(nic + " " + password);

        AuthenticationParameters parameters = AuthenticationParameters.withParams()
                .credential(new UsernamePasswordCredential(nic, Encryption.encrypt(password)));

        AuthenticationStatus status = securityContext.authenticate(request,response,parameters);

        System.out.println("Authentication Status : " + status);

        if(status == AuthenticationStatus.SUCCESS) {

            User user = em.createNamedQuery("User.findByNic", User.class).setParameter("nic", nic).getSingleResult();

            Account account = transactionService.getAccountByUserNic(user.getNic());

            request.getSession().setAttribute("user", user);
            request.getSession().setAttribute("account", account);

            User userInfo = (User) request.getSession().getAttribute("user");

            if(userInfo != null) {

                if(user != null && user.getUserRole().equals("USER")) {
                    response.sendRedirect(request.getContextPath()+"/user/index.jsp");

                }else if(user != null && user.getUserRole().equals("ADMIN")) {
                    response.sendRedirect(request.getContextPath()+"/admin/index.jsp");
                }

            }else{
                response.sendRedirect(request.getContextPath()+"/index.jsp");
            }


        }else {

            throw new LoginFailedException("Invalid Login Faild");

        }

    }
}
