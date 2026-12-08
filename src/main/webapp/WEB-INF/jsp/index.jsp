<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Dashboard - Payroll Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: #f1f5f9; color: #1e293b; }
        .navbar { background: #0f172a; color: white; padding: 15px 30px; display: flex; justify-content: space-between; align-items: center; }
        .navbar a { color: #cbd5e1; text-decoration: none; margin-left: 20px; font-weight: 500; font-size: 14px; }
        .navbar a:hover { color: white; }
        .container { max-width: 920px; margin: 35px auto; padding: 0 20px; }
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
        table { width: 100%; border-collapse: collapse; margin-top: 10px; }
        th, td { padding: 12px; text-align: left; border-bottom: 1px solid #e2e8f0; font-size: 14px; }
        th { background: #f8fafc; color: #475569; font-size: 12px; text-transform: uppercase; }
        .btn-view { display: inline-block; padding: 6px 14px; background: #1e3c72; color: white; text-decoration: none; border-radius: 6px; font-size: 13px; font-weight: 600; }
        .empty-box { text-align: center; padding: 30px; color: #64748b; background: #f8fafc; border-radius: 8px; }
    </style>
</head>
<body>
    <div class="navbar">
        <div><strong>Payroll Portal</strong> &nbsp;|&nbsp; ${sessionScope.userName} (${sessionScope.role})</div>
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

        <c:if test="${sessionScope.role == 'ADMIN'}">
            <div class="grid">
                <div class="card">
                    <h3>Generate Individual Payslip</h3>
                    <p class="desc">HR Admin only: Calculate salary with leaves &amp; bonus</p>
                    <form action="/viewSalary" method="post">
                        <label>Employee ID</label>
                        <input type="number" name="empId" placeholder="Enter ID (e.g., 1 - 20)" required />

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

                        <button type="submit">Generate &amp; Publish Payslip</button>
                    </form>
                </div>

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
            </div>
        </c:if>

        <c:if test="${sessionScope.role == 'EMPLOYEE'}">
            <div class="card">
                <h3>My Published Salary Slips</h3>
                <p class="desc">Read-only view of payslips generated and approved by HR</p>

                <c:choose>
                    <c:when test="${empty mySlips}">
                        <div class="empty-box">
                            No salary slips have been generated for your account yet. Please check back after HR runs payroll.
                        </div>
                    </c:when>
                    <c:otherwise>
                        <table>
                            <thead>
                                <tr>
                                    <th>Slip #</th>
                                    <th>Pay Month</th>
                                    <th>Basic Salary</th>
                                    <th>Net Payable</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="s" items="${mySlips}">
                                    <tr>
                                        <td>#${s.slipId}</td>
                                        <td><strong>${s.payMonth}</strong></td>
                                        <td>&#8377; <fmt:formatNumber value="${s.basicSalary}" pattern="#,##0.00"/></td>
                                        <td style="color:#059669; font-weight:700;">&#8377; <fmt:formatNumber value="${s.netSalary}" pattern="#,##0.00"/></td>
                                        <td><a href="/slip/${s.slipId}" class="btn-view">View &amp; Print</a></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </c:otherwise>
                </c:choose>
            </div>
        </c:if>
    </div>
</body>
</html>
