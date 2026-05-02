package com.example.library.repository;

import com.example.library.entity.Author;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;

import java.util.List;
import java.util.Optional;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Test
    void testSaveAuthor() {
        Author author = new Author("Test Author", "test@mail.com", "American", 1990);
        Author saved = authorRepository.save(author);

        assertThat(saved).isNotNull();
        assertThat(saved.getId()).isNotNull();
        assertThat(saved.getName()).isEqualTo("Test Author");
        assertThat(saved.getEmail()).isEqualTo("test@mail.com");
    }

    @Test
    void testFindAllAuthors() {
        authorRepository.save(new Author("Author A", "a@mail.com", "British", 1980));
        authorRepository.save(new Author("Author B", "b@mail.com", "French", 1975));

        List<Author> authors = authorRepository.findAll();

        assertThat(authors).hasSizeGreaterThanOrEqualTo(2);
    }

    @Test
    void testFindAuthorById() {
        Author author = authorRepository.save(new Author("Find Me", "findme@mail.com", "German", 1985));

        Optional<Author> found = authorRepository.findById(author.getId());

        assertThat(found).isPresent();
        assertThat(found.get().getName()).isEqualTo("Find Me");
    }

    @Test
    void testUpdateAuthor() {
        Author author = authorRepository.save(new Author("Old Name", "old@mail.com", "Italian", 1970));
        author.setName("New Name");
        author.setEmail("new@mail.com");
        Author updated = authorRepository.save(author);

        assertThat(updated.getName()).isEqualTo("New Name");
        assertThat(updated.getEmail()).isEqualTo("new@mail.com");
    }
}
