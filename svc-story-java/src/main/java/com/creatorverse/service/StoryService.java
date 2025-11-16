package com.creatorverse.service;

import com.creatorverse.model.Story;
import com.creatorverse.repository.StoryRepository;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.stereotype.Service;
import java.util.List;
import java.util.Optional;

@Service
public class StoryService {
    
    private static final Logger logger = LoggerFactory.getLogger(StoryService.class);
    
    private final StoryRepository repository;
    
    public StoryService(StoryRepository repository) {
        this.repository = repository;
    }
    
    public List<Story> getAll() {
        return repository.findAll();
    }
    
    public Optional<Story> getById(Long id) {
        return repository.findById(id);
    }
    
    public Story create(Story story) {
        Story saved = repository.save(story);
        logger.info("Domain Event: StoryPublished - storyId={}, title='{}', author='{}'",
            saved.getId(), saved.getTitle(), saved.getAuthorName());
        return saved;
    }
    
    public Story update(Long id, Story storyDetails) {
        return repository.findById(id)
            .map(story -> {
                story.setTitle(storyDetails.getTitle());
                story.setSummary(storyDetails.getSummary());
                story.setContent(storyDetails.getContent());
                story.setAuthorName(storyDetails.getAuthorName());
                story.setPublishedAt(storyDetails.getPublishedAt());
                return repository.save(story);
            })
            .orElseThrow(() -> new RuntimeException("Story not found"));
    }
    
    public void delete(Long id) {
        repository.deleteById(id);
    }
}
