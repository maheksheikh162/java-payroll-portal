package com.example.payroll.service;

import com.example.payroll.exception.DuplicatePayrollException;
import com.example.payroll.exception.InvalidSalaryException;
import com.example.payroll.model.Employee;
import com.example.payroll.model.SalarySlip;
import com.example.payroll.repository.PayrollRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PayrollService {

    @Autowired
    private PayrollRepository repository;

    public Employee authenticateEmployee(int empId, String password) {
        Employee emp = repository.getEmployeeById(empId);
        if (!emp.getPassword().equals(password)) {
            throw new InvalidSalaryException("Invalid Employee ID or Password.");
        }
        return emp;
    }

    public SalarySlip generatePayroll(int empId, String payMonth, int unpaidLeaves, double bonus) {
        if (unpaidLeaves < 0 || unpaidLeaves > 30) {
            throw new InvalidSalaryException("Unpaid leaves must be between 0 and 30 days.");
        }
        if (bonus < 0) {
            throw new InvalidSalaryException("Bonus cannot be negative.");
        }
        if (repository.slipExists(empId, payMonth)) {
            throw new DuplicatePayrollException("Salary slip for Employee ID " + empId + " for " + payMonth + " has already been generated!");
        }

        Employee emp = repository.getEmployeeById(empId);
        SalarySlip slip = calculateComponents(emp, payMonth, unpaidLeaves, bonus);
        repository.saveSalarySlip(slip);
        return slip;
    }

    public int generateBatchPayroll(String payMonth) {
        List<Employee> employees = repository.getAllEmployees();
        int generatedCount = 0;

        for (Employee emp : employees) {
            if (!repository.slipExists(emp.getId(), payMonth)) {
                SalarySlip slip = calculateComponents(emp, payMonth, 0, 0);
                repository.saveSalarySlip(slip);
                generatedCount++;
            }
        }
        return generatedCount;
    }

    private SalarySlip calculateComponents(Employee emp, String payMonth, int unpaidLeaves, double bonus) {
        double basic = emp.getBasicSalary();
        double hra = basic * 0.20;      // 20% House Rent Allowance
        double da = basic * 0.10;       // 10% Dearness Allowance
        double pf = basic * 0.12;       // 12% Provident Fund

        // Slab-based Income Tax
        double taxRate = (basic < 45000) ? 0.0 : (basic <= 60000 ? 0.10 : 0.15);
        double tax = basic * taxRate;

        // Per-day unpaid leave deduction (30-day month basis)
        double leaveDeduction = Math.round((basic / 30.0) * unpaidLeaves * 100.0) / 100.0;

        double netSalary = basic + hra + da + bonus - pf - tax - leaveDeduction;

        SalarySlip slip = new SalarySlip();
        slip.setEmpId(emp.getId());
        slip.setEmpName(emp.getName());
        slip.setDepartment(emp.getDepartment());
        slip.setPayMonth(payMonth);
        slip.setBasicSalary(basic);
        slip.setHra(hra);
        slip.setDa(da);
        slip.setBonus(bonus);
        slip.setPf(pf);
        slip.setTax(tax);
        slip.setLeaveDeduction(leaveDeduction);
        slip.setNetSalary(Math.round(netSalary * 100.0) / 100.0);
        return slip;
    }

    public List<Employee> getAllEmployees() {
        return repository.getAllEmployees();
    }

    public void addEmployee(String name, String department, double basicSalary) {
        if (basicSalary <= 0) {
            throw new InvalidSalaryException("Basic salary must be greater than zero.");
        }
        Employee emp = new Employee();
        emp.setName(name);
        emp.setDepartment(department);
        emp.setBasicSalary(basicSalary);
        repository.addEmployee(emp);
    }

    public void deleteEmployee(int empId) {
        repository.deleteEmployee(empId);
    }

    public SalarySlip getSlipById(int slipId) {
        return repository.getSalarySlipById(slipId);
    }

    public List<SalarySlip> getAllHistory() {
        return repository.getAllSalarySlips();
    }

    public List<SalarySlip> getEmployeeHistory(int empId) {
        return repository.getSalarySlipsByEmployee(empId);
    }

    public void clearSalaryHistory() {
        repository.clearAllSalarySlips();
    }
}
