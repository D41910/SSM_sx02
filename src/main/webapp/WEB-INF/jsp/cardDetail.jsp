<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>名片详情 - 名片管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background-color: #f5f7fa;
            min-height: 100vh;
        }
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 20px 40px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
        }
        .header h2 {
            font-size: 22px;
            font-weight: 600;
        }
        .container {
            max-width: 700px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .detail-card {
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }
        .detail-title {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 24px;
            font-weight: 600;
        }
        .detail-row {
            display: flex;
            padding: 16px 0;
            border-bottom: 1px solid #f0f0f0;
        }
        .detail-row:last-child {
            border-bottom: none;
        }
        .detail-label {
            width: 120px;
            color: #888;
            font-size: 14px;
            font-weight: 500;
        }
        .detail-value {
            flex: 1;
            color: #333;
            font-size: 14px;
        }
        .btn-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        .btn {
            flex: 1;
            padding: 14px;
            border: none;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            text-align: center;
            text-decoration: none;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
        }
        .btn-secondary {
            background: #f0f0f0;
            color: #666;
        }
        .btn-secondary:hover {
            background: #e0e0e0;
        }
    </style>
</head>
<body>
<div class="header">
    <h2>名片详情</h2>
</div>

<div class="container">
    <div class="detail-card">
        <h3 class="detail-title">名片信息</h3>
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
            <a href="${pageContext.request.contextPath}/card/toUpdateCard?id=${card.id}" class="btn btn-primary">修改名片</a>
            <a href="${pageContext.request.contextPath}/card/toMain" class="btn btn-secondary">返回列表</a>
        </div>
    </div>
</div>
</body>
</html>
