package com.dsj.service;

import com.dsj.model.po.MyUser;

public interface UserService {

    MyUser findByUsername(String username);

    void register(MyUser user);

    void updatePassword(Integer userId, String oldPassword, String newPassword);

    boolean checkLogin(String username, String password);

    void resetLoginFailCount(Integer userId);

    void incrementLoginFailCount(Integer userId);

    void lockAccount(Integer userId);

    boolean isAccountLocked(MyUser user);
}
