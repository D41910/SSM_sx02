<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>修改密码 - 名片管理系统</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, 'Helvetica Neue', Arial, sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
        }
        .container {
            width: 400px;
            padding: 0 20px;
        }
        .form-card {
            background: white;
            padding: 45px 40px;
            border-radius: 16px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        }
        .form-title {
            text-align: center;
            margin-bottom: 35px;
            color: #333;
            font-size: 24px;
            font-weight: 600;
        }
        .form-group {
            margin-bottom: 22px;
        }
        .form-group label {
            display: block;
            margin-bottom: 8px;
            color: #555;
            font-size: 14px;
            font-weight: 500;
        }
        .form-group input {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e8e8e8;
            border-radius: 10px;
            font-size: 15px;
            transition: all 0.3s ease;
        }
        .form-group input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.1);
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
            border-radius: 10px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
        }
        .btn-primary {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 20px rgba(102, 126, 234, 0.4);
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
<div class="container">
    <div class="form-card">
        <h3 class="form-title">修改密码</h3>
        <div class="msg" id="msg"></div>
        <form id="pwdForm">
            <div class="form-group">
                <label for="oldPassword">原密码</label>
                <input type="password" id="oldPassword" name="oldPassword" placeholder="请输入原密码" required>
            </div>
            <div class="form-group">
                <label for="newPassword">新密码</label>
                <input type="password" id="newPassword" name="newPassword" placeholder="请输入新密码" required>
            </div>
            <div class="form-group">
                <label for="confirmPassword">确认新密码</label>
                <input type="password" id="confirmPassword" name="confirmPassword" placeholder="请再次输入新密码" required>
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
