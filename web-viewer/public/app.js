let currentFiles = [];

async function loadFiles() {
    try {
        const response = await fetch('/api/files');
        const files = await response.json();
        currentFiles = files;
        renderFileTree(files);
    } catch (error) {
        console.error('Error loading files:', error);
        document.getElementById('file-tree').innerHTML = '<div class="loading">Error loading files</div>';
    }
}

function renderFileTree(files) {
    const fileTree = document.getElementById('file-tree');
    
    const organized = {
        'App': [],
        'Models': [],
        'Services': [],
        'Views': [],
        'Other': []
    };
    
    files.forEach(file => {
        if (file.path.includes('Models/')) {
            organized['Models'].push(file);
        } else if (file.path.includes('Services/')) {
            organized['Services'].push(file);
        } else if (file.path.includes('Views/')) {
            organized['Views'].push(file);
        } else if (file.name === 'MYPAApp.swift') {
            organized['App'].push(file);
        } else {
            organized['Other'].push(file);
        }
    });
    
    let html = '';
    
    for (const [category, categoryFiles] of Object.entries(organized)) {
        if (categoryFiles.length > 0) {
            html += `<div class="category"><strong>${category}</strong></div>`;
            categoryFiles.forEach(file => {
                const icon = getFileIcon(file.type);
                html += `
                    <div class="file-item" onclick="loadFileContent('${file.path}', '${file.name}')">
                        <span class="file-icon">${icon}</span>
                        <span>${file.name}</span>
                    </div>
                `;
            });
        }
    }
    
    fileTree.innerHTML = html;
}

function getFileIcon(type) {
    switch(type) {
        case 'swift': return '📄';
        case 'markdown': return '📝';
        default: return '📋';
    }
}

async function loadFileContent(path, name) {
    try {
        const response = await fetch(`/api/file-content?path=${encodeURIComponent(path)}`);
        const data = await response.json();
        
        if (data.content) {
            showCodeViewer(name, data.content);
            
            document.querySelectorAll('.file-item').forEach(item => {
                item.classList.remove('active');
            });
            event.target.closest('.file-item').classList.add('active');
        }
    } catch (error) {
        console.error('Error loading file content:', error);
    }
}

function showCodeViewer(fileName, content) {
    document.getElementById('welcome').style.display = 'none';
    document.getElementById('code-viewer').style.display = 'block';
    document.getElementById('current-file').textContent = fileName;
    document.getElementById('code-content').textContent = content;
}

function showWelcome() {
    document.getElementById('welcome').style.display = 'block';
    document.getElementById('code-viewer').style.display = 'none';
    document.querySelectorAll('.file-item').forEach(item => {
        item.classList.remove('active');
    });
}

loadFiles();
