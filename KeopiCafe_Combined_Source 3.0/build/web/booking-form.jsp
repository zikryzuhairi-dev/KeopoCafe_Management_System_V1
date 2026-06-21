<%-- 
    Document   : booking-form
    Created on : 10 Jun 2026, 11:33:57 pm
    Author     : HP
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe - Book A Table</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Montserrat:wght@400;500&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Montserrat', sans-serif; background-color: #0a0a0a; color: #f5f5f5; padding: 50px; }
        .form-container { max-width: 500px; margin: 0 auto; background: #1a1a1a; padding: 40px; border-radius: 8px; border: 1px solid #c9a96e; box-shadow: 0 10px 25px rgba(0,0,0,0.5); }
        h3 { font-family: 'Cinzel', serif; color: #c9a96e; text-align: center; font-size: 24px; margin-bottom: 20px; }
        label { display: block; margin: 15px 0 5px; color: #b0b0b0; font-size: 14px; }
        input { width: 100%; padding: 12px; background: #0a0a0a; border: 1px solid #333; color: #fff; border-radius: 4px; box-sizing: border-box; }
        input:focus { border-color: #c9a96e; outline: none; }
        button { background: #c9a96e; color: #0a0a0a; width: 100%; padding: 14px; border: none; font-weight: bold; cursor: pointer; border-radius: 4px; margin-top: 25px; font-size: 16px; transition: 0.3s; }
        button:hover { background: #d4b483; letter-spacing: 1px; }
        .nav-link { display: block; text-align: center; margin-top: 20px; color: #c9a96e; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>

<div class="form-container">
    <h3>Reserve A Table</h3>
    <% if ("1".equals(request.getParameter("success"))) { %>
        <p style="text-align:center;color:#2ecc71;font-weight:bold;">Your reservation request has been submitted.</p>
    <% } %>
    <form action="reservation-management?action=insert" method="post">
        <input type="hidden" name="source" value="booking-form" />
        <label>Full Name</label>
        <input type="text" name="customerName" placeholder="e.g. Usman Harith" required />

        <label>Email Address</label>
        <input type="email" name="email" placeholder="usman@example.com" required />

        <label>Phone Number</label>
        <input type="tel" name="phone" placeholder="e.g. 0123456789" required />

        <label>Reservation Date</label>
        <input type="date" name="resDate" required />

        <label>Reservation Time</label>
        <input type="time" name="resTime" required />

        <label>Number of Guests</label>
        <input type="number" name="numGuests" min="1" max="20" placeholder="Pax" required />

        <button type="submit">Confirm Booking Request</button>
    </form>
    <a href="reservation-management" class="nav-link">Back to Reservation Management</a>
</div>

</body>
</html>
