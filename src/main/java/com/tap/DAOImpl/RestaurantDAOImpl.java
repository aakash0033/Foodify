package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.RestaurantDAO;
import com.tap.model.Restaurant;
import com.tap.utility.DBConnection;

public class RestaurantDAOImpl implements RestaurantDAO{

    private static final String INSERT =
            "INSERT INTO Restaurant(Name,CuisineType,DeliveryTime,Address,AdminUserID,Rating,IsActive,ImagePath) VALUES(?,?,?,?,?,?,?,?)";

    private static final String SELECT_BY_ID =
            "SELECT * FROM Restaurant WHERE RestaurantID=?";

    private static final String SELECT_ALL =
            "SELECT * FROM Restaurant";

    private static final String UPDATE =
            "UPDATE Restaurant SET Name=?,CuisineType=?,DeliveryTime=?,Address=?,AdminUserID=?,Rating=?,IsActive=?,ImagePath=? WHERE RestaurantID=?";

    private static final String DELETE =
            "DELETE FROM Restaurant WHERE RestaurantID=?";

    @Override
    public void addRestaurant(Restaurant r) {

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(INSERT)) {

            ps.setString(1, r.getName());
            ps.setString(2, r.getCuisineType());
            ps.setInt(3, r.getDeliveryTime());
            ps.setString(4, r.getAddress());
            ps.setInt(5, r.getAdminUserId());
            ps.setDouble(6, r.getRating());
            ps.setBoolean(7, r.isActive());
            ps.setString(8, r.getImagePath());

            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Restaurant getRestaurantById(int id) {

        Restaurant r = null;

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(SELECT_BY_ID)) {

            ps.setInt(1, id);

            ResultSet rs = ps.executeQuery();

            if(rs.next()) {

                r = new Restaurant(
                        rs.getInt("RestaurantID"),
                        rs.getString("Name"),
                        rs.getString("CuisineType"),
                        rs.getInt("DeliveryTime"),
                        rs.getString("Address"),
                        rs.getInt("AdminUserID"),
                        rs.getDouble("Rating"),
                        rs.getBoolean("IsActive"),
                        rs.getString("ImagePath")
                );
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return r;
    }

    @Override
    public List<Restaurant> getAllRestaurants() {

        List<Restaurant> list = new ArrayList<>();

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(SELECT_ALL)) {

            ResultSet rs = ps.executeQuery();

            while(rs.next()) {

                list.add(new Restaurant(
                        rs.getInt("RestaurantID"),
                        rs.getString("Name"),
                        rs.getString("CuisineType"),
                        rs.getInt("DeliveryTime"),
                        rs.getString("Address"),
                        rs.getInt("AdminUserID"),
                        rs.getDouble("Rating"),
                        rs.getBoolean("IsActive"),
                        rs.getString("ImagePath")
                ));
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        return list;
    }

    @Override
    public void updateRestaurant(Restaurant r) {

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(UPDATE)) {

            ps.setString(1, r.getName());
            ps.setString(2, r.getCuisineType());
            ps.setInt(3, r.getDeliveryTime());
            ps.setString(4, r.getAddress());
            ps.setInt(5, r.getAdminUserId());
            ps.setDouble(6, r.getRating());
            ps.setBoolean(7, r.isActive());
            ps.setString(8, r.getImagePath());
            ps.setInt(9, r.getRestaurantId());

            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteRestaurant(int id) {

        try(Connection con = DBConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, id);

            ps.executeUpdate();

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
