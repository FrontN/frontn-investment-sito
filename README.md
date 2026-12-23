# Front’N Investment — pannello di controllo

Schermata di accesso ai pannelli (Crypto, Azioni e Controllo versione C). I pannelli veri e i dati stanno in un repository privato.

- La pagina è pubblica ma vuota: si riempie solo dopo aver inserito un token di GitHub con accesso al repository privato.
- Il token resta nel browser, cifrato con una password (PBKDF2 + AES-GCM), e va solo a `api.github.com`.
- Token consigliato: fine-grained, un solo repository, permesso **Contents: Read and write**, scadenza 1 anno.

## Copyright

Copyright © 2026 Front’N. Tutti i diritti riservati: vedi [`LICENSE`](LICENSE).
