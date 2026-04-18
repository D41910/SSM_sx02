<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改名片 - 名片管理系统</title>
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
            max-width: 600px;
            margin: 40px auto;
            padding: 0 20px;
        }
        .form-card {
            background: white;
            padding: 40px;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0, 0, 0, 0.08);
        }
        .form-title {
            text-align: center;
            margin-bottom: 30px;
            color: #333;
            font-size: 24px;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 20px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-size: 14px;
            font-weight: 500;
        }
        .form-group label span {
            color: #e74c3c;
        }
        .form-group input,
        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 14px;
            border: 2px solid #e8e8e8;
            border-radius: 8px;
            font-size: 14px;
            font-family: inherit;
            transition: all 0.3s;
        }
        .form-group input:focus,
        .form-group select:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
        }
        .form-group textarea {
            height: 100px;
            resize: vertical;
        }
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 20px;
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
        .msg {
            color: #e74c3c;
            text-align: center;
            margin-bottom: 15px;
            padding: 12px;
            background: #fdf2f2;
            border-radius: 8px;
            font-size: 14px;
        }
    </style>
</head>
<body>
<div class="header">
    <h2>修改名片</h2>
</div>

<div class="container">
    <div class="form-card">
        <h3 class="form-title">编辑名片信息</h3>
        <div class="msg" id="msg"></div>
        <form id="cardForm">
            <input type="hidden" id="id" name="id" value="${card.id}">
            <div class="form-row">
                <div class="form-group">
                    <label for="name">姓名 <span>*</span></label>
                    <input type="text" id="name" name="name" value="${card.name}" required>
                </div>
                <div class="form-group">
                    <label for="gender">性别</label>
                    <select id="gender" name="gender">
                        <option value="">请选择</option>
                        <option value="男" ${card.gender == '男' ? 'selected' : ''}>男</option>
                        <option value="女" ${card.gender == '女' ? 'selected' : ''}>女</option>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="company">单位</label>
                    <input type="text" id="company" name="company" value="${card.company}">
                </div>
                <div class="form-group">
                    <label for="position">职位</label>
                    <input type="text" id="position" name="position" value="${card.position}">
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label for="email">邮箱</label>
                    <input type="text" id="email" name="email" value="${card.email}">
                </div>
                <div class="form-group">
                    <label for="phone">电话</label>
                    <input type="text" id="phone" name="phone" value="${card.phone}">
                </div>
            </div>
            <div class="form-group">
                <label for="address">地址</label>
                <input type="text" id="address" name="address" value="${card.address}">
            </div>
            <div class="form-group">
                <label for="remark">备注</label>
                <textarea id="remark" name="remark">${card.remark}</textarea>
            </div>
            <div class="btn-group">
                <button type="button" class="btn btn-primary" onclick="doSubmit()">提 交</button>
                <button type="button" class="btn btn-secondary" onclick="goBack()">取 消</button>
            </div>
        </form>
    </div>
</div>

<script>
    function doSubmit() {
        var name = document.getElementById('name').value;
        if (!name) {
            document.getElementById('msg').innerHTML = '姓名不能为空';
            return;
        }

        var formData = {
            id: document.getElementById('id').value,
            name: name,
            gender: document.getElementById('gender').value,
            company: document.getElementById('company').value,
            position: document.getElementById('position').value,
            email: document.getElementById('email').value,
            phone: document.getElementById('phone').value,
            address: document.getElementById('address').value,
            remark: document.getElementById('remark').value
        };

        var xhr = new XMLHttpRequest();
        xhr.open('POST', '${pageContext.request.contextPath}/card/update', true);
        xhr.setRequestHeader('Content-Type', 'application/json');
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                var result = xhr.responseText;
                if (result === 'success') {
                    alert('修改成功');
                    window.location.href = '${pageContext.request.contextPath}/card/toMain';
                } else {
                    document.getElementById('msg').innerHTML = result.replace('fail:', '');
                }
            }
        };
        xhr.send(JSON.stringify(formData));
    }

    function goBack() {
        window.location.href = '${pageContext.request.contextPath}/card/toMain';
    }
</script>
</body>
</html>
