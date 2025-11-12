package com.online.jdbc.dao;

import java.sql.*;
import java.util.*;

import com.online.jdbc.dto.ResultDto;
import com.online.jdbc.util.DBUtil;

public class ResultDao {
	   // Method to fetch results for a specific student and exam
    public List<ResultDto> getResultsByStudentAndExam(String studentId, String examId) {
        List<ResultDto> results =  new ArrayList<ResultDto>();
        String query = "SELECT * FROM Results WHERE STUDID = ? AND EXAMID = ?";
        Connection conn = null;
        PreparedStatement psmt = null;
        ResultSet rs = null;

        try {
            // Get the database connection
            conn = DBUtil.connect();
            psmt = conn.prepareStatement(query);
            psmt.setString(1, studentId);
            psmt.setString(2, examId);

            // Execute the query
            rs = psmt.executeQuery();

            // Process the result set
            while (rs.next()) {
                ResultDto result = new ResultDto();
                result.setTestId(rs.getString("TESTID"));
                result.setStudentId(rs.getString("STUDID"));
                result.setExamId(rs.getString("EXAMID"));
                result.setRightAnswers(rs.getString("RIGHT"));
                result.setWrongAnswers(rs.getString("WRONG"));
                result.setExamDate(rs.getDate("EDATE"));
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the resources
            
        }
        return results;
    }
    
    public List<ResultDto> getAllExamsResult() {
        List<ResultDto> results =  new ArrayList<ResultDto>();
        String query = "SELECT * FROM Results ORDER BY TO_NUMBER(testid)";
        Connection conn = null;
        PreparedStatement psmt = null;
        ResultSet rs = null;

        try {
            // Get the database connection
            conn = DBUtil.connect();
            psmt = conn.prepareStatement(query);
            // Execute the query
            rs = psmt.executeQuery();

            // Process the result set
            while (rs.next()) {
                ResultDto result = new ResultDto();
                result.setTestId(rs.getString("TESTID"));
                result.setStudentId(rs.getString("STUDID"));
                result.setExamId(rs.getString("EXAMID"));
                result.setRightAnswers(rs.getString("RIGHT"));
                result.setWrongAnswers(rs.getString("WRONG"));
                result.setExamDate(rs.getDate("EDATE"));
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the resources
            
        }
        return results;
    }
    public List<ResultDto> getResultsByStudent(String studentId) {
        List<ResultDto> results =  new ArrayList<ResultDto>();
        String query = "SELECT * FROM Results WHERE STUDID = ?";
        Connection conn = null;
        PreparedStatement psmt = null;
        ResultSet rs = null;

        try {
            // Get the database connection
            conn = DBUtil.connect();
            psmt = conn.prepareStatement(query);
            psmt.setString(1, studentId);

            // Execute the query
            rs = psmt.executeQuery();

            // Process the result set
            while (rs.next()) {
                ResultDto result = new ResultDto();
                result.setTestId(rs.getString("TESTID"));
                result.setStudentId(rs.getString("STUDID"));
                result.setExamId(rs.getString("EXAMID"));
                result.setRightAnswers(rs.getString("RIGHT"));
                result.setWrongAnswers(rs.getString("WRONG"));
                result.setExamDate(rs.getDate("EDATE"));
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the resources
            
        }
        return results;
    }
    
    
    public List<ResultDto> getResultsByExam(String examId) {
        List<ResultDto> results =  new ArrayList<ResultDto>();
        String query = "SELECT * FROM Results WHERE EXAMID = ?";
        Connection conn = null;
        PreparedStatement psmt = null;
        ResultSet rs = null;

        try {
            // Get the database connection
            conn = DBUtil.connect();
            psmt = conn.prepareStatement(query);
           
            psmt.setString(1, examId);

            // Execute the query
            rs = psmt.executeQuery();

            // Process the result set
            while (rs.next()) {
                ResultDto result = new ResultDto();
                result.setTestId(rs.getString("TESTID"));
                result.setStudentId(rs.getString("STUDID"));
                result.setExamId(rs.getString("EXAMID"));
                result.setRightAnswers(rs.getString("RIGHT"));
                result.setWrongAnswers(rs.getString("WRONG"));
                result.setExamDate(rs.getDate("EDATE"));
                results.add(result);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        } finally {
            // Close the resources
            
        }
        return results;
    }

    // Method to insert a new result into the database
    public boolean insertResult(ResultDto result) {
        String query = "INSERT INTO Results (TESTID, STUDID, EXAMID, RIGHT, WRONG, EDATE) VALUES (sq.nextval, ?, ?, ?, ?,sysdate)";
        Connection conn = null;
        PreparedStatement psmt = null;

        try {
            // Get the database connection
            conn = DBUtil.connect();
            psmt = conn.prepareStatement(query);
            psmt.setString(1, result.getStudentId());
            psmt.setString(2, result.getExamId());
            psmt.setString(3, result.getRightAnswers());
            psmt.setString(4, result.getWrongAnswers());
//            psmt.setDate(5, new java.sql.Date(result.getExamDate().getTime()));

            int rowsInserted = psmt.executeUpdate();
            System.out.println("result insert successfully");
            return rowsInserted > 0;  // Returns true if at least one row was inserted
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        } finally {
            // Close the resources
        }
    }
}
