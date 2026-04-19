<%@ page import="java.util.*" %>
<%
    // Set session timeout = 1 minute
    session.setMaxInactiveInterval(60);

    String name = request.getParameter("uname");

    // If name is entered, store in session
    if (name != null && !name.equals("")) {
        session.setAttribute("username", name);
    }

    // Get stored session value
    String user = (String) session.getAttribute("username");
%>

<html>
<head>
    <title>Welcome Page</title>
</head>
<body>

<%
    if (user != null) {
%>
        <h2>Hello <%= user %>!</h2>
        <p>Session is active.</p>

        <p><b>Session ID:</b> <%= session.getId() %></p>
        <p><b>Created Time:</b> <%= new Date(session.getCreationTime()) %></p>
        <p><b>Last Access Time:</b> <%= new Date(session.getLastAccessedTime()) %></p>

        <p><i>Wait for 1 minute without refreshing → session will expire.</i></p>

<%
    } else {
%>
        <h2>Session Expired!</h2>
        <p>Please enter your name again.</p>
        <a href="index.jsp">Go Back</a>
<%
    }
%>

</body>
</html>