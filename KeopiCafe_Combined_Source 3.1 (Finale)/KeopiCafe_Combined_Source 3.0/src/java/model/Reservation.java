package model;

public class Reservation {
    private int reservationId;
    private String customerName;
    private String email;
    private String phone;
    private String resDate;
    private String resTime;
    private int numGuests;
    private String status;

    public Reservation() {}

    public Reservation(String customerName, String email, String phone, String resDate, String resTime, int numGuests, String status) {
        this.customerName = customerName;
        this.email = email;
        this.phone = phone;
        this.resDate = resDate;
        this.resTime = resTime;
        this.numGuests = numGuests;
        this.status = status;
    }

    public Reservation(int reservationId, String customerName, String email, String phone, String resDate, String resTime, int numGuests, String status) {
        this.reservationId = reservationId;
        this.customerName = customerName;
        this.email = email;
        this.phone = phone;
        this.resDate = resDate;
        this.resTime = resTime;
        this.numGuests = numGuests;
        this.status = status;
    }

    public int getReservationId() { return reservationId; }
    public void setReservationId(int reservationId) { this.reservationId = reservationId; }

    public String getCustomerName() { return customerName; }
    public void setCustomerName(String customerName) { this.customerName = customerName; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getResDate() { return resDate; }
    public void setResDate(String resDate) { this.resDate = resDate; }

    public String getResTime() { return resTime; }
    public void setResTime(String resTime) { this.resTime = resTime; }

    public int getNumGuests() { return numGuests; }
    public void setNumGuests(int numGuests) { this.numGuests = numGuests; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
