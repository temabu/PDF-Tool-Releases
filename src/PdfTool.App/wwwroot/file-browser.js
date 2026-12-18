const $ = id => document.getElementById(id);

let selectedFile = null;
let currentPath = '';
let pathHistory = [];

// Elements
const dropZone = $('dropZone');
const fileInput = $('fileInput');
const fileInfo = $('fileInfo');
const fileName = $('fileName');
const fileSize = $('fileSize');
const pageCount = $('pageCount');
const viewFileBtn = $('viewFileBtn');
const viewPagesBtn = $('viewPagesBtn');
const status = $('status');
const pathDisplay = $('pathDisplay');
const folderList = $('folderList');
const pdfList = $('pdfList');
const backButton = $('backButton');
const rootButton = $('rootButton');

// Initialize
async function init() {
    setupDragDrop();
    setupFileInput();
    setupButtons();
    await browsePath(''); // Start at root
}

// Drag and Drop
function setupDragDrop() {
    dropZone.addEventListener('click', () => fileInput.click());
    
    ['dragenter', 'dragover', 'dragleave', 'drop'].forEach(event => {
        dropZone.addEventListener(event, preventDefaults);
    });

    function preventDefaults(e) {
        e.preventDefault();
        e.stopPropagation();
    }

    ['dragenter', 'dragover'].forEach(event => {
        dropZone.addEventListener(event, () => dropZone.classList.add('dragover'));
    });

    ['dragleave', 'drop'].forEach(event => {
        dropZone.addEventListener(event, () => dropZone.classList.remove('dragover'));
    });

    dropZone.addEventListener('drop', handleDrop);
}

async function handleDrop(e) {
    const files = e.dataTransfer.files;
    if (files.length > 0) {
        const file = files[0];
        if (file.type === 'application/pdf') {
            await loadFile(file);
        } else {
            showStatus('error', '❌ Please drop a PDF file');
        }
    }
}

function setupFileInput() {
    fileInput.addEventListener('change', async (e) => {
        if (e.target.files.length > 0) {
            await loadFile(e.target.files[0]);
        }
    });
}

async function loadFile(file) {
    selectedFile = {
        name: file.name,
        size: file.size,
        lastModified: file.lastModified
    };

    fileName.textContent = file.name;
    fileSize.textContent = formatBytes(file.size);
    pageCount.textContent = 'Loading...';
    fileInfo.classList.add('show');

    // Try to resolve the file path
    try {
        showStatus('loading', '🔍 Locating file...');
        const response = await fetch(`/api/resolve?name=${encodeURIComponent(file.name)}&size=${file.size}&modified=${file.lastModified}`);
        const data = await response.json();
        
        if (data.path) {
            selectedFile.path = data.path;
            showStatus('success', '✓ File located');
            
            // Get page count
            try {
                const infoResponse = await fetch('/api/pdfinfo', {
                    method: 'POST',
                    headers: { 'Content-Type': 'application/json', 'X-PdfTool': '1' },
                    body: JSON.stringify({ path: data.path })
                });
                const infoData = await infoResponse.json();
                pageCount.textContent = infoData.pages || 'Unknown';
                viewFileBtn.disabled = false;
                viewPagesBtn.disabled = false;
            } catch (e) {
                pageCount.textContent = 'Unknown';
                viewFileBtn.disabled = false;
                viewPagesBtn.disabled = false;
            }
        } else {
            showStatus('error', '❌ Could not locate file in source folder');
            uploadFile(file);
        }
    } catch (e) {
        console.error('Error:', e);
        uploadFile(file);
    }
}

async function uploadFile(file) {
    try {
        showStatus('loading', '📤 Uploading file...');
        const formData = new FormData();
        formData.append('name', file.name);
        const fileData = new Uint8Array(await file.arrayBuffer());
        formData.append('file', new Blob([fileData], { type: 'application/pdf' }), file.name);

        const uploadResponse = await fetch(`/api/upload?name=${encodeURIComponent(file.name)}`, {
            method: 'POST',
            headers: { 'X-PdfTool': '1' },
            body: file.stream()
        });

        if (!uploadResponse.ok) {
            throw new Error('Upload failed');
        }

        const uploadData = await uploadResponse.json();
        selectedFile.path = uploadData.path;

        // Get page count
        const infoResponse = await fetch('/api/pdfinfo', {
            method: 'POST',
            headers: { 'Content-Type': 'application/json', 'X-PdfTool': '1' },
            body: JSON.stringify({ path: uploadData.path })
        });
        const infoData = await infoResponse.json();
        pageCount.textContent = infoData.pages || 'Unknown';
        
        showStatus('success', '✓ File uploaded successfully');
        viewFileBtn.disabled = false;
        viewPagesBtn.disabled = false;
    } catch (e) {
        showStatus('error', '❌ Upload error: ' + e.message);
        viewFileBtn.disabled = true;
        viewPagesBtn.disabled = true;
    }
}

