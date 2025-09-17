<%@page import="project.ConnectionProvider"%>
<%@page import="java.sql.*"%>
<%
String email = session.getAttribute("email").toString();
String id = request.getParameter("id");
String incdec = request.getParameter("quantity");

int price = 0;
int total = 0;
int quantity = 0;

try {
    Connection con = ConnectionProvider.getCon();
    Statement st = con.createStatement();
    ResultSet rs = st.executeQuery("select * from cart where email='" + email + "' and productId='" + id + "' and address is Null");

    if (rs.next()) {
        quantity = rs.getInt(3);
        price = rs.getInt(4);
        total = rs.getInt(5);

        if (quantity == 1 && incdec.equals("dec")) {
            response.sendRedirect("myCart.jsp?msg=notPossible");
        } else if (incdec.equals("dec")) {
            quantity--;
            total = total - price;
            st.executeUpdate("update cart set total=" + total + ", quantity=" + quantity + " where email='" + email + "' and productId='" + id + "' and address is Null");
            response.sendRedirect("myCart.jsp?msg=dec");
        } else {
            quantity++;
            total = total + price;
            st.executeUpdate("update cart set total=" + total + ", quantity=" + quantity + " where email='" + email + "' and productId='" + id + "' and address is Null");
            response.sendRedirect("myCart.jsp?msg=inc");
        }
    }
} catch (Exception e) {
    System.out.println(e);
}
%>
