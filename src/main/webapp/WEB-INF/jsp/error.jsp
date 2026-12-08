<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${errorTitle} - Payroll Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        .error-card {
            background: #ffffff;
            width: 100%;
            max-width: 440px;
            border-radius: 16px;
            box-shadow: 0 15px 35px rgba(0, 0, 0, 0.25);
            padding: 35px 30px;
            text-align: center;
            border-top: 6px solid #ef4444;
        }
        .icon-circle {
            width: 60px;
            height: 60px;
            background: #fee2e2;
            color: #dc2626;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 30px;
            font-weight: bold;
            margin: 0 auto 18px;
        }
        .role-tag {
            display: inline-block;
            background: #f1f5f9;
            color: #475569;
            font-size: 11px;
            font-weight: 600;
            padding: 4px 10px;
            border-radius: 12px;
            margin-bottom: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        h2 {
            color: #1e293b;
            font-size: 22px;
            margin-bottom: 10px;
        }
        p {
            color: #64748b;
            font-size: 15px;
            line-height: 1.5;
            margin-bottom: 25px;
        }
        .btn-group {
            display: flex;
            flex-direction: column;
            gap: 10px;
        }
        .btn-retry {
            display: inline-block;
            width: 100%;
            padding: 12px;
            background: #dc2626;
            color: white;
            text-decoration: none;
            border-radius: 8px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-retry:hover {
            background: #b91c1c;
        }
        .btn-secondary {
            display: inline-block;
            width: 100%;
            padding: 10px;
            background: #f1f5f9;
            color: #334155;
            text-decoration: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 600;
            transition: background 0.2s;
        }
        .btn-secondary:hover {
            background: #e2e8f0;
        }
    </style>
</head>
<body>
    <div class="error-card">
        <div class="icon-circle">!</div>

        <c:if test="${not empty sessionScope.role}">
            <div class="role-tag">Logged in as: ${sessionScope.userName} (${sessionScope.role})</div>
        </c:if>

        <h2>${not empty errorTitle ? errorTitle : 'Something Went Wrong'}</h2>
        <p>${errorMessage}</p>

        <div class="btn-group">
            <c:choose>
                <c:when test="${not empty sessionScope.role}">
                    <a href="/dashboard" class="btn-retry">&larr; Back to Dashboard</a>
                    <a href="/history" class="btn-secondary">View Existing Salary History</a>
                </c:when>
                <c:otherwise>
                    <a href="/" class="btn-retry">&larr; Return to Login</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</body>
</html>
