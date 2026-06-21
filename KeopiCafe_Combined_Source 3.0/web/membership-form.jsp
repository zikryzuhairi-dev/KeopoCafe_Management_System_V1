<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe - Membership Form</title>
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Montserrat:wght@400;500&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Montserrat', sans-serif; background-color: #0a0a0a; color: #f5f5f5; padding: 50px; }
        .form-container { max-width: 560px; margin: 0 auto; background: #1a1a1a; padding: 40px; border-radius: 8px; border: 1px solid #c9a96e; box-shadow: 0 10px 25px rgba(0,0,0,0.5); }
        h3 { font-family: 'Cinzel', serif; color: #c9a96e; text-align: center; font-size: 24px; margin-bottom: 20px; }
        label { display: block; margin: 15px 0 5px; color: #b0b0b0; font-size: 14px; }
        input, select { width: 100%; padding: 12px; background: #0a0a0a; border: 1px solid #333; color: #fff; border-radius: 4px; box-sizing: border-box; }
        input:focus, select:focus { border-color: #c9a96e; outline: none; }
        button { background: #c9a96e; color: #0a0a0a; width: 100%; padding: 14px; border: none; font-weight: bold; cursor: pointer; border-radius: 4px; margin-top: 25px; font-size: 16px; }
        .nav-link { display: block; text-align: center; margin-top: 20px; color: #c9a96e; text-decoration: none; font-size: 13px; }
    </style>
</head>
<body>
<div class="form-container">
    <c:choose>
        <c:when test="${membership != null}">
            <h3>Edit Membership</h3>
            <form action="membership-management?action=update" method="post">
                <input type="hidden" name="id" value="${membership.membershipId}">
        </c:when>
        <c:otherwise>
            <h3>Add Membership</h3>
            <form action="membership-management?action=insert" method="post">
        </c:otherwise>
    </c:choose>

        <label>Full Name</label>
        <input type="text" name="fullName" value="${membership.fullName}" required>

        <label>Email Address</label>
        <input type="email" name="email" value="${membership.email}" required>

        <label>Phone Number</label>
        <input type="tel" name="phone" value="${membership.phone}" required>

        <label>Reward Points</label>
        <input type="number" name="points" min="0" value="${membership != null ? membership.points : 0}" required>

        <label>Status</label>
        <select name="status">
            <option value="Active" ${membership.status == 'Active' ? 'selected' : ''}>Active</option>
            <option value="Inactive" ${membership.status == 'Inactive' ? 'selected' : ''}>Inactive</option>
        </select>

        <button type="submit">Save Membership</button>
    </form>

    <a href="membership-management?action=list" class="nav-link">Back to Membership List</a>
</div>
</body>
</html>
