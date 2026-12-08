package com.example.payroll.exception;

import org.springframework.dao.DataAccessException;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.method.annotation.MethodArgumentTypeMismatchException;

@ControllerAdvice
public class GlobalExceptionHandler {

    @ExceptionHandler(EmployeeNotFoundException.class)
    public String handleNotFound(EmployeeNotFoundException ex, Model model) {
        model.addAttribute("errorTitle", "Employee / Record Not Found");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(DuplicatePayrollException.class)
    public String handleDuplicate(DuplicatePayrollException ex, Model model) {
        model.addAttribute("errorTitle", "Duplicate Payroll Blocked");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(InvalidSalaryException.class)
    public String handleInvalidSalary(InvalidSalaryException ex, Model model) {
        model.addAttribute("errorTitle", "Invalid Input Data");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(UnauthorizedAccessException.class)
    public String handleUnauthorized(UnauthorizedAccessException ex, Model model) {
        model.addAttribute("errorTitle", "Access Denied (403)");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }

    @ExceptionHandler(DataAccessException.class)
    public String handleDatabaseError(DataAccessException ex, Model model) {
        model.addAttribute("errorTitle", "Database Error");
        model.addAttribute("errorMessage", "Database operation failed: " + ex.getMostSpecificCause().getMessage());
        return "error";
    }

    @ExceptionHandler(MethodArgumentTypeMismatchException.class)
    public String handleTypeMismatch(MethodArgumentTypeMismatchException ex, Model model) {
        model.addAttribute("errorTitle", "Invalid Input Format");
        model.addAttribute("errorMessage", "Please enter valid numeric values.");
        return "error";
    }

    @ExceptionHandler(Exception.class)
    public String handleGeneral(Exception ex, Model model) {
        model.addAttribute("errorTitle", "Unexpected System Error");
        model.addAttribute("errorMessage", ex.getMessage());
        return "error";
    }
}
