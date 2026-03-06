package service;

import dao.UserDAO;
import model.User;

public class UserService {
    private UserDAO userDAO;

    public UserService(UserDAO userDAO) {
        this.userDAO = userDAO;
    }

    public boolean register(String firstName, String lastName, String email, String phone, String identityProof,
            String password) throws Exception {
        if (firstName == null || firstName.trim().isEmpty() ||
                lastName == null || lastName.trim().isEmpty() ||
                email == null || email.trim().isEmpty() ||
                phone == null || phone.trim().isEmpty() ||
                identityProof == null || identityProof.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            throw new Exception("All fields are required.");
        }

        if (userDAO.isEmailExists(email)) {
            throw new Exception("Email is already registered.");
        }

        User user = new User(firstName, lastName, email, phone, identityProof, password);
        return userDAO.registerUser(user);
    }

    public User login(String email, String password) throws Exception {
        if (email == null || email.trim().isEmpty() ||
                password == null || password.trim().isEmpty()) {
            throw new Exception("Email and Password are required.");
        }

        return userDAO.authenticate(email, password);
    }
}
