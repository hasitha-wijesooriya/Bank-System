package lk.example.app.core.service;

import jakarta.ejb.Remote;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.User;

import java.util.List;


@Remote
public interface UserService {

    User getUserByNic(String id);

    List<User> getAllUsers();

    long getUserCount();
    double getTotalBalance();
    long getSchedulerCount();

    void addUser(User user);
    void updateUser(User user);
    void deleteUser(User user);
    void addAccount(Account account);

    boolean validate(String email, String password);

}
