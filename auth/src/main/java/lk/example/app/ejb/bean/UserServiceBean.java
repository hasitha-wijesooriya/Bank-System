package lk.example.app.ejb.bean;

import jakarta.annotation.security.RolesAllowed;
import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.example.app.core.model.Account;
import lk.example.app.core.model.User;
import lk.example.app.core.service.UserService;

import java.util.List;


@Stateless
public class UserServiceBean implements UserService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public User getUserByNic(String id) {
        return em.find(User.class, id);
    }

    @Override
    public List<User> getAllUsers() {
        return em.createQuery("SELECT u FROM User u", User.class).getResultList();
    }

    @Override
    public long getUserCount() {
        return em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
    }

    @Override
    public double getTotalBalance() {

        Double total = em.createQuery("SELECT SUM(a.balance) FROM Account a", Double.class).getSingleResult();

        return total != null ? total : 0.0;
    }

    @Override
    public long getSchedulerCount() {
        return em.createQuery("SELECT COUNT(s) FROM Scheduler s", Long.class).getSingleResult();
    }


    @Override
    public void addUser(User user) {
        em.persist(user);
    }

    @RolesAllowed({"ADMIN","SUPER_ADMIN"})
    @Override
    public void updateUser(User user) {
        em.merge(user);
    }

    @RolesAllowed({"ADMIN","SUPER_ADMIN"})
    @Override
    public void deleteUser(User user) {
        em.remove(user);
    }

    @Override
    public void addAccount(Account account) {
        em.persist(account);
    }

    @Override
    public boolean validate(String nic, String password) {

        try {

            User user = em.find(User.class, nic);

            return user != null && user.getPassword().equals(password);

        } catch (NoResultException e) {

            return false;

        }
    }

}
