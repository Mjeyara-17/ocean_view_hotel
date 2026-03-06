package controller;

import com.google.gson.Gson;
import dao.RoomDAO;
import java.io.IOException;
import java.io.File;
import java.sql.Connection;
import java.sql.SQLException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import model.Room;
import util.DBConnection;

@WebServlet(name = "RoomController", urlPatterns = { "/api/rooms" })
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 1, // 1MB
        maxFileSize = 1024 * 1024 * 10, // 10MB
        maxRequestSize = 1024 * 1024 * 15 // 15MB
)
public class RoomController extends HttpServlet {

    private Gson gson = new Gson();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        try (Connection conn = DBConnection.getDatabaseConnection()) {
            RoomDAO roomDAO = new RoomDAO(conn);
            List<Room> rooms = roomDAO.getAllRooms();
            response.getWriter().write(gson.toJson(rooms));
        } catch (Exception e) {
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("application/json");
        response.setCharacterEncoding("UTF-8");

        String action = request.getParameter("action");

        // Debugging multipart parts if action is null
        if (action == null && request.getContentType() != null && request.getContentType().startsWith("multipart/")) {
            for (Part part : request.getParts()) {
                if ("action".equals(part.getName())) {
                    try (java.util.Scanner s = new java.util.Scanner(part.getInputStream()).useDelimiter("\\A")) {
                        action = s.hasNext() ? s.next() : null;
                    }
                }
            }
        }

        System.out.println("Processing Room Request: action=" + action);

        if ("delete".equals(action)) {
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                String idParam = request.getParameter("id");
                if (idParam == null)
                    throw new Exception("Missing room ID");

                int id = Integer.parseInt(idParam);
                RoomDAO roomDAO = new RoomDAO(conn);
                boolean success = roomDAO.deleteRoom(id);
                Map<String, Object> res = new HashMap<>();
                res.put("success", success);
                response.getWriter().write(gson.toJson(res));
            } catch (Exception e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("add".equals(action)) {
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                Room room = new Room();

                // Helper to get parameters from multipart or request
                String roomNo = request.getParameter("roomNo");
                String type = request.getParameter("type");
                String priceStr = request.getParameter("price");

                if (roomNo == null || type == null || priceStr == null) {
                    for (Part part : request.getParts()) {
                        String name = part.getName();
                        try (java.util.Scanner s = new java.util.Scanner(part.getInputStream()).useDelimiter("\\A")) {
                            String val = s.hasNext() ? s.next() : null;
                            if ("roomNo".equals(name))
                                roomNo = val;
                            else if ("type".equals(name))
                                type = val;
                            else if ("price".equals(name))
                                priceStr = val;
                        }
                    }
                }

                if (roomNo == null || type == null || priceStr == null) {
                    throw new Exception(
                            "Missing required fields: roomNo=" + roomNo + ", type=" + type + ", price=" + priceStr);
                }

                room.setRoomNo(roomNo);
                room.setType(type);
                room.setPrice(Double.parseDouble(priceStr));

                // Handle Image Upload
                try {
                    Part filePart = request.getPart("roomImage");
                    if (filePart != null && filePart.getSize() > 0) {
                        String originalName = filePart.getSubmittedFileName();
                        String fileName = System.currentTimeMillis() + "_" + originalName.replaceAll("\\s", "_");

                        String baseDir = getServletContext().getRealPath("/");
                        File uploadDir = new File(baseDir, "images" + File.separator + "rooms");
                        if (!uploadDir.exists())
                            uploadDir.mkdirs();

                        File destination = new File(uploadDir, fileName);
                        filePart.write(destination.getAbsolutePath());

                        room.setImageUrl("images/rooms/" + fileName);
                        System.out.println("Saved image to: " + destination.getAbsolutePath());
                    } else {
                        room.setImageUrl("images/default-room.jpg"); // Fallback
                    }
                } catch (Exception imgEx) {
                    System.err.println("Image upload failed: " + imgEx.getMessage());
                    room.setImageUrl("images/default-room.jpg"); // Fallback on error
                }

                room.setStatus("Available");

                RoomDAO roomDAO = new RoomDAO(conn);
                boolean success = roomDAO.addRoom(room);
                Map<String, Object> res = new HashMap<>();
                res.put("success", success);
                response.getWriter().write(gson.toJson(res));
            } catch (Exception e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
            }
        } else if ("edit".equals(action)) {
            try (Connection conn = DBConnection.getDatabaseConnection()) {
                String idParam = request.getParameter("id");
                if (idParam == null) {
                    for (Part part : request.getParts()) {
                        if ("id".equals(part.getName())) {
                            try (java.util.Scanner s = new java.util.Scanner(part.getInputStream())
                                    .useDelimiter("\\A")) {
                                idParam = s.hasNext() ? s.next() : null;
                            }
                        }
                    }
                }
                if (idParam == null)
                    throw new Exception("Missing room ID for update");
                int id = Integer.parseInt(idParam);

                RoomDAO roomDAO = new RoomDAO(conn);
                Room room = new Room(); // We'll update only provided fields or use DAO logic
                room.setId(id);

                String roomNo = request.getParameter("roomNo");
                String type = request.getParameter("type");
                String priceStr = request.getParameter("price");
                String status = request.getParameter("status");
                String currentImageUrl = request.getParameter("currentImageUrl");

                if (roomNo == null || type == null || priceStr == null || status == null) {
                    for (Part part : request.getParts()) {
                        String name = part.getName();
                        try (java.util.Scanner s = new java.util.Scanner(part.getInputStream()).useDelimiter("\\A")) {
                            String val = s.hasNext() ? s.next() : null;
                            if ("roomNo".equals(name))
                                roomNo = val;
                            else if ("type".equals(name))
                                type = val;
                            else if ("price".equals(name))
                                priceStr = val;
                            else if ("status".equals(name))
                                status = val;
                            else if ("currentImageUrl".equals(name))
                                currentImageUrl = val;
                        }
                    }
                }

                room.setRoomNo(roomNo);
                room.setType(type);
                room.setPrice(Double.parseDouble(priceStr));
                room.setStatus(status);
                
                // If no current image, use default
                if (currentImageUrl == null || currentImageUrl.isEmpty()) {
                    currentImageUrl = "images/default-room.jpg";
                }
                room.setImageUrl(currentImageUrl); // Default to current

                // Handle Image Update
                try {
                    Part filePart = request.getPart("roomImage");
                    if (filePart != null && filePart.getSize() > 0) {
                        String originalName = filePart.getSubmittedFileName();
                        String fileName = System.currentTimeMillis() + "_" + originalName.replaceAll("\\s", "_");
                        String baseDir = getServletContext().getRealPath("/");
                        File uploadDir = new File(baseDir, "images" + File.separator + "rooms");
                        if (!uploadDir.exists())
                            uploadDir.mkdirs();

                        File destination = new File(uploadDir, fileName);
                        filePart.write(destination.getAbsolutePath());
                        room.setImageUrl("images/rooms/" + fileName);
                    }
                } catch (Exception imgEx) {
                    System.err.println("Image update failed: " + imgEx.getMessage());
                }

                boolean success = roomDAO.updateRoom(room);
                Map<String, Object> res = new HashMap<>();
                res.put("success", success);
                response.getWriter().write(gson.toJson(res));
            } catch (Exception e) {
                e.printStackTrace();
                response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
                response.getWriter().write("{\"error\": \"" + e.getMessage() + "\"}");
            }
        } else {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\": \"Invalid or missing action: " + action + "\"}");
        }
    }
}
