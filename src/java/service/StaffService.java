/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package service;

import dao.StaffDAO;
import model.Staff;

import java.sql.SQLException;
import java.util.List;

public class StaffService {
    private StaffDAO staffDAO;
    
    public StaffService(StaffDAO staffDAO) {
        this.staffDAO = staffDAO;
    }

    public boolean addStaff(Staff staff) {
        try {
            return staffDAO.addStaff(staff);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public Staff getStaffById(int staffId) {
        try {
            return staffDAO.getStaffById(staffId);
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public List<Staff> getAllStaff() {
        try {
            return staffDAO.getAllStaff();
        } catch (SQLException e) {
            e.printStackTrace();
            return null;
        }
    }

    public boolean updateStaff(Staff staff) {
        try {
            return staffDAO.updateStaff(staff);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean deleteStaff(int staffId) {
        try {
            return staffDAO.deleteStaff(staffId);
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Staff authenticate(String username, String password) {
        Staff staff = staffDAO.getStaffByUsername(username);
        if (staff != null && staff.getPassword().equals(password)) {
            return staff;
        }
        return null;
    }
    
}
