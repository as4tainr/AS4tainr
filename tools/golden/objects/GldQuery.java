// Golden capture: run the query in a file on the IBM i with the native
// JDBC driver (the SSH user's own job, no password) and print its columns
// (label, type, precision, scale) and rows, each value in [brackets].
//
// Usage: java GldQuery query.sql
import java.sql.*;

public class GldQuery {
  public static void main(String[] a) throws Exception {
    String q = new String(java.nio.file.Files.readAllBytes(java.nio.file.Paths.get(a[0])), "ISO-8859-1").trim();
    Connection c;
    try {
      Class.forName("com.ibm.db2.jdbc.app.DB2Driver");
      c = DriverManager.getConnection("jdbc:db2:*LOCAL");
    } catch (Exception e) {
      Class.forName("com.ibm.as400.access.AS400JDBCDriver");
      c = DriverManager.getConnection("jdbc:as400://localhost;prompt=false", "*CURRENT", "*CURRENT");
    }
    try (Statement s = c.createStatement(); ResultSet r = s.executeQuery(q)) {
      ResultSetMetaData m = r.getMetaData();
      int cols = m.getColumnCount();
      for (int i = 1; i <= cols; i++)
        System.out.println("col " + i + " " + m.getColumnLabel(i) + " " + m.getColumnTypeName(i) + "("
            + m.getPrecision(i) + "," + m.getScale(i) + ")");
      int row = 0;
      while (r.next()) {
        row++;
        StringBuilder b = new StringBuilder("row " + row + ":");
        for (int i = 1; i <= cols; i++) b.append(" [").append(r.getString(i)).append("]");
        System.out.println(b);
      }
      System.out.println(row + " rows");
    } catch (SQLException e) {
      System.out.println("SQLSTATE " + e.getSQLState() + " " + e.getErrorCode() + " " + e.getMessage());
    }
    c.close();
  }
}
