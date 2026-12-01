package com.example.ccstudent;

import android.annotation.SuppressLint;
import android.os.StrictMode;
import android.util.Log;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class ConnectionClass {
    // Database credentials
    public static String ip = "80.65.208.158"; // Replace with your SQL Server IP
    public static String db = "lktechno_careerconnect";
    public static String un = "lktechno_careerconnect";
    public static String password = "lktechno@2024";

    @SuppressLint("NewApi")
    public Connection CONN() {
        StrictMode.ThreadPolicy policy = new StrictMode.ThreadPolicy.Builder().permitAll().build();
        StrictMode.setThreadPolicy(policy);
        Connection conn = null;
        String ConnURL = null;
        try {
            Class.forName("net.sourceforge.jtds.jdbc.Driver");
            // Using jTDS driver for SQL Server (same as EVoting)
            ConnURL = "jdbc:jtds:sqlserver://" + ip + ";" + "databaseName=" + db + ";user=" + un + ";password=" + password + ";";
            conn = DriverManager.getConnection(ConnURL);
        } catch (SQLException se) {
            Log.e("Connection Error", se.getMessage());
        } catch (ClassNotFoundException e) {
            Log.e("Driver Error", e.getMessage());
        } catch (Exception e) {
            Log.e("General Error", e.getMessage());
        }
        return conn;
    }
}
