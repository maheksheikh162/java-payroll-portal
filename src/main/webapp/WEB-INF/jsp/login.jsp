<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Login - Employee Payroll Portal</title>
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Segoe UI', Tahoma, sans-serif;
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 100%);
            min-height: 100vh; display: flex; align-items: center; justify-content: center; padding: 20px;
        }
        .card { background: white; width: 100%; max-width: 420px; border-radius: 16px; padding: 35px; box-shadow: 0 15px 35px rgba(0,0,0,0.25); }
        h2 { color: #1e293b; text-align: center; margin-bottom: 6px; }
        p.sub { color: #64748b; font-size: 14px; text-align: center; margin-bottom: 24px; }
        label { display: block; font-size: 13px; font-weight: 600; color: #334155; margin-bottom: 6px; }
        select, input { width: 100%; padding: 11px; border: 1.5px solid #cbd5e1; border-radius: 8px; margin-bottom: 16px; font-size: 15px; }
        button { width: 100%; padding: 12px; background: #1e3c72; color: white; border: none; border-radius: 8px; font-size: 16px; font-weight: 600; cursor: pointer; }
        button:hover { background: #2a5298; }
        .hint { background: #f8fafc; border: 1px solid #e2e8f0; padding: 12px; border-radius: 8px; font-size: 12px; color: #475569; margin-top: 18px; line-height: 1.6; }
    </style>
    <script>
        function toggleEmpId() {
            var role = document.getElementById("role").value;
            document.getElementById("empIdGroup").style.display = (role === "EMPLOYEE") ? "block" : "none";
        }
    </script>
</head>
<body>
    <div class="card">
        <h2>Payroll Portal Login</h2>
        <p class="sub">Sign in to manage or view salary slips</p>
        <form action="/login" method="post">
            <label for="role">Login As</label>
            <select id="role" name="role" onchange="toggleEmpId()">
                <option value="ADMIN">HR Administrator</option>
                <option value="EMPLOYEE">Employee</option>
            </select>

            <div id="empIdGroup" style="display:none;">
                <label for="empId">Employee ID</label>
                <input type="number" id="empId" name="empId" placeholder="e.g., 1" />
            </div>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" placeholder="Enter password" required />

            <button type="submit">Sign In</button>
        </form>
        <div class="hint">
            <strong>Demo Credentials:</strong><br>
            &bull; <b>Admin:</b> Password <code>admin123</code><br>
            &bull; <b>Employee:</b> ID <code>1</code> to <code>20</code> | Password <code>emp123</code>
        </div>
    </div>
</body>
</html>
