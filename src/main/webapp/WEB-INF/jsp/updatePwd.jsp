<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改密码</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            margin: 0;
            padding: 20px;
        }
        .container {
            background-color: white;
            padding: 30px 40px;
            border-radius: 8px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            width: 350px;
        }
        h2 {
            text-align: center;
            color: #333;
            margin-bottom: 25px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            color: #666;
        }
        input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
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
    <h2>修改密码</h2>
    <div class="msg" id="msg"></div>
    <form id="pwdForm">
        <div class="form-group">
            <label for="oldPassword">原密码</label>
            <input type="password" id="oldPassword" name="oldPassword" required>
        </div>
        <div class="form-group">
            <label for="newPassword">新密码</label>
            <input type="password" id="newPassword" name="newPassword" required>
        </div>
        <div class="form-group">
            <label for="confirmPassword">确认新密码</label>
            <input type="password" id="confirmPassword" name="confirmPassword" required>
        </div>
        <div class="btn-group">
            <button type="button" class="btn btn-submit" onclick="doSubmit()">提交</button>
            <button type="button" class="btn btn-cancel" onclick="goBack()">取消</button>
        </div>
    </form>
</div>

<script>
    function doSubmit() {
        var oldPassword = document.getElementById('oldPassword').value;
        var newPassword = document.getElementById('newPassword').value;
        var confirmPassword = document.getElementById('confirmPassword').value;

        if (!oldPassword || !newPassword || !confirmPassword) {
            document.getElementById('msg').innerHTML = '请填写完整信息';
            return;
        }

        if (newPassword !== confirmPassword) {
            document.getElementById('msg').innerHTML = '两次输入的新密码不一致';
            return;
        }

        var xhr = new XMLHttpRequest();
        xhr.open('POST', '${pageContext.request.contextPath}/user/updatePassword', true);
        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded');
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4 && xhr.status === 200) {
                var result = xhr.responseText;
                if (result === 'success') {
                    alert('密码修改成功');
                    window.location.href = '${pageContext.request.contextPath}/card/toMain';
                } else {
                    document.getElementById('msg').innerHTML = result.replace('fail:', '');
                }
            }
        };
        xhr.send('oldPassword=' + encodeURIComponent(oldPassword) + '&newPassword=' + encodeURIComponent(newPassword));
    }

    function goBack() {
        window.location.href = '${pageContext.request.contextPath}/card/toMain';
    }
</script>
</body>
</html>
