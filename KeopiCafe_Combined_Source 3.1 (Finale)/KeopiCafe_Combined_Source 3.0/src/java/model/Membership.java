/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**
 * Membership Model Class
 * Keopi Cafe Management System - Membership Review Module
 * Author: Muhammad Wafi Syafiq Bin Kamaruhen (S76228)
 */
public class Membership {

    private int membershipId;
    private int userId;
    private String fullName;
    private String email;
    private String phone;
    private int points;
    private String status;       // "Active" or "Inactive"
    private String registeredAt;

    // ── Constructors ──────────────────────────────────────────────

    public Membership() {}

    public Membership(int userId, String fullName, String email,
                      String phone, int points, String status) {
        this.userId   = userId;
        this.fullName = fullName;
        this.email    = email;
        this.phone    = phone;
        this.points   = points;
        this.status   = status;
    }

    // ── Getters & Setters ─────────────────────────────────────────

    public int getMembershipId()            { return membershipId; }
    public void setMembershipId(int id)     { this.membershipId = id; }

    public int getUserId()                  { return userId; }
    public void setUserId(int userId)       { this.userId = userId; }

    public String getFullName()             { return fullName; }
    public void setFullName(String name)    { this.fullName = name; }

    public String getEmail()                { return email; }
    public void setEmail(String email)      { this.email = email; }

    public String getPhone()                { return phone; }
    public void setPhone(String phone)      { this.phone = phone; }

    public int getPoints()                  { return points; }
    public void setPoints(int points)       { this.points = points; }

    public String getStatus()               { return status; }
    public void setStatus(String status)    { this.status = status; }

    public String getRegisteredAt()         { return registeredAt; }
    public void setRegisteredAt(String d)   { this.registeredAt = d; }

    @Override
    public String toString() {
        return "Membership{id=" + membershipId +
               ", name='" + fullName + "'" +
               ", email='" + email + "'" +
               ", points=" + points +
               ", status='" + status + "'}";
    }
}
