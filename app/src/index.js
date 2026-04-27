const express = require('express');
const app = express();
const port = process.env.PORT || 8080;

app.get('/', (req, res) => {
  res.send('¡Hola! Despliegue exitoso en Azure App Service / Static Web Apps.');
});

app.listen(port, () => {
  console.log(`App escuchando en el puerto ${port}`);
});
