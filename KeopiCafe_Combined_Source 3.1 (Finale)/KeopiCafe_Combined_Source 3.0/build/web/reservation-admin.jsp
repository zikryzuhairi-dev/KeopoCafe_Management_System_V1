<%-- 
    Document   : reservation-admin
    Created on : 10 Jun 2026, 11:34:35 pm
    Author     : HP
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe - Reservation Admin Tracker</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Montserrat:wght@400;500&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Montserrat', sans-serif; background-color: #0a0a0a; color: #f5f5f5; padding: 40px; }
        h2 { font-family: 'Cinzel', serif; color: #c9a96e; text-align: center; margin-bottom: 10px; font-size: 28px; }
        .sub-title { text-align: center; color: #888; margin-bottom: 30px; font-size: 14px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 20px; }
        .btn-add { background-color: #c9a96e; color: #0a0a0a; padding: 10px 20px; text-decoration: none; font-weight: bold; border-radius: 5px; transition: 0.3s; }
        .btn-add:hover { background-color: #d4b483; }
        table { width: 100%; border-collapse: collapse; background-color: #1a1a1a; box-shadow: 0 5px 15px rgba(0,0,0,0.5); border: 1px solid #222; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #2a2a2a; }
        th { background-color: #c9a96e; color: #0a0a0a; font-family: 'Cinzel', serif; letter-spacing: 1px; }
        tr:hover { background-color: #222; }
        .badge { padding: 6px 12px; border-radius: 20px; font-size: 11px; font-weight: bold; text-transform: uppercase; letter-spacing: 0.5px; }
        .badge-pending { background-color: #f39c12; color: #fff; }
        .badge-confirmed { background-color: #2ecc71; color: #fff; }
        .badge-cancelled { background-color: #e74c3c; color: #fff; }
        .action-btn { padding: 6px 12px; text-decoration: none; color: #fff; border-radius: 4px; font-size: 13px; margin-right: 5px; font-weight: 500; display: inline-block; transition: 0.2s; }
        .btn-confirm { background-color: #27ae60; }
        .btn-cancel { background-color: #c0392b; }
        .btn-delete { background-color: #7f8c8d; }
        .action-btn:hover { opacity: 0.8; transform: translateY(-1px); }
    </style>
</head>
<body>

    <h2>Centralized Reservation Tracker</h2>
    <div class="sub-title">Keopi Cafe Admin Portal — Managed by Usman Harith</div>

    <div class="top-bar">
        <a href="dashboard.jsp" class="btn-add" style="background:#333;color:#fff;"><i class="fas fa-arrow-left"></i> Dashboard</a>
        <a href="booking-form.jsp" class="btn-add"><i class="fas fa-plus"></i> New Booking</a>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Customer Name</th>
                <th>Contact Details</th>
                <th>Date & Time</th>
                <th>Guests</th>
                <th>Status</th>
                <th>Actions Management</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="res" items="${listReservations}">
                <tr>
                    <td>#<c:out value="${res.reservationId}" /></td>
                    <td><strong><c:out value="${res.customerName}" /></strong></td>
                    <td>
                        <i class="fas fa-envelope" style="color:#c9a96e; font-size:12px;"></i> <c:out value="${res.email}" /><br>
                        <i class="fas fa-phone" style="color:#c9a96e; font-size:12px;"></i> <c:out value="${res.phone}" />
                    </td>
                    <td><c:out value="${res.resDate}" /> @ <c:out value="${res.resTime}" /></td>
                    <td><c:out value="${res.numGuests}" /> Pax</td>
                    <td>
                        <c:choose>
                            <c:when test="${res.status == 'Pending'}">
                                <span class="badge badge-pending">Pending</span>
                            </c:when>
                            <c:when test="${res.status == 'Confirmed'}">
                                <span class="badge badge-confirmed">Confirmed</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-cancelled">Cancelled</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td>
                        <c:if test="${res.status == 'Pending'}">
                            <a href="reservation-management?action=updateStatus&id=${res.reservationId}&status=Confirmed" class="action-btn btn-confirm"><i class="fas fa-check"></i> Accept</a>
                            <a href="reservation-management?action=updateStatus&id=${res.reservationId}&status=Cancelled" class="action-btn btn-cancel"><i class="fas fa-times"></i> Decline</a>
                        </c:if>
                        <a href="reservation-management?action=delete&id=${res.reservationId}" class="action-btn btn-delete" onclick="return confirm('Delete this record permanently?');"><i class="fas fa-trash"></i> Remove</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>

</body>
</html>
