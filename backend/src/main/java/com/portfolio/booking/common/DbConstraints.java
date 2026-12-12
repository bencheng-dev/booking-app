package com.portfolio.booking.common;

import org.springframework.dao.DataIntegrityViolationException;

/** Helps tell which database constraint rejected a write. */
public final class DbConstraints {

    private DbConstraints() {
    }

    public static boolean isViolation(DataIntegrityViolationException ex, String constraintName) {
        for (Throwable t = ex; t != null; t = t.getCause()) {
            if (t instanceof org.hibernate.exception.ConstraintViolationException cve
                    && constraintName.equalsIgnoreCase(cve.getConstraintName())) {
                return true;
            }
        }
        String message = ex.getMostSpecificCause().getMessage();
        return message != null && message.contains(constraintName);
    }
}