function setupButtons() {
    viewFileBtn.addEventListener('click', () => {
        if (selectedFile && selectedFile.path) {
            window.open(`/pdf-viewer.html?path=${encodeURIComponent(selectedFile.path)}`, '_blank');
        }
    });

    viewPagesBtn.addEventListener('click', () => {
        if (selectedFile && selectedFile.path) {
            window.open(`/pdf-pages.html?path=${encodeURIComponent(selectedFile.path)}`, '_blank');
        }
    });

    backButton.addEventListener('click', goBack);
    rootButton.addEventListener('click', () => browsePath(''));
}

async function browsePath(path) {
    try {
        showStatus('loading', '<span class="spinner"></span>Loading...');
        const response = await fetch(`/api/browse?path=${encodeURIComponent(path)}&mode=file`);
        const data = await response.json();

        if (data.error) {
            showStatus('error', '❌ ' + data.error);
            return;
        }

        currentPath = data.path;
        pathDisplay.textContent = data.path || 'Root';
        backButton.disabled = !data.parent;

        // Clear lists
        folderList.innerHTML = '';
        pdfList.innerHTML = '';

        // Add folders
        data.dirs.forEach(dir => {
            const item = document.createElement('div');
            item.className = 'folder-item';
            item.textContent = '📁 ' + dir;
            item.addEventListener('click', () => browsePath(joinPath(data.path, dir)));
            folderList.appendChild(item);
        });

        // Add PDFs
        data.files.forEach(file => {
            const item = document.createElement('div');
            item.className = 'pdf-item';
            item.textContent = '📄 ' + file;
            item.addEventListener('click', () => selectPDFFromBrowser(joinPath(data.path, file), file));
            pdfList.appendChild(item);
        });

        status.classList.remove('show');
    } catch (e) {
        showStatus('error', '❌ Error: ' + e.message);
    }
}

function joinPath(dir, name) {
    if (!dir) return name;
    return dir + '\\' + name;
}

function goBack() {
    if (currentPath) {
        const parent = currentPath.substring(0, currentPath.lastIndexOf('\\'));
        browsePath(parent || '');
    }
}

function selectPDFFromBrowser(fullPath, fileName) {
    // Deselect all
    document.querySelectorAll('.pdf-item').forEach(item => item.classList.remove('selected'));
    // Select clicked
    event.target.classList.add('selected');

    selectedFile = {
        name: fileName,
        path: fullPath,
        size: 0,
        lastModified: 0
    };

    fileName.textContent = fileName;
    fileSize.textContent = 'From folder';
    pageCount.textContent = 'Loading...';
    fileInfo.classList.add('show');

    // Get page count
    fetch('/api/pdfinfo', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json', 'X-PdfTool': '1' },
        body: JSON.stringify({ path: fullPath })
    })
    .then(r => r.json())
    .then(data => {
        pageCount.textContent = data.pages || 'Unknown';
        viewFileBtn.disabled = false;
        viewPagesBtn.disabled = false;
    })
    .catch(e => {
        pageCount.textContent = 'Unknown';
        viewFileBtn.disabled = false;
        viewPagesBtn.disabled = false;
    });
}

function showStatus(type, message) {
    status.textContent = message;
    status.className = `status show ${type}`;
}

function formatBytes(bytes) {
    if (bytes === 0) return '0 Bytes';
    const k = 1024;
    const sizes = ['Bytes', 'KB', 'MB', 'GB'];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return Math.round(bytes / Math.pow(k, i) * 100) / 100 + ' ' + sizes[i];
}

// Initialize when DOM is ready
if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', init);
} else {
    init();
}
