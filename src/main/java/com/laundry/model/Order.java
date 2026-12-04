package com.laundry.model;

import java.sql.Date;
import java.util.ArrayList;
import java.util.List;

public class Order {
    public static final double GST_RATE = 18.0; 

    private int id, customerId;
    private String customerName, customerPhone, customerAddress, status, paymentStatus;
    private Date orderDate, deliveryDate;
    private double discountPercent;
    private List<OrderItem> items = new ArrayList<>();

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }
    public int getCustomerId() { return customerId; }
    public void setCustomerId(int customerId) { this.customerId = customerId; }
    public String getCustomerName() { return customerName; }
    public void setCustomerName(String n) { this.customerName = n; }
    public String getCustomerPhone() { return customerPhone; }
    public void setCustomerPhone(String p) { this.customerPhone = p; }
    public String getCustomerAddress() { return customerAddress; }
    public void setCustomerAddress(String a) { this.customerAddress = a; }
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
    public String getPaymentStatus() { return paymentStatus; }
    public void setPaymentStatus(String s) { this.paymentStatus = s; }
    public Date getOrderDate() { return orderDate; }
    public void setOrderDate(Date d) { this.orderDate = d; }
    public Date getDeliveryDate() { return deliveryDate; }
    public void setDeliveryDate(Date d) { this.deliveryDate = d; }
    public double getDiscountPercent() { return discountPercent; }
    public void setDiscountPercent(double d) { this.discountPercent = d; }
    public List<OrderItem> getItems() { return items; }
    public void setItems(List<OrderItem> items) { this.items = items; }

  
    public double getSubtotal() {
        double s = 0;
        for (OrderItem i : items) s += i.getAmount();
        return s;
    }
    public double getDiscountAmount() { return getSubtotal() * discountPercent / 100.0; }
    public double getTaxableAmount()  { return getSubtotal() - getDiscountAmount(); }
    public double getGstRate()        { return GST_RATE; }
    public double getGstAmount()      { return getTaxableAmount() * GST_RATE / 100.0; }
    public double getTotal()          { return getTaxableAmount() + getGstAmount(); }
    public int getTotalPieces() {
        int n = 0;
        for (OrderItem i : items) n += i.getQuantity();
        return n;
    }
}
