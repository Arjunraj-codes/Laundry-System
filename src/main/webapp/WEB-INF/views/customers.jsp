<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Customers"/><jsp:param name="active" value="customers"/></jsp:include>

<h2>Customers</h2>
<div class="panel">
  <h3>Add Customer</h3>
  <form method="post" action="${pageContext.request.contextPath}/customers" class="grid-form">
    <input type="hidden" name="action" value="add">
    <div><label>Name *</label><input type="text" name="name" required maxlength="100"></div>
    <div><label>Phone * (10 digits)</label><input type="text" name="phone" required pattern="\d{10}" maxlength="10" title="Enter 10 digit mobile number"></div>
    <div><label>Email</label><input type="email" name="email" maxlength="100"></div>
    <div><label>Address</label><input type="text" name="address" maxlength="255"></div>
    <div class="form-action"><button class="btn btn-primary" type="submit">Add Customer</button></div>
  </form>
</div>

<div class="panel">
  <h3>All Customers (${customers.size()})</h3>
  <table>
    <thead><tr><th>#</th><th>Name</th><th>Phone</th><th>Email</th><th>Address</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="c" items="${customers}">
      <tr>
        <td>${c.id}</td>
        <td><c:out value="${c.name}"/></td>
        <td><c:out value="${c.phone}"/></td>
        <td><c:out value="${c.email}"/></td>
        <td><c:out value="${c.address}"/></td>
        <td class="actions">
          <a class="btn btn-small btn-primary" href="${pageContext.request.contextPath}/orders?action=new&customerId=${c.id}">New Order</a>
          <form method="post" action="${pageContext.request.contextPath}/customers" data-confirm="Delete this customer?">
            <input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${c.id}">
            <button class="btn btn-small btn-danger" type="submit">Delete</button>
          </form>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty customers}"><tr><td colspan="6" class="empty">No customers yet.</td></tr></c:if>
    </tbody>
  </table>
</div>
<jsp:include page="footer.jsp"/>
