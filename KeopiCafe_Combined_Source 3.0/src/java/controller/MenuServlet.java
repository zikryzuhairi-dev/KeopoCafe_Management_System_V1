package controller;

import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.MenuItemDAO;
import model.MenuItem;

// Kita letak dua url pattern: satu untuk admin, satu untuk pelanggan
@WebServlet({"/menu-management", "/home"})
public class MenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuItemDAO menuDAO;

    public void init() {
        menuDAO = new MenuItemDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String servletPath = request.getServletPath();
        String action = request.getParameter("action");
        if (action == null) { action = "list"; }

        try {
            // Jika user taip /home, bawa ke paparan utama pelanggan
            if (servletPath.equals("/home")) {
                listMenuForCustomer(request, response);
            } else {
                // Jika /menu-management, laksanakan fungsi CRUD Admin
                switch (action) {
                    case "new":
                        showNewForm(request, response);
                        break;
                    case "insert":
                        insertMenu(request, response);
                        break;
                    case "delete":
                        deleteMenu(request, response);
                        break;
                    case "edit":
                        showEditForm(request, response);
                        break;
                    case "update":
                        updateMenu(request, response);
                        break;
                    default:
                        listMenuForAdmin(request, response);
                        break;
                }
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    // RETRIEVE (Untuk Pelanggan) - Papar di website utama
    private void listMenuForCustomer(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<MenuItem> listMenu = menuDAO.selectAllMenuItems();
        request.setAttribute("listMenu", listMenu);
        // Dia akan hantar data ke index.jsp (KeopiCafe.html yang kita dah tukar jadi JSP)
        RequestDispatcher dispatcher = request.getRequestDispatcher("index.jsp");
        dispatcher.forward(request, response);
    }

    // RETRIEVE (Untuk Admin) - Papar di jadual pengurusan
    private void listMenuForAdmin(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<MenuItem> listMenu = menuDAO.selectAllMenuItems();
        request.setAttribute("listMenu", listMenu);
        RequestDispatcher dispatcher = request.getRequestDispatcher("menu-admin.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("menu-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        MenuItem existingMenu = menuDAO.selectMenuItem(id);
        RequestDispatcher dispatcher = request.getRequestDispatcher("menu-form.jsp");
        request.setAttribute("menu", existingMenu);
        dispatcher.forward(request, response);
    }

    private void insertMenu(HttpServletRequest request,
        HttpServletResponse response)
        throws SQLException, IOException {

    String name = request.getParameter("name");
    String category = request.getParameter("category");
    String description = request.getParameter("description");
    double price = Double.parseDouble(
            request.getParameter("price"));

    MenuItem item =
            new MenuItem(
                    name,
                    category,
                    description,
                    price);

    menuDAO.insertMenuItem(item);

    response.sendRedirect(
            "menu-management?action=list");
}

    private void updateMenu(HttpServletRequest request,
        HttpServletResponse response)
        throws SQLException, IOException {

    int id =
            Integer.parseInt(
                    request.getParameter("id"));

    String name =
            request.getParameter("name");

    String category =
            request.getParameter("category");

    String description =
            request.getParameter("description");

    double price =
            Double.parseDouble(
                    request.getParameter("price"));

    MenuItem item =
            new MenuItem(
                    id,
                    name,
                    category,
                    description,
                    price);

    menuDAO.updateMenuItem(item);

    response.sendRedirect(
            "menu-management?action=list");
}

    private void deleteMenu(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        menuDAO.deleteMenuItem(id);
        response.sendRedirect("menu-management?action=list");
    }
}