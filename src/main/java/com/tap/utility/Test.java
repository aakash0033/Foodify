package com.tap.utility;
import java.util.List;
import com.tap.utility.Test;
import com.tap.DAOImpl.RestaurantDAOImpl;
import com.tap.model.Restaurant;

public class Test {

	public static void main(String[] args) {






		        RestaurantDAOImpl dao = new RestaurantDAOImpl();

		        // ===========================
		        // 1. ADD RESTAURANT
		        // ===========================
		        Restaurant restaurant = new Restaurant();

		        restaurant.setName("Paradise Biryani");
		        restaurant.setCuisineType("Hyderabadi");
		        restaurant.setDeliveryTime(35);
		        restaurant.setAddress("Hyderabad");
		        restaurant.setAdminUserId(1);      // User with ID = 1 should exist
		        restaurant.setRating(4.7);
		        restaurant.setActive(true);

		        dao.addRestaurant(restaurant);

		        System.out.println("Restaurant Added Successfully");

		        // ===========================
		        // 2. GET RESTAURANT BY ID
		        // ===========================
		        System.out.println("\n========== GET RESTAURANT BY ID ==========");

		        Restaurant r = dao.getRestaurantById(1);

		        if (r != null) {
		            printRestaurant(r);
		        } else {
		            System.out.println("Restaurant not found.");
		        }

		        // ===========================
		        // 3. GET ALL RESTAURANTS
		        // ===========================
		        System.out.println("\n========== GET ALL RESTAURANTS ==========");

		        List<Restaurant> restaurants = dao.getAllRestaurants();

		        for (Restaurant res : restaurants) {
		            printRestaurant(res);
		            System.out.println("------------------------------------");
		        }

		        // ===========================
		        // 4. UPDATE RESTAURANT
		        // ===========================
		        System.out.println("\n========== UPDATE RESTAURANT ==========");

		        Restaurant updateRestaurant = dao.getRestaurantById(1);

		        if (updateRestaurant != null) {

		            updateRestaurant.setName("Meghana Foods");
		            updateRestaurant.setCuisineType("South Indian");
		            updateRestaurant.setDeliveryTime(25);
		            updateRestaurant.setAddress("Bangalore");
		            updateRestaurant.setAdminUserId(1);
		            updateRestaurant.setRating(4.9);
		            updateRestaurant.setActive(true);

		            dao.updateRestaurant(updateRestaurant);

		            System.out.println("Restaurant Updated Successfully");
		        }

		        // ===========================
		        // 5. GET UPDATED RESTAURANT
		        // ===========================
		        System.out.println("\n========== UPDATED RESTAURANT ==========");

		        Restaurant updated = dao.getRestaurantById(1);

		        if (updated != null) {
		            printRestaurant(updated);
		        }

		        // ===========================
		        // 6. DELETE RESTAURANT
		        // ===========================
		        System.out.println("\n========== DELETE RESTAURANT ==========");

		        dao.deleteRestaurant(1);

		        // ===========================
		        // 7. VERIFY DELETE
		        // ===========================
		        System.out.println("\n========== VERIFY DELETE ==========");

		        Restaurant deleted = dao.getRestaurantById(1);

		        if (deleted == null) {
		            System.out.println("Restaurant Deleted Successfully.");
		        } else {
		            System.out.println("Delete Failed.");
		        }
		    }

		    private static void printRestaurant(Restaurant r) {

		        System.out.println("Restaurant ID : " + r.getRestaurantId());
		        System.out.println("Name          : " + r.getName());
		        System.out.println("Cuisine Type  : " + r.getCuisineType());
		        System.out.println("Delivery Time : " + r.getDeliveryTime());
		        System.out.println("Address       : " + r.getAddress());
		        System.out.println("Admin User ID : " + r.getAdminUserId());
		        System.out.println("Rating        : " + r.getRating());
		        System.out.println("Active        : " + r.isActive());
		    }
		
	

}
