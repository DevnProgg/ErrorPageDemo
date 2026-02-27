<%@ page language="java" contentType="text/html; charset=UTF-8" errorPage="errorPage.jsp" %>
<!DOCTYPE html>
<html>
<head>
    <title>Main Page</title>
</head>
<body>
    <h2>Welcome to the Main Page</h2>

    <%
        // This will throw an ArithmeticException
        int result = 10 / 0;
    %>

    <p>Result: <%= result %></p>
</body>
</html>