package com.example.library.service;

import com.example.library.entity.Author;
import com.example.library.entity.Book;
import com.example.library.repository.BookRepository;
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
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    private Author createAuthor() {
        Author author = new Author("Test Author", "test@mail.com", "American", 1980);
        author.setId(1L);
        return author;
    }

    @Test
    void testGetAllBooks() {
        Author author = createAuthor();
        Book b1 = new Book("Book 1", "978-0000000001", "Fiction", 2020, 10.0, author);
        Book b2 = new Book("Book 2", "978-0000000002", "Drama", 2021, 12.0, author);
        when(bookRepository.findAll()).thenReturn(Arrays.asList(b1, b2));

        List<Book> result = bookService.getAllBooks();

        assertThat(result).hasSize(2);
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    void testGetBookById_Found() {
        Author author = createAuthor();
        Book book = new Book("Found Book", "978-1111111111", "Sci-Fi", 2019, 15.0, author);
        book.setId(1L);
        when(bookRepository.findById(1L)).thenReturn(Optional.of(book));

        Optional<Book> result = bookService.getBookById(1L);

        assertThat(result).isPresent();
        assertThat(result.get().getTitle()).isEqualTo("Found Book");
    }

    @Test
    void testGetBookById_NotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());

        Optional<Book> result = bookService.getBookById(99L);

        assertThat(result).isEmpty();
    }

    @Test
    void testSaveBook() {
        Author author = createAuthor();
        Book book = new Book("New Book", "978-2222222222", "Horror", 2022, 11.0, author);
        when(bookRepository.save(any(Book.class))).thenReturn(book);

        Book saved = bookService.saveBook(book);

        assertThat(saved.getTitle()).isEqualTo("New Book");
        verify(bookRepository, times(1)).save(book);
    }

    @Test
    void testUpdateBook_Success() {
        Author author = createAuthor();
        Book existing = new Book("Old Title", "978-3333333333", "Classic", 2018, 9.0, author);
        existing.setId(1L);
        Book details = new Book("New Title", "978-4444444444", "Modern", 2023, 14.0, author);

        when(bookRepository.findById(1L)).thenReturn(Optional.of(existing));
        when(bookRepository.save(any(Book.class))).thenReturn(existing);

        Book updated = bookService.updateBook(1L, details);

        assertThat(updated.getTitle()).isEqualTo("New Title");
        assertThat(updated.getIsbn()).isEqualTo("978-4444444444");
    }

    @Test
    void testUpdateBook_NotFound() {
        when(bookRepository.findById(99L)).thenReturn(Optional.empty());

        assertThatThrownBy(() -> bookService.updateBook(99L, new Book()))
                .isInstanceOf(RuntimeException.class)
                .hasMessageContaining("Book not found");
    }

    @Test
    void testGetBooksWithAuthors() {
        Author author = createAuthor();
        Book b1 = new Book("Join Book 1", "978-5555555555", "Fantasy", 2020, 10.0, author);
        Book b2 = new Book("Join Book 2", "978-6666666666", "Romance", 2021, 12.0, author);
        when(bookRepository.findAllBooksWithAuthors()).thenReturn(Arrays.asList(b1, b2));

        List<Book> result = bookService.getBooksWithAuthors();

        assertThat(result).hasSize(2);
        verify(bookRepository, times(1)).findAllBooksWithAuthors();
    }
}
