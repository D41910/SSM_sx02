<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改名片</title>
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
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #666;
        }
        input[type="text"], select, textarea {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 80px;
            resize: vertical;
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
        }
        .btn-submit {
            background-color: #4CAF50;
            color: white;
        }
        .btn-submit:hover {
            background-color: #45a049;
        }
        .btn-cancel {
            background-color: #888;
            color: white;
        }
        .btn-cancel:hover {
            background-color: #666;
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
    <h2>修改名片</h2>
    <div class="msg" id="msg"></div>
    <form id="cardForm">
        <input type="hidden" id="id" name="id" value="${card.id}">
        <div class="form-group">
            <label for="name">姓名 *</label>
            <input type="text" id="name" name="name" required value="${card.name}">
        </div>
        <div class="form-group">
            <label for="gender">性别</label>
            <select id="gender" name="gender">
                <option value="">请选择</option>
                <option value="男" ${card.gender == '男' ? 'selected' : ''}>男</option>
                <option value="女" ${card.gender == '女' ? 'selected' : ''}>女</option>
            </select>
        </div>
        <div class="form-group">
            <label for="company">单位</label>
            <input type="text" id="company" name="company" value="${card.company}">
        </div>
        <div class="form-group">
            <label for="position">职位</label>
            <input type="text" id="position" name="position" value="${card.position}">
        </div>
        <div class="form-group">
            <label for="email">邮箱</label>
            <input type="text" id="email" name="email" value="${card.email}">
        </div>
        <div class="form-group">
            <label for="phone">电话</label>
            <input type="text" id="phone" name="phone" value="${card.phone}">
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
            <button type="button" class="btn btn-submit" onclick="doSubmit()">提交</button>
            <button type="button" class="btn btn-cancel" onclick="goBack()">取消</button>
        </div>
    </form>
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
