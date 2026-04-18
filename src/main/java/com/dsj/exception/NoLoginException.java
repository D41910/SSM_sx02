package com.dsj.exception;

public class NoLoginException extends RuntimeException {

    private static final long serialVersionUID = 1L;

    public NoLoginException() {
        super();
    }

    public NoLoginException(String message) {
        super(message);
    }

    public NoLoginException(String message, Throwable cause) {
        super(message, cause);
    }

    public NoLoginException(Throwable cause) {
        super(cause);
    }
}
