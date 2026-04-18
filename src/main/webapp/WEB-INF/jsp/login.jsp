<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>登录</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background-color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            margin: 0;
        }
        .login-container {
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
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 4px;
            box-sizing: border-box;
        }
        .code-group {
            display: flex;
            gap: 10px;
        }
        .code-group input {
            flex: 1;
        }
        .code-group img {
            cursor: pointer;
            border-radius: 4px;
        }
        .btn {
            width: 100%;
            padding: 12px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            font-size: 16px;
        }
        .btn:hover {
            background-color: #45a049;
        }
        .links {
            text-align: center;
            margin-top: 15px;
        }
        .links a {
            color: #4CAF50;
            text-decoration: none;
        }
        .links a:hover {
            text-decoration: underline;
        }
        .msg {
            color: red;
            text-align: center;
            margin-bottom: 10px;
        }
    </style>
</head>
<body>
<div class="login-container">
    <h2>名片管理系统</h2>
    <div class="msg" id="msg"></div>
    <form id="loginForm">
        <div class="form-group">
            <label for="username">用户名</label>
            <input type="text" id="username" name="username" required>
        </div>
        <div class="form-group">
            <label for="password">密码</label>
            <input type="password" id="password" name="password" required>
        </div>
        <div class="form-group">
            <label for="validateCode">验证码</label>
            <div class="code-group">
                <input type="text" id="validateCode" name="validateCode" required>
                <img src="${pageContext.request.contextPath}/validateCode" id="codeImg" onclick="refreshCode()">
            </div>
        </div>
        <button type="button" class="btn" onclick="doLogin()">登录</button>
        <div class="links">
            <a href="${pageContext.request.contextPath}/user/toRegister">没有账号？立即注册</a>
        </div>
    </form>
</div>

<script>
    function refreshCode() {
        document.getElementById('codeImg').src = '${pageContext.request.contextPath}/validateCode?t=' + new Date().getTime();
    }

    function doLogin() {
        var username = document.getElementById('username').value;
        var password = document.getElementById('password').value;
        var validateCode = document.getElementById('validateCode').value;

        if (!username || !password || !validateCode) {
            document.getElementById('msg').innerHTML = '请填写完整信息';
            return;
        }

        var xhr = new XMLHttpRequest();
        xhr.open('POST', '${pageContext.request.contextPath}/user/login', true);
        xhr.setRequestHeader('Content-Type', 'application/x-www-form-urlencoded;charset=UTF-8');
        xhr.onreadystatechange = function() {
            if (xhr.readyState === 4) {
                if (xhr.status === 200) {
                    var result = xhr.responseText;
                    if (result.indexOf('success') === 0) {
                        window.location.href = '${pageContext.request.contextPath}/card/toMain';
                    } else {
                        var msg = result.replace('fail:', '');
                        document.getElementById('msg').innerHTML = msg;
                        refreshCode();
                    }
                }
            }
        };
        xhr.send('username=' + encodeURIComponent(username) + '&password=' + encodeURIComponent(password) + '&validateCode=' + encodeURIComponent(validateCode));
    }
</script>
</body>
</html>
