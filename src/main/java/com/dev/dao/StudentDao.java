package com.dev.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import com.dev.model.Student;

public class StudentDao {

	static Connection con = null;

	public static Connection getConnection() {

		try {
			Class.forName("com.mysql.cj.jdbc.Driver");
			con = DriverManager.getConnection("jdbc:mysql://localhost:3306/jspdb", "root", "root");
			System.out.println(con);
		} catch (Exception e) {
			e.printStackTrace();
		}
		return con;
	}

	public static int inserRecord(Student std) {
		int status = 0;
		try {
			Connection con = getConnection();
			PreparedStatement ps = con
					.prepareStatement("insert into student (name,email,gender,country)values(?,?,?,?)");

			ps.setString(1, std.getName());
			ps.setString(2, std.getEmail());
			ps.setString(3, std.getGender());
			ps.setString(4, std.getCountry());

			status = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

}
