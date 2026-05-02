package com.example.library.config;

import com.example.library.entity.Author;
import com.example.library.entity.Book;
import com.example.library.repository.AuthorRepository;
import com.example.library.repository.BookRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;

@Component
public class DataLoader implements CommandLineRunner {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private BookRepository bookRepository;

    @Override
    public void run(String... args) {
        // Create 10 Authors
        Author a1 = authorRepository.save(new Author("J.K. Rowling", "jk.rowling@mail.com", "British", 1965));
        Author a2 = authorRepository.save(new Author("George Orwell", "george.orwell@mail.com", "British", 1903));
        Author a3 = authorRepository.save(new Author("Harper Lee", "harper.lee@mail.com", "American", 1926));
        Author a4 = authorRepository.save(new Author("F. Scott Fitzgerald", "fscott@mail.com", "American", 1896));
        Author a5 = authorRepository.save(new Author("Jane Austen", "jane.austen@mail.com", "British", 1775));
        Author a6 = authorRepository.save(new Author("Mark Twain", "mark.twain@mail.com", "American", 1835));
        Author a7 = authorRepository.save(new Author("Leo Tolstoy", "leo.tolstoy@mail.com", "Russian", 1828));
        Author a8 = authorRepository.save(new Author("Gabriel Garcia Marquez", "ggm@mail.com", "Colombian", 1927));
        Author a9 = authorRepository.save(new Author("Haruki Murakami", "haruki.m@mail.com", "Japanese", 1949));
        Author a10 = authorRepository.save(new Author("Chimamanda Adichie", "chimamanda@mail.com", "Nigerian", 1977));

        // Create 10 Books
        bookRepository
                .save(new Book("Harry Potter and the Sorcerer's Stone", "978-0439708180", "Fantasy", 1997, 12.99, a1));
        bookRepository.save(new Book("1984", "978-0451524935", "Dystopian", 1949, 9.99, a2));
        bookRepository.save(new Book("To Kill a Mockingbird", "978-0061120084", "Fiction", 1960, 10.99, a3));
        bookRepository.save(new Book("The Great Gatsby", "978-0743273565", "Classic", 1925, 11.49, a4));
        bookRepository.save(new Book("Pride and Prejudice", "978-0141439518", "Romance", 1813, 8.99, a5));
        bookRepository.save(new Book("Adventures of Huckleberry Finn", "978-0486280615", "Adventure", 1884, 7.49, a6));
        bookRepository.save(new Book("War and Peace", "978-0199232765", "Historical", 1869, 14.99, a7));
        bookRepository
                .save(new Book("One Hundred Years of Solitude", "978-0060883287", "Magical Realism", 1967, 13.49, a8));
        bookRepository.save(new Book("Norwegian Wood", "978-0375704024", "Literary Fiction", 1987, 10.49, a9));
        bookRepository.save(new Book("Half of a Yellow Sun", "978-1400095209", "Historical Fiction", 2006, 12.49, a10));

        System.out.println("=== Database populated with 10 Authors and 10 Books ===");
    }
}
