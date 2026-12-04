<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Price List"/><jsp:param name="active" value="services"/></jsp:include>

<h2>Services &amp; Price List</h2>
<div class="panel">
  <h3>Add Service</h3>
  <form method="post" action="${pageContext.request.contextPath}/services" class="grid-form">
    <input type="hidden" name="action" value="add">
    <div><label>Service / Item name *</label><input type="text" name="name" required maxlength="100"></div>
    <div><label>Price per piece (₹) *</label><input type="number" name="price" required min="1" step="0.50"></div>
    <div class="form-action"><button class="btn btn-primary" type="submit">Add Service</button></div>
  </form>
</div>

<div class="panel">
  <h3>Current Prices</h3>
  <table>
    <thead><tr><th>#</th><th>Service</th><th>Price (₹)</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="s" items="${services}">
      <tr>
        <td>${s.id}</td>
        <td><c:out value="${s.name}"/></td>
        <td><fmt:formatNumber value="${s.price}" pattern="#,##0.00"/></td>
        <td class="actions">
          <form method="post" action="${pageContext.request.contextPath}/services" data-confirm="Delete this service?">
            <input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${s.id}">
            <button class="btn btn-small btn-danger" type="submit">Delete</button>
          </form>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty services}"><tr><td colspan="4" class="empty">No services defined.</td></tr></c:if>
    </tbody>
  </table>
</div>
<jsp:include page="footer.jsp"/>
