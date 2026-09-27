package com.example.militaryportal.controller;

import com.example.militaryportal.model.GameConfig;
import com.example.militaryportal.repository.GameConfigRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
public class GameConfigController {

    @Autowired
    private GameConfigRepository gameConfigRepository;

    @GetMapping("/game")
    public String game() {
        return "game";
    }

    @PostMapping("/api/game")
    @ResponseBody
    public Map<String, String> saveGameConfig(
            @RequestBody Map<String, Object> data,
            Authentication authentication
    ) {
        try {
            GameConfig gameConfig = new GameConfig();
            gameConfig.setGameName((String) data.get("gameName"));
            gameConfig.setGameType((String) data.get("gameType"));
            gameConfig.setScenario((String) data.get("scenario"));
            gameConfig.setMaxPlayers(data.get("maxPlayers") != null ? Integer.parseInt(data.get("maxPlayers").toString()) : null);
            gameConfig.setDifficultyLevel(data.get("difficultyLevel") != null ? Integer.parseInt(data.get("difficultyLevel").toString()) : null);

            // duration field: convert string or number to Double
            if (data.get("duration") != null) {
                Object durationObj = data.get("duration");
                if (durationObj instanceof Number) {
                    gameConfig.setDuration(((Number) durationObj).doubleValue());
                } else {
                    try {
                        gameConfig.setDuration(Double.parseDouble(durationObj.toString()));
                    } catch (NumberFormatException e) {
                        gameConfig.setDuration(null);
                    }
                }
            }

            gameConfig.setCreatedBy(authentication != null ? authentication.getName() : "anonymous");

            gameConfigRepository.save(gameConfig);

            return Map.of(
                    "status", "success",
                    "message", "Game configuration saved"
            );
        } catch (Exception ex) {
            ex.printStackTrace();
            return Map.of(
                    "status", "error",
                    "message", "Failed to save game configuration"
            );
        }
    }
}
