package lk.example.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.ejb.TransactionAttribute;
import jakarta.ejb.TransactionAttributeType;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.Scheduler;
import lk.example.app.core.model.Transaction;
import lk.example.app.core.model.User;
import lk.example.app.core.service.TransactionService;

import java.util.List;

@Stateless
public class TransactionServiceBean implements TransactionService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public List<Transaction> getTransactionsHistory(String accountNo) {
        return em.createQuery("SELECT t FROM Transaction t WHERE t.fromAccount = :accountNo OR t.toAccount = :accountNo ORDER BY t.date DESC", Transaction.class)
                .setParameter("accountNo", accountNo)
                .getResultList();
    }

    @Override
    public Transaction getTransactionById(Long transactionId) {
        return em.find(Transaction.class, transactionId);
    }

    @Override
    public Account getAccountByUserNic(String userNic) {
        try {
            return em.createQuery("SELECT a FROM Account a WHERE a.user_nic = :userNic", Account.class)
                    .setParameter("userNic", userNic)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        }
    }

    @Override
    public List<Transaction> getAllTransactions() {
        return em.createQuery("SELECT t FROM Transaction t ORDER BY t.date DESC", Transaction.class).getResultList();
    }

    @Override
    public void scheduleNewTransaction(Scheduler scheduler) {
        em.persist(scheduler);
    }

    @Override
    public List<Scheduler> getAllSchedulers() {
        return em.createQuery("SELECT s FROM Scheduler s", Scheduler.class).getResultList();
    }

    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    @Override
    public void toggleScheduledTaskStatus(Long taskId) {
        Scheduler task = em.find(Scheduler.class, taskId);
        if (task != null) {
            task.setActive(!task.isActive());
            em.merge(task);
        }
    }

    @Override
    public void removeScheduledTask(Long taskId) {
        Scheduler task = em.find(Scheduler.class, taskId);
        if (task != null) {
            em.remove(task);
        }
    }

}
