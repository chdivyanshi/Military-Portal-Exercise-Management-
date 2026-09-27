package com.example.militaryportal.controller;

import com.example.militaryportal.model.ExerciseConfig;
import com.example.militaryportal.repository.ExerciseConfigRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
public class ExerciseConfigController {

    @Autowired
    private ExerciseConfigRepository exerciseConfigRepository;

    @GetMapping("/exercise")
    public String exercise() {
        return "exercise";
    }

    @PostMapping("/api/exercise")
    @ResponseBody
    public Map<String, String> saveExercise(
            @RequestBody Map<String, Object> data,
            Authentication authentication
    ) {
        try {
            ExerciseConfig config = new ExerciseConfig();

            config.setName((String) data.get("name"));
            config.setDuration(data.get("duration") != null ? Integer.parseInt(data.get("duration").toString()) : null);
            config.setDescription((String) data.getOrDefault("description", ""));
            config.setType((String) data.getOrDefault("type", ""));
            config.setMaxParticipants(data.get("maxParticipants") != null ? Integer.parseInt(data.get("maxParticipants").toString()) : null);
            config.setDifficulty((String) data.getOrDefault("difficulty", ""));

            config.setCreatedBy(authentication != null ? authentication.getName() : "anonymous");

            exerciseConfigRepository.save(config);

            return Map.of(
                    "status", "success",
                    "message", "Exercise configuration saved"
            );
        } catch (Exception ex) {
            ex.printStackTrace();
            return Map.of(
                    "status", "error",
                    "message", "Failed to save exercise configuration"
            );
        }
    }
}
