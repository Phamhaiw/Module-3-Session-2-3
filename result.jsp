<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Kết Quả Tính Toán</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; display: flex; justify-content: center; align-items: center; height: 100vh; margin: 0; }
        .result-container { background: white; padding: 30px; border-radius: 8px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); width: 350px; text-align: center; }
        h1 { color: #333; margin-bottom: 20px; }
        .result-text { font-size: 24px; font-weight: bold; margin-bottom: 30px; color: #007bff; }
        .back-button { background-color: #007bff; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; text-decoration: none; display: inline-block; font-size: 16px; }
        .back-button:hover { background-color: #0056b3; }
    </style>

</head>
<body>
<div class="result-container">
    <h1>Kết Quả Tính Toán</h1>

    <p class="result-text">Kết quả: <%= request.getAttribute("result") %></p>

    <a href="index.jsp" class="back-button">Quay lại</a>
</div>
</body>
</html>
