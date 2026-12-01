const express = require('express');
const helmet = require('helmet');
const fs = require('fs');

const app = express();
const PORT = process.env.PORT || 3000;
// Fichier ecrit par Vault Agent dans le pod (Phase 3)
const SECRET_FILE = '/vault/secrets/app-message';

app.disable('x-powered-by');
app.use(helmet());

function readSecretMessage() {
  try {
    return fs.readFileSync(SECRET_FILE, 'utf8').trim();
  } catch (err) {
    return 'aucun secret injecte (Vault non configure)';
  }
}

app.get('/', (req, res) => {
  res.json({
    app: 'devsecops-app',
    message: readSecretMessage()
  });
});

app.get('/health', (req, res) => {
  res.type('text/plain').send('ok');
});

app.listen(PORT, () => {
  console.log('devsecops-app en ecoute sur le port ' + PORT);
});

// DEMO VOLONTAIREMENT VULNERABLE - NE PAS FUSIONNER
app.get('/calc', (req, res) => {
  res.send(String(eval(req.query.expr)));
});
