import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.Statement;

public class AlterGuestsTable {
    public static void main(String[] args) {
        String url = "jdbc:mysql://localhost:3306/hotel";
        String user = "root";
        String password = "root";

        String alterTableSQL = "ALTER TABLE guests ADD COLUMN IF NOT EXISTS password VARCHAR(255) NOT NULL DEFAULT 'password';";

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(url, user, password);
                    Statement stmt = conn.createStatement()) {

                stmt.execute(alterTableSQL);
                System.out.println("Column 'password' added to 'guests' table successfully!");
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
