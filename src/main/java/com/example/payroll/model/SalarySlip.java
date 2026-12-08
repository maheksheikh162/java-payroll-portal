package com.example.payroll.model;

import java.sql.Timestamp;

public class SalarySlip {
    private int slipId;
    private int empId;
    private String empName;
    private String department;
    private String payMonth;
    private double basicSalary;
    private double hra;
    private double da;
    private double bonus;
    private double pf;
    private double tax;
    private double leaveDeduction;
    private double netSalary;
    private Timestamp generatedDate;

    public int getSlipId() { return slipId; }
    public void setSlipId(int slipId) { this.slipId = slipId; }

    public int getEmpId() { return empId; }
    public void setEmpId(int empId) { this.empId = empId; }

    public String getEmpName() { return empName; }
    public void setEmpName(String empName) { this.empName = empName; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public String getPayMonth() { return payMonth; }
    public void setPayMonth(String payMonth) { this.payMonth = payMonth; }

    public double getBasicSalary() { return basicSalary; }
    public void setBasicSalary(double basicSalary) { this.basicSalary = basicSalary; }

    public double getHra() { return hra; }
    public void setHra(double hra) { this.hra = hra; }

    public double getDa() { return da; }
    public void setDa(double da) { this.da = da; }

    public double getBonus() { return bonus; }
    public void setBonus(double bonus) { this.bonus = bonus; }

    public double getPf() { return pf; }
    public void setPf(double pf) { this.pf = pf; }

    public double getTax() { return tax; }
    public void setTax(double tax) { this.tax = tax; }

    public double getLeaveDeduction() { return leaveDeduction; }
    public void setLeaveDeduction(double leaveDeduction) { this.leaveDeduction = leaveDeduction; }

    public double getNetSalary() { return netSalary; }
    public void setNetSalary(double netSalary) { this.netSalary = netSalary; }

    public Timestamp getGeneratedDate() { return generatedDate; }
    public void setGeneratedDate(Timestamp generatedDate) { this.generatedDate = generatedDate; }
}
