package com.tap.DAO;

import java.util.List;

import com.tap.model.OrderTable;

public interface OrderTableDAO {

    int addOrder(OrderTable order);

    OrderTable getOrderById(int orderId);

    List<OrderTable> getAllOrders();

    List<OrderTable> getOrdersByUserId(int userId);

    void updateOrder(OrderTable order);

    void deleteOrder(int orderId);
}
