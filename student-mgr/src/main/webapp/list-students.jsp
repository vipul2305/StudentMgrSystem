<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.sms.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Students</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            background: #f4f7fa;
            color: #333;
        }
        .container {
            width: 90%;
            max-width: 1000px;
            margin: 50px auto;
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.1);
        }
        h2 {
            text-align: center;
            margin-bottom: 20px;
            color: #2c3e50;
        }
        .add-btn {
            display: inline-block;
            margin-bottom: 15px;
            padding: 10px 18px;
            background: #4facfe;
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: bold;
            transition: 0.3s;
        }
        .add-btn:hover {
            background: #00c6ff;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            overflow: hidden;
            border-radius: 10px;
        }
        th, td {
            padding: 12px 15px;
            text-align: center;
        }
        th {
            background: #4facfe;
            color: white;
        }
        tr:nth-child(even) {
            background: #f9f9f9;
        }
        tr:hover {
            background: #e6f7ff;
        }
        td a {
            text-decoration: none;
            padding: 6px 12px;
            border-radius: 5px;
            font-size: 14px;
            font-weight: 600;
        }
        .edit-link {
            background: #2ecc71;
            color: white;
        }
        .edit-link:hover {
            background: #27ae60;
        }
        .delete-link {
            background: #e74c3c;
            color: white;
        }
        .delete-link:hover {
            background: #c0392b;
        }
        .no-records {
            text-align: center;
            padding: 15px;
            color: #777;
        }
    </style>
</head>
<body>
    <div class="container">
        <h2>Student Management</h2>
        <a class="add-btn" href="<%=request.getContextPath()%>/students?action=new">+ Add Student</a>
        <%
            List<Student> list = (List<Student>) request.getAttribute("list");
            if (list == null) list = java.util.Collections.emptyList();
        %>
        <table>
            <tr>
                <th>ID</th><th>Name</th><th>Age</th><th>Class</th><th>Address</th><th>Actions</th>
            </tr>
            <%
                for (Student s : list) {
            %>
            <tr>
                <td><%=s.getId()%></td>
                <td><%=s.getName()%></td>
                <td><%=s.getAge()%></td>
                <td><%=s.getStudentClass()%></td>
                <td><%=s.getAddress()%></td>
                <td>
                    <a class="edit-link" href="<%=request.getContextPath()%>/students?action=edit&id=<%=s.getId()%>">Edit</a>
                    <a class="delete-link" href="<%=request.getContextPath()%>/students?action=delete&id=<%=s.getId()%>"
                       onclick="return confirm('Delete this student?');">Delete</a>
                </td>
            </tr>
            <% } %>
            <% if (list.isEmpty()) { %>
            <tr>
                <td colspan="6" class="no-records">No records found</td>
            </tr>
            <% } %>
        </table>
    </div>
</body>
</html>
