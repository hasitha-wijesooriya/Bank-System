package lk.example.app.core.service;

import jakarta.ejb.Remote;

@Remote
public interface TransferService {

    boolean transferAmount(String sourceAccountNo, String destinationAccountNo, double amount);

}