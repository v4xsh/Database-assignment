package com.example.library.repository;

import com.example.library.entity.Author;
import com.example.library.entity.Book;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.util.List;

import static org.assertj.core.api.Assertions.assertThat;

@DataJpaTest
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private TestEntityManager entityManager;

    private Author createAndPersistAuthor(String name, String email) {
        Author author = new Author(name, email, "British", 1970);
        return entityManager.persistAndFlush(author);
    }

    @Test
    void testSaveBook() {
        Author author = createAndPersistAuthor("Book Author", "bookauthor@mail.com");
        Book book = new Book("Test Book", "978-0000000001", "Fiction", 2020, 15.99, author);

        Book saved = bookRepository.save(book);

        assertThat(saved).isNotNull();
        assertThat(saved.getId()).isNotNull();
        assertThat(saved.getTitle()).isEqualTo("Test Book");
        assertThat(saved.getAuthor().getName()).isEqualTo("Book Author");
    }

    @Test
    void testFindAllBooks() {
        Author author = createAndPersistAuthor("Multi Author", "multi@mail.com");
        bookRepository.save(new Book("Book A", "978-1111111111", "Sci-Fi", 2021, 10.0, author));
        bookRepository.save(new Book("Book B", "978-2222222222", "Drama", 2022, 12.0, author));

        List<Book> books = bookRepository.findAll();

        assertThat(books).hasSizeGreaterThanOrEqualTo(2);
    }

    @Test
    void testFindAllBooksWithAuthors_InnerJoin() {
        Author author1 = createAndPersistAuthor("Join Author 1", "join1@mail.com");
        Author author2 = createAndPersistAuthor("Join Author 2", "join2@mail.com");
        bookRepository.save(new Book("Join Book 1", "978-3333333333", "Fantasy", 2019, 11.0, author1));
        bookRepository.save(new Book("Join Book 2", "978-4444444444", "Horror", 2018, 9.0, author2));

        List<Book> joinResult = bookRepository.findAllBooksWithAuthors();

        assertThat(joinResult).hasSizeGreaterThanOrEqualTo(2);
        // Verify the inner join returned books with non-null authors
        joinResult.forEach(book -> {
            assertThat(book.getAuthor()).isNotNull();
            assertThat(book.getAuthor().getName()).isNotEmpty();
        });
    }
}
