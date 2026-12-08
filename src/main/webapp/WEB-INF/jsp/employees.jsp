<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Employee Directory</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f1f5f9; color: #1e293b; }
        .navbar { background: #0f172a; color: white; padding: 15px 30px; display: flex; justify-content: space-between; }
        .navbar a { color: #cbd5e1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .container { max-width: 960px; margin: 30px auto; padding: 0 20px; }
        .add-form { background: white; padding: 20px; border-radius: 12px; margin-bottom: 24px; display: flex; gap: 12px; flex-wrap: wrap; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        .add-form input, .add-form select { flex: 1; min-width: 160px; padding: 10px; border: 1.5px solid #cbd5e1; border-radius: 8px; }
        .add-form button { padding: 10px 20px; background: #1e3c72; color: white; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; }
        table { width: 100%; background: white; border-collapse: collapse; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        th, td { padding: 13px 16px; text-align: left; border-bottom: 1px solid #e2e8f0; font-size: 14px; }
        th { background: #1e3c72; color: white; }
        .btn-del { background: #ef4444; color: white; border: none; padding: 6px 12px; border-radius: 6px; cursor: pointer; font-size: 12px; }
    </style>
</head>
<body>
    <div class="navbar">
        <div><strong>Employee Directory</strong></div>
        <div>
            <a href="/dashboard">Dashboard</a>
            <a href="/history">Salary History</a>
            <a href="/logout" style="color:#f87171;">Logout</a>
        </div>
    </div>
    <div class="container">
        <form action="/employees/add" method="post" class="add-form">
            <input type="text" name="name" placeholder="Full Name" required />
            <select name="department">
                <option value="IT">IT</option>
                <option value="HR">HR</option>
                <option value="Finance">Finance</option>
                <option value="Marketing">Marketing</option>
                <option value="Operations">Operations</option>
                <option value="Sales">Sales</option>
            </select>
            <input type="number" name="basicSalary" placeholder="Basic Salary (INR)" required />
            <button type="submit">+ Add Employee</button>
        </form>

        <table>
            <thead>
                <tr><th>ID</th><th>Name</th><th>Department</th><th>Basic Salary</th><th>Action</th></tr>
            </thead>
            <tbody>
                <c:forEach var="emp" items="${employees}">
                    <tr>
                        <td>#${emp.id}</td>
                        <td><strong>${emp.name}</strong></td>
                        <td>${emp.department}</td>
                        <td>&#8377; <fmt:formatNumber value="${emp.basicSalary}" pattern="#,##0.00"/></td>
                        <td>
                            <form action="/employees/delete" method="post" style="display:inline;">
                                <input type="hidden" name="empId" value="${emp.id}" />
                                <button type="submit" class="btn-del">Remove</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>
</body>
</html>
