KeopiCafe Combined Project

What was combined:
- Assignment 2.0 main website, admin login, dashboard, and menu management.
- Reservation booking form and admin reservation tracker.
- Membership/rewards management with list, search, add, edit, and delete.
- Customer rewards signup page that only collects customer details and shows a success message.

How to run:
1. Import this folder as an existing NetBeans Java Web project.
2. Make sure Tomcat and MySQL are running.
3. Run database_setup.sql in MySQL.
4. Check database login settings if needed:
   - Database: assignment
   - Username: root
   - Password: admin
5. Run the project from NetBeans.

Main links:
- Customer website: /home
- Admin login: /login.jsp
- Admin username: admin
- Admin password: admin123
- Dashboard: /dashboard.jsp
- Menu management: /menu-management
- Reservation management: /reservation-management
- Membership management: /membership-management
- Customer rewards signup: /join-rewards.jsp

Notes:
- Public reservations from the website and booking-form.jsp are saved into the reservation table with Pending status, then the customer sees a success message.
- Public rewards signup saves the customer into the membership table with Active status and 0 points, then the customer sees a success message.
- Dashboard cards now open the real menu, reservation, and membership management pages.
- The project includes local copies of the MySQL connector and JSTL jar in web/WEB-INF/lib.
