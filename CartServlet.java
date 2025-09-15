package com.ecommerce.servlet;

import com.ecommerce.util.DBConnection;
import java.io.IOException;
import java.sql.*;
import javax.servlet.*;
import javax.servlet.http.*;

public class CartServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession();
        Integer userId = (Integer) session.getAttribute("userId");

        if (userId == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        int productId = Integer.parseInt(request.getParameter("productId"));
        int quantity = Integer.parseInt(request.getParameter("quantity"));

        try {
            Connection con = DBConnection.getConnection();

            // Check if already in cart
            PreparedStatement ps = con.prepareStatement(
                "SELECT * FROM cart WHERE user_id=? AND product_id=?"
            );
            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                // Update quantity
                PreparedStatement ps2 = con.prepareStatement(
                    "UPDATE cart SET quantity=quantity+? WHERE user_id=? AND product_id=?"
                );
                ps2.setInt(1, quantity);
                ps2.setInt(2, userId);
                ps2.setInt(3, productId);
                ps2.executeUpdate();
            } else {
                // Insert new row
                PreparedStatement ps2 = con.prepareStatement(
                    "INSERT INTO cart(user_id,product_id,quantity) VALUES(?,?,?)"
                );
                ps2.setInt(1, userId);
                ps2.setInt(2, productId);
                ps2.setInt(3, quantity);
                ps2.executeUpdate();
            }

            response.sendRedirect("cart.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
