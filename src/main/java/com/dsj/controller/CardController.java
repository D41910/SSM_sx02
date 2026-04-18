package com.dsj.controller;

import com.dsj.exception.NoLoginException;
import com.dsj.model.po.Card;
import com.dsj.model.po.MyUser;
import com.dsj.service.CardService;
import com.dsj.util.MyUtil;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.ResponseBody;

import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
public class CardController {

    @Autowired
    private CardService cardService;

    @GetMapping("/card/toMain")
    public String toMain() {
        return "main";
    }

    @GetMapping("/card/toAddCard")
    public String toAddCard() {
        return "addCard";
    }

    @GetMapping("/card/toUpdateCard")
    public String toUpdateCard(@RequestParam("id") Integer id, Map<String, Object> map) {
        Card card = cardService.getCardById(id);
        map.put("card", card);
        return "updateCard";
    }

    @GetMapping("/card/toCardDetail")
    public String toCardDetail(@RequestParam("id") Integer id, Map<String, Object> map) {
        Card card = cardService.getCardById(id);
        map.put("card", card);
        return "cardDetail";
    }

    @PostMapping("/card/add")
    @ResponseBody
    public String addCard(@RequestBody Card card, HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        card.setUserId(user.getId());
        cardService.addCard(card);
        return "success";
    }

    @PostMapping("/card/update")
    @ResponseBody
    public String updateCard(@RequestBody Card card, HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        Card dbCard = cardService.getCardById(card.getId());
        if (dbCard == null || !dbCard.getUserId().equals(user.getId())) {
            return "fail:无权修改此名片";
        }
        cardService.updateCard(card);
        return "success";
    }

    @PostMapping("/card/delete")
    @ResponseBody
    public String deleteCard(@RequestParam("id") Integer id, HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        Card dbCard = cardService.getCardById(id);
        if (dbCard == null || !dbCard.getUserId().equals(user.getId())) {
            return "fail:无权删除此名片";
        }
        cardService.deleteCard(id);
        return "success";
    }

    @GetMapping("/card/getCardDetail")
    @ResponseBody
    public Card getCardDetail(@RequestParam("id") Integer id, HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        Card card = cardService.getCardById(id);
        if (card != null && !card.getUserId().equals(user.getId())) {
            throw new NoLoginException("无权查看此名片");
        }
        return card;
    }

    @GetMapping("/card/list")
    @ResponseBody
    public Map<String, Object> getCardList(
            @RequestParam(value = "page", defaultValue = "1") Integer page,
            @RequestParam(value = "pageSize", defaultValue = "5") Integer pageSize,
            @RequestParam(value = "sortField", defaultValue = "id") String sortField,
            @RequestParam(value = "sortOrder", defaultValue = "asc") String sortOrder,
            HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        return cardService.getCardListByUserId(user.getId(), page, pageSize, sortField, sortOrder);
    }

    @GetMapping("/card/all")
    @ResponseBody
    public List<Card> getAllCards(HttpSession session) {
        MyUser user = (MyUser) session.getAttribute(MyUtil.USER_SESSION_KEY);
        if (user == null) {
            throw new NoLoginException("请先登录");
        }
        return cardService.getAllCardsByUserId(user.getId());
    }
}
