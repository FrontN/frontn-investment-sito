# Front’N Investment — pannello di controllo

Schermata di accesso ai pannelli (Patrimonio, Crypto, Azioni, Controllo C, Controllo A e Chiavi). I pannelli veri e i dati stanno in due repository privati.

- La pagina è pubblica ma vuota: si riempie solo dopo aver inserito un token di GitHub con accesso ai due repository privati.
- Il token resta nel browser, cifrato con una password (PBKDF2 + AES-GCM), e va solo a `api.github.com`.
- Token consigliato: fine-grained, con accesso a `crypto-versione-c` e `frontn-investment`, permesso **Contents: Read and write**, scadenza 1 anno.

## Copyright

Copyright © 2026 Front’N. Tutti i diritti riservati: vedi [`LICENSE`](LICENSE).
