<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Salary History</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f1f5f9; color: #1e293b; }
        .navbar { background: #0f172a; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar a { color: #cbd5e1; text-decoration: none; margin-left: 20px; font-size: 14px; }
        .container { max-width: 1100px; margin: 30px auto; padding: 0 20px; }
        .top-bar { display: flex; justify-content: space-between; align-items: center; margin-bottom: 18px; }
        .btn-clear { background: #dc2626; color: white; border: none; padding: 10px 16px; border-radius: 8px; font-weight: 600; cursor: pointer; font-size: 13px; }
        .btn-clear:hover { background: #b91c1c; }
        .btn-view { padding: 5px 10px; background: #1e3c72; color: white; text-decoration: none; border-radius: 5px; font-size: 12px; font-weight: 600; }
        table { width: 100%; background: white; border-collapse: collapse; border-radius: 12px; overflow: hidden; box-shadow: 0 4px 12px rgba(0,0,0,0.05); }
        th, td { padding: 13px 14px; text-align: left; border-bottom: 1px solid #e2e8f0; font-size: 13px; }
        th { background: #0f172a; color: white; }
    </style>
</head>
<body>
    <div class="navbar">
        <div><strong>Generated Payroll History</strong></div>
        <div>
            <a href="/dashboard">Dashboard</a>
            <c:if test="${sessionScope.role == 'ADMIN'}"><a href="/employees">Employees</a></c:if>
            <a href="/logout" style="color:#f87171;">Logout</a>
        </div>
    </div>

    <div class="container">
        <div class="top-bar">
            <h3>Salary Slip Records (${slips.size()})</h3>
            <c:if test="${sessionScope.role == 'ADMIN' && not empty slips}">
                <form action="/history/clear" method="post"
                      onsubmit="return confirm('Are you sure you want to permanently delete all payroll history?');">
                    <button type="submit" class="btn-clear">Clear All Payroll History</button>
                </form>
            </c:if>
        </div>

        <table>
            <thead>
                <tr>
                    <th>Slip #</th><th>Emp ID</th><th>Name</th><th>Dept</th><th>Month</th>
                    <th>Basic</th><th>Allowances</th><th>Deductions</th><th>Net Salary</th><th>Payslip</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="s" items="${slips}">
                    <tr>
                        <td>#${s.slipId}</td>
                        <td>${s.empId}</td>
                        <td><strong>${s.empName}</strong></td>
                        <td>${s.department}</td>
                        <td>${s.payMonth}</td>
                        <td>&#8377; <fmt:formatNumber value="${s.basicSalary}" pattern="#,##0"/></td>
                        <td style="color:#059669;">+&#8377; <fmt:formatNumber value="${s.hra + s.da + s.bonus}" pattern="#,##0"/></td>
                        <td style="color:#dc2626;">-&#8377; <fmt:formatNumber value="${s.pf + s.tax + s.leaveDeduction}" pattern="#,##0"/></td>
                        <td><strong>&#8377; <fmt:formatNumber value="${s.netSalary}" pattern="#,##0.00"/></strong></td>
                        <td><a href="/slip/${s.slipId}" class="btn-view">View</a></td>
                    </tr>
                </c:forEach>
                <c:if test="${empty slips}">
                    <tr><td colspan="10" style="text-align:center; padding:25px; color:#64748b;">No salary slips found.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</body>
</html>
