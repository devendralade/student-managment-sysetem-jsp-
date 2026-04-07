package com.dev.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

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
	
	
	public static List<Student> getAllRecords(){
		List<Student> stdList = new ArrayList<Student>();
		
		try {
			Connection con = getConnection();
			
			PreparedStatement ps = con.prepareStatement("select * from student ");
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				Student s = new Student();
				
				
				s.setId(rs.getInt("id"));
				s.setName(rs.getString("name"));
				s.setEmail(rs.getString("email"));
				s.setGender(rs.getString("gender"));
				s.setCountry(rs.getString("country"));
				
				stdList.add(s);
				
				
			}
		}catch (Exception e) {

		e.printStackTrace();
		}
		return stdList;
	}
	
	public static Student getRecordById(int id ) {
		Student s = null ;
		try {
	Connection con = getConnection();
			
			PreparedStatement ps = con.prepareStatement("select * from student where id=? ");
			
			ps.setInt(1, id);
			
			ResultSet rs = ps.executeQuery();
			
			while(rs.next()) {
				 s = new Student();
				
				
				s.setId(rs.getInt("id"));
				s.setName(rs.getString("name"));
				s.setEmail(rs.getString("email"));
				s.setGender(rs.getString("gender"));
				s.setCountry(rs.getString("country"));
				
				
				
			}
		}catch (Exception e) {

		e.printStackTrace();
		}	
		
		return s;
		
	}
	
	
	public static int updateStudent(Student std) {
		int status = 0;
		try {
			Connection con = getConnection();
			PreparedStatement ps = con
					.prepareStatement("update student set name=? ,email=?,gender=?,country=? where id=?");

			ps.setString(1, std.getName());
			ps.setString(2, std.getEmail());
			ps.setString(3, std.getGender());
			ps.setString(4, std.getCountry());
			ps.setInt(5, std.getId());

			status = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}

	
	public static int deleteStudent(Student std) {
		int status = 0;
		try {
			Connection con = getConnection();
			PreparedStatement ps = con
					.prepareStatement("delete from student where id=?");

		
			ps.setInt(1, std.getId());

			status = ps.executeUpdate();
		} catch (Exception e) {
			e.printStackTrace();
		}
		return status;
	}
	
}
