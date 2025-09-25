package lk.example.app.ejb.bean;

import jakarta.ejb.*;
import jakarta.inject.Inject;
import jakarta.persistence.EntityManager;
import jakarta.persistence.PersistenceContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import lk.example.app.core.model.Transaction;
import lk.example.app.core.model.User;
import lk.example.app.core.service.AccountService;
import lk.example.app.core.service.TransferService;

@Stateless
//@TransactionManagement(TransactionManagementType.BEAN)
public class TransferServiceBean implements TransferService {

    @EJB
    private AccountService accountService;

    @PersistenceContext
    private EntityManager em;

    @Inject
    private HttpServletRequest request;

    @Override
    @TransactionAttribute(TransactionAttributeType.REQUIRED)
    public boolean transferAmount(String sourceAccountNo, String destinationAccountNo, double amount) {

        accountService.debitFromAccount(sourceAccountNo, amount);
        accountService.creditToAccount(destinationAccountNo, amount);



        HttpSession session = request.getSession(false);
        if (session != null) {
            User user = (User) session.getAttribute("user");

            if (user != null) {

                Transaction transaction = new Transaction();
                transaction.setFromAccount(sourceAccountNo);
                transaction.setToAccount(destinationAccountNo);
                transaction.setAmount(amount);
                transaction.setUser_role(user.getUserRole());

                em.persist(transaction);

            }
        }





        return true;

    }
}
