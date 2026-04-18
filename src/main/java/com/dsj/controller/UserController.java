package com.dsj.controller;

import com.dsj.exception.NoLoginException;
import com.dsj.model.po.MyUser;
import com.dsj.service.UserService;
import com.dsj.util.MD5Util;
import com.dsj.util.MyUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    private static final int LOCK_THRESHOLD = 3;
    private static final long LOCK_DURATION = 60 * 1000; // 1 minute

    @GetMapping("/")
    public String index() {
        return "redirect:/user/toLogin";
    }

    @GetMapping("/user/toLogin")
    public String toLogin() {
        return "login";
    }

    @GetMapping("/user/toRegister")
    public String toRegister() {
        return "register";
    }

    @PostMapping("/user/register")
    @ResponseBody
    public String register(@RequestParam("username") String username,
                           @RequestParam("password") String password,
                           @RequestParam("email") String email) {
        MyUser existUser = userService.findByUsername(username);
        if (existUser != null) {
            return "fail:用户名已存在";
        }
        MyUser user = new MyUser();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);
        userService.register(user);
        return "success";
    }

    @PostMapping("/user/login")
    @ResponseBody
    public String login(@RequestParam("username") String username,
                        @RequestParam("password") String password,
                        @RequestParam("validateCode") String validateCode,
                        HttpSession session) {
        // Verify validate code
        String sessionValidateCode = (String) session.getAttribute("validateCode");
        if (sessionValidateCode == null || !sessionValidateCode.equalsIgnoreCase(validateCode)) {
            return "fail:验证码错误";
        }

        // Check if account is locked
        MyUser user = userService.findByUsername(username);
        if (user != null && userService.isAccountLocked(user)) {
            return "fail:登录失败次数过多,账号已被临时锁死,请1分钟后再试!";
        }

        // Check password
        if (!userService.checkLogin(username, password)) {
            if (user != null) {
                userService.incrementLoginFailCount(user.getId());
                Integer failCount = user.getLoginFailCount();
                if (failCount == null) {
                    failCount = 0;
                }
                if (failCount + 1 >= LOCK_THRESHOLD) {
                    userService.lockAccount(user.getId());
                    return "fail:登录失败次数过多,账号已被临时锁死,请1分钟后再试!";
                }
            }
            return "fail:用户名或密码错误";
        }

        // Login success, reset fail count
        if (user != null) {
            userService.resetLoginFailCount(user.getId());
        }

        session.setAttribute(MyUtil.USER_SESSION_KEY, user);
        return "success";
    }

    @GetMapping("/user/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/user/toLogin";
    }

    @GetMapping("/user/toUpdatePwd")
    public String toUpdatePwd() {
        return "updatePwd";
    }

    @PostMapping("/user/updatePassword")
    @ResponseBody
    public String updatePassword(@RequestParam("oldPassword") String oldPassword,
                                  @RequestParam("newPassword") String newPassword,
                                  HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }

        MyUser dbUser = userService.findByUsername(user.getUsername());
        String oldPasswordMd5 = MD5Util.md5(oldPassword);
        if (!oldPasswordMd5.equals(dbUser.getPassword())) {
            return "fail:原密码错误";
        }

        userService.updatePassword(user.getId(), oldPassword, newPassword);
        return "success";
    }
}
