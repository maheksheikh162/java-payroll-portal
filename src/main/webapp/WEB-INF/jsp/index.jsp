<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Payroll Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f1f5f9; color: #1e293b; }
        .navbar {
            background: #0f172a; color: white; padding: 15px 30px;
            display: flex; justify-content: space-between; align-items: center;
        }
        .navbar a { color: #cbd5e1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 14px; }
        .navbar a:hover { color: white; }
        .container { max-width: 900px; margin: 35px auto; padding: 0 20px; }
        .alert { background: #dcfce7; border-left: 5px solid #16a34a; color: #166534; padding: 14px 18px; border-radius: 8px; margin-bottom: 24px; font-weight: 500; }
        .grid { display: grid; grid-template-columns: repeat(auto-fit, minmax(360px, 1fr)); gap: 24px; }
        .card { background: white; padding: 28px; border-radius: 14px; box-shadow: 0 4px 15px rgba(0,0,0,0.06); }
        .card h3 { margin-bottom: 6px; color: #0f172a; }
        .card p.desc { color: #64748b; font-size: 13px; margin-bottom: 20px; }
        label { display: block; font-size: 13px; font-weight: 600; margin-bottom: 6px; color: #334155; }
        input, select { width: 100%; padding: 10px 12px; border: 1.5px solid #cbd5e1; border-radius: 8px; margin-bottom: 15px; font-size: 14px; }
        button { width: 100%; padding: 12px; background: #1e3c72; color: white; border: none; border-radius: 8px; font-weight: 600; cursor: pointer; }
        button:hover { background: #2a5298; }
        button.batch-btn { background: #059669; }
        button.batch-btn:hover { background: #047857; }
    </style>
</head>
<body>
    <div class="navbar">
        <div><strong>Payroll Portal</strong> &nbsp;|&nbsp; Welcome, ${sessionScope.userName}</div>
        <div>
            <a href="/dashboard">Dashboard</a>
            <c:if test="${sessionScope.role == 'ADMIN'}">
                <a href="/employees">Employees (${employees.size()})</a>
            </c:if>
            <a href="/history">Salary History</a>
            <a href="/logout" style="color:#f87171;">Logout</a>
        </div>
    </div>

    <div class="container">
        <c:if test="${not empty message}">
            <div class="alert">${message}</div>
        </c:if>

        <div class="grid">
            <!-- Single Salary Generator -->
            <div class="card">
                <h3>Generate Individual Payslip</h3>
                <p class="desc">Calculates HRA, DA, Slab Tax, PF, Bonus &amp; Leave deductions</p>
                <form action="/viewSalary" method="post">
                    <label>Employee ID</label>
                    <c:choose>
                        <c:when test="${sessionScope.role == 'EMPLOYEE'}">
                            <input type="number" name="empId" value="${sessionScope.empId}" readonly style="background:#f8fafc;" />
                        </c:when>
                        <c:otherwise>
                            <input type="number" name="empId" placeholder="Enter ID (1 - 20)" required />
                        </c:otherwise>
                    </c:choose>

                    <label>Pay Month</label>
                    <select name="payMonth">
                        <option value="December 2026">December 2026</option>
                        <option value="November 2026">November 2026</option>
                        <option value="October 2026">October 2026</option>
                    </select>

                    <label>Unpaid Leaves (Days)</label>
                    <input type="number" name="unpaidLeaves" value="0" min="0" max="30" />

                    <label>Performance Bonus (&#8377;)</label>
                    <input type="number" name="bonus" value="0" min="0" />

                    <button type="submit">Generate &amp; View Payslip</button>
                </form>
            </div>

            <!-- Batch Payroll Card (Admin Only) -->
            <c:if test="${sessionScope.role == 'ADMIN'}">
                <div class="card">
                    <h3>Company-Wide Batch Payroll</h3>
                    <p class="desc">Generate payslips for all active employees in one click (Monitored by AOP)</p>
                    <form action="/batchPayroll" method="post">
                        <label>Select Pay Month</label>
                        <select name="payMonth">
                            <option value="December 2026">December 2026</option>
                            <option value="November 2026">November 2026</option>
                            <option value="October 2026">October 2026</option>
                        </select>
                        <button type="submit" class="batch-btn">Run Batch Payroll for All Employees</button>
                    </form>
                </div>
            </c:if>
        </div>
    </div>
</body>
</html>
