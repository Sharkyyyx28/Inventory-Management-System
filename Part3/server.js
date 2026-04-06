const express = require('express');
const app = express();
const alertsRoute = require('./routes/alerts');

app.use(express.json());
app.use('/api', alertsRoute);

app.listen(3000, () => {
  console.log('Server running on port 3000');
});