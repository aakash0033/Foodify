package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderTableDAO;
import com.tap.model.OrderTable;
import com.tap.utility.DBConnection;

public class OrderTableDAOImpl implements OrderTableDAO{

	 private static final String INSERT =
	            "INSERT INTO OrderTable(UserID, RestaurantID, OrderDate, TotalAmount, Status, PaymentMethod) VALUES(?,?,?,?,?,?)";

	    private static final String GET_BY_ID =
	            "SELECT * FROM OrderTable WHERE OrderID=?";

	    private static final String GET_ALL =
	            "SELECT * FROM OrderTable";

	    private static final String GET_BY_USER_ID =
	            "SELECT * FROM OrderTable WHERE UserID=?";

	    private static final String UPDATE =
	            "UPDATE OrderTable SET UserID=?, RestaurantID=?, OrderDate=?, TotalAmount=?, Status=?, PaymentMethod=? WHERE OrderID=?";

	    private static final String DELETE =
	            "DELETE FROM OrderTable WHERE OrderID=?";

	    @Override
	    public int addOrder(OrderTable order) {
	        int orderId = 0;
	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(INSERT, Statement.RETURN_GENERATED_KEYS)) {

	            ps.setInt(1, order.getUserId());
	            ps.setInt(2, order.getRestaurantId());
	            if (order.getOrderDate() != null) {
	                ps.setTimestamp(3, Timestamp.valueOf(order.getOrderDate()));
	            } else {
	                ps.setTimestamp(3, Timestamp.valueOf(java.time.LocalDateTime.now()));
	            }
	            ps.setDouble(4, order.getTotalAmount());
	            ps.setString(5, order.getStatus());
	            ps.setString(6, order.getPaymentMethod());

	            ps.executeUpdate();

	            System.out.println("Order Added Successfully");

	            ResultSet res = ps.getGeneratedKeys();
	            if(res.next()) {
	            	orderId = res.getInt(1);
	            }
	            
	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	        return orderId;
	    }

	    @Override
	    public OrderTable getOrderById(int orderId) {

	        OrderTable order = null;

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_BY_ID)) {

	            ps.setInt(1, orderId);

	            ResultSet rs = ps.executeQuery();

	            if(rs.next()) {

	                order = new OrderTable();

	                order.setOrderId(rs.getInt("OrderID"));
	                order.setUserId(rs.getInt("UserID"));
	                order.setRestaurantId(rs.getInt("RestaurantID"));
	                Timestamp ts = rs.getTimestamp("OrderDate");
	                if (ts != null) {
	                    order.setOrderDate(ts.toLocalDateTime());
	                }
	                order.setTotalAmount(rs.getDouble("TotalAmount"));
	                order.setStatus(rs.getString("Status"));
	                order.setPaymentMethod(rs.getString("PaymentMethod"));
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return order;
	    }

	    @Override
	    public List<OrderTable> getAllOrders() {

	        List<OrderTable> orderList = new ArrayList<>();

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_ALL)) {

	            ResultSet rs = ps.executeQuery();

	            while(rs.next()) {

	                OrderTable order = new OrderTable();

	                order.setOrderId(rs.getInt("OrderID"));
	                order.setUserId(rs.getInt("UserID"));
	                order.setRestaurantId(rs.getInt("RestaurantID"));
	                Timestamp ts = rs.getTimestamp("OrderDate");
	                if (ts != null) {
	                    order.setOrderDate(ts.toLocalDateTime());
	                }
	                order.setTotalAmount(rs.getDouble("TotalAmount"));
	                order.setStatus(rs.getString("Status"));
	                order.setPaymentMethod(rs.getString("PaymentMethod"));

	                orderList.add(order);
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return orderList;
	    }

	    @Override
	    public List<OrderTable> getOrdersByUserId(int userId) {

	        List<OrderTable> orderList = new ArrayList<>();

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_BY_USER_ID)) {

	            ps.setInt(1, userId);

	            ResultSet rs = ps.executeQuery();

	            while(rs.next()) {

	                OrderTable order = new OrderTable();

	                order.setOrderId(rs.getInt("OrderID"));
	                order.setUserId(rs.getInt("UserID"));
	                order.setRestaurantId(rs.getInt("RestaurantID"));
	                Timestamp ts = rs.getTimestamp("OrderDate");
	                if (ts != null) {
	                    order.setOrderDate(ts.toLocalDateTime());
	                }
	                order.setTotalAmount(rs.getDouble("TotalAmount"));
	                order.setStatus(rs.getString("Status"));
	                order.setPaymentMethod(rs.getString("PaymentMethod"));

	                orderList.add(order);
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return orderList;
	    }

	    @Override
	    public void updateOrder(OrderTable order) {

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(UPDATE)) {

	            ps.setInt(1, order.getUserId());
	            ps.setInt(2, order.getRestaurantId());
	            if (order.getOrderDate() != null) {
	                ps.setTimestamp(3, Timestamp.valueOf(order.getOrderDate()));
	            } else {
	                ps.setTimestamp(3, Timestamp.valueOf(java.time.LocalDateTime.now()));
	            }
	            ps.setDouble(4, order.getTotalAmount());
	            ps.setString(5, order.getStatus());
	            ps.setString(6, order.getPaymentMethod());
	            ps.setInt(7, order.getOrderId());

	            ps.executeUpdate();

	            System.out.println("Order Updated Successfully");

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	    }

	    @Override
	    public void deleteOrder(int orderId) {

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(DELETE)) {

	            ps.setInt(1, orderId);

	            ps.executeUpdate();

	            System.out.println("Order Deleted Successfully");

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	    }
}
