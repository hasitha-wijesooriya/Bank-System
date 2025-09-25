package lk.example.app.ejb.bean;

import jakarta.ejb.Stateless;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;
import jakarta.persistence.PersistenceContext;
import lk.example.app.core.model.Setting;
import lk.example.app.core.service.SettingService;

@Stateless
public class SettingBean implements SettingService {

    @PersistenceContext
    private EntityManager em;

    @Override
    public void updateSettings(double interestRate) {
        Setting settingToUpdate = null;

        try {

            settingToUpdate = em.createQuery("SELECT s FROM Setting s ORDER BY s.id ASC", Setting.class)
                    .setMaxResults(1)
                    .getSingleResult();

            System.out.println("Existing setting found with ID: " + settingToUpdate.getId() + ". Updating...");

        } catch (NoResultException e) {

            System.out.println("No existing setting found. Creating a new one.");
            settingToUpdate = new Setting();

        } catch (Exception e) {
            System.err.println("Error during setting retrieval: " + e.getMessage());
            throw new RuntimeException("Failed to retrieve/create setting.", e);
        }


        settingToUpdate.setRatingCount(interestRate);


        em.merge(settingToUpdate);

    }
}