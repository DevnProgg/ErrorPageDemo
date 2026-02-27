<%@ page language="java" contentType="text/html; charset=UTF-8" isErrorPage="true" %>
<!DOCTYPE html>
<html>
<head>
    <title>Error Handler Page</title>
</head>
<body>
    <h2>Something went wrong!</h2>

    <p><strong>Exception type:</strong> <%= exception.getClass().getName() %></p>
    <p><strong>Message:</strong> <%= exception.getMessage() %></p>

    <hr/>

    <h3>Now handling our own exception internally:</h3>

    <%
        try {
            String text = null;
            int length = text.length();

        } catch (NullPointerException npe) {
            out.println("<p style='color:red;'><strong>Caught NullPointerException:</strong> "
                        + "Cannot call .length() on a null String!</p>");

        } catch (Exception e) {
            out.println("<p style='color:red;'><strong>Caught a general Exception:</strong> "
                        + e.getMessage() + "</p>");
        }
    %>

    <p style="color:green;">The application recovered gracefully.</p>
</body>
</html>