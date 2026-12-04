<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="Bill"/><jsp:param name="active" value="orders"/></jsp:include>

<div class="toolbar no-print">
  <a class="btn" href="${pageContext.request.contextPath}/orders">&larr; Back to Orders</a>
  <button class="btn btn-primary" onclick="window.print()">🖨 Print Bill</button>
  <c:if test="${order.paymentStatus == 'UNPAID'}">
    <form method="post" action="${pageContext.request.contextPath}/orders" class="inline">
      <input type="hidden" name="action" value="pay"><input type="hidden" name="id" value="${order.id}"><input type="hidden" name="from" value="bill">
      <button class="btn btn-success" type="submit">✔ Mark as Paid</button>
    </form>
  </c:if>
</div>

<div class="invoice">
  <div class="inv-head">
    <div>
      <h1>🧺 Fresh &amp; Clean Laundry</h1>
      <p class="muted">Wash &middot; Dry Clean &middot; Iron &middot; Doorstep Delivery</p>
    </div>
    <div class="inv-meta">
      <h2>INVOICE</h2>
      <p><b>Bill No:</b> #${order.id}</p>
      <p><b>Date:</b> <fmt:formatDate value="${order.orderDate}" pattern="dd MMM yyyy"/></p>
      <p><b>Delivery:</b> <fmt:formatDate value="${order.deliveryDate}" pattern="dd MMM yyyy"/></p>
    </div>
  </div>

  <div class="inv-cust">
    <b>Billed To</b><br>
    <c:out value="${order.customerName}"/><br>
    Phone: <c:out value="${order.customerPhone}"/><br>
    <c:out value="${order.customerAddress}"/>
  </div>

  <table class="inv-table">
    <thead><tr><th>#</th><th>Item / Service</th><th class="r">Rate (₹)</th><th class="r">Qty</th><th class="r">Amount (₹)</th></tr></thead>
    <tbody>
    <c:forEach var="i" items="${order.items}" varStatus="st">
      <tr>
        <td>${st.count}</td>
        <td><c:out value="${i.serviceName}"/></td>
        <td class="r"><fmt:formatNumber value="${i.unitPrice}" pattern="#,##0.00"/></td>
        <td class="r">${i.quantity}</td>
        <td class="r"><fmt:formatNumber value="${i.amount}" pattern="#,##0.00"/></td>
      </tr>
    </c:forEach>
    </tbody>
  </table>

  <table class="totals inv-totals">
    <tr><td>Subtotal (${order.totalPieces} pcs)</td><td class="r">₹ <fmt:formatNumber value="${order.subtotal}" pattern="#,##0.00"/></td></tr>
    <c:if test="${order.discountPercent > 0}">
      <tr><td>Discount (<fmt:formatNumber value="${order.discountPercent}" pattern="0.##"/>%)</td><td class="r">- ₹ <fmt:formatNumber value="${order.discountAmount}" pattern="#,##0.00"/></td></tr>
    </c:if>
    <tr><td>GST (<fmt:formatNumber value="${order.gstRate}" pattern="0.##"/>%)</td><td class="r">₹ <fmt:formatNumber value="${order.gstAmount}" pattern="#,##0.00"/></td></tr>
    <tr class="grand"><td>Grand Total</td><td class="r">₹ <fmt:formatNumber value="${order.total}" pattern="#,##0.00"/></td></tr>
  </table>

  <div class="inv-foot">
    <p>Order Status: <span class="badge s-${order.status}">${order.status}</span>
       &nbsp; Payment: <span class="badge p-${order.paymentStatus}">${order.paymentStatus}</span></p>
    <p class="muted">Thank you for choosing us! Please bring this bill while collecting your clothes.</p>
  </div>
</div>
<jsp:include page="footer.jsp"/>
