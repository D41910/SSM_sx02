package com.dsj.util;

import javax.servlet.http.HttpSession;
import java.text.SimpleDateFormat;
import java.util.Date;

public class MyUtil {

    public static final String USER_SESSION_KEY = "user";

    public static Integer getUserIdFromSession(HttpSession session) {
        Object user = session.getAttribute(USER_SESSION_KEY);
        if (user != null) {
            return ((com.dsj.model.po.MyUser) user).getId();
        }
        return null;
    }

    public static String getCurrentDateTime() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
        return sdf.format(new Date());
    }

    public static String getCurrentDate() {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        return sdf.format(new Date());
    }

    public static boolean isEmpty(String str) {
        return str == null || str.trim().isEmpty();
    }
}
