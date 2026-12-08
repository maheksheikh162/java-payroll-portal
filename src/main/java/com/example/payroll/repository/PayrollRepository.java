package com.example.payroll.repository;

import com.example.payroll.exception.EmployeeNotFoundException;
import com.example.payroll.model.Employee;
import com.example.payroll.model.SalarySlip;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.EmptyResultDataAccessException;
import org.springframework.jdbc.core.JdbcTemplate;
import org.springframework.jdbc.core.RowMapper;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class PayrollRepository {

    @Autowired
    private JdbcTemplate jdbcTemplate;

    private final RowMapper<Employee> employeeMapper = (rs, rowNum) -> {
        Employee emp = new Employee();
        emp.setId(rs.getInt("id"));
        emp.setName(rs.getString("name"));
        emp.setDepartment(rs.getString("department"));
        emp.setBasicSalary(rs.getDouble("basic_salary"));
        emp.setPassword(rs.getString("password"));
        return emp;
    };

    private final RowMapper<SalarySlip> slipMapper = (rs, rowNum) -> {
        SalarySlip slip = new SalarySlip();
        slip.setSlipId(rs.getInt("slip_id"));
        slip.setEmpId(rs.getInt("emp_id"));
        slip.setEmpName(rs.getString("emp_name"));
        slip.setDepartment(rs.getString("department"));
        slip.setPayMonth(rs.getString("pay_month"));
        slip.setBasicSalary(rs.getDouble("basic_salary"));
        slip.setHra(rs.getDouble("hra"));
        slip.setDa(rs.getDouble("da"));
        slip.setBonus(rs.getDouble("bonus"));
        slip.setPf(rs.getDouble("pf"));
        slip.setTax(rs.getDouble("tax"));
        slip.setLeaveDeduction(rs.getDouble("leave_deduction"));
        slip.setNetSalary(rs.getDouble("net_salary"));
        slip.setGeneratedDate(rs.getTimestamp("generated_date"));
        return slip;
    };

    public Employee getEmployeeById(int empId) {
        String sql = "SELECT * FROM employees WHERE id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, employeeMapper, empId);
        } catch (EmptyResultDataAccessException e) {
            throw new EmployeeNotFoundException("Employee with ID " + empId + " does not exist.");
        }
    }

    public List<Employee> getAllEmployees() {
        return jdbcTemplate.query("SELECT * FROM employees ORDER BY id ASC", employeeMapper);
    }

    public void addEmployee(Employee emp) {
        String sql = "INSERT INTO employees (name, department, basic_salary, password) VALUES (?, ?, ?, ?)";
        jdbcTemplate.update(sql, emp.getName(), emp.getDepartment(), emp.getBasicSalary(), "emp123");
    }

    public void deleteEmployee(int empId) {
        int rows = jdbcTemplate.update("DELETE FROM employees WHERE id = ?", empId);
        if (rows == 0) {
            throw new EmployeeNotFoundException("Cannot delete: Employee ID " + empId + " not found.");
        }
    }

    public boolean slipExists(int empId, String payMonth) {
        String sql = "SELECT COUNT(*) FROM salary_slips WHERE emp_id = ? AND pay_month = ?";
        Integer count = jdbcTemplate.queryForObject(sql, Integer.class, empId, payMonth);
        return count != null && count > 0;
    }

    public void saveSalarySlip(SalarySlip s) {
        String sql = "INSERT INTO salary_slips (emp_id, emp_name, department, pay_month, basic_salary, hra, da, bonus, pf, tax, leave_deduction, net_salary) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";
        jdbcTemplate.update(sql, s.getEmpId(), s.getEmpName(), s.getDepartment(), s.getPayMonth(),
                s.getBasicSalary(), s.getHra(), s.getDa(), s.getBonus(),
                s.getPf(), s.getTax(), s.getLeaveDeduction(), s.getNetSalary());
    }

    public SalarySlip getSalarySlipById(int slipId) {
        String sql = "SELECT * FROM salary_slips WHERE slip_id = ?";
        try {
            return jdbcTemplate.queryForObject(sql, slipMapper, slipId);
        } catch (EmptyResultDataAccessException e) {
            throw new EmployeeNotFoundException("Salary slip #" + slipId + " not found.");
        }
    }

    public List<SalarySlip> getAllSalarySlips() {
        return jdbcTemplate.query("SELECT * FROM salary_slips ORDER BY generated_date DESC", slipMapper);
    }

    public List<SalarySlip> getSalarySlipsByEmployee(int empId) {
        return jdbcTemplate.query("SELECT * FROM salary_slips WHERE emp_id = ? ORDER BY generated_date DESC", slipMapper, empId);
    }

    public void clearAllSalarySlips() {
        jdbcTemplate.update("DELETE FROM salary_slips");
        jdbcTemplate.execute("ALTER TABLE salary_slips AUTO_INCREMENT = 1");
    }
}