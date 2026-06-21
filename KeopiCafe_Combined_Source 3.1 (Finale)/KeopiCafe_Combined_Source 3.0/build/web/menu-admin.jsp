<%-- 
    Document   : menu-admin
    Created on : 10 Jun 2026, 10:51:33 pm
    Author     : USER
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe: Menu Management</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Cinzel:wght@700&family=Montserrat:wght@400;500&display=swap" rel="stylesheet">
    <style>
        /* Menggunakan tema warna gelap & emas (Gold Theme) milik Keopi Cafe */
        body {
            font-family: 'Montserrat', sans-serif;
            background-color: #0a0a0a;
            color: #f5f5f5;
            padding: 40px;
        }
        h2 {
            font-family: 'Cinzel', serif;
            color: #c9a96e;
            text-align: center;
            margin-bottom: 30px;
        }
        .btn-add {
            background-color: #c9a96e;
            color: #0a0a0a;
            padding: 10px 20px;
            text-decoration: none;
            font-weight: bold;
            border-radius: 5px;
            display: inline-block;
            margin-bottom: 20px;
            transition: 0.3s;
        }
        .btn-add:hover { background-color: #d4b483; 
        }
        .btn-back {
            background-color: #444;
            color: white;
            padding: 10px 20px;
            text-decoration: none;
            border-radius: 5px;
            display: inline-block;
            margin-right: 10px;
            transition: 0.3s;
        }

        .btn-back:hover {
            background-color: #666;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            background-color: #1a1a1a;
            box-shadow: 0 5px 15px rgba(0,0,0,0.5);
        }
        th, td {
            padding: 15px;
            text-align: left;
            border-bottom: 1px solid #333;
        }
        th {
            background-color: #c9a96e;
            color: #0a0a0a;
            font-family: 'Cinzel', serif;
        }
        .action-links a {
            margin-right: 15px;
            color: #d4b483;
            text-decoration: none;
        }
        .action-links a.delete { color: #ff6b6b; }
        .action-links a:hover { text-decoration: underline; }
    </style>
</head>
<body>

    <h2>Keopi Cafe Admin Portal - Menu Management</h2>
    
    <a href="menu-management?action=new" class="btn-add"><i class="fas fa-plus"></i> Add New Menu Item</a>

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Name</th>
                <th>Price (RM)</th>
                <th>Description</th>
                <th>Actions</th>
                <th>Category</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="item" items="${listMenu}">
                <tr>
                    <td><c:out value="${item.itemId}" /></td>
                    <td><c:out value="${item.name}" /></td>
                    <td><c:out value="${item.price}" /></td>
                    <td><c:out value="${item.description}" /></td>
                    <td class="action-links">
                        <a href="menu-management?action=edit&id=${item.itemId}"><i class="fas fa-edit"></i> Edit</a>
                        <a href="menu-management?action=delete&id=${item.itemId}" class="delete" onclick="return confirm('Are you sure you want to delete this item?');"><i class="fas fa-trash"></i> Delete</a>
                    </td>
                    <td>${item.category}</td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
                
    <div style="margin-bottom:20px;">
    <a href="dashboard.jsp" class="btn-back">
        <i class="fas fa-arrow-left"></i> Back to Dashboard
    </a>
    </div>

</body>
</html>