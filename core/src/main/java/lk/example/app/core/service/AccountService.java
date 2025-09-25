package lk.example.app.core.service;

import jakarta.ejb.Remote;

@Remote
public interface AccountService {

    void creditToAccount(String accountNo, double amount);
    void debitFromAccount(String accountNo, double amount);

}