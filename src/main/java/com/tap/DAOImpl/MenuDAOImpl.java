package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Timestamp;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.MenuDAO;
import com.tap.model.Menu;
import com.tap.utility.DBConnection;

public class MenuDAOImpl implements MenuDAO{

    private static final String INSERT =
            "INSERT INTO Menu(RestaurantID, ItemName, Description, Price, IsAvailable, Category, CreatedAt, UpdatedAt, DeletedAt, ImagePath) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

    private static final String GET_BY_ID =
            "SELECT * FROM Menu WHERE MenuID = ?";

    private static final String GET_ALL =
            "SELECT * FROM Menu";

    private static final String GET_BY_RESTAURANT_ID =
            "SELECT * FROM Menu WHERE RestaurantID = ?";

    private static final String UPDATE =
            "UPDATE Menu SET RestaurantID=?, ItemName=?, Description=?, Price=?, IsAvailable=?, Category=?, CreatedAt=?, UpdatedAt=?, DeletedAt=?, ImagePath=? WHERE MenuID=?";

    private static final String DELETE =
            "DELETE FROM Menu WHERE MenuID=?";

    @Override
    public void addMenu(Menu menu) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(INSERT)) {

            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.isAvailable());
            ps.setString(6, menu.getCategory());

            ps.setTimestamp(7, Timestamp.valueOf(menu.getCreatedAt()));
            ps.setTimestamp(8, Timestamp.valueOf(menu.getUpdatedAt()));

            if(menu.getDeletedAt() != null) {
                ps.setTimestamp(9, Timestamp.valueOf(menu.getDeletedAt()));
            } else {
                ps.setNull(9, Types.TIMESTAMP);
            }
            
            ps.setString(10, menu.getImagePath());

            ps.executeUpdate();

            System.out.println("Menu Added Successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public Menu getMenuById(int menuId) {

        Menu menu = null;

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_BY_ID)) {

            ps.setInt(1, menuId);

            ResultSet rs = ps.executeQuery();

            if (rs.next()) {

                menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setCategory(rs.getString("Category"));
                menu.setImagePath(rs.getString("ImagePath"));

                Timestamp created = rs.getTimestamp("CreatedAt");
                Timestamp updated = rs.getTimestamp("UpdatedAt");
                Timestamp deleted = rs.getTimestamp("DeletedAt");

                if(created != null)
                    menu.setCreatedAt(created.toLocalDateTime());

                if(updated != null)
                    menu.setUpdatedAt(updated.toLocalDateTime());

                if(deleted != null)
                    menu.setDeletedAt(deleted.toLocalDateTime());
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menu;
    }

    @Override
    public List<Menu> getAllMenus() {

        List<Menu> menuList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_ALL)) {

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setCategory(rs.getString("Category"));
                menu.setImagePath(rs.getString("ImagePath"));

                Timestamp created = rs.getTimestamp("CreatedAt");
                Timestamp updated = rs.getTimestamp("UpdatedAt");
                Timestamp deleted = rs.getTimestamp("DeletedAt");

                if(created != null)
                    menu.setCreatedAt(created.toLocalDateTime());

                if(updated != null)
                    menu.setUpdatedAt(updated.toLocalDateTime());

                if(deleted != null)
                    menu.setDeletedAt(deleted.toLocalDateTime());

                menuList.add(menu);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public List<Menu> getMenusByRestaurantId(int restaurantId) {

        List<Menu> menuList = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(GET_BY_RESTAURANT_ID)) {

            ps.setInt(1, restaurantId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Menu menu = new Menu();

                menu.setMenuId(rs.getInt("MenuID"));
                menu.setRestaurantId(rs.getInt("RestaurantID"));
                menu.setItemName(rs.getString("ItemName"));
                menu.setDescription(rs.getString("Description"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailable(rs.getBoolean("IsAvailable"));
                menu.setCategory(rs.getString("Category"));
                menu.setImagePath(rs.getString("ImagePath"));

                Timestamp created = rs.getTimestamp("CreatedAt");
                Timestamp updated = rs.getTimestamp("UpdatedAt");
                Timestamp deleted = rs.getTimestamp("DeletedAt");

                if(created != null)
                    menu.setCreatedAt(created.toLocalDateTime());

                if(updated != null)
                    menu.setUpdatedAt(updated.toLocalDateTime());

                if(deleted != null)
                    menu.setDeletedAt(deleted.toLocalDateTime());

                menuList.add(menu);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return menuList;
    }

    @Override
    public void updateMenu(Menu menu) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(UPDATE)) {

            ps.setInt(1, menu.getRestaurantId());
            ps.setString(2, menu.getItemName());
            ps.setString(3, menu.getDescription());
            ps.setDouble(4, menu.getPrice());
            ps.setBoolean(5, menu.isAvailable());
            ps.setString(6, menu.getCategory());

            ps.setTimestamp(7, Timestamp.valueOf(menu.getCreatedAt()));
            ps.setTimestamp(8, Timestamp.valueOf(menu.getUpdatedAt()));

            if(menu.getDeletedAt() != null) {
                ps.setTimestamp(9, Timestamp.valueOf(menu.getDeletedAt()));
            } else {
                ps.setNull(9, Types.TIMESTAMP);
            }
            
            ps.setString(10, menu.getImagePath());

            ps.setInt(11, menu.getMenuId());

            ps.executeUpdate();

            System.out.println("Menu Updated Successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }

    @Override
    public void deleteMenu(int menuId) {

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(DELETE)) {

            ps.setInt(1, menuId);

            ps.executeUpdate();

            System.out.println("Menu Deleted Successfully");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
