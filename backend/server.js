// 1. Import the Express library
const express = require('express');

// 2. Create an app (your server)
const app = express();

// 3. Define a route (API endpoint)
app.get('/welcome', (req, res) => {
  res.json({ message: 'Hello from backend' });
});

// 4. Start the server
app.listen(3000, () => {
  console.log('Server running on http://localhost:3000');
});
