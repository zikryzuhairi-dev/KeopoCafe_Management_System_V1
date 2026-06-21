<%-- 
    Document   : dashboard
    Created on : 11 Jun 2026, 12:05:25 am
    Author     : USER
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<title>Admin Dashboard</title>
<style>
    body{
background:#0a0a0a;
color:white;
font-family:'Montserrat',sans-serif;
}

.dashboard-container{
padding:50px;
}

.dashboard-container h1{
text-align:center;
color:#c9a96e;
font-family:'Cinzel',serif;
margin-bottom:40px;
}

.card-container{
display:flex;
justify-content:center;
gap:30px;
flex-wrap:wrap;
}

.dashboard-card{
width:250px;
height:180px;
background:#1a1a1a;
border:1px solid #c9a96e;
border-radius:12px;
display:flex;
flex-direction:column;
justify-content:center;
align-items:center;
text-decoration:none;
color:white;
transition:0.3s;
}

.dashboard-card i{
font-size:40px;
color:#c9a96e;
margin-bottom:15px;
}

.dashboard-card:hover{
transform:translateY(-5px);
box-shadow:0 0 20px rgba(201,169,110,0.4);
}
.top-bar{
    display:flex;
    justify-content:flex-end;
    margin-bottom:20px;
}

.logout-btn{
    background:#ff6b6b;
    color:white;
    padding:10px 20px;
    text-decoration:none;
    border-radius:5px;
    font-weight:bold;
    transition:0.3s;
}

.logout-btn:hover{
    background:#ff5252;
}
</style>
</head>
<body>
<div class="dashboard-container">

    <h1>Keopi Cafe Admin Dashboard</h1>

    <div class="card-container">
        <a href="menu-management"
           class="dashboard-card">
            <i class="fas fa-utensils"></i>
            <h3>Manage Menu</h3>
        </a>
        <a href="reservation-management"
           class="dashboard-card">
            <i class="fas fa-receipt"></i>
            <h3>Manage Reservation</h3>
        </a>
        <a href="membership-management"
           class="dashboard-card">
            <i class="fas fa-chart-line"></i>
            <h3>Manage Membership</h3>
        </a>
    </div>
    <div class="top-bar">
    <a href="LogoutServlet"
       class="logout-btn">
       <i class="fas fa-sign-out-alt"></i>
       Logout
    </a>
    </div>
</div>
</body>
</html>
