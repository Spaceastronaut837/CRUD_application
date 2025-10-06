package utils;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
	private static final String URLNAME="jdbc:mysql://localhost:3306/examdb";
	private static final String DRIVERCLASS="com.mysql.cj.jdbc.Driver";
	private static final String USERNAME="root";
	private static final String PASSWORD="root";
	public static Connection getConnection()
	{
		Connection conn=null;
		try {
			Class.forName(DRIVERCLASS);
		} catch (ClassNotFoundException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		try {
			conn=DriverManager.getConnection(URLNAME,USERNAME,PASSWORD);
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(conn!=null)
		{
			System.out.println("Db connected "+conn);
		}else {
			System.out.println("Db not connected");
		}
		return conn;
	}
}
