package com.dsj.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.awt.Color;
import java.awt.Font;
import java.awt.Graphics2D;
import java.awt.image.BufferedImage;
import java.io.ByteArrayOutputStream;
import java.io.IOException;
import java.io.OutputStream;
import java.util.Random;

@Controller
public class ValidateCodeController {

    private static final String VALIDATE_CODE_KEY = "validateCode";
    private static final int WIDTH = 120;
    private static final int HEIGHT = 40;
    private static final int CODE_LENGTH = 4;

    @GetMapping("/validateCode")
    public void generateValidateCode(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();

        // Generate random code first
        String validateCode = generateRandomCode();
        session.setAttribute(VALIDATE_CODE_KEY, validateCode);

        // Create image
        BufferedImage image = new BufferedImage(WIDTH, HEIGHT, BufferedImage.TYPE_INT_RGB);
        Graphics2D g = image.createGraphics();

        // Set background color
        g.setColor(Color.WHITE);
        g.fillRect(0, 0, WIDTH, HEIGHT);

        // Set font
        g.setFont(new Font("Arial", Font.BOLD, 24));

        // Draw code
        Random random = new Random();
        for (int i = 0; i < CODE_LENGTH; i++) {
            int red = random.nextInt(255);
            int green = random.nextInt(255);
            int blue = random.nextInt(255);
            g.setColor(new Color(red, green, blue));
            int x = 20 + i * 25;
            int y = 25 + random.nextInt(10);
            g.drawString(String.valueOf(validateCode.charAt(i)), x, y);
        }

        // Add interference lines
        for (int i = 0; i < 5; i++) {
            int red = random.nextInt(255);
            int green = random.nextInt(255);
            int blue = random.nextInt(255);
            g.setColor(new Color(red, green, blue));
            int x1 = random.nextInt(WIDTH);
            int y1 = random.nextInt(HEIGHT);
            int x2 = random.nextInt(WIDTH);
            int y2 = random.nextInt(HEIGHT);
            g.drawLine(x1, y1, x2, y2);
        }

        g.dispose();

        // Set response headers
        response.setContentType("image/jpeg");
        response.setDateHeader("Expires", 0);
        response.setHeader("Cache-Control", "no-store, no-cache, must-revalidate");
        response.addHeader("Cache-Control", "post-check=0, pre-check=0");
        response.setHeader("Pragma", "no-cache");

        // Write image to byte array first, then to output stream
        // This avoids ImageIO cache file issues on some systems
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        try {
            javax.imageio.ImageIO.write(image, "jpg", baos);
            byte[] imageBytes = baos.toByteArray();
            OutputStream os = response.getOutputStream();
            os.write(imageBytes);
            os.flush();
        } catch (IOException e) {
            // If ImageIO fails, try with PNG
            try {
                baos.reset();
                javax.imageio.ImageIO.write(image, "png", baos);
                byte[] imageBytes = baos.toByteArray();
                response.setContentType("image/png");
                OutputStream os = response.getOutputStream();
                os.write(imageBytes);
                os.flush();
            } catch (IOException e2) {
                response.setContentType("text/plain");
                response.getWriter().write("error: " + e2.getMessage());
            }
        }
    }

    private String generateRandomCode() {
        String chars = "ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789";
        Random random = new Random();
        StringBuilder code = new StringBuilder();
        for (int i = 0; i < CODE_LENGTH; i++) {
            code.append(chars.charAt(random.nextInt(chars.length())));
        }
        return code.toString();
    }
}
//2350300207 董思俊