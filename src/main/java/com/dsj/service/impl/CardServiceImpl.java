package com.dsj.service.impl;

import com.dsj.dao.CardMapper;
import com.dsj.model.po.Card;
import com.dsj.service.CardService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.HashMap;
import java.util.List;
import java.util.Map;

@Service
public class CardServiceImpl implements CardService {

    @Autowired
    private CardMapper cardMapper;

    @Override
    @Transactional
    public void addCard(Card card) {
        cardMapper.insert(card);
    }

    @Override
    @Transactional
    public void updateCard(Card card) {
        cardMapper.update(card);
    }

    @Override
    @Transactional
    public void deleteCard(Integer id) {
        cardMapper.deleteById(id);
    }

    @Override
    public Card getCardById(Integer id) {
        return cardMapper.selectById(id);
    }

    @Override
    public Map<String, Object> getCardListByUserId(Integer userId, Integer page, Integer pageSize, String sortField, String sortOrder) {
        Map<String, Object> result = new HashMap<>();

        // Calculate total count
        int total = cardMapper.countByUserId(userId);

        // Calculate offset
        int offset = (page - 1) * pageSize;

        // Validate sortField
        if (sortField == null || sortField.trim().isEmpty()) {
            sortField = "id";
        }
        if (!isValidSortField(sortField)) {
            sortField = "id";
        }

        // Validate sortOrder
        if (sortOrder == null || (!sortOrder.equalsIgnoreCase("asc") && !sortOrder.equalsIgnoreCase("desc"))) {
            sortOrder = "asc";
        }

        // Get card list
        List<Card> cards = cardMapper.selectByUserIdWithPage(userId, offset, pageSize, sortField, sortOrder);

        // Calculate total pages
        int totalPages = (total + pageSize - 1) / pageSize;

        result.put("cards", cards);
        result.put("total", total);
        result.put("page", page);
        result.put("pageSize", pageSize);
        result.put("totalPages", totalPages);
        result.put("sortField", sortField);
        result.put("sortOrder", sortOrder);

        return result;
    }

    @Override
    public List<Card> getAllCardsByUserId(Integer userId) {
        return cardMapper.selectByUserId(userId);
    }

    private boolean isValidSortField(String field) {
        return "id".equals(field) || "name".equals(field) || "company".equals(field);
    }
}
