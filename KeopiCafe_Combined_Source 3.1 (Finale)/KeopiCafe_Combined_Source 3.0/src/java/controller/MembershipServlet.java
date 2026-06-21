package controller;

import dao.MembershipDAO;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Membership;

@WebServlet("/membership-management")
public class MembershipServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MembershipDAO membershipDAO;

    public void init() {
        membershipDAO = new MembershipDAO();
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
                case "new":
                    showNewForm(request, response);
                    break;
                case "insert":
                    insertMembership(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "update":
                    updateMembership(request, response);
                    break;
                case "delete":
                    deleteMembership(request, response);
                    break;
                case "search":
                    searchMemberships(request, response);
                    break;
                default:
                    listMemberships(request, response);
                    break;
            }
        } catch (SQLException ex) {
            throw new ServletException(ex);
        }
    }

    private void listMemberships(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Membership> members = membershipDAO.selectAllMemberships();
        request.setAttribute("members", members);
        RequestDispatcher dispatcher = request.getRequestDispatcher("membership-list.jsp");
        dispatcher.forward(request, response);
    }

    private void searchMemberships(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Membership> members = (keyword == null || keyword.trim().isEmpty())
                ? membershipDAO.selectAllMemberships()
                : membershipDAO.searchMemberships(keyword.trim());
        request.setAttribute("members", members);
        request.setAttribute("keyword", keyword);
        RequestDispatcher dispatcher = request.getRequestDispatcher("membership-list.jsp");
        dispatcher.forward(request, response);
    }

    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        RequestDispatcher dispatcher = request.getRequestDispatcher("membership-form.jsp");
        dispatcher.forward(request, response);
    }

    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Membership member = membershipDAO.selectMembership(id);
        request.setAttribute("membership", member);
        RequestDispatcher dispatcher = request.getRequestDispatcher("membership-form.jsp");
        dispatcher.forward(request, response);
    }

    private void insertMembership(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Membership member = new Membership();
        member.setUserId(1);
        member.setFullName(request.getParameter("fullName"));
        member.setEmail(request.getParameter("email"));
        member.setPhone(request.getParameter("phone"));
        member.setPoints(parseIntOrDefault(request.getParameter("points"), 0));
        String status = request.getParameter("status");
        member.setStatus(status == null || status.trim().isEmpty() ? "Active" : status);

        membershipDAO.insertMembership(member);
        String source = request.getParameter("source");
        if ("public".equals(source)) {
            response.sendRedirect("join-rewards.jsp?success=1");
        } else {
            response.sendRedirect("membership-management?action=list");
        }
    }

    private void updateMembership(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        Membership member = new Membership();
        member.setMembershipId(Integer.parseInt(request.getParameter("id")));
        member.setFullName(request.getParameter("fullName"));
        member.setEmail(request.getParameter("email"));
        member.setPhone(request.getParameter("phone"));
        member.setPoints(parseIntOrDefault(request.getParameter("points"), 0));
        member.setStatus(request.getParameter("status"));

        membershipDAO.updateMembership(member);
        response.sendRedirect("membership-management?action=list");
    }

    private void deleteMembership(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        membershipDAO.deleteMembership(id);
        response.sendRedirect("membership-management?action=list");
    }

    private int parseIntOrDefault(String value, int defaultValue) {
        if (value == null || value.trim().isEmpty()) {
            return defaultValue;
        }

        return Integer.parseInt(value);
    }
}
