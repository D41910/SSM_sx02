<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>名片列表 - 名片管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background-color: #f5f7fa;
            color: #333;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .header h2 {
            font-size: 22px;
            font-weight: 600;
        }
        .user-info {
            display: flex;
            align-items: center;
            gap: 20px;
        }
        .user-info span {
            font-size: 14px;
        }
        .user-info a {
            color: white;
            text-decoration: none;
            font-size: 14px;
            padding: 8px 16px;
            border-radius: 20px;
            background: rgba(255, 255, 255, 0.2);
            transition: all 0.3s;
        }
        .user-info a:hover {
            background: rgba(255, 255, 255, 0.3);
        }
        .container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 20px;
        }
        .toolbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            flex-wrap: wrap;
            gap: 15px;
        }
        .btn {
            padding: 12px 24px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            cursor: pointer;
            text-decoration: none;
            transition: all 0.3s;
        }
        .btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background: #6c757d;
        }
        .btn-secondary:hover {
            background: #5a6268;
            box-shadow: 0 4px 15px rgba(108, 117, 125, 0.4);
        }
        .btn-danger {
            background: #e74c3c;
        }
        .btn-danger:hover {
            background: #c0392b;
            box-shadow: 0 4px 15px rgba(231, 76, 60, 0.4);
        }
        .btn-sm {
            padding: 6px 12px;
            font-size: 12px;
        }
        .sort-bar {
            display: flex;
            gap: 15px;
            align-items: center;
            padding: 15px 20px;
            background: white;
            border-radius: 10px;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }
        .sort-bar label {
            color: #666;
            font-size: 14px;
        }
        .sort-bar select {
            padding: 8px 12px;
            border: 2px solid #e8e8e8;
            border-radius: 6px;
            font-size: 14px;
            cursor: pointer;
            transition: border-color 0.3s;
        }
        .sort-bar select:focus {
            outline: none;
            border-color: #667eea;
        }
        .card-table {
            width: 100%;
            background: white;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 8px rgba(0, 0, 0, 0.05);
        }
        .card-table th {
            background: #f8f9fa;
            color: #555;
            font-weight: 600;
            font-size: 14px;
            padding: 16px 12px;
            text-align: left;
        }
        .card-table td {
            padding: 14px 12px;
            border-bottom: 1px solid #f0f0f0;
            font-size: 14px;
            color: #555;
        }
        .card-table tr:last-child td {
            border-bottom: none;
        }
        .card-table tr:hover td {
            background: #f8f9fa;
        }
        .card-table .actions {
            display: flex;
            gap: 8px;
        }
        .pagination {
            display: flex;
            justify-content: center;
            align-items: center;
            gap: 15px;
            margin-top: 25px;
        }
        .pagination button {
            padding: 10px 20px;
            background: white;
            color: #667eea;
            border: 2px solid #667eea;
            border-radius: 8px;
            font-size: 14px;
            cursor: pointer;
            transition: all 0.3s;
        }
        .pagination button:disabled {
            background: #f0f0f0;
            color: #999;
            border-color: #e8e8e8;
            cursor: not-allowed;
        }
        .pagination button:not(:disabled):hover {
            background: #667eea;
            color: white;
        }
        .pagination span {
            color: #666;
            font-size: 14px;
        }
        .msg {
            color: #e74c3c;
            text-align: center;
            margin-bottom: 15px;
            padding: 12px;
            background: #fdf2f2;
            border-radius: 8px;
        }
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }
        .empty-state p {
            margin-top: 15px;
            font-size: 16px;
        }
    </style>
</head>
<body>
<div class="header">
    <h2>名片管理系统</h2>
    <div class="user-info">
        <span>欢迎，${sessionScope.user.username}</span>
        <a href="${pageContext.request.contextPath}/user/toUpdatePwd">修改密码</a>
        <a href="${pageContext.request.contextPath}/user/logout">退出登录</a>
    </div>
</div>

<div class="container">
    <div class="msg" id="msg"></div>

    <div class="toolbar">
        <a href="${pageContext.request.contextPath}/card/toAddCard" class="btn">+ 添加名片</a>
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
            <button class="btn btn-secondary btn-sm" onclick="loadCards()">刷新</button>
        </div>
    </div>

    <table class="card-table">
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

    <div id="emptyState" class="empty-state" style="display: none;">
        <div style="font-size: 48px; color: #ddd;">📋</div>
        <p>暂无名片数据</p>
    </div>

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
        var emptyState = document.getElementById('emptyState');
        tbody.innerHTML = '';

        if (!cards || cards.length === 0) {
            emptyState.style.display = 'block';
            document.querySelector('.card-table').style.display = 'none';
        } else {
            emptyState.style.display = 'none';
            document.querySelector('.card-table').style.display = 'table';
            for (var i = 0; i < cards.length; i++) {
                var card = cards[i];
                var row = '<tr>' +
                    '<td>' + card.id + '</td>' +
                    '<td>' + (card.name || '') + '</td>' +
                    '<td>' + (card.gender || '') + '</td>' +
                    '<td>' + (card.company || '') + '</td>' +
                    '<td>' + (card.position || '') + '</td>' +
                    '<td>' + (card.phone || '') + '</td>' +
                    '<td>' + (card.email || '') + '</td>' +
                    '<td class="actions">' +
                    '<a href="${pageContext.request.contextPath}/card/toCardDetail?id=' + card.id + '" class="btn btn-secondary btn-sm">详情</a>' +
                    '<a href="${pageContext.request.contextPath}/card/toUpdateCard?id=' + card.id + '" class="btn btn-sm">修改</a>' +
                    '<button class="btn btn-danger btn-sm" onclick="deleteCard(' + card.id + ')">删除</button>' +
                    '</td>' +
                    '</tr>';
                tbody.innerHTML += row;
            }
        }
    }

    function updatePagination() {
        document.getElementById('pageInfo').innerHTML = '第 ' + currentPage + ' / ' + totalPages + ' 页，共 ' + totalPages + ' 页';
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

    loadCards();
</script>
</body>
</html>
