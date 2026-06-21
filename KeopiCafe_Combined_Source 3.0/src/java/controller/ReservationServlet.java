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

import dao.ReservationDAO;
import model.Reservation;

@WebServlet("/reservation-management")
public class ReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ReservationDAO reservationDAO;

    public void init() {
        reservationDAO = new ReservationDAO();
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        try {
            switch (action) {
                case "insert":
                    insertReservation(request, response);
                    break;
                case "updateStatus":
                    updateStatus(request, response);
                    break;
                case "delete":
                    deleteReservation(request, response);
                    break;
                default:
                    listReservations(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listReservations(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException, ServletException {
        List<Reservation> listRes = reservationDAO.selectAllReservations();
        request.setAttribute("listReservations", listRes);
        RequestDispatcher dispatcher = request.getRequestDispatcher("reservation-admin.jsp");
        dispatcher.forward(request, response);
    }

    private void insertReservation(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        String name = request.getParameter("customerName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");
        String date = request.getParameter("resDate");
        String time = request.getParameter("resTime");
        int guests = Integer.parseInt(request.getParameter("numGuests"));
        
        Reservation newRes = new Reservation(name, email, phone, date, time, guests, "Pending");
        reservationDAO.insertReservation(newRes);

        String source = request.getParameter("source");
        if ("booking-form".equals(source)) {
            response.sendRedirect("booking-form.jsp?success=1");
        } else if ("public".equals(source)) {
            response.sendRedirect("home?reservationSuccess=1");
        } else {
            response.sendRedirect("reservation-management?action=list");
        }
    }

    private void updateStatus(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String status = request.getParameter("status");
        
        reservationDAO.updateReservationStatus(id, status);
        response.sendRedirect("reservation-management?action=list");
    }

    private void deleteReservation(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        reservationDAO.deleteReservation(id);
        response.sendRedirect("reservation-management?action=list");
    }
}
