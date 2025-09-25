package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import lk.example.app.core.mail.VerificationMail;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.User;
import lk.example.app.core.provider.MailServiceProvider;
import lk.example.app.core.service.UserService;
import lk.example.app.core.util.Encryption;


import java.io.IOException;
import java.net.URLEncoder;
import java.util.UUID;

@WebServlet("/register")
public class Register extends HttpServlet {

    @EJB
    private UserService userService;


    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String nic = request.getParameter("nic");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String contact = request.getParameter("contact");

        //System.out.println(nic + " " + name + " " + email + " " + password + " " + contact);

        String encrypt = Encryption.encrypt(password);

        User user = new User(nic, name, email, encrypt, contact);

        String verificationCode = UUID.randomUUID().toString();
        VerificationMail mail = new VerificationMail(email, verificationCode);
        user.setVerificationCode(verificationCode);
        MailServiceProvider.getInstance().sendMail(mail);

        Account account = new Account();
        account.setAccountNo("SCBA-" + UUID.randomUUID().toString().substring(0, 8).toUpperCase());
        account.setAccountHolderName(name);
        account.setUser_nic(nic);

        User existingUser = userService.getUserByNic(nic);

        if (existingUser != null) {
            throw new RuntimeException("User with NIC already exists!");
        } else {
            userService.addUser(user);
            userService.addAccount(account);
        }



        String message = URLEncoder.encode("User account has been created successfully.", "UTF-8");
        response.sendRedirect(request.getContextPath() + "/admin/index.jsp?message=" + message);



    }
}
