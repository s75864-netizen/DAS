package controller;

import dao.OrderDAO;
import javax.servlet.*;
import javax.servlet.http.*;
import javax.servlet.annotation.WebServlet;
import java.io.IOException;
import java.sql.SQLException;
import java.util.*;

@WebServlet("/PlaceOrderServlet")
public class PlaceOrderServlet extends HttpServlet {
    
    private OrderDAO orderDAO = new OrderDAO();
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("userID") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        int userID = (int) session.getAttribute("userID");
        String orderIDParam = request.getParameter("orderID");
        String paymentMethod = request.getParameter("paymentMethod");
        
        // VALIDATE
        if (orderIDParam == null || orderIDParam.isEmpty()) {
            response.sendRedirect("cart.jsp?error=Missing order ID");
            return;
        }
        
        if (paymentMethod == null || paymentMethod.isEmpty()) {
            response.sendRedirect("payment.jsp?orderID=" + orderIDParam + "&error=Please select a payment method");
            return;
        }
        
        try {
            int orderID = Integer.parseInt(orderIDParam);
            
            // Update payment method in database
            orderDAO.updatePaymentMethod(orderID, userID, paymentMethod);
            
            // Redirect based on payment method
            if ("Cash".equalsIgnoreCase(paymentMethod)) {
                // CASH - terus ke success page
                response.sendRedirect("orderSuccess.jsp?orderID=" + orderID + 
                                     "&paymentMethod=Cash&paymentStatus=Pending");
            } else {
                // ONLINE BANKING - update to Paid, then success
                orderDAO.updatePaymentStatus(orderID, "Paid");
                orderDAO.updateOrderStatus(orderID, "Processing");
                
                response.sendRedirect("orderSuccess.jsp?orderID=" + orderID + 
                                     "&paymentMethod=Online Banking&paymentStatus=Paid");
            }
            
        } catch (NumberFormatException e) {
            response.sendRedirect("cart.jsp?error=Invalid order ID");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=Order failed: " + e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("cart.jsp?error=Error: " + e.getMessage());
        }
    }
}