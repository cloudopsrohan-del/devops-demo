const express = require('express');
const app = express();
const PORT = 3000;

// Simple home route
app.get('/', (req, res) => {
  const message = process.env.APP_MESSAGE || 'Hello DevOps Student! Demo successful!';
  const version = process.env.APP_VERSION || '1.0.0';
  
  res.send(`
    <html>
      <head>
        <title>DevOps Demo App</title>
        <style>
          body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }
          .container { max-width: 800px; margin: 0 auto; }
          .success { color: #2ecc71; font-size: 24px; margin-bottom: 20px; }
          .info { background: #f8f9fa; padding: 20px; border-radius: 5px; margin: 20px 0; }
        </style>
      </head>
      <body>
        <div class="container">
          <div class="success">✅ DevOps Demo Application</div>
          <h1>${message}</h1>
          <div class="info">
            <p><strong>Version:</strong> ${version}</p>
            <p><strong>Server Time:</strong> ${new Date().toLocaleString()}</p>
            <p><strong>Environment:</strong> ${process.env.NODE_ENV || 'development'}</p>
          </div>
          <p>This application was automatically deployed to EC2 using CI/CD!</p>
        </div>
      </body>
    </html>
  `);
});

// Health check endpoint
app.get('/health', (req, res) => {
  res.json({ 
    status: 'healthy', 
    timestamp: new Date().toISOString(),
    version: process.env.APP_VERSION || '1.0.0'
  });
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`🚀 DevOps Demo app running on port ${PORT}`);
  console.log(`📍 Access it at: http://YOUR_EC2_IP:${PORT}`);
});