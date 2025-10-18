const express = require('express');
const fs = require('fs');
const path = require('path');

const app = express();
const PORT = 5000;

app.use(express.static('public'));

app.get('/api/files', (req, res) => {
  const iosDir = path.join(__dirname, '..', 'MYPA-iOS');
  const files = [];
  
  function scanDirectory(dir, prefix = '') {
    const items = fs.readdirSync(dir);
    items.forEach(item => {
      const fullPath = path.join(dir, item);
      const stat = fs.statSync(fullPath);
      const relativePath = path.join(prefix, item);
      
      if (stat.isDirectory()) {
        scanDirectory(fullPath, relativePath);
      } else if (item.endsWith('.swift') || item.endsWith('.md') || item === 'Package.swift' || item === 'Info.plist') {
        files.push({
          name: item,
          path: relativePath,
          type: item.endsWith('.swift') ? 'swift' : item.endsWith('.md') ? 'markdown' : 'other'
        });
      }
    });
  }
  
  scanDirectory(iosDir);
  res.json(files);
});

app.get('/api/file-content', (req, res) => {
  const filePath = req.query.path;
  if (!filePath) {
    return res.status(400).json({ error: 'Path parameter required' });
  }
  
  const fullPath = path.join(__dirname, '..', 'MYPA-iOS', filePath);
  
  if (!fullPath.startsWith(path.join(__dirname, '..', 'MYPA-iOS'))) {
    return res.status(403).json({ error: 'Access denied' });
  }
  
  try {
    const content = fs.readFileSync(fullPath, 'utf8');
    res.json({ content });
  } catch (error) {
    res.status(404).json({ error: 'File not found' });
  }
});

app.listen(PORT, '0.0.0.0', () => {
  console.log(`MYPA Web Viewer running on http://0.0.0.0:${PORT}`);
});
