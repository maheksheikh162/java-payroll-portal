package com.example.payroll.aspect;

import org.aspectj.lang.JoinPoint;
import org.aspectj.lang.ProceedingJoinPoint;
import org.aspectj.lang.annotation.AfterThrowing;
import org.aspectj.lang.annotation.Around;
import org.aspectj.lang.annotation.Aspect;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Component;

@Aspect
@Component
public class PayrollAspect {

    private static final Logger logger = LoggerFactory.getLogger(PayrollAspect.class);

    @Around("execution(* com.example.payroll.service.PayrollService.generatePayroll(..))")
    public Object monitorSinglePayroll(ProceedingJoinPoint joinPoint) throws Throwable {
        Object[] args = joinPoint.getArgs();
        logger.info("==========================================================");
        logger.info("[AOP AUDIT] Generating salary for Emp ID: {} | Month: {}", args[0], args[1]);

        long start = System.currentTimeMillis();
        Object result = joinPoint.proceed();
        long duration = System.currentTimeMillis() - start;

        logger.info("[AOP AUDIT] Single payroll completed in {} ms", duration);
        logger.info("==========================================================");
        return result;
    }

    @Around("execution(* com.example.payroll.service.PayrollService.generateBatchPayroll(..))")
    public Object monitorBatchPayroll(ProceedingJoinPoint joinPoint) throws Throwable {
        Object[] args = joinPoint.getArgs();
        logger.info("**********************************************************");
        logger.info("[AOP BATCH AUDIT] Starting Company-Wide Batch Payroll for: {}", args[0]);

        long start = System.currentTimeMillis();
        Object count = joinPoint.proceed();
        long duration = System.currentTimeMillis() - start;

        logger.info("[AOP BATCH AUDIT] Processed {} employee slips in {} ms", count, duration);
        logger.info("**********************************************************");
        return count;
    }

    @AfterThrowing(
        pointcut = "execution(* com.example.payroll.service.PayrollService.*(..))",
        throwing = "ex"
    )
    public void logException(JoinPoint joinPoint, Throwable ex) {
        logger.error("[AOP EXCEPTION] Method: {}() | Error: {}",
                joinPoint.getSignature().getName(), ex.getMessage());
    }
}
