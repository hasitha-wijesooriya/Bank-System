package lk.example.app.web.servlet;

import jakarta.ejb.EJB;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.Scheduler;
import lk.example.app.core.service.TransactionService;

import java.io.IOException;
import java.net.URLEncoder;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/scheduler-transaction")
public class SchedulerTransaction extends HttpServlet {

    @EJB
    private TransactionService transactionService;

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        try {
            Account fromAccount = (Account) req.getSession().getAttribute("account");
            if (fromAccount == null) {
                resp.sendRedirect("index.jsp");
                return;
            }


            Scheduler scheduler = new Scheduler();
            scheduler.setFromAccount(fromAccount.getAccountNo());
            scheduler.setToAccount(req.getParameter("toAccountSchedule"));
            scheduler.setAmount(Double.parseDouble(req.getParameter("amountSchedule")));
            scheduler.setActive(true);

            String scheduleType = req.getParameter("schedule_type");

            if("once".equals(scheduleType)){

                scheduler.setAcceptableTime(false);
                String execDateStr = req.getParameter("one_time_date");
                Date execDate = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm").parse(execDateStr);
                scheduler.setOneTimeExecutionDate(execDate);

            } else {
                    scheduler.setAcceptableTime(true);
                    int day = Integer.parseInt(req.getParameter("day_of_month"));
                    scheduler.setDayOfMonth(day);
                    String execDateStr = req.getParameter("one_time_date");
                    Date execDate = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm").parse(execDateStr);
                    scheduler.setOneTimeExecutionDate(execDate);
            }

                transactionService.scheduleNewTransaction(scheduler);

            String message = URLEncoder.encode("Scheduled Transfer Successfully.", "UTF-8");
            resp.sendRedirect(req.getContextPath() + "/user/index.jsp?message=" + message);

        } catch (Exception e) {
            e.printStackTrace();

        }

        resp.setContentType("text/html");

    }

}
