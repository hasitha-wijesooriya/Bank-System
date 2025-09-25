package lk.example.app.core.service;

import jakarta.ejb.Remote;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.Scheduler;
import lk.example.app.core.model.Transaction;

import java.util.List;

@Remote
public interface TransactionService {

    List<Transaction> getTransactionsHistory(String accountNo);

    Transaction getTransactionById(Long transactionId);

    Account getAccountByUserNic(String userNic);

    List<Transaction> getAllTransactions();

    void scheduleNewTransaction(Scheduler scheduler);

    List<Scheduler> getAllSchedulers();

    void toggleScheduledTaskStatus(Long taskId);

    void removeScheduledTask(Long taskId);

}
