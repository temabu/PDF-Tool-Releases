# Quick Start - PDF Browser Proof of Concept

## 1. Build & Run

```bash
cd PDFTool
dotnet build src/PdfTool.App/PdfTool.App.csproj
dotnet run --project src/PdfTool.App/PdfTool.App.csproj
```

The app will start on: `http://127.0.0.1:5080`

## 2. Access the File Browser

Open your browser and go to:
```
http://127.0.0.1:5080/file-browser.html
```

## 3. Select a PDF

You have three options:

### Option A: Drag & Drop
- Drag a PDF file from your computer onto the purple drop zone
- The app will automatically resolve the file or upload it

### Option B: Click to Browse
- Click the drop zone to open a file picker
- Select a PDF from your computer

### Option C: Folder Navigation
- Use the folder browser section
- Click folder names to navigate into them
- Click the PDF names to select them

## 4. View PDF

After selecting a PDF, you'll see:
- **File Name**: The PDF filename
- **Size**: File size in bytes/KB/MB
- **Pages**: Number of pages in the PDF

Then use:
- **👁️ View File**: Opens the PDF in a new tab (native PDF viewer)
- **🖼️ View Pages**: Opens a new tab showing page thumbnails

## 5. Page Thumbnails

The Pages view shows:
- All pages as a grid of thumbnails
- Page numbers below each thumbnail
- A progress bar showing completed previews, percentage, and failures
- A Landscape previews switch: makes gallery items landscape without rotating page content
- Click a thumbnail for a centered preview fitted to 80% of the browser viewport; the page is re-rendered at preview size. Close the preview or press Escape to return to the gallery
- Use the separate checkboxes to select pages
- Top checkboxes select odd pages, even pages, all pages, or unselect all (each replaces the current selection)
- Copy selection copies QPDF syntax for PDFTool: `1-z:odd`, `1-z:even`, `1-z`, or custom ranges such as `1-3,5,8-10`. With no pages selected, Copy is disabled.
- Shrink thumbnails shows more gallery items; zoom size is independent of thumbnail size
- Status bar showing selection information

## Features Demonstrated

✅ **Drag & Drop file upload**
✅ **Folder navigation & browsing**
✅ **File selection**
✅ **PDF viewing**
✅ **Page thumbnail generation** (using locally bundled PDF.js)
✅ **Responsive design**
✅ **Real-time page count**

## File Locations

- **Source Folder**: `C:\Users\WF34DF\OneDrive - ING\Documents\Apps\`
- **Uploaded Files**: `%TEMP%\PdfTool\drop\`

## Troubleshooting

### Thumbnails fail to load
- Confirm the files under `wwwroot\lib\pdfjs` are present in the app output
- Check that the browser can load `/api/file` and the PDF.js worker from `/lib/pdfjs/build/pdf.worker.mjs`

### "File must be inside Source folder" error
- Copy PDF to the Source folder first
- Or drag/drop to upload it
- Source folder: `C:\Users\WF34DF\OneDrive - ING\Documents\Apps\`

### Thumbnails loading slowly
- The first load fetches the PDF and starts the local PDF.js worker
- The browser renders thumbnails from the PDF; there is no server-side PNG cache

### Port 5080 already in use
```bash
# Find process using port 5080
netstat -ano | findstr :5080

# Kill the process (replace XXXXX with PID)
taskkill /PID XXXXX /F

# Then run the app again
dotnet run --project src/PdfTool.App/PdfTool.App.csproj
```

## API Endpoints Reference

### GET /file-browser.html
Access the file browser UI

### GET /api/file?path=<pdf_path>
Serves a validated PDF to the browser with byte-range support for PDF.js.

### POST /api/pdfinfo
Get page count of a PDF
```json
{"path": "C:\\path\\to\\file.pdf"}
```
Returns: `{"pages": 12}`

### GET /api/browse?path=<folder_path>&mode=file
Browse folders and list PDF files
Returns: Folders and PDF files in directory

### POST /api/resolve?name=<filename>&size=<bytes>&modified=<timestamp>
Find dropped file in Source folder
Returns: Full path if found

## UI Colors

- **Primary**: Purple gradient (#667eea → #764ba2)
- **Hover**: Lighter purple with shadow
- **Selected**: Purple border with light background
- **Text**: Dark gray (#333) on white background

## Keyboard Shortcuts

Currently supported:
- None (future enhancement)

## Browser DevTools Tips

To debug file browser:
```javascript
// Open browser console (F12) and try:

// Get current selected file
selectedFile

// Get current path
currentPath

// List all API endpoints
// Check Network tab for requests
```

## Next Steps

1. **Test with various PDFs**: Different page counts, sizes, formats
2. **Performance testing**: Measure thumbnail generation time
3. **Page selection**: Extend the UI to actually select pages
4. **Batch operations**: Extract or merge selected pages
5. **Search**: Add full-text search within PDFs

## Support Files

- `PDF_BROWSER_POC.md` - Detailed documentation
- `file-browser.html` - Main UI file
- `file-browser.js` - Frontend logic
- `pdf-viewer.html` - PDF viewer window
- `pdf-pages.html` - Thumbnail viewer window
- `pdfjs-renderer.js` - PDF.js loading and canvas rendering

---

**Happy PDF browsing! 📄**
