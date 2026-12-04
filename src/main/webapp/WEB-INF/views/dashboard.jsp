<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Dashboard"/><jsp:param name="active" value="dashboard"/></jsp:include>

<h2>Dashboard</h2>
<div class="cards">
  <div class="card stat"><span class="num">${customerCount}</span><span>Customers</span></div>
  <div class="card stat"><span class="num">${orderCount}</span><span>Total Orders</span></div>
  <div class="card stat warn"><span class="num">${pendingCount}</span><span>Pending Delivery</span></div>
  <div class="card stat good"><span class="num">₹<fmt:formatNumber value="${revenue}" pattern="#,##0.00"/></span><span>Revenue Collected</span></div>
  <div class="card stat bad"><span class="num">₹<fmt:formatNumber value="${outstanding}" pattern="#,##0.00"/></span><span>Payment Pending</span></div>
</div>

<div class="panel">
  <div class="panel-head">
    <h3>Recent Orders</h3>
    <a class="btn btn-primary" href="${pageContext.request.contextPath}/orders?action=new">+ New Order</a>
  </div>
  <table>
    <thead><tr><th>Order #</th><th>Customer</th><th>Date</th><th>Total</th><th>Status</th><th>Payment</th><th></th></tr></thead>
    <tbody>
    <c:forEach var="o" items="${recent}">
      <tr>
        <td>#${o.id}</td>
        <td><c:out value="${o.customerName}"/></td>
        <td><fmt:formatDate value="${o.orderDate}" pattern="dd MMM yyyy"/></td>
        <td>₹<fmt:formatNumber value="${o.total}" pattern="#,##0.00"/></td>
        <td><span class="badge s-${o.status}">${o.status}</span></td>
        <td><span class="badge p-${o.paymentStatus}">${o.paymentStatus}</span></td>
        <td><a class="btn btn-small" href="${pageContext.request.contextPath}/bill?id=${o.id}">View Bill</a></td>
      </tr>
    </c:forEach>
    <c:if test="${empty recent}"><tr><td colspan="7" class="empty">No orders yet. Create the first one!</td></tr></c:if>
    </tbody>
  </table>
</div>
<jsp:include page="footer.jsp"/>
