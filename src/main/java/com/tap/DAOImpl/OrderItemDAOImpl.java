package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.OrderItemDAO;
import com.tap.model.OrderItem;
import com.tap.utility.DBConnection;

public class OrderItemDAOImpl implements OrderItemDAO{

	 static final String INSERT =
	            "INSERT INTO OrderItem(OrderID, MenuID, Quantity, ItemTotal) VALUES(?,?,?,?)";

	    private static final String GET_BY_ID =
	            "SELECT * FROM OrderItem WHERE OrderItemID=?";

	    private static final String GET_ALL =
	            "SELECT * FROM OrderItem";

	    private static final String GET_BY_ORDER_ID =
	            "SELECT * FROM OrderItem WHERE OrderID=?";

	    private static final String UPDATE =
	            "UPDATE OrderItem SET OrderID=?, MenuID=?, Quantity=?, ItemTotal=? WHERE OrderItemID=?";

	    private static final String DELETE =
	            "DELETE FROM OrderItem WHERE OrderItemID=?";

	    @Override
	    public void addOrderItem(OrderItem orderItem) {

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(INSERT)) {

	            ps.setInt(1, orderItem.getOrderId());
	            ps.setInt(2, orderItem.getMenuId());
	            ps.setInt(3, orderItem.getQuantity());
	            ps.setDouble(4, orderItem.getItemTotal());

	            ps.executeUpdate();

	            System.out.println("Order Item Added Successfully");

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	    }

	    @Override
	    public OrderItem getOrderItemById(int orderItemId) {

	        OrderItem item = null;

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_BY_ID)) {

	            ps.setInt(1, orderItemId);

	            ResultSet rs = ps.executeQuery();

	            if(rs.next()) {

	                item = new OrderItem();

	                item.setOrderItemId(rs.getInt("OrderItemID"));
	                item.setOrderId(rs.getInt("OrderID"));
	                item.setMenuId(rs.getInt("MenuID"));
	                item.setQuantity(rs.getInt("Quantity"));
	                item.setItemTotal(rs.getDouble("ItemTotal"));
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return item;
	    }

	    @Override
	    public List<OrderItem> getAllOrderItems() {

	        List<OrderItem> itemList = new ArrayList<>();

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_ALL)) {

	            ResultSet rs = ps.executeQuery();

	            while(rs.next()) {

	                OrderItem item = new OrderItem();

	                item.setOrderItemId(rs.getInt("OrderItemID"));
	                item.setOrderId(rs.getInt("OrderID"));
	                item.setMenuId(rs.getInt("MenuID"));
	                item.setQuantity(rs.getInt("Quantity"));
	                item.setItemTotal(rs.getDouble("ItemTotal"));

	                itemList.add(item);
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return itemList;
	    }

	    @Override
	    public List<OrderItem> getOrderItemsByOrderId(int orderId) {

	        List<OrderItem> itemList = new ArrayList<>();

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(GET_BY_ORDER_ID)) {

	            ps.setInt(1, orderId);

	            ResultSet rs = ps.executeQuery();

	            while(rs.next()) {

	                OrderItem item = new OrderItem();

	                item.setOrderItemId(rs.getInt("OrderItemID"));
	                item.setOrderId(rs.getInt("OrderID"));
	                item.setMenuId(rs.getInt("MenuID"));
	                item.setQuantity(rs.getInt("Quantity"));
	                item.setItemTotal(rs.getDouble("ItemTotal"));

	                itemList.add(item);
	            }

	        } catch(Exception e) {
	            e.printStackTrace();
	        }

	        return itemList;
	    }

	    @Override
	    public void updateOrderItem(OrderItem orderItem) {

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(UPDATE)) {

	            ps.setInt(1, orderItem.getOrderId());
	            ps.setInt(2, orderItem.getMenuId());
	            ps.setInt(3, orderItem.getQuantity());
	            ps.setDouble(4, orderItem.getItemTotal());
	            ps.setInt(5, orderItem.getOrderItemId());

	            ps.executeUpdate();

	            System.out.println("Order Item Updated Successfully");

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	    }

	    @Override
	    public void deleteOrderItem(int orderItemId) {

	        try(Connection con = DBConnection.getConnection();
	            PreparedStatement ps = con.prepareStatement(DELETE)) {

	            ps.setInt(1, orderItemId);

	            ps.executeUpdate();

	            System.out.println("Order Item Deleted Successfully");

	        } catch(Exception e) {
	            e.printStackTrace();
	        }
	    }
}
