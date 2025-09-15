package com.ecommerce.servlet;

import com.ecommerce.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class OrderServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        try {
            Connection con = DBConnection.getConnection();
            
            // Calculate total
            PreparedStatement ps1 = con.prepareStatement(
                "SELECT c.product_id, c.quantity, p.price FROM cart c JOIN products p ON c.product_id=p.id WHERE c.user_id=?"
            );
            ps1.setInt(1, userId);
            ResultSet rs = ps1.executeQuery();

            double total = 0;
            while (rs.next()) {
                total += rs.getInt("quantity") * rs.getDouble("price");
            }

            // Insert order
            PreparedStatement ps2 = con.prepareStatement(
                "INSERT INTO orders(user_id,total) VALUES(?,?)", Statement.RETURN_GENERATED_KEYS
            );
            ps2.setInt(1, userId);
            ps2.setDouble(2, total);
            ps2.executeUpdate();

            ResultSet rsKey = ps2.getGeneratedKeys();
            int orderId = 0;
            if (rsKey.next()) {
                orderId = rsKey.getInt(1);
            }

            // Insert order items
            rs.beforeFirst();
            ps1.setInt(1, userId);
            rs = ps1.executeQuery();
            while (rs.next()) {
                PreparedStatement ps3 = con.prepareStatement(
                    "INSERT INTO order_items(order_id,product_id,quantity,price) VALUES(?,?,?,?)"
                );
                ps3.setInt(1, orderId);
                ps3.setInt(2, rs.getInt("product_id"));
                ps3.setInt(3, rs.getInt("quantity"));
                ps3.setDouble(4, rs.getDouble("price"));
                ps3.executeUpdate();
            }

            // Clear cart
            PreparedStatement ps4 = con.prepareStatement("DELETE FROM cart WHERE user_id=?");
            ps4.setInt(1, userId);
            ps4.executeUpdate();

            response.sendRedirect("orders.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
