// Decompiled by Jad v1.5.8g. Copyright 2001 Pavel Kouznetsov.
// Jad home page: http://www.kpdus.com/jad.html
// Decompiler options: packimports(3) 
// Source File Name:   CloudDB.java

package db;

import java.sql.*;

public class CloudDB
{

    public CloudDB()
    {
    }

    public Connection getConnection()
        throws Exception
    {
        Class.forName("com.mysql.jdbc.Driver");
        String sqlcon = "jdbc:mysql://localhost:3306/cloudcomputing";
        con = DriverManager.getConnection(sqlcon, "root", "root");
        return con;
    }

    public int insertQuery(String sql)
        throws Exception
    {
        i = 0;
        getConnection();
        stmt = con.createStatement();
        i = stmt.executeUpdate(sql);
        closeConnection();
        return i;
    }

    public int updateQuery(String sql)
        throws Exception
    {
        i = 0;
        getConnection();
        stmt = con.createStatement();
        i = stmt.executeUpdate(sql);
        closeConnection();
        return i;
    }

    public ResultSet selectQuery(String sql)
        throws Exception
    {
        ResultSet rs = null;
        getConnection();
        stmt = con.createStatement();
        rs = stmt.executeQuery(sql);
        return rs;
    }

    public void closeConnection()
        throws Exception
    {
        con.close();
    }

    private Connection con;
    private Statement stmt;
    private int i;
}
