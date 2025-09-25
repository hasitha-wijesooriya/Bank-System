package lk.example.app.core.model;

import jakarta.persistence.*;

import java.io.Serializable;
import java.util.Date;

@Entity
public class Scheduler implements Serializable {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    @Column(nullable = false)
    private String fromAccount;

    @Column(nullable = false)
    private String toAccount;

    @Column(nullable = false)
    private double amount;

    @Column(nullable = false)
    private boolean acceptableTime = false;

    @Column
    private Integer dayOfMonth;

    @Temporal(TemporalType.TIMESTAMP)
    private Date oneTimeExecutionDate;

    @Column(nullable = false)
    private boolean active = true;


    private boolean completed = false;

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getFromAccount() {
        return fromAccount;
    }

    public void setFromAccount(String fromAccount) {
        this.fromAccount = fromAccount;
    }

    public String getToAccount() {
        return toAccount;
    }

    public void setToAccount(String toAccount) {
        this.toAccount = toAccount;
    }

    public double getAmount() {
        return amount;
    }

    public void setAmount(double amount) {
        this.amount = amount;
    }

    public boolean isAcceptableTime() {
        return acceptableTime;
    }

    public void setAcceptableTime(boolean acceptableTime) {
        this.acceptableTime = acceptableTime;
    }

    public Integer getDayOfMonth() {
        return dayOfMonth;
    }

    public void setDayOfMonth(Integer dayOfMonth) {
        this.dayOfMonth = dayOfMonth;
    }

    public Date getOneTimeExecutionDate() {
        return oneTimeExecutionDate;
    }

    public void setOneTimeExecutionDate(Date oneTimeExecutionDate) {
        this.oneTimeExecutionDate = oneTimeExecutionDate;
    }

    public boolean isActive() {
        return active;
    }

    public void setActive(boolean active) {
        this.active = active;
    }

    public boolean isCompleted() {
        return completed;
    }

    public void setCompleted(boolean completed) {
        this.completed = completed;
    }
}
