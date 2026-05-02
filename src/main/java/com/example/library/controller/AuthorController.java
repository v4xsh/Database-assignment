package com.example.library.controller;

import com.example.library.entity.Author;
import com.example.library.service.AuthorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/authors")
public class AuthorController {

    @Autowired
    private AuthorService authorService;

    // List all authors
    @GetMapping
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.getAllAuthors());
        return "listAuthors";
    }

    // Show add author form
    @GetMapping("/add")
    public String showAddForm(Model model) {
        model.addAttribute("author", new Author());
        return "addAuthor";
    }

    // Save new author
    @PostMapping("/save")
    public String saveAuthor(@ModelAttribute("author") Author author,
            RedirectAttributes redirectAttributes) {
        try {
            authorService.saveAuthor(author);
            redirectAttributes.addFlashAttribute("successMessage", "Author saved successfully!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Error: An author with this email already exists. Please use a unique email.");
            return "redirect:/authors/add";
        }
        return "redirect:/authors";
    }

    // Show edit author form
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        Author author = authorService.getAuthorById(id)
                .orElseThrow(() -> new RuntimeException("Author not found with id: " + id));
        model.addAttribute("author", author);
        return "editAuthor";
    }

    // Update author
    @PostMapping("/update/{id}")
    public String updateAuthor(@PathVariable Long id,
            @ModelAttribute("author") Author author,
            RedirectAttributes redirectAttributes) {
        try {
            authorService.updateAuthor(id, author);
            redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully!");
        } catch (DataIntegrityViolationException e) {
            redirectAttributes.addFlashAttribute("errorMessage",
                    "Error: An author with this email already exists. Please use a unique email.");
            return "redirect:/authors/edit/" + id;
        }
        return "redirect:/authors";
    }
}
