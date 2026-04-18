package com.dsj.controller;

import com.dsj.exception.NoLoginException;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.servlet.ModelAndView;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@ControllerAdvice
public class GlobalExceptionHandleController {

    @ExceptionHandler(NoLoginException.class)
    public ModelAndView handleNoLoginException(NoLoginException e, HttpServletRequest request, HttpServletResponse response) {
        ModelAndView mav = new ModelAndView();
        mav.addObject("errorMsg", e.getMessage());
        mav.setViewName("redirect:/user/toLogin");
        return mav;
    }

    @ExceptionHandler(Exception.class)
    public ModelAndView handleException(Exception e, HttpServletRequest request, HttpServletResponse response) {
        // If the request is for validateCode, don't forward to error page
        String requestURI = request.getRequestURI();
        if (requestURI != null && requestURI.contains("validateCode")) {
            try {
                response.setContentType("text/plain");
                response.getWriter().write("error");
                response.getWriter().flush();
            } catch (Exception ex) {
                // ignore
            }
            return null;
        }

        ModelAndView mav = new ModelAndView();
        mav.addObject("errorMsg", e.getMessage());
        mav.setViewName("error");
        return mav;
    }
}
