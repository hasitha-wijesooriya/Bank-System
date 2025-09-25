package lk.example.app.core.timer;
import jakarta.ejb.Schedule;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.persistence.TypedQuery;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.Scheduler;
import lk.example.app.core.model.Setting;
import lk.example.app.core.model.User;

import java.util.Calendar;
import java.util.Date;
import java.util.List;


@Stateless
public class ScheduledTasksBean {


    @PersistenceContext(unitName = "BankPU")
    private EntityManager entityManager;


    @Schedule(minute = "*/2", hour = "*", persistent = false)
    public void calculateAccountRatings() {

        try {

            Setting setting = getSetting();
            if (setting == null) {
                System.out.println("No Setting found. Skipping calculation.");
                return;
            }

            double ratingCount = setting.getRatingCount();


            List<Account> accounts = entityManager
                    .createQuery("SELECT a FROM Account a", Account.class)
                    .getResultList();

            for (Account account : accounts) {
                double balance = account.getBalance();
                double rating = balance * ratingCount;

                double newBalance = balance + rating;

                account.setBalance(newBalance);
                entityManager.merge(account);

                System.out.printf("Account No: %s | Balance: %.2f | Rating: %.2f%n",
                        account.getAccountNo(), balance, rating);
            }


        } catch (Exception e) {
            e.printStackTrace();
        }



    }

    private Setting getSetting() {
        List<Setting> settings = entityManager
                .createQuery("SELECT s FROM Setting s", Setting.class)
                .getResultList();
        return settings.isEmpty() ? null : settings.get(0);
    }





}