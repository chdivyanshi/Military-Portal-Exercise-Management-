package com.example.militaryportal.controller;

import com.example.militaryportal.model.User;
import com.example.militaryportal.repository.UserRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@Controller
public class LoginManagementController {

    @Autowired
    private UserRepository userRepository;

    @Autowired
    private BCryptPasswordEncoder passwordEncoder;

    @GetMapping("/loginMgmt")
    public String loginMgmtPage(Authentication authentication, Model model) {
        model.addAttribute("currentUsername", authentication.getName());
        boolean isAdmin = authentication.getAuthorities().stream()
                .anyMatch(auth -> auth.getAuthority().equals("ROLE_ADMIN"));
        model.addAttribute("isAdmin", isAdmin);
        return "loginMgmt";
    }

    @GetMapping("/api/loginMgmt/users")
    @ResponseBody
    public List<User> listUsers() {
        return userRepository.findAllUsers();
    }

    @PostMapping("/api/loginMgmt/resetPassword")
    @ResponseBody
    public Map<String, String> resetPassword(@RequestBody Map<String, String> data) {
        try {
            String username = data.get("username");
            String newPassword = data.get("newPassword");

            // Check user exists
            User user = userRepository.findByUsername(username);
            if(user == null) {
                return Map.of("status", "error", "message", "User not found");
            }

            String encodedPassword = passwordEncoder.encode(newPassword);
            userRepository.updatePassword(username, encodedPassword);

            return Map.of("status", "success", "message", "Password reset successfully");
        } catch (Exception e) {
            e.printStackTrace();
            return Map.of("status", "error", "message", "Failed to reset password");
        }
    }
}
