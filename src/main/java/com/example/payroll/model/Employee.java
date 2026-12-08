package com.example.payroll.model;

public class Employee {
    private int id;
    private String name;
    private String department;
    private double basicSalary;
    private String password;

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getDepartment() { return department; }
    public void setDepartment(String department) { this.department = department; }

    public double getBasicSalary() { return basicSalary; }
    public void setBasicSalary(double basicSalary) { this.basicSalary = basicSalary; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
}
