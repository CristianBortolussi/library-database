-- Visualizzazione di tutti i libri
SELECT * FROM libri;

-- Visualizzazione di tutti gli utenti
SELECT * FROM utenti;

-- Visualizzazione di tutti i prestiti
SELECT * FROM prestiti;

-- Ricerca per ID
PREPARE cerca_libro (INTEGER) AS
SELECT * FROM libri
WHERE id_libro = $1;

-- Ricerca per titolo
PREPARE cerca_titolo (VARCHAR) AS
SELECT * FROM libri
WHERE titolo ILIKE '%' || $1 || '%';

-- Ricerca per autore
PREPARE cerca_autore (VARCHAR) AS
SELECT * FROM libri
WHERE autore ILIKE '%' || $1 || '%';

-- Ricerca per genere
PREPARE cerca_genere (VARCHAR) AS
SELECT * FROM libri
WHERE genere ILIKE $1;

-- Inserimento di un libro
PREPARE inserisci_libro (VARCHAR, VARCHAR, INTEGER, VARCHAR) AS
INSERT INTO libri (titolo, autore, anno_pubblicazione, genere)
VALUES ($1, $2, $3, $4);

-- Modifica di un libro
PREPARE modifica_libro (INTEGER, VARCHAR, VARCHAR, INTEGER, VARCHAR) AS
UPDATE libri
SET titolo = $2,
    autore = $3,
    anno_pubblicazione = $4,
    genere = $5
WHERE id_libro = $1;

-- Eliminazione di un libro
PREPARE elimina_libro (INTEGER) AS
DELETE FROM libri
WHERE id_libro = $1;

-- Ricerca per ID
PREPARE cerca_utente (INTEGER) AS
SELECT * FROM utenti
WHERE id_utente = $1;

-- Ricerca per nome
PREPARE cerca_nome (VARCHAR) AS
SELECT * FROM utenti
WHERE nome ILIKE '%' || $1 || '%';

-- Ricerca per cognome
PREPARE cerca_cognome (VARCHAR) AS
SELECT * FROM utenti
WHERE cognome ILIKE '%' || $1 || '%';

-- Ricerca per email
PREPARE cerca_email (VARCHAR) AS
SELECT * FROM utenti
WHERE email ILIKE $1;

-- Registrazione di un nuovo utente
PREPARE inserisci_utente (VARCHAR, VARCHAR, VARCHAR, VARCHAR) AS
INSERT INTO utenti (nome, cognome, email, telefono)
VALUES ($1, $2, $3, $4);

-- Modifica dei dati di un utente
PREPARE modifica_utente (INTEGER, VARCHAR, VARCHAR, VARCHAR, VARCHAR) AS
UPDATE utenti
SET nome = $2,
    cognome = $3,
    email = $4,
    telefono = $5
WHERE id_utente = $1;

-- Eliminazione di un utente
PREPARE elimina_utente (INTEGER) AS
DELETE FROM utenti
WHERE id_utente = $1;

-- Ricerca di un prestito tramite ID
PREPARE cerca_prestito (INTEGER) AS
SELECT * FROM prestiti
WHERE id_prestito = $1;

-- Ricerca dei prestiti di un determinato utente
PREPARE prestiti_utente (INTEGER) AS
SELECT * FROM prestiti
WHERE id_utente = $1;

-- Ricerca dello storico dei prestiti di un libro
PREPARE prestiti_libro (INTEGER) AS
SELECT * FROM prestiti
WHERE id_libro = $1;

-- Visualizzazione dei prestiti attivi
SELECT * FROM prestiti
WHERE data_restituzione IS NULL;

-- Visualizzazione dei prestiti conclusi
SELECT * FROM prestiti
WHERE data_restituzione IS NOT NULL;

-- Registrazione di un nuovo prestito
PREPARE inserisci_prestito (INTEGER, INTEGER) AS
INSERT INTO prestiti (id_libro, id_utente, data_prestito)
VALUES ($1, $2, CURRENT_DATE);

-- Registrazione della restituzione
PREPARE restituisci_libro (INTEGER) AS
UPDATE prestiti
SET data_restituzione = CURRENT_DATE
WHERE id_prestito = $1
AND data_restituzione IS NULL;

-- Eliminazione di un prestito
PREPARE elimina_prestito (INTEGER) AS
DELETE FROM prestiti
WHERE id_prestito = $1;

-- Visualizzazione dei prestiti
SELECT prestiti.id_prestito, libri.titolo,
       utenti.nome, utenti.cognome,
       prestiti.data_prestito,
       prestiti.data_restituzione,
       CASE
           WHEN prestiti.data_restituzione IS NULL THEN 'In corso'
           ELSE 'Terminato'
       END AS stato
FROM prestiti
INNER JOIN libri ON prestiti.id_libro = libri.id_libro
INNER JOIN utenti ON prestiti.id_utente = utenti.id_utente
ORDER BY prestiti.id_prestito;

-- Visualizzazione dei libri disponibili
SELECT libri.*
FROM libri
LEFT JOIN prestiti
ON libri.id_libro = prestiti.id_libro
AND prestiti.data_restituzione IS NULL
WHERE prestiti.id_prestito IS NULL
ORDER BY libri.id_libro;

-- Storico dei prestiti di un utente
PREPARE storico_utente (INTEGER) AS
SELECT utenti.id_utente, utenti.nome, utenti.cognome,
       libri.titolo, prestiti.data_prestito,
       prestiti.data_restituzione,
       CASE
           WHEN prestiti.data_restituzione IS NULL THEN 'In corso'
           ELSE 'Terminato'
       END AS stato
FROM prestiti
INNER JOIN utenti ON prestiti.id_utente = utenti.id_utente
INNER JOIN libri ON prestiti.id_libro = libri.id_libro
WHERE utenti.id_utente = $1
ORDER BY prestiti.data_prestito DESC;

-- Numero di prestiti effettuati da ogni utente
SELECT utenti.id_utente, utenti.nome, utenti.cognome,
       COUNT(prestiti.id_prestito) AS numero_prestiti
FROM utenti
LEFT JOIN prestiti ON utenti.id_utente = prestiti.id_utente
GROUP BY utenti.id_utente, utenti.nome, utenti.cognome
ORDER BY numero_prestiti DESC;

-- Riepilogo generale della biblioteca
SELECT
    (SELECT COUNT(*) FROM libri) AS totale_libri,
    (SELECT COUNT(*) FROM utenti) AS totale_utenti,
    COUNT(*) AS totale_prestiti,
    COUNT(*) FILTER (WHERE data_restituzione IS NULL)
        AS prestiti_attivi,
    COUNT(*) FILTER (WHERE data_restituzione IS NOT NULL)
        AS prestiti_terminati,
    (SELECT COUNT(*) FROM libri) -
    COUNT(*) FILTER (WHERE data_restituzione IS NULL)
        AS libri_disponibili
FROM prestiti;

