// Golden capture: call a procedure on the IBM i with the native JDBC
// driver (the SSH user's own job, no password) and print what it returns:
// each OUT parameter, then each result set's columns (label, type,
// precision, scale) and rows, every value in [brackets] with its
// characters' code points in hexadecimal (UTF-16) so blanks show.
//
// Usage: java GldCall "CALL LIB.PROC(?, ?, ?)" value1 value2 ...
// (the values for the IN and INOUT markers, in order).
import java.sql.*;

public class GldCall {
  static String hex(String s) {
    StringBuilder b = new StringBuilder();
    for (char c : s.toCharArray()) b.append(String.format("%04X", (int) c));
    return b.toString();
  }

  static Connection connect() throws Exception {
    try {
      Class.forName("com.ibm.db2.jdbc.app.DB2Driver");
      return DriverManager.getConnection("jdbc:db2:*LOCAL");
    } catch (Exception e) {
      System.out.println("native driver: " + e);
      Class.forName("com.ibm.as400.access.AS400JDBCDriver");
      return DriverManager.getConnection("jdbc:as400://localhost;prompt=false", "*CURRENT", "*CURRENT");
    }
  }

  public static void main(String[] a) throws Exception {
    try (Connection c = connect(); CallableStatement cs = c.prepareCall(a[0])) {
      ParameterMetaData pm = cs.getParameterMetaData();
      int n = pm.getParameterCount(), k = 1;
      for (int i = 1; i <= n; i++) {
        int mode = pm.getParameterMode(i);
        System.out.println("parm " + i + " mode " + mode + " " + pm.getParameterTypeName(i)
            + "(" + pm.getPrecision(i) + "," + pm.getScale(i) + ")");
        if (mode != ParameterMetaData.parameterModeOut) cs.setString(i, k < a.length ? a[k++] : "");
        if (mode != ParameterMetaData.parameterModeIn) cs.registerOutParameter(i, pm.getParameterType(i));
      }
      boolean rs = cs.execute();
      for (int i = 1; i <= n; i++)
        if (pm.getParameterMode(i) != ParameterMetaData.parameterModeIn) {
          String v = cs.getString(i);
          System.out.println("out " + i + " [" + v + "]" + (v == null ? "" : " " + hex(v)));
        }
      int set = 0;
      while (true) {
        if (rs) {
          set++;
          try (ResultSet r = cs.getResultSet()) {
            ResultSetMetaData m = r.getMetaData();
            int cols = m.getColumnCount();
            System.out.println("result set " + set + ": " + cols + " columns");
            for (int i = 1; i <= cols; i++)
              System.out.println("  col " + i + " " + m.getColumnLabel(i) + " " + m.getColumnName(i) + " "
                  + m.getColumnTypeName(i) + "(" + m.getPrecision(i) + "," + m.getScale(i) + ") nullable "
                  + m.isNullable(i));
            int row = 0;
            while (r.next()) {
              row++;
              StringBuilder b = new StringBuilder("  row " + row + ":");
              for (int i = 1; i <= cols; i++) {
                String v = r.getString(i);
                b.append(" [").append(v).append("]");
                if (v != null && m.getColumnType(i) != Types.INTEGER && m.getColumnType(i) != Types.SMALLINT)
                  b.append(hex(v));
              }
              System.out.println(b);
            }
            System.out.println("  " + row + " rows");
          }
        } else if (cs.getUpdateCount() == -1) {
          break;
        }
        rs = cs.getMoreResults();
      }
      System.out.println("result sets " + set);
    }
  }
}
