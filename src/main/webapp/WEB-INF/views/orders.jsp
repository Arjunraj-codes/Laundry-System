<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Orders"/><jsp:param name="active" value="orders"/></jsp:include>

<h2>Orders</h2>
<div class="panel">
  <form method="get" action="${pageContext.request.contextPath}/orders" class="filter-bar">
    <input type="text" name="search" placeholder="Search by customer, phone or order #" value="<c:out value='${search}'/>">
    <select name="status">
      <option value="">All statuses</option>
      <c:forEach var="st" items="RECEIVED,WASHING,READY,DELIVERED">
        <option value="${st}" ${selectedStatus == st ? 'selected' : ''}>${st}</option>
      </c:forEach>
    </select>
    <button class="btn btn-primary" type="submit">Filter</button>
    <a class="btn" href="${pageContext.request.contextPath}/orders">Reset</a>
    <a class="btn btn-primary push-right" href="${pageContext.request.contextPath}/orders?action=new">+ New Order</a>
  </form>

  <div class="table-wrap">
  <table>
    <thead><tr><th>#</th><th>Customer</th><th>Order Date</th><th>Delivery</th><th>Pieces</th><th>Total</th><th>Status</th><th>Payment</th><th>Actions</th></tr></thead>
    <tbody>
    <c:forEach var="o" items="${orders}">
      <tr>
        <td>#${o.id}</td>
        <td><c:out value="${o.customerName}"/><br><small class="muted"><c:out value="${o.customerPhone}"/></small></td>
        <td><fmt:formatDate value="${o.orderDate}" pattern="dd MMM yyyy"/></td>
        <td><fmt:formatDate value="${o.deliveryDate}" pattern="dd MMM yyyy"/></td>
        <td>${o.totalPieces}</td>
        <td>₹<fmt:formatNumber value="${o.total}" pattern="#,##0.00"/></td>
        <td>
          <form method="post" action="${pageContext.request.contextPath}/orders" class="inline">
            <input type="hidden" name="action" value="status"><input type="hidden" name="id" value="${o.id}">
            <select name="status" class="status-select s-${o.status}" onchange="this.form.submit()">
              <c:forEach var="st" items="RECEIVED,WASHING,READY,DELIVERED">
                <option value="${st}" ${o.status == st ? 'selected' : ''}>${st}</option>
              </c:forEach>
            </select>
          </form>
        </td>
        <td>
          <span class="badge p-${o.paymentStatus}">${o.paymentStatus}</span>
          <c:if test="${o.paymentStatus == 'UNPAID'}">
            <form method="post" action="${pageContext.request.contextPath}/orders" class="inline">
              <input type="hidden" name="action" value="pay"><input type="hidden" name="id" value="${o.id}">
              <button class="btn btn-small btn-success" type="submit">Mark Paid</button>
            </form>
          </c:if>
        </td>
        <td class="actions">
          <a class="btn btn-small" href="${pageContext.request.contextPath}/bill?id=${o.id}">Bill</a>
          <form method="post" action="${pageContext.request.contextPath}/orders" data-confirm="Delete order #${o.id}?">
            <input type="hidden" name="action" value="delete"><input type="hidden" name="id" value="${o.id}">
            <button class="btn btn-small btn-danger" type="submit">Delete</button>
          </form>
        </td>
      </tr>
    </c:forEach>
    <c:if test="${empty orders}"><tr><td colspan="9" class="empty">No orders found.</td></tr></c:if>
    </tbody>
  </table>
  </div>
</div>
<jsp:include page="footer.jsp"/>
