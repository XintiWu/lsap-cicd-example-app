// app.js
const express = require("express");
const app = express();
const unusedVariable = "this will cause linting error"; // ESLint error: unused variable

app.get("/", (req, res) => {
  res
    .status(200)
    .send("<h1>Welcome to the CI/CD Workshop!</h1><p>Testing Phase 1: Staging Deployment</p>");
});

app.get('/time', (req, res) => {
  res.json({
    now: new Date().toISOString()
  });
});

app.get('/health', (req, res) => {
  res.status(200).json({
    status: 'healthy',
    timestamp: new Date().toISOString()
  });
});

module.exports = app;
