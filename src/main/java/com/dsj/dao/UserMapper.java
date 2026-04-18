package com.dsj.dao;

import com.dsj.model.po.MyUser;
import org.apache.ibatis.annotations.Param;

public interface UserMapper {

    MyUser selectByUsername(@Param("username") String username);

    MyUser selectById(@Param("id") Integer id);

    int insert(MyUser user);

    int updatePassword(@Param("id") Integer id, @Param("password") String password);

    int updateLoginFailCount(@Param("id") Integer id, @Param("count") Integer count);

    int updateLockTime(@Param("id") Integer id, @Param("lockTime") java.util.Date lockTime);

    int resetLoginFailCount(@Param("id") Integer id);
}
