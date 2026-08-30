package com.tap.DAOImpl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

import com.tap.DAO.UserDAO;
import com.tap.model.User;
import com.tap.utility.DBConnection;

public class UserDAOImpl implements UserDAO{

	private static final String INSERT_QUERRY = "INSERT INTO  user(userName,email,password,address,role,createdDate,lastLoginDate)"
			+ "VALUES (?, ?, ?, ?, ?, ?, ?)";
	private static final String GET_QUERRY = "SELECT * FROM user WHERE userId = ?";


	private static final String GET_ALL_USER = "SELECT * FROM user";

	@Override
	public int addUser(User user) {

		Connection connection = DBConnection.getConnection();

		try {

			PreparedStatement pstmt = connection.prepareStatement(INSERT_QUERRY);

			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getEmail());
			pstmt.setString(3, user.getPassword());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getRole());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			pstmt.setTimestamp(7, new Timestamp(System.currentTimeMillis()));

			int i = pstmt.executeUpdate();
			return i;

		} catch (SQLException e) {
			e.printStackTrace();
		}
		return 0;
	}

	@Override
	public User getUser(int userId) {

		User user = null;
		Connection connection = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = connection.prepareStatement(GET_QUERRY);
			pstmt.setInt(1, userId);

			ResultSet res = pstmt.executeQuery();	        

			while(res.next()) {

				int id = res.getInt("userId");
				String userName = res.getString("userName");
				String email = res.getString("email");
				String password = res.getString("password");
				String address = res.getString("address");
				String role = res.getString("role");
				Timestamp  createdDate = res.getTimestamp("createdDate");
				Timestamp  lastLoginDate = res.getTimestamp("lastLoginDate");

				user = new User(id, userName,email,password,address, role, createdDate, lastLoginDate);
			}

		} catch (SQLException e) {
			e.printStackTrace();
		}

		return user;
	}

	@Override
	public void updateUser(User user) {

		String UPDATE_USER = "UPDATE user SET userName = ?, password = ?, email = ?, address = ?, role = ?, lastLoginDate = ? WHERE userId = ?";

		Connection connection = DBConnection.getConnection();

		try {
			PreparedStatement pstmt = connection.prepareStatement(UPDATE_USER);

			pstmt.setString(1, user.getUserName());
			pstmt.setString(2, user.getPassword());
			pstmt.setString(3, user.getEmail());
			pstmt.setString(4, user.getAddress());
			pstmt.setString(5, user.getRole());
			pstmt.setTimestamp(6, new Timestamp(System.currentTimeMillis()));
			pstmt.setInt(7,user.getUserId());

			int i = pstmt.executeUpdate();
			System.out.println(i);

		} catch (SQLException e) {
			e.printStackTrace();
		}			
	}

	@Override
	public void deleteUser(int userId) {

		String DELETE_USER = "DELETE FROM user WHERE userId = ? ";
		
		Connection connection = DBConnection.getConnection();
		try {
			
			PreparedStatement pstmt = connection.prepareStatement(DELETE_USER);
		
			pstmt.setInt(1,userId);
			int i = pstmt.executeUpdate();
			System.out.println(i);
		
			User user = new User();		
		} catch (SQLException e) {
			e.printStackTrace();
		}
	}

	@Override
	public List<User> getAllUser() {


		ArrayList<User> list = new ArrayList<User>();

		Connection connection = DBConnection.getConnection();
		try {

			Statement stmt = connection.createStatement();
			ResultSet res = stmt.executeQuery(GET_ALL_USER);


			while(res.next()) {
				User user = extractUserFromResultSet(res);
				list.add(user);
			}


		} catch (SQLException e) {
			e.printStackTrace();
		}
		return list;

	}

	public static User  extractUserFromResultSet(ResultSet res) throws SQLException{


		int id = res.getInt("userId");
		String userName = res.getString("userName");
		String email = res.getString("email");
		String password = res.getString("password");
		String address = res.getString("address");
		String role = res.getString("role");
		Timestamp  createdDate = res.getTimestamp("createdDate");
		Timestamp  lastLoginDate = res.getTimestamp("lastLoginDate");

		User user = new User(id, userName,email,password,address, role, createdDate, lastLoginDate);
		return user;
	}
	
	public User getUserByUserName(String username) {
		String sql = "SELECT * FROM User WHERE userName = ?";
		
		try(Connection con = DBConnection.getConnection();
				PreparedStatement pstmt = con.prepareStatement(sql)){
			
			pstmt.setString(1, username);
			ResultSet rs = pstmt.executeQuery();
			
			if(rs.next()) {
				User user = new User();
				user.setUserId(rs.getInt("UserId"));
				user.setUserName(rs.getString("userName"));
				user.setEmail(rs.getString("email"));
				user.setPassword(rs.getString("password"));
				user.setAddress(rs.getString("address"));
				user.setRole(rs.getString("role"));
				return user;
			}
		} catch (SQLException e) {
			e.printStackTrace();
		}
		return null;
		
	}

}
