package com.example.payroll.controller;

import com.example.payroll.exception.UnauthorizedAccessException;
import com.example.payroll.model.Employee;
import com.example.payroll.model.SalarySlip;
import com.example.payroll.service.PayrollService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class PayrollController {

    @Autowired
    private PayrollService payrollService;

    @GetMapping("/")
    public String root(HttpSession session) {
        if (session.getAttribute("role") == null) {
            return "login";
        }
        return "redirect:/dashboard";
    }

    @PostMapping("/login")
    public String login(@RequestParam("role") String role,
                        @RequestParam(value = "empId", required = false) Integer empId,
                        @RequestParam("password") String password,
                        HttpSession session) {
        if ("ADMIN".equals(role)) {
            if (!"admin123".equals(password)) {
                throw new UnauthorizedAccessException("Invalid Admin password!");
            }
            session.setAttribute("role", "ADMIN");
            session.setAttribute("userName", "HR Administrator");
            return "redirect:/dashboard";
        } else {
            if (empId == null) {
                throw new UnauthorizedAccessException("Please enter your Employee ID.");
            }
            Employee emp = payrollService.authenticateEmployee(empId, password);
            session.setAttribute("role", "EMPLOYEE");
            session.setAttribute("empId", emp.getId());
            session.setAttribute("userName", emp.getName());
            return "redirect:/dashboard";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (role == null) return "redirect:/";

        if ("ADMIN".equals(role)) {
            model.addAttribute("employees", payrollService.getAllEmployees());
        } else {
            int empId = (int) session.getAttribute("empId");
            model.addAttribute("mySlips", payrollService.getEmployeeHistory(empId));
        }
        return "index";
    }

    @PostMapping("/viewSalary")
    public String generateSingleSalary(@RequestParam("empId") int empId,
                                       @RequestParam("payMonth") String payMonth,
                                       @RequestParam(value = "unpaidLeaves", defaultValue = "0") int unpaidLeaves,
                                       @RequestParam(value = "bonus", defaultValue = "0") double bonus,
                                       HttpSession session, Model model) {
        requireAdmin(session);
        SalarySlip slip = payrollService.generatePayroll(empId, payMonth, unpaidLeaves, bonus);
        model.addAttribute("slip", slip);
        return "salary";
    }

    @GetMapping("/slip/{slipId}")
    public String viewSavedSlip(@PathVariable("slipId") int slipId, HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (role == null) return "redirect:/";

        SalarySlip slip = payrollService.getSlipById(slipId);

        if ("EMPLOYEE".equals(role)) {
            int loggedInId = (int) session.getAttribute("empId");
            if (slip.getEmpId() != loggedInId) {
                throw new UnauthorizedAccessException("Access Denied: You can only view your own salary slips.");
            }
        }

        model.addAttribute("slip", slip);
        return "salary";
    }

    @PostMapping("/batchPayroll")
    public String batchPayroll(@RequestParam("payMonth") String payMonth, HttpSession session, Model model) {
        requireAdmin(session);
        int count = payrollService.generateBatchPayroll(payMonth);
        model.addAttribute("message", "Batch Payroll Complete: Generated " + count + " new salary slips for " + payMonth + ".");
        model.addAttribute("employees", payrollService.getAllEmployees());
        return "index";
    }

    @GetMapping("/employees")
    public String viewEmployees(HttpSession session, Model model) {
        requireAdmin(session);
        model.addAttribute("employees", payrollService.getAllEmployees());
        return "employees";
    }

    @PostMapping("/employees/add")
    public String addEmployee(@RequestParam("name") String name,
                              @RequestParam("department") String department,
                              @RequestParam("basicSalary") double basicSalary,
                              HttpSession session) {
        requireAdmin(session);
        payrollService.addEmployee(name, department, basicSalary);
        return "redirect:/employees";
    }

    @PostMapping("/employees/delete")
    public String deleteEmployee(@RequestParam("empId") int empId, HttpSession session) {
        requireAdmin(session);
        payrollService.deleteEmployee(empId);
        return "redirect:/employees";
    }

    @GetMapping("/history")
    public String viewHistory(HttpSession session, Model model) {
        String role = (String) session.getAttribute("role");
        if (role == null) return "redirect:/";

        if ("ADMIN".equals(role)) {
            model.addAttribute("slips", payrollService.getAllHistory());
        } else {
            int empId = (int) session.getAttribute("empId");
            model.addAttribute("slips", payrollService.getEmployeeHistory(empId));
        }
        return "history";
    }

    @PostMapping("/history/clear")
    public String clearHistory(HttpSession session) {
        requireAdmin(session);
        payrollService.clearSalaryHistory();
        return "redirect:/history";
    }

    private void requireAdmin(HttpSession session) {
        if (!"ADMIN".equals(session.getAttribute("role"))) {
            throw new UnauthorizedAccessException("Access Denied: Only HR Administrators can perform this action.");
        }
    }
}
