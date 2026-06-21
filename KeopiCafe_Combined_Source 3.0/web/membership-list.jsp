<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe - Membership Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Montserrat:wght@400;500&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Montserrat', sans-serif; background-color: #0a0a0a; color: #f5f5f5; padding: 40px; }
        h2 { font-family: 'Cinzel', serif; color: #c9a96e; text-align: center; margin-bottom: 10px; font-size: 28px; }
        .sub-title { text-align: center; color: #888; margin-bottom: 30px; font-size: 14px; }
        .top-bar { display: flex; gap: 12px; justify-content: space-between; align-items: center; margin-bottom: 20px; flex-wrap: wrap; }
        .btn { background-color: #c9a96e; color: #0a0a0a; padding: 10px 18px; text-decoration: none; font-weight: bold; border-radius: 5px; border: 0; cursor: pointer; }
        .btn-secondary { background: #333; color: #fff; }
        .search-form { display: flex; gap: 8px; }
        .search-form input { padding: 10px; border: 1px solid #333; background: #111; color: #fff; border-radius: 5px; min-width: 260px; }
        table { width: 100%; border-collapse: collapse; background-color: #1a1a1a; box-shadow: 0 5px 15px rgba(0,0,0,0.5); border: 1px solid #222; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #2a2a2a; }
        th { background-color: #c9a96e; color: #0a0a0a; font-family: 'Cinzel', serif; letter-spacing: 1px; }
        tr:hover { background-color: #222; }
        .badge { padding: 6px 12px; border-radius: 20px; font-size: 11px; font-weight: bold; text-transform: uppercase; }
        .badge-active { background-color: #2ecc71; color: #fff; }
        .badge-inactive { background-color: #7f8c8d; color: #fff; }
        .action-btn { padding: 6px 12px; text-decoration: none; color: #fff; border-radius: 4px; font-size: 13px; margin-right: 5px; display: inline-block; }
        .btn-edit { background-color: #27ae60; }
        .btn-delete { background-color: #c0392b; }
    </style>
</head>
<body>
    <h2>Membership Management</h2>
    <div class="sub-title">Keopi Cafe Rewards Club Admin Portal</div>

    <div class="top-bar">
        <div>
            <a href="dashboard.jsp" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Dashboard</a>
            <a href="membership-management?action=new" class="btn"><i class="fas fa-plus"></i> Add Member</a>
        </div>

        <form class="search-form" action="membership-management" method="get">
            <input type="hidden" name="action" value="search">
            <input type="text" name="keyword" value="${keyword}" placeholder="Search name or email">
            <button class="btn" type="submit"><i class="fas fa-search"></i> Search</button>
        </form>
    </div>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Member Name</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Points</th>
                <th>Status</th>
                <th>Registered</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="member" items="${members}">
                <tr>
                    <td>#<c:out value="${member.membershipId}" /></td>
                    <td><strong><c:out value="${member.fullName}" /></strong></td>
                    <td><c:out value="${member.email}" /></td>
                    <td><c:out value="${member.phone}" /></td>
                    <td><c:out value="${member.points}" /></td>
                    <td>
                        <c:choose>
                            <c:when test="${member.status == 'Active'}">
                                <span class="badge badge-active">Active</span>
                            </c:when>
                            <c:otherwise>
                                <span class="badge badge-inactive">Inactive</span>
                            </c:otherwise>
                        </c:choose>
                    </td>
                    <td><c:out value="${member.registeredAt}" /></td>
                    <td>
                        <a href="membership-management?action=edit&id=${member.membershipId}" class="action-btn btn-edit"><i class="fas fa-pen"></i> Edit</a>
                        <a href="membership-management?action=delete&id=${member.membershipId}" class="action-btn btn-delete" onclick="return confirm('Delete this member?');"><i class="fas fa-trash"></i> Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</body>
</html>
