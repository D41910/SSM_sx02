package com.dsj.service;

import com.dsj.model.po.Card;

import java.util.List;
import java.util.Map;

public interface CardService {

    void addCard(Card card);

    void updateCard(Card card);

    void deleteCard(Integer id);

    Card getCardById(Integer id);

    Map<String, Object> getCardListByUserId(Integer userId, Integer page, Integer pageSize, String sortField, String sortOrder);

    List<Card> getAllCardsByUserId(Integer userId);
}
