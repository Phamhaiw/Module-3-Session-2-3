<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Máy Tính Đơn Giản</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .calculator-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); width: 350px; }
        h1 { text-align: center; color: #333; margin-bottom: 30px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input[type="text"], select { width: 100%; padding: 10px; margin-bottom: 20px; border: 1px solid #ccc; border-radius: 4px; box-sizing: border-box; }
        button { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; width: 100%; font-size: 16px; }
        button:hover { background-color: #45a049; }
        .error { color: red; text-align: center; margin-bottom: 15px; }
    </style>
</head>
<body>
<div class="calculator-container">
    <h1>Máy Tính Đơn Giản</h1>

    <% if (request.getAttribute("error") != null) { %>
    <p class="error"><%= request.getAttribute("error") %></p>
    <% } %>

    <form action="/calculate" method="post">
        <label for="first-number">Số thứ nhất:</label>
        <input type="text" id="first-number" name="first-number" value="${param['first-number'] != null ? param['first-number'] : ''}" required>

        <label for="second-number">Số thứ hai:</label>
        <input type="text" id="second-number" name="second-number" value="${param['second-number'] != null ? param['second-number'] : ''}" required>

        <label for="operator">Phép tính:</label>
        <select id="operator" name="operator" required>
            <option value="Cong">Cộng</option>
            <option value="Tru">Trừ</option>
            <option value="Nhan" selected>Nhân</option>
            <option value="Chia">Chia</option>
        </select>

        <button type="submit">Tính toán</button>
    </form>
</div>
</body>
</html>
