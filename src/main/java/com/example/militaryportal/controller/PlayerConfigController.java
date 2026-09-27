package com.example.militaryportal.controller;

import com.example.militaryportal.model.PlayerConfig;
import com.example.militaryportal.repository.PlayerConfigRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
public class PlayerConfigController {

    @Autowired
    private PlayerConfigRepository playerConfigRepository;

    @GetMapping("/player")
    public String player() {
        return "player";
    }

    @PostMapping("/api/player")
    @ResponseBody
    public Map<String, String> savePlayer(
            @RequestBody Map<String, Object> data,
            Authentication authentication
    ) {
        try {
            PlayerConfig player = new PlayerConfig();

            player.setPlayerName((String) data.get("playerName"));
            player.setRank((String) data.get("rank"));
            player.setUnit((String) data.get("unit"));
            player.setSpecialization((String) data.get("specialization"));

            if (data.get("yearsOfService") != null) {
                player.setYearsOfService(Integer.parseInt(data.get("yearsOfService").toString()));
            }

            player.setHealthStatus((String) data.get("healthStatus"));
            player.setFitnessLevel((String) data.get("fitnessLevel"));
            player.setSpecialSkills((String) data.get("specialSkills"));

            player.setCreatedBy(authentication != null ? authentication.getName() : "anonymous");

            playerConfigRepository.save(player);

            return Map.of(
                    "status", "success",
                    "message", "Player profile saved successfully"
            );
        } catch (Exception ex) {
            ex.printStackTrace();
            return Map.of(
                    "status", "error",
                    "message", "Failed to save player profile"
            );
        }
    }
}
