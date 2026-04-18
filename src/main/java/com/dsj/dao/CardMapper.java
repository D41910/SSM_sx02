package com.dsj.dao;

import com.dsj.model.po.Card;
import org.apache.ibatis.annotations.Param;

import java.util.List;

public interface CardMapper {

    int insert(Card card);

    int update(Card card);

    int deleteById(@Param("id") Integer id);

    Card selectById(@Param("id") Integer id);

    List<Card> selectByUserId(@Param("userId") Integer userId);

    List<Card> selectByUserIdWithPage(@Param("userId") Integer userId,
                                       @Param("offset") Integer offset,
                                       @Param("pageSize") Integer pageSize,
                                       @Param("sortField") String sortField,
                                       @Param("sortOrder") String sortOrder);

    int countByUserId(@Param("userId") Integer userId);
}
