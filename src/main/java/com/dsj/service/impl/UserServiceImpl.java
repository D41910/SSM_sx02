package com.dsj.service.impl;

import com.dsj.dao.UserMapper;
import com.dsj.model.po.MyUser;
import com.dsj.service.UserService;
import com.dsj.util.MD5Util;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.Date;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserMapper userMapper;

    private static final int LOCK_THRESHOLD = 3;
    private static final long LOCK_DURATION = 60 * 1000; // 1 minute in milliseconds

    @Override
    public MyUser findByUsername(String username) {
        return userMapper.selectByUsername(username);
    }

    @Override
    @Transactional
    public void register(MyUser user) {
        user.setPassword(MD5Util.md5(user.getPassword()));
        user.setLoginFailCount(0);
        user.setLockTime(null);
        userMapper.insert(user);
    }

    @Override
    @Transactional
    public void updatePassword(Integer userId, String oldPassword, String newPassword) {
        userMapper.updatePassword(userId, MD5Util.md5(newPassword));
    }

    @Override
    public boolean checkLogin(String username, String password) {
        MyUser user = findByUsername(username);
        if (user == null) {
            return false;
        }
        String passwordMd5 = MD5Util.md5(password);
        return passwordMd5.equals(user.getPassword());
    }

    @Override
    @Transactional
    public void resetLoginFailCount(Integer userId) {
        userMapper.resetLoginFailCount(userId);
    }

    @Override
    @Transactional
    public void incrementLoginFailCount(Integer userId) {
        MyUser user = userMapper.selectById(userId);
        Integer count = 0;
        if (user != null && user.getLoginFailCount() != null) {
            count = user.getLoginFailCount();
        }
        userMapper.updateLoginFailCount(userId, count + 1);
    }

    @Override
    @Transactional
    public void lockAccount(Integer userId) {
        userMapper.updateLockTime(userId, new Date());
        userMapper.updateLoginFailCount(userId, LOCK_THRESHOLD);
    }

    @Override
    public boolean isAccountLocked(MyUser user) {
        if (user == null || user.getLockTime() == null) {
            return false;
        }
        Date lockTime = user.getLockTime();
        long lockTimeMillis = lockTime.getTime();
        long currentTimeMillis = System.currentTimeMillis();
        return (currentTimeMillis - lockTimeMillis) < LOCK_DURATION;
    }
}
