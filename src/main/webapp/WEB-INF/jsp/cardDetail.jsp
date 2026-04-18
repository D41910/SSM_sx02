<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>名片详情</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            padding: 20px;
        }
        .container {
            max-width: 600px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        }
        h2 {
            color: #333;
            margin-bottom: 25px;
            text-align: center;
        }
        .detail-row {
            display: flex;
            padding: 12px 0;
            border-bottom: 1px solid #eee;
        }
        .detail-label {
            width: 100px;
            color: #666;
            font-weight: bold;
        }
        .detail-value {
            flex: 1;
            color: #333;
        }
        .btn-group {
            display: flex;
            gap: 10px;
            margin-top: 25px;
        }
        .btn {
            flex: 1;
            padding: 12px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
            text-align: center;
            text-decoration: none;
        }
        .btn-edit {
            background-color: #4CAF50;
            color: white;
        }
        .btn-edit:hover {
            background-color: #45a049;
        }
        .btn-cancel {
            background-color: #888;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #666;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>名片详情</h2>
    <div class="detail-row">
        <div class="detail-label">姓名：</div>
        <div class="detail-value">${card.name}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">性别：</div>
        <div class="detail-value">${card.gender}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">单位：</div>
        <div class="detail-value">${card.company}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">职位：</div>
        <div class="detail-value">${card.position}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">邮箱：</div>
        <div class="detail-value">${card.email}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">电话：</div>
        <div class="detail-value">${card.phone}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">地址：</div>
        <div class="detail-value">${card.address}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">备注：</div>
        <div class="detail-value">${card.remark}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">创建时间：</div>
        <div class="detail-value">${card.createTime}</div>
    </div>
    <div class="detail-row">
        <div class="detail-label">更新时间：</div>
        <div class="detail-value">${card.updateTime}</div>
    </div>
    <div class="btn-group">
        <a href="${pageContext.request.contextPath}/card/toUpdateCard?id=${card.id}" class="btn btn-edit">修改</a>
        <a href="${pageContext.request.contextPath}/card/toMain" class="btn btn-cancel">返回</a>
    </div>
</div>
</body>
</html>
