package com.creatorverse.controller;

import com.creatorverse.model.Story;
import com.creatorverse.service.StoryService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/stories")
@CrossOrigin(origins = "http://localhost:3000")
public class StoryController {
    
    private final StoryService service;
    
    public StoryController(StoryService service) {
        this.service = service;
    }
    
    @GetMapping
    public List<Story> getAllStories() {
        return service.getAll();
    }
    
    @GetMapping("/{id}")
    public ResponseEntity<Story> getStoryById(@PathVariable Long id) {
        return service.getById(id)
            .map(ResponseEntity::ok)
            .orElseGet(() -> ResponseEntity.notFound().build());
    }
    
    @PostMapping
    public ResponseEntity<Story> createStory(@RequestBody Story story) {
        return ResponseEntity.status(HttpStatus.CREATED)
            .body(service.create(story));
    }
    
    @PutMapping("/{id}")
    public ResponseEntity<Story> updateStory(@PathVariable Long id, @RequestBody Story story) {
        try {
            return ResponseEntity.ok(service.update(id, story));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }
    
    @DeleteMapping("/{id}")
    public ResponseEntity<Void> deleteStory(@PathVariable Long id) {
        service.delete(id);
        return ResponseEntity.noContent().build();
    }
}
