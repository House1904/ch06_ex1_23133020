<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ include file="/includes/header.html" %>

<link rel="stylesheet" href="styles/main.css" />

<div class="form-card">
  <h1>Thanks for joining our email list!!!</h1>
  <p class="lead">Here is the information that you entered:</p>

  <div class="form-grid">
    <label>Email:</label>
    <span>${user.email}</span>

    <label>First Name:</label>
    <span>${user.firstName}</span>

    <label>Last Name:</label>
    <span>${user.lastName}</span>

    <div class="actions">
      <form action="${pageContext.request.contextPath}/emailList" method="get">
        <input type="hidden" name="action" value="join" />
        <input type="submit" value="Return" />
      </form>
    </div>
  </div>
</div>

<%@ include file="/includes/footer.jsp" %>
