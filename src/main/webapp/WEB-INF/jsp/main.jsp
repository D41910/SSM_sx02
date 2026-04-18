<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>名片列表</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            margin: 0;
            padding: 20px;
        }
        .container {
            max-width: 1000px;
            margin: 0 auto;
            background-color: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid #eee;
        }
        h2 {
            color: #333;
            margin: 0;
        }
        .user-info {
            display: flex;
            align-items: center;
            gap: 15px;
        }
        .user-info a {
            color: #4CAF50;
            text-decoration: none;
        }
        .actions {
            display: flex;
            gap: 10px;
            margin-bottom: 15px;
        }
        .btn {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .btn-secondary {
            background-color: #888;
        }
        .btn-secondary:hover {
            background-color: #666;
        }
        .btn-danger {
            background-color: #f44336;
        }
        .btn-danger:hover {
            background-color: #da190b;
        }
        .sort-bar {
            display: flex;
            gap: 15px;
            align-items: center;
            margin-bottom: 15px;
            padding: 10px;
            background-color: #f9f9f9;
            border-radius: 4px;
        }
        .sort-bar label {
            color: #666;
        }
        .sort-bar select {
            padding: 5px 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
        }
        .sort-btn {
            padding: 5px 10px;
            background-color: #2196F3;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .sort-btn:hover {
            background-color: #0b7dda;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }
        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }
        th {
            background-color: #f5f5f5;
            color: #333;
            font-weight: bold;
        }
        tr:hover {
            background-color: #f9f9f9;
        }
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 10px;
            margin-top: 20px;
        }
        .pagination button {
            padding: 8px 15px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        .pagination button:disabled {
            background-color: #ccc;
            cursor: not-allowed;
        }
        .pagination span {
            color: #666;
        }
        .msg {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="container">
    <div class="header">
        <h2>名片管理系统</h2>
        <div class="user-info">
            <span>欢迎，${sessionScope.user.username}</span>
            <a href="${pageContext.request.contextPath}/user/toUpdatePwd">修改密码</a>
            <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
        </div>
    </div>

    <div class="msg" id="msg"></div>

    <div class="actions">
        <a href="${pageContext.request.contextPath}/card/toAddCard" class="btn">添加名片</a>
    </div>

    <div class="sort-bar">
        <label>排序字段：</label>
        <select id="sortField">
            <option value="id" ${sortField == 'id' ? 'selected' : ''}>ID</option>
            <option value="name" ${sortField == 'name' ? 'selected' : ''}>姓名</option>
            <option value="company" ${sortField == 'company' ? 'selected' : ''}>单位</option>
        </select>
        <label>排序方式：</label>
        <select id="sortOrder">
            <option value="asc" ${sortOrder == 'asc' ? 'selected' : ''}>升序</option>
            <option value="desc" ${sortOrder == 'desc' ? 'selected' : ''}>降序</option>
        </select>
        <button class="sort-btn" onclick="loadCards()">刷新</button>
    </div>

    <table id="cardTable">
        <thead>
        <tr>
            <th>ID</th>
            <th>姓名</th>
            <th>性别</th>
            <th>单位</th>
            <th>职位</th>
            <th>电话</th>
            <th>邮箱</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody id="cardTableBody">
        </tbody>
    </table>

    <div class="pagination">
        <button id="prevBtn" onclick="prevPage()">上一页</button>
        <span id="pageInfo"></span>
        <button id="nextBtn" onclick="nextPage()">下一页</button>
    </div>
</div>

<script>
    var currentPage = 1;
    var pageSize = 5;
    var totalPages = 1;
    var sortField = 'id';
    var sortOrder = 'asc';

    function loadCards() {
        sortField = document.getElementById('sortField').value;
        sortOrder = document.getElementById('sortOrder').value;

        var xhr = new XMLHttpRequest();
        xhr.open('GET', '${pageContext.request.contextPath}/card/list?page=' + currentPage + '&pageSize=' + pageSize + '&sortField=' + sortField + '&sortOrder=' + sortOrder, true);
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                var data = JSON.parse(xhr.responseText);
                renderTable(data.cards);
                totalPages = data.totalPages;
                updatePagination();
            }
        };
        xhr.send();
    }

    function renderTable(cards) {
        var tbody = document.getElementById('cardTableBody');
        tbody.innerHTML = '';
        if (cards && cards.length > 0) {
            for (var i = 0; i < cards.length; i++) {
                var card = cards[i];
                var row = '<tr>' +
                    '<td>' + card.id + '</td>' +
                    '<td>' + card.name + '</td>' +
                    '<td>' + (card.gender || '') + '</td>' +
                    '<td>' + (card.company || '') + '</td>' +
                    '<td>' + (card.position || '') + '</td>' +
                    '<td>' + (card.phone || '') + '</td>' +
                    '<td>' + (card.email || '') + '</td>' +
                    '<td>' +
                    '<a href="${pageContext.request.contextPath}/card/toCardDetail?id=' + card.id + '" class="btn btn-secondary">详情</a> ' +
                    '<a href="${pageContext.request.contextPath}/card/toUpdateCard?id=' + card.id + '" class="btn">修改</a> ' +
                    '<button class="btn btn-danger" onclick="deleteCard(' + card.id + ')">删除</button>' +
                    '</td>' +
                    '</tr>';
                tbody.innerHTML += row;
            }
        } else {
            tbody.innerHTML = '<tr><td colspan="8" style="text-align:center;">暂无数据</td></tr>';
        }
    }

    function updatePagination() {
        document.getElementById('pageInfo').innerHTML = '第 ' + currentPage + ' / ' + totalPages + ' 页';
        document.getElementById('prevBtn').disabled = currentPage <= 1;
        document.getElementById('nextBtn').disabled = currentPage >= totalPages;
    }

    function prevPage() {
        if (currentPage > 1) {
            currentPage--;
            loadCards();
        }
    }

    function nextPage() {
        if (currentPage < totalPages) {
            currentPage++;
            loadCards();
        }
    }

    function deleteCard(id) {
        if (!confirm('确定要删除该名片吗？')) {
            return;
        }
        var xhr = new XMLHttpRequest();
        xhr.open('POST', '${pageContext.request.contextPath}/card/delete?id=' + id, true);
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                var result = xhr.responseText;
                if (result === 'success') {
                    loadCards();
                } else {
                    document.getElementById('msg').innerHTML = result.replace('fail:', '');
                }
            }
        };
        xhr.send();
    }

    // Initial load
    loadCards();
</script>
</body>
</html>
