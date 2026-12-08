<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Salary Slip - ${slip.empName}</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body { font-family: 'Segoe UI', Tahoma, sans-serif; background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%); min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px; }
        .payslip { background: white; width: 100%; max-width: 580px; border-radius: 16px; box-shadow: 0 15px 35px rgba(0,0,0,0.25); overflow: hidden; }
        .header { background: #0f172a; color: white; padding: 24px 30px; display: flex; justify-content: space-between; align-items: center; }
        .badge { background: #10b981; padding: 5px 12px; border-radius: 20px; font-size: 12px; font-weight: 600; }
        .meta { display: grid; grid-template-columns: repeat(2, 1fr); gap: 12px; background: #f8fafc; padding: 20px 30px; border-bottom: 1px solid #e2e8f0; font-size: 14px; }
        .meta span { color: #64748b; font-size: 12px; display: block; }
        .body { padding: 25px 30px; }
        table { width: 100%; border-collapse: collapse; }
        th { text-align: left; font-size: 12px; text-transform: uppercase; color: #64748b; padding-bottom: 10px; border-bottom: 2px solid #e2e8f0; }
        th:last-child, td:last-child { text-align: right; }
        td { padding: 11px 0; border-bottom: 1px solid #f1f5f9; font-size: 14px; }
        .add { color: #059669; }
        .ded { color: #dc2626; }
        .net td { border-top: 2px solid #cbd5e1; border-bottom: none; padding-top: 16px; font-size: 18px; font-weight: 700; color: #0f172a; }
        .actions { padding: 0 30px 25px; display: flex; gap: 12px; }
        .btn { flex: 1; text-align: center; padding: 11px; border-radius: 8px; font-weight: 600; text-decoration: none; border: none; cursor: pointer; font-size: 14px; }
        .btn-back { background: #e2e8f0; color: #334155; }
        .btn-print { background: #1e3c72; color: white; }
        @media print { body { background: white; } .actions { display: none; } .payslip { box-shadow: none; border: 1px solid #ccc; } }
    </style>
</head>
<body>
    <div class="payslip">
        <div class="header">
            <div><h2>OFFICIAL PAYSLIP</h2><small style="color:#94a3b8;">${slip.payMonth}</small></div>
            <span class="badge">VERIFIED</span>
        </div>
        <div class="meta">
            <div><span>Employee Name</span><strong>${slip.empName} (#${slip.empId})</strong></div>
            <div><span>Department</span><strong>${slip.department}</strong></div>
        </div>
        <div class="body">
            <table>
                <thead><tr><th>Salary Component</th><th>Amount (INR)</th></tr></thead>
                <tbody>
                    <tr><td>Basic Salary</td><td>&#8377; <fmt:formatNumber value="${slip.basicSalary}" pattern="#,##0.00"/></td></tr>
                    <tr><td>House Rent Allowance (HRA 20%)</td><td class="add">+ &#8377; <fmt:formatNumber value="${slip.hra}" pattern="#,##0.00"/></td></tr>
                    <tr><td>Dearness Allowance (DA 10%)</td><td class="add">+ &#8377; <fmt:formatNumber value="${slip.da}" pattern="#,##0.00"/></td></tr>
                    <tr><td>Performance Bonus</td><td class="add">+ &#8377; <fmt:formatNumber value="${slip.bonus}" pattern="#,##0.00"/></td></tr>
                    <tr><td>Provident Fund (PF 12%)</td><td class="ded">- &#8377; <fmt:formatNumber value="${slip.pf}" pattern="#,##0.00"/></td></tr>
                    <tr><td>Income Tax (Slab-Based)</td><td class="ded">- &#8377; <fmt:formatNumber value="${slip.tax}" pattern="#,##0.00"/></td></tr>
                    <tr><td>Unpaid Leave Deduction</td><td class="ded">- &#8377; <fmt:formatNumber value="${slip.leaveDeduction}" pattern="#,##0.00"/></td></tr>
                    <tr class="net"><td>Net Payable Salary</td><td>&#8377; <fmt:formatNumber value="${slip.netSalary}" pattern="#,##0.00"/></td></tr>
                </tbody>
            </table>
        </div>
        <div class="actions">
            <a href="/dashboard" class="btn btn-back">&larr; Dashboard</a>
            <button onclick="window.print()" class="btn btn-print">Print Payslip</button>
        </div>
    </div>
</body>
</html>
