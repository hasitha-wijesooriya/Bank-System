package lk.example.app.web.servlet;

import jakarta.annotation.Resource;
import jakarta.ejb.EJB;
import jakarta.inject.Inject;

import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.transaction.UserTransaction;
import lk.example.app.core.model.Setting;
import lk.example.app.core.service.SettingService;


import java.io.IOException;
import java.net.URLEncoder;

@WebServlet("/settings")
public class Settings extends HttpServlet {


    @EJB
    private SettingService settingService;

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        String ratingCount = request.getParameter("interestRate");

        double newRatingCount = Double.parseDouble(ratingCount) / 100;

        settingService.updateSettings(newRatingCount);

        String message = URLEncoder.encode("Rating Count Update successfully!", "UTF-8");
        response.sendRedirect(request.getContextPath() + "/admin/index.jsp?message=" + message);

    }
}
