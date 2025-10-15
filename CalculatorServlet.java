package com.data.demo;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/calculate")
public class CalculatorServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws IOException, ServletException {
        String num1Str = request.getParameter("num1");
        String num2Str = request.getParameter("num2");
        String operation = request.getParameter("operation");
        try {
            double num1 = Double.parseDouble(num1Str);
            double num2 = Double.parseDouble(num2Str);
            double result = 0;
            String error = null;
            switch (operation) {
                case "Cộng":
                    result = num1 + num2;
                    break;
                case "Trừ":
                    result = num1 - num2;
                    break;
                case "Nhân":
                    result = num1 * num2;
                    break;
                case "Chia":
                    if (num2 != 0) {
                        result = num1 / num2;
                    } else {
                        error = "Không thể chia cho 0.";
                    }
                    break;
                default:
                    error = "Phép toán không hợp lệ.";
            }
            request.setAttribute("result", result);
            request.setAttribute("error", error);
            request.getRequestDispatcher("result.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Vui lòng nhập số hợp lệ.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
        }
    }
