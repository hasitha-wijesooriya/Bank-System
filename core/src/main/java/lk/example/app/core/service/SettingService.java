package lk.example.app.core.service;

import jakarta.ejb.Remote;

@Remote
public interface SettingService {

    void updateSettings(double interestRate);

}
