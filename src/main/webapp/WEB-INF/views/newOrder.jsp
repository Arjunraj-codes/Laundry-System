<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<jsp:include page="header.jsp"><jsp:param name="title" value="New Order"/><jsp:param name="active" value="new"/></jsp:include>

<h2>New Laundry Order</h2>
<c:choose>
<c:when test="${empty customers}">
  <div class="alert error">Please <a href="${pageContext.request.contextPath}/customers">add a customer</a> first.</div>
</c:when>
<c:otherwise>
<form method="post" action="${pageContext.request.contextPath}/orders" id="orderForm">
  <input type="hidden" name="action" value="create">

  <div class="panel">
    <h3>1. Customer &amp; Delivery</h3>
    <div class="grid-form">
      <div>
        <label>Customer *</label>
        <select name="customerId" required>
          <option value="">-- select customer --</option>
          <c:forEach var="c" items="${customers}">
            <option value="${c.id}" ${param.customerId == c.id ? 'selected' : ''}><c:out value="${c.name}"/> (<c:out value="${c.phone}"/>)</option>
          </c:forEach>
        </select>
      </div>
      <div><label>Expected delivery date</label><input type="date" name="deliveryDate" value="${defaultDelivery}"></div>
      <div><label>Discount (%)</label><input type="number" name="discount" id="discount" value="0" min="0" max="100" step="0.5"></div>
    </div>
  </div>

  <div class="panel">
    <h3>2. Items</h3>
    <table>
      <thead><tr><th>Service</th><th>Price (₹)</th><th style="width:130px">Quantity</th><th>Amount (₹)</th></tr></thead>
      <tbody>
      <c:forEach var="s" items="${services}">
        <tr class="item-row" data-price="${s.price}">
          <td><c:out value="${s.name}"/></td>
          <td><fmt:formatNumber value="${s.price}" pattern="#,##0.00"/></td>
          <td><input type="number" class="qty" name="qty_${s.id}" value="0" min="0" max="999"></td>
          <td class="line-amount">0.00</td>
        </tr>
      </c:forEach>
      </tbody>
    </table>
  </div>

  <div class="panel summary">
    <h3>3. Bill Preview</h3>
    <table class="totals">
      <tr><td>Total pieces</td><td id="sumPieces">0</td></tr>
      <tr><td>Subtotal</td><td>₹ <span id="sumSub">0.00</span></td></tr>
      <tr><td>Discount</td><td>- ₹ <span id="sumDisc">0.00</span></td></tr>
      <tr><td>GST (18%)</td><td>₹ <span id="sumGst">0.00</span></td></tr>
      <tr class="grand"><td>Grand Total</td><td>₹ <span id="sumTotal">0.00</span></td></tr>
    </table>
    <button type="submit" class="btn btn-primary btn-big">Place Order &amp; Generate Bill</button>
  </div>
</form>
</c:otherwise>
</c:choose>
<jsp:include page="footer.jsp"/>
