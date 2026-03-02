package service;

import dao.ContactMessageDAO;
import model.ContactMessage;

public class ContactMessageService {
    private ContactMessageDAO contactMessageDAO;

    public ContactMessageService() {
        this.contactMessageDAO = new ContactMessageDAO();
    }

    public ContactMessageService(ContactMessageDAO contactMessageDAO) {
        this.contactMessageDAO = contactMessageDAO;
    }

    public boolean saveMessage(ContactMessage msg) {
        try {
            return contactMessageDAO.saveMessage(msg);
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
