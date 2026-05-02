package com.example.library.service;

import com.example.library.entity.Author;
import com.example.library.repository.AuthorRepository;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    @Test
    void testGetAllAuthors() {
        Author a1 = new Author("Author 1", "a1@mail.com", "American", 1980);
        Author a2 = new Author("Author 2", "a2@mail.com", "British", 1990);
        when(authorRepository.findAll()).thenReturn(Arrays.asList(a1, a2));

        List<Author> result = authorService.getAllAuthors();

        assertThat(result).hasSize(2);
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    void testGetAuthorById_Found() {
        Author author = new Author("Found Author", "found@mail.com", "French", 1975);
        author.setId(1L);
        when(authorRepository.findById(1L)).thenReturn(Optional.of(author));

        Optional<Author> result = authorService.getAuthorById(1L);

        assertThat(result).isPresent();
        assertThat(result.get().getName()).isEqualTo("Found Author");
    }

    @Test
    void testGetAuthorById_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());

        Optional<Author> result = authorService.getAuthorById(99L);

        assertThat(result).isEmpty();
    }

    @Test
    void testSaveAuthor() {
        Author author = new Author("New Author", "new@mail.com", "German", 1985);
        when(authorRepository.save(any(Author.class))).thenReturn(author);

        Author saved = authorService.saveAuthor(author);

        assertThat(saved.getName()).isEqualTo("New Author");
        verify(authorRepository, times(1)).save(author);
    }

    @Test
    void testUpdateAuthor_Success() {
        Author existing = new Author("Old Name", "old@mail.com", "Italian", 1970);
        existing.setId(1L);
        Author details = new Author("Updated Name", "updated@mail.com", "Italian", 1970);

        when(authorRepository.findById(1L)).thenReturn(Optional.of(existing));
        when(authorRepository.save(any(Author.class))).thenReturn(existing);

        Author updated = authorService.updateAuthor(1L, details);

        assertThat(updated.getName()).isEqualTo("Updated Name");
        assertThat(updated.getEmail()).isEqualTo("updated@mail.com");
    }

    @Test
    void testUpdateAuthor_NotFound() {
        when(authorRepository.findById(99L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> authorService.updateAuthor(99L, new Author()))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("Author not found");
    }
}
