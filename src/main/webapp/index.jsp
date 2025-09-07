<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<%@ include file="/includes/header.html" %>

<link rel="stylesheet" href="styles/main.css" />

<div class="form-card">
  <h1>📬 Join our email list</h1>
  <p class="lead">
    To join our email list, enter your name and email address below.
  </p>

  <c:if test="${not empty message}">
    <p class="help"><i>${message}</i></p>
  </c:if>

  <form action="${pageContext.request.contextPath}/emailList" method="post" novalidate>
    <input type="hidden" name="action" value="add"/>

    <div class="form-grid">
      <label for="email">Email:</label>
      <input id="email" type="email" name="email" value="${user.email}" required />

      <label for="firstName">First Name:</label>
      <input id="firstName" type="text" name="firstName" value="${user.firstName}" required />

      <label for="lastName">Last Name:</label>
      <input id="lastName" type="text" name="lastName" value="${user.lastName}" required />

      <div class="actions">
        <input type="submit" value="Join Now"/>
      </div>
    </div>
  </form>
</div>

<%@ include file="/includes/footer.jsp" %>
