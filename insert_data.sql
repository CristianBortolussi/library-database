INSERT INTO libri (titolo, autore, anno_pubblicazione, genere)
VALUES
    ('1984', 'George Orwell', 1949, 'Distopico'),
    ('Il nome della rosa', 'Umberto Eco', 1980, 'Giallo'),
    ('Lo Hobbit', 'J.R.R. Tolkien', 1937, 'Fantasy'),
    ('Il piccolo principe', 'Antoine de Saint-Exupéry', 1943, 'Narrativa'),
    ('Dracula', 'Bram Stoker', 1897, 'Horror'),
    ('Harry Potter e la pietra filosofale', 'J.K. Rowling', 1997, 'Fantasy'),
    ('La fattoria degli animali', 'George Orwell', 1945, 'Distopico'),
    ('Il codice da Vinci', 'Dan Brown', 2003, 'Thriller'),
    ('Dune', 'Frank Herbert', 1965, 'Fantascienza'),
    ('Assassinio sull''Orient Express', 'Agatha Christie', 1934, 'Giallo');


INSERT INTO utenti (nome, cognome, email, telefono)
VALUES
    ('Mario', 'Rossi', 'mario@example.com', '3330000001'),
    ('Luca', 'Verdi', 'luca@example.com', '3330000002'),
    ('Anna', 'Bianchi', 'anna@example.com', '3330000003'),
    ('Marco', 'Romano', 'marco@example.com', '3330000004'),
    ('Giulia', 'Ferrari', 'giulia@example.com', '3330000005');


INSERT INTO prestiti (id_libro, id_utente, data_prestito, data_restituzione)
VALUES
    (1, 1, '2026-11-01', '2026-11-10'),
    (2, 2, '2026-11-05', '2026-11-15'),
    (3, 3, '2026-11-10', '2026-11-20'),
    (1, 4, '2026-12-01', NULL),
    (4, 5, '2026-12-02', NULL),
    (5, 1, '2026-12-03', NULL),
    (6, 2, '2026-12-04', '2026-12-12'),
    (7, 3, '2026-12-05', NULL);
