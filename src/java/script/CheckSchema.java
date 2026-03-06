package script;

import java.sql.*;

public class CheckSchema {
    public static void main(String[] args) {
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_reservation", "root",
                    "root");
            DatabaseMetaData metaData = conn.getMetaData();
            System.out.println("--- TABLES ---");
            ResultSet tables = metaData.getTables(null, null, "%", new String[] { "TABLE" });
            while (tables.next()) {
                String tableName = tables.getString("TABLE_NAME");
                System.out.println("\nTABLE: " + tableName);
                ResultSet columns = metaData.getColumns(null, null, tableName, "%");
                while (columns.next()) {
                    System.out.println(
                            "  - " + columns.getString("COLUMN_NAME") + " : " + columns.getString("TYPE_NAME"));
                }
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
