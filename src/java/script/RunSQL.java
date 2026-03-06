package script;

import java.sql.*;
import java.nio.file.Files;
import java.nio.file.Paths;

public class RunSQL {
    public static void main(String[] args) {
        if (args.length == 0) {
            System.out.println("No file provided.");
            return;
        }
        try {
            String sql = new String(Files.readAllBytes(Paths.get(args[0])));
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/hotel_reservation", "root",
                    "root");
            Statement stmt = conn.createStatement();

            // Very simple split by semicolon (not robust for all SQL, but fine for simple
            // schema)
            String[] commands = sql.split(";");
            for (String command : commands) {
                if (command.trim().length() > 0) {
                    stmt.execute(command);
                    System.out.println("Executed: " + command.trim().split("\n")[0] + "...");
                }
            }
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
