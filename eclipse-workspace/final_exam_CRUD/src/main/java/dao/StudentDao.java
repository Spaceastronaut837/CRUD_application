package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;

import bean.studentBean;
import utils.DBConnection;

public class StudentDao {
	public int addStudent(studentBean bean) {
		Connection conn=DBConnection.getConnection();
		int rows_affected=0;
		try {
			PreparedStatement pstmt=conn.prepareStatement("INSERT INTO student (name,email,course,age) VALUES (?,?,?,?);");
			pstmt.setString(1, bean.getName());
			pstmt.setString(2, bean.getEmail());
			pstmt.setString(3, bean.getCourse());
			pstmt.setInt(4, bean.getAge());
			rows_affected=pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(rows_affected>0)
		{
			return rows_affected;
		}else {
			System.out.println("StudentDao insert query failed");
			return -1;
		}
	}
	public int updateStudent(studentBean bean,int id)
	{
		String updateQuery="update student set name=?,age=?,course=?,email=? where StudentID=?";
		Connection conn=DBConnection.getConnection();
		int rows_affected=0;
		PreparedStatement pstmt;
		try {
			pstmt = conn.prepareStatement(updateQuery);
			pstmt.setString(1, bean.getName());
			pstmt.setInt(2, bean.getAge());
			pstmt.setString(3, bean.getCourse());
			pstmt.setString(4, bean.getEmail());
			pstmt.setInt(5, id);
			rows_affected=pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(rows_affected>0)
		{
			System.out.println("Update query successful");
			return rows_affected;
		}else {
			System.out.println("StudentDao update query failed");
			return -1;
		}
	}
	public int deleteStudent(int id)
	{
		String query="DELETE FROM Student where StudentID=?";
		Connection conn=DBConnection.getConnection();
		int ra=0;
		try {
			PreparedStatement pstmt=conn.prepareStatement(query);
			pstmt.setInt(1, id);
			ra=pstmt.executeUpdate();
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		if(ra>0)
		{
			System.out.println("Delete query successful");
			return ra;
		}else {
			System.out.println("Delete query unsuccessful");
			return -1;
		}
	}
	public ArrayList<studentBean> getAllRecords(int col,int order)
	{
		Connection conn=null;
		conn=DBConnection.getConnection();
		ArrayList<studentBean> list=new ArrayList<studentBean>();
		String query=null;
		if(order==1)
		{
			query="select * from student order by ? asc";
		}else
		{
			query="select * from student order by ? desc";
		}
		try {
			PreparedStatement pstmt=conn.prepareStatement(query);
			pstmt.setInt(1, col);
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				studentBean bean2=new studentBean(rs.getInt(1), rs.getString(2), rs.getInt(3),rs.getString(4), rs.getString(5));
				list.add(bean2);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	public studentBean getStudentById(int id)
	{
		Connection conn=null;
		conn=DBConnection.getConnection();
		studentBean bean=null;
		String query="Select * from student where StudentID=?";
		try {
			PreparedStatement pstmt=conn.prepareStatement(query);
			pstmt.setInt(1, id);
			ResultSet rs=pstmt.executeQuery();
			if(rs.next())
			{
				bean=new studentBean(rs.getInt(1), rs.getString(2),rs.getInt(3), rs.getString(4), rs.getString(5));
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
			return bean;
	}
	public ArrayList<studentBean> getByName(String searchBarEntry)
	{
		Connection conn=null;
		conn=DBConnection.getConnection();
		ArrayList<studentBean> list=new ArrayList<studentBean>();
		studentBean bean=null;
		String query="Select * from student where Name like ?";
		PreparedStatement pstmt;
		try {
			pstmt = conn.prepareStatement(query);
			pstmt.setString(1, "%" + searchBarEntry + "%");
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				bean=new studentBean(rs.getInt(1), rs.getString(2),rs.getInt(3), rs.getString(4), rs.getString(5));
				list.add(bean);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
	public ArrayList<studentBean> getByEmail(String searchBarEntry)
	{
		Connection conn=null;
		conn=DBConnection.getConnection();
		ArrayList<studentBean> list=new ArrayList<studentBean>();
		studentBean bean=null;
		String query="Select * from student where email like ?";
		PreparedStatement pstmt;
		try {
			pstmt = conn.prepareStatement(query);
			pstmt.setString(1, "%" + searchBarEntry + "%");
			ResultSet rs=pstmt.executeQuery();
			while(rs.next())
			{
				bean=new studentBean(rs.getInt(1), rs.getString(2),rs.getInt(3), rs.getString(4), rs.getString(5));
				list.add(bean);
			}
		} catch (SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
		return list;
	}
}
