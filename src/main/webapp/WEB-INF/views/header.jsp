<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>${empty param.title ? 'Laundry System' : param.title} | Fresh &amp; Clean Laundry</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<nav class="navbar no-print">
  <div class="brand">🧺 Fresh &amp; Clean Laundry</div>
  <div class="links">
    <a href="${pageContext.request.contextPath}/dashboard" class="${param.active == 'dashboard' ? 'active' : ''}">Dashboard</a>
    <a href="${pageContext.request.contextPath}/orders?action=new" class="${param.active == 'new' ? 'active' : ''}">New Order</a>
    <a href="${pageContext.request.contextPath}/orders" class="${param.active == 'orders' ? 'active' : ''}">Orders</a>
    <a href="${pageContext.request.contextPath}/customers" class="${param.active == 'customers' ? 'active' : ''}">Customers</a>
    <a href="${pageContext.request.contextPath}/services" class="${param.active == 'services' ? 'active' : ''}">Price List</a>
  </div>
  <div class="user">
    <span>👤 <c:out value="${sessionScope.user}"/></span>
    <a href="${pageContext.request.contextPath}/logout" class="btn btn-small btn-light">Logout</a>
  </div>
</nav>
<main class="container">
<c:if test="${not empty sessionScope.flash}">
  <div class="alert success no-print"><c:out value="${sessionScope.flash}"/></div>
  <c:remove var="flash" scope="session"/>
</c:if>
<c:if test="${not empty sessionScope.flashError}">
  <div class="alert error no-print"><c:out value="${sessionScope.flashError}"/></div>
  <c:remove var="flashError" scope="session"/>
</c:if>
<c:if test="${not empty error}">
  <div class="alert error no-print"><c:out value="${error}"/></div>
</c:if>
