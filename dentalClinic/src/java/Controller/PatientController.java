package Controller;

import Dal.PatientDAO;
import Model.Patient;
import Model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

@WebServlet("/patients")
public class PatientController extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = req.getSession(false);
        User user = null;
        
        if (session != null) {
            user = (User) session.getAttribute("user");
        }
        
        // Redirect to login if not authenticated
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String action = req.getParameter("action");

        try {
            PatientDAO dao = new PatientDAO();

            if (action == null) {

                List<Patient> list = dao.getAllPatients();

                req.setAttribute("patients", list);

                req.getRequestDispatcher("view/patient/list.jsp").forward(req, resp);
            }

            if ("create".equals(action)) {

                req.getRequestDispatcher("view/patient/create.jsp").forward(req, resp);
            }

            if ("view".equals(action)) {

                int id = Integer.parseInt(req.getParameter("id"));

                Patient p = dao.getPatientById(id);

                req.setAttribute("patient", p);

                req.getRequestDispatcher("view/patient/detail.jsp").forward(req, resp);
            }

        } catch (Exception e) {

            throw new ServletException(e);
        }
    }

    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        // Check if user is logged in
        HttpSession session = req.getSession(false);
        User user = null;
        
        if (session != null) {
            user = (User) session.getAttribute("user");
        }
        
        // Redirect to login if not authenticated
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        try {
            String fullName = req.getParameter("fullName");
            String gender = req.getParameter("gender");
            String phone = req.getParameter("phone");
            String email = req.getParameter("email");
            String address = req.getParameter("address");
            Date dob = Date.valueOf(req.getParameter("dob"));

            Patient p = new Patient(fullName, gender, phone, email, address, dob);
            PatientDAO dao = new PatientDAO();
            dao.insertPatient(p);
            resp.sendRedirect(req.getContextPath() + "/patients");

        } catch (Exception e) {

            throw new ServletException(e);
        }
    }
}