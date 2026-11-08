# Diario caffè

Libreria dei caffè specialty e diario delle estrazioni (espresso, AeroPress, filtro, moka).
Web app installabile su iPhone e Mac, ospitata su GitHub Pages, con i dati sincronizzati su Supabase.

## Com'è fatta

- `index.html`: tutta l'app.
- `config.js`: indirizzo e chiave pubblica del progetto Supabase.
- `sw.js`, `manifest.webmanifest`, `icons/`: installazione nella schermata Home e funzionamento offline.
- `vendor/`: libreria Supabase (versione 2.117.3), inclusa nel sito così funziona anche offline.
- `supabase/schema.sql`: tabelle, regole di sicurezza e cartella delle foto da creare su Supabase.

## Ruota degli aromi

Pagina "Ruota degli aromi" (dalla libreria, indirizzo `#ruota`) e campo "Aromi percepiti" nel modulo di ogni estrazione.
La ruota segue la Coffee Taster's Flavor Wheel di SCA e World Coffee Research (2016), in italiano o in inglese.
Si possono scegliere aromi di qualsiasi livello, dalle categorie generali ("Fruttato") a quelli specifici ("Lampone").
Gli aromi scelti sono salvati nell'estrazione (`aromas`, percorsi come `fruity.berry.raspberry`), quindi finiscono anche nel backup.

## Configurazione (una volta sola)

1. Crea un progetto gratuito su supabase.com.
2. In SQL Editor incolla `supabase/schema.sql` e premi Run.
3. In Authentication → Users crea il tuo utente (Add user → Create new user, con "Auto Confirm User").
4. In Authentication → Sign In / Providers disattiva "Allow new users to sign up", così nessun altro può registrarsi.
5. In Project Settings → API Keys copia l'URL del progetto e la chiave publishable (o anon) dentro `config.js`.
6. In GitHub → Settings → Pages scegli "Deploy from a branch", ramo `main`, cartella `/ (root)`.

## Installazione su iPhone

Apri l'indirizzo GitHub Pages in Safari → Condividi → Aggiungi alla schermata Home.

## Backup

Dal fondo della libreria: "Esporta backup" crea un file con caffè, foto ed estrazioni (salvalo su iCloud Drive);
"Importa backup" lo ricarica.
