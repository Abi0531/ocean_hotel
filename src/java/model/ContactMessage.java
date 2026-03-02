package model;

import java.sql.Date;
import java.sql.Timestamp;

public class ContactMessage {
    private int id;
    private String firstName;
    private String lastName;
    private String email;
    private String phone;
    private String subject;
    private Date checkInDate; // null if not provided
    private String messageBody;
    private Integer customerId;
    private Timestamp createdAt;

    // Constructors
    public ContactMessage() {
    }

    public ContactMessage(String firstName, String lastName, String email, String phone, String subject,
            Date checkInDate, String messageBody) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
        this.subject = subject;
        this.checkInDate = checkInDate;
        this.messageBody = messageBody;
    }

    public ContactMessage(String firstName, String lastName, String email, String phone, String subject,
            Date checkInDate, String messageBody, Integer customerId) {
        this.firstName = firstName;
        this.lastName = lastName;
        this.email = email;
        this.phone = phone;
        this.subject = subject;
        this.checkInDate = checkInDate;
        this.messageBody = messageBody;
        this.customerId = customerId;
    }

    // Getters and Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFirstName() {
        return firstName;
    }

    public void setFirstName(String firstName) {
        this.firstName = firstName;
    }

    public String getLastName() {
        return lastName;
    }

    public void setLastName(String lastName) {
        this.lastName = lastName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getSubject() {
        return subject;
    }

    public void setSubject(String subject) {
        this.subject = subject;
    }

    public Date getCheckInDate() {
        return checkInDate;
    }

    public void setCheckInDate(Date checkInDate) {
        this.checkInDate = checkInDate;
    }

    public String getMessageBody() {
        return messageBody;
    }

    public void setMessageBody(String messageBody) {
        this.messageBody = messageBody;
    }

    public Integer getCustomerId() {
        return customerId;
    }

    public void setCustomerId(Integer customerId) {
        this.customerId = customerId;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
