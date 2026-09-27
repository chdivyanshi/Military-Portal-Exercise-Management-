package com.example.militaryportal.controller;

import com.example.militaryportal.model.PlayerGroupConfig;
import com.example.militaryportal.repository.PlayerGroupConfigRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.security.core.Authentication;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

@Controller
public class PlayerGroupConfigController {

    @Autowired
    private PlayerGroupConfigRepository playerGroupConfigRepository;

    @GetMapping("/group")
    public String groupPage() {
        return "group";
    }

    @PostMapping("/api/group")
    @ResponseBody
    public Map<String, String> saveGroup(
            @RequestBody Map<String, Object> data,
            Authentication authentication
    ) {
        try {
            PlayerGroupConfig group = new PlayerGroupConfig();

            group.setGroupName((String) data.get("groupName"));
            group.setLeader((String) data.get("leader"));

            if (data.get("groupSize") != null) {
                group.setGroupSize(Integer.parseInt(data.get("groupSize").toString()));
            }

            group.setMissionType((String) data.get("missionType"));
            group.setOperationalArea((String) data.getOrDefault("operationalArea", ""));
            group.setEquipment((String) data.getOrDefault("equipment", ""));
            group.setCreatedBy(authentication != null ? authentication.getName() : "anonymous");

            playerGroupConfigRepository.save(group);

            return Map.of(
                    "status", "success",
                    "message", "Player group configuration saved successfully"
            );
        } catch (Exception ex) {
            ex.printStackTrace();
            return Map.of(
                    "status", "error",
                    "message", "Failed to save player group configuration"
            );
        }
    }
}
