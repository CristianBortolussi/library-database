CREATE TABLE libri (
    id_libro SERIAL PRIMARY KEY,
    titolo VARCHAR(150) NOT NULL,
    autore VARCHAR(100) NOT NULL,
    anno_pubblicazione INTEGER,
    genere VARCHAR(50)
);


CREATE TABLE utenti (
    id_utente SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    cognome VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20)
);


CREATE TABLE prestiti (
    id_prestito SERIAL PRIMARY KEY,
    id_libro INTEGER NOT NULL,
    id_utente INTEGER NOT NULL,
    data_prestito DATE NOT NULL,
    data_restituzione DATE,

    FOREIGN KEY (id_libro) REFERENCES libri(id_libro),
    FOREIGN KEY (id_utente) REFERENCES utenti(id_utente),

    CHECK (data_restituzione >= data_prestito)
);

CREATE UNIQUE INDEX prestito_unico
ON prestiti (id_libro)
WHERE data_restituzione IS NULL;