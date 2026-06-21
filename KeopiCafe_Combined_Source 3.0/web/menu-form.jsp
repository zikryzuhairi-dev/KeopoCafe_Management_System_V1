<%-- 
    Document   : menu-form
    Created on : 10 Jun 2026, 10:51:55 pm
    Author     : USER
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Keopi Cafe: Menu Form</title>
    <style>
        body { font-family: 'Montserrat', sans-serif; background-color: #0a0a0a; color: #f5f5f5; padding: 50px; }
        .form-container { max-width: 500px; margin: 0 auto; background: #1a1a1a; padding: 30px; border-radius: 8px; border: 1px solid #c9a96e; }
        h3 { font-family: 'Cinzel', serif; color: #c9a96e; text-align: center; }
        label { display: block; margin: 15px 0 5px; color: #b0b0b0; }
        input[type="text"], textarea, select { width: 100%; padding: 10px; background: #0a0a0a; border: 1px solid #333; color: #fff; border-radius: 4px; box-sizing: border-box; }
        input[type="text"]:focus, textarea:focus, select:focus { border-color: #c9a96e; outline: none; }
        button { background: #c9a96e; color: #0a0a0a; width: 100%; padding: 12px; border: none; font-weight: bold; cursor: pointer; border-radius: 4px; margin-top: 20px; }
        button:hover { background: #d4b483; }
        .back-link { display: block; text-align: center; margin-top: 15px; color: #b0b0b0; text-decoration: none; }
    </style>
</head>
<body>

<div class="form-container">
    <c:if test="${menu != null}">
        <h3>Edit Menu Item</h3>
        <form action="menu-management?action=update" method="post">
        <input type="hidden" name="id" value="<c:out value='${menu.itemId}' />" />
    </c:if>
    <c:if test="${menu == null}">
        <h3>Add New Menu Item</h3>
        <form action="menu-management?action=insert" method="post">
    </c:if>

        <label>Item Name</label>
        <input type="text" name="name" required value="<c:out value='${menu.name}' />" />

        <label>Price (RM)</label>
        <input type="text" name="price" required value="<c:out value='${menu.price}' />" />

        <label>Description</label>
        <textarea name="description" rows="4"><c:out value='${menu.description}' /></textarea>
        
        <label>Category</label>
        <c:set var="menuCategory" value="${fn:toLowerCase(menu.category)}" />
        <select name="category" required>
            <option value="Food" ${menuCategory == 'food' ? 'selected' : ''}>Food</option>
            <option value="Drinks" ${menuCategory == 'drinks' ? 'selected' : ''}>Drinks</option>
        </select>

        <button type="submit">Save Menu Item</button>
    </form>
    
    <a href="menu-management?action=list" class="back-link">Back to List</a>
</div>

</body>
</html> 
