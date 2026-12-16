
# Library Database

Database relazionale per la gestione di una biblioteca, sviluppato
interamente in SQL utilizzando PostgreSQL.

Il progetto permette di gestire libri, utenti e prestiti, controllare
la disponibilità dei libri e consultare lo storico dei prestiti.

## Funzionalità

- Inserimento, ricerca, modifica ed eliminazione dei libri.
- Registrazione, ricerca, modifica ed eliminazione degli utenti.
- Registrazione e gestione dei prestiti.
- Registrazione della restituzione dei libri.
- Visualizzazione dei prestiti in corso e terminati.
- Visualizzazione dei libri disponibili.
- Consultazione dello storico dei prestiti per utente.
- Visualizzazione delle statistiche generali della biblioteca.

## Struttura del database

Il database è composto da tre tabelle:

- `libri`: contiene le informazioni relative ai libri.
- `utenti`: contiene i dati degli utenti registrati.
- `prestiti`: gestisce le informazioni relative ai prestiti
  e alle restituzioni.

Le tabelle sono collegate attraverso chiavi primarie ed esterne.
Un indice univoco parziale impedisce di registrare più prestiti
contemporaneamente per lo stesso libro.

## Tecnologie utilizzate

- SQL
- PostgreSQL
- pgAdmin 4
- Visual Studio Code

## Struttura del progetto

- `schema.sql`: creazione delle tabelle e dei vincoli.
- `insert_data.sql`: inserimento dei dati di esempio.
- `queries.sql`: operazioni CRUD, ricerche, gestione dei prestiti
  e statistiche.
- `README.md`: documentazione del progetto.

## Competenze applicate

- Progettazione di database relazionali.
- Operazioni CRUD.
- Chiavi primarie ed esterne.
- Vincoli di integrità.
- Indici univoci parziali.
- INNER JOIN e LEFT JOIN.
- Sottoquery.
- Funzioni di aggregazione.
- Interrogazioni parametrizzate con PREPARE ed EXECUTE.

## Obiettivo del progetto

Progetto personale realizzato per consolidare le conoscenze
di SQL e PostgreSQL acquisite durante il percorso universitario
in Informatica per le Aziende Digitali.