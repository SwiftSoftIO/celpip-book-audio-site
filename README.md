# book.celpippracticeexam.com

Audio companion site for the book *CELPIP Target 11*. Static files served by nginx, deployed with Coolify (Dockerfile build pack, port 80).

- `pages/` holds every HTML page. `pages/t1-l1.html` is served at `/t1-l1`, `pages/errata.html` at `/errata`. Edit these, then press Redeploy in Coolify.
- `site.tar.part-*` holds the audio files (split so each file fits the GitHub web uploader). The Dockerfile joins and unpacks them.
