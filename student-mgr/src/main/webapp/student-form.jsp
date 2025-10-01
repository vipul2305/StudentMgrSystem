<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.sms.model.Student" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Student Form</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            background: #f4f7fa;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .form-container {
            background: #fff;
            padding: 30px 40px;
            border-radius: 12px;
            box-shadow: 0px 6px 15px rgba(0,0,0,0.1);
            width: 400px;
        }
        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #2c3e50;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            color: #444;
        }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 6px;
            font-size: 15px;
            outline: none;
            transition: border 0.3s ease;
        }
        input[type="text"]:focus, input[type="number"]:focus {
            border: 1px solid #4facfe;
            box-shadow: 0 0 5px rgba(79, 172, 254, 0.5);
        }
        .actions {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
        }
        .btn {
            padding: 10px 20px;
            border: none;
            border-radius: 6px;
            font-size: 15px;
            cursor: pointer;
            transition: background 0.3s ease;
            text-decoration: none;
            text-align: center;
        }
        .btn-save {
            background: #4facfe;
            color: white;
        }
        .btn-save:hover {
            background: #00c6ff;
        }
        .btn-cancel {
            background: #e74c3c;
            color: white;
        }
        .btn-cancel:hover {
            background: #c0392b;
        }
    </style>
</head>
<body>
<%
    Student s = (Student) request.getAttribute("student");
    boolean editing = (s != null);
%>
<div class="form-container">
    <h2><%= editing ? "Edit Student" : "Add Student" %></h2>
    <form method="post" action="<%=request.getContextPath()%>/students">
        <input type="hidden" name="id" value="<%= editing ? s.getId() : 0 %>"/>
        
        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" value="<%= editing ? s.getName() : "" %>" required/>
        </div>
        
        <div class="form-group">
            <label>Age</label>
            <input type="number" name="age" value="<%= editing ? s.getAge() : "" %>" required/>
        </div>
        
        <div class="form-group">
            <label>Class</label>
            <input type="text" name="studentClass" value="<%= editing ? s.getStudentClass() : "" %>" required/>
        </div>
        
        <div class="form-group">
            <label>Address</label>
            <input type="text" name="address" value="<%= editing ? s.getAddress() : "" %>" required/>
        </div>
        
        <div class="actions">
            <input type="submit" value="Save" class="btn btn-save"/>
            <a href="<%=request.getContextPath()%>/students" class="btn btn-cancel">Cancel</a>
        </div>
    </form>
</div>
</body>
</html>
