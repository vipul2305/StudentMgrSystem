package com.sms.web;

import com.sms.dao.StudentDao;
import com.sms.model.Student;


import java.io.IOException;
import java.sql.SQLException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.RequestDispatcher;


@SuppressWarnings("serial")
public class StudentServlet extends HttpServlet {
    private StudentDao dao;

    @Override
    public void init() {
        dao = new StudentDao();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";

        try {
            switch (action) {
                case "new":
                    showForm(request, response, null);
                    break;
                case "edit":
                    editForm(request, response);
                    break;
                case "delete":
                    delete(request, response);
                    break;
                default:
                    list(request, response);
            }
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String name = request.getParameter("name");
        String ageStr = request.getParameter("age");
        String studentClass = request.getParameter("studentClass");
        String address = request.getParameter("address");

        int age = 0;
        try { age = Integer.parseInt(ageStr); } catch (Exception ignored) {}

        try {
            if (idStr == null || idStr.isEmpty() || idStr.equals("0")) {
                dao.insert(new Student(name, age, studentClass, address));
            } else {
                int id = Integer.parseInt(idStr);
                dao.update(new Student(id, name, age, studentClass, address));
            }
            response.sendRedirect(request.getContextPath() + "/students");
        } catch (SQLException e) {
            throw new ServletException(e);
        }
    }

    private void list(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        List<Student> list = dao.findAll();
        request.setAttribute("list", list);
        forward(request, response, "/list-students.jsp");
    }

    private void delete(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.delete(id);
        response.sendRedirect(request.getContextPath() + "/students");
    }

    private void editForm(HttpServletRequest request, HttpServletResponse response)
            throws SQLException, ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Student s = dao.findById(id);
        showForm(request, response, s);
    }

    private void showForm(HttpServletRequest request, HttpServletResponse response, Student s)
            throws ServletException, IOException {
        request.setAttribute("student", s);
        forward(request, response, "/student-form.jsp");
    }

    private void forward(HttpServletRequest request, HttpServletResponse response, String path)
            throws ServletException, IOException {
        RequestDispatcher rd = request.getRequestDispatcher(path);
        rd.forward(request, response);
    }
}
