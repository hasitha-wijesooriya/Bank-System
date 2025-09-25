package lk.example.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;

@Entity
@NamedQueries({
        @NamedQuery(name = "Account.findByAccountNo",
                query = "SELECT a FROM Account a WHERE a.accountNo = :accountNo")
})
public class Account implements Serializable {

    @Id
    @Column(unique = true, nullable = false)
    private String accountNo;

    @Column(name = "holder_name", nullable = false)
    private String accountHolderName;

    @Column(nullable = false)
    private double balance = 0.0;

    private String status = "Active";

    @Column(nullable = false)
    private String user_nic;

    public String getAccountNo() {
        return accountNo;
    }

    public void setAccountNo(String accountNo) {
        this.accountNo = accountNo;
    }

    public double getBalance() {
        return balance;
    }

    public void setBalance(double balance) {
        this.balance = balance;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public String getUser_nic() {
        return user_nic;
    }

    public void setUser_nic(String user_nic) {
        this.user_nic = user_nic;
    }

    public String getAccountHolderName() {
        return accountHolderName;
    }

    public void setAccountHolderName(String accountHolderName) {
        this.accountHolderName = accountHolderName;
    }
}
