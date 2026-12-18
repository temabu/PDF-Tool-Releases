# PDF Browser & Page Thumbnail Viewer - Proof of Concept

This proof of concept demonstrates a browser-based PDF file selection and viewing interface with page thumbnails rendered locally in the browser by PDF.js.

## Features

### 1. **File Browser Interface** (`file-browser.html`)
- **Drag & Drop**: Drop PDF files directly onto the drop zone
- **File Upload**: Browse your computer for PDF files
- **Folder Navigation**: Browse the configured Source folder
- **File Selection**: Browse and select PDFs from the Source directory
- **Page Count Display**: Shows the number of pages in the selected PDF
- **File Information**: Displays file size and other metadata

### 2. **PDF Viewer** (`pdf-viewer.html`)
- Opens the selected PDF in an embedded viewer
- Full browser PDF viewing capabilities
- Simple close button to return to the browser

### 3. **Page Thumbnail Viewer** (`pdf-pages.html`)
- **Grid View**: Displays all pages as clickable thumbnail cards
- **Progress**: Completed/total previews, percentage, and separate loaded/failed counts remain visible during generation.
- **Landscape Previews**: The switch makes gallery items wider with landscape thumbnail frames. Page content retains its original orientation; no regeneration is needed.
- **Zoom**: Click a thumbnail (or focus it and press Enter/Space) for a centered modal occupying 80% of the browser viewport. The PDF page is re-rendered to fit the preview instead of enlarging the small gallery canvas. Click the preview, use Close preview, or press Escape to restore the gallery. The original item, selection, and scroll position remain unchanged.
- **Zoom Animation**: The preview scales and fades in around the browser center; closing reverses the animation. Reduced-motion preferences disable animation.
- **Page Selection**: The checkbox and its label sit below, outside the thumbnail zoom button. Click the label or checkbox (or use Space) to select without opening zoom.
- **Selection Presets**: Top checkboxes replace the selection with odd pages, even pages, all pages, or no pages. Individual selection remains available.
- **QPDF Selection**: The read-only output and Copy selection button share a toolbar with the page-selection checkboxes. They provide `1-z:odd`, `1-z:even`, `1-z`, or compact custom ranges such as `1-3,5,8-10` for PDFTool processing. No selection produces an empty output and disables Copy; it must not be passed to QPDF as an all-pages default. This PoC does not automatically apply the selection to a processing tab.
- **Shrink Thumbnails**: Smaller gallery items show more pages. Zoom size remains fitted to the viewport and does not depend on thumbnail size.
- **Responsive Layout**: Automatically adjusts to screen size
- **Status Bar**: Shows loading progress and selected pages
- **Browser Rendering**: Uses the bundled PDF.js worker to render PDF pages directly to canvases

## Architecture

### Frontend Components

#### file-browser.html
- Modern, responsive UI with gradient styling
- Tab-based interface for three main sections:
  1. Drag & Drop file upload
  2. Source folder browsing
  3. File information display

#### file-browser.js
- Handles drag & drop functionality
- Manages folder navigation
- Integrates with backend APIs for file resolution
- Provides real-time page count feedback
- Formats file information for display

#### pdf-viewer.html
- Simple wrapper for browser's native PDF viewing
- Displays PDF directly via embedded iframe
- Shows file name and close button in header

#### pdf-pages.html
- Infinite grid layout for page thumbnails
- Click-to-zoom and separate page-selection checkboxes
- Status bar showing current state
- Responsive design for various screen sizes

### Backend Components

#### pdfjs-renderer.js
- Loads the locally bundled PDF.js distribution and worker
- Fetches the validated PDF through `/api/file` and renders page canvases in the browser
- Includes CMaps, standard fonts, and WebAssembly assets for broader PDF compatibility

#### Program.cs Updates
- `/api/file` supports byte-range requests so PDF.js can fetch the document incrementally
- No server-side thumbnail process or PNG cache is required

#### PDF.js Assets
- `wwwroot/lib/pdfjs/build/pdf.mjs` and `pdf.worker.mjs`
- `cmaps`, `standard_fonts`, and `wasm` directories
- Version and license are included beside the bundled files

## Usage

### Starting the Application

```bash
cd src/PdfTool.App
dotnet run
```

The application will start on `http://127.0.0.1:5080`

### Accessing the File Browser

1. Navigate to `http://127.0.0.1:5080/file-browser.html`
2. Choose how to select a PDF:
   - **Drag & Drop**: Drag a PDF onto the drop zone
   - **Browse**: Click the drop zone to open file picker
   - **Folder Browse**: Navigate the Source folder and click a PDF

### Viewing a PDF

Once a PDF is selected:
- Click **👁️ View File** to open in PDF viewer
- Click **🖼️ View Pages** to view page thumbnails

## Technical Details

### File Upload & Resolution

The application uses a two-tier approach:

1. **Local Path Resolution**: First attempts to find the dropped file in the Source folder by:
   - Filename
   - File size
   - Modification time

2. **Upload Fallback**: If local file not found, uploads to temporary staging folder
   - Validates that uploaded file is a valid PDF
   - Stores in `%TEMP%/PdfTool/drop/` with temporary ID

### Thumbnail Generation

The browser opens the PDF via the validated `/api/file` endpoint. PDF.js renders
each requested page to a canvas, with at most two pages rendered concurrently.
There is no Inkscape process, generated PNG file, or server-side thumbnail cache.

### Folder Navigation

The folder browser is restricted to the configured Source folder:
- Located at: `C:\Users\WF34DF\OneDrive - ING\Documents\Apps\` (configurable)
- Can navigate up to parent folders within Source root
- Shows only PDF files in file list
- Shows all accessible subdirectories in folder list

## Configuration

Settings are stored in app settings and can be modified via `/api/settings` endpoint:

```json
{
  "qpdf_path": "path/to/qpdf/bin",
  "source_path": "path/to/source/folder",
  "output_path": "path/to/output/folder"
}
```

## Browser Compatibility

Tested and working with:
- Microsoft Edge (Chromium-based)
- Google Chrome
- Brave
- Firefox

## Security Features

- **Local-Only Access**: Restricted to loopback addresses (127.0.0.1, localhost, [::1])
- **Path Validation**: All file access validated against Source folder
- **Source Folder Restriction**: Files must be in Source folder or Upload staging folder
- **CSRF Protection**: POST requests require `X-PdfTool: 1` header
- **Input Sanitization**: File names validated and sanitized

## Future Enhancements

1. **Page Selection**:
   - Multi-select pages from thumbnail viewer
   - Generate new PDFs with selected pages only
   - Export selected pages to separate files

2. **Search & Filter**:
   - Full-text search within PDF
   - Filter thumbnails by page content
   - Bookmark important pages

3. **Batch Operations**:
   - Merge multiple PDFs
   - Extract page ranges
   - Apply watermarks

4. **Advanced Thumbnail Options**:
   - Customizable DPI/resolution
   - Page number overlays
   - Thumbnail size preferences

5. **Page Annotations**:
   - Add notes to pages
   - Highlight sections
   - Save annotations

## Project Structure

```
wwwroot/
├── file-browser.html          # Main file browser UI
├── file-browser.js            # File browser logic
├── pdf-viewer.html            # PDF viewer window
├── pdf-pages.html             # Page thumbnail viewer
├── pdfjs-renderer.js          # Shared PDF.js loading and rendering
├── lib/pdfjs/                 # Bundled PDF.js modules, worker, and assets
├── app.css                    # Existing styles
├── app.js                     # Existing app logic
└── tabs.js                    # Existing tab system

src/PdfTool.App/
├── Program.cs                 # Main app + API endpoints
├── QpdfRunner.cs              # Existing: QPDF integration
├── Operations.cs              # Existing: PDF operations
├── SettingsStore.cs           # Existing: Settings management
└── ...
```

## Testing

To test the proof of concept:

1. Place a PDF file in the Source folder
2. Open file browser: `http://127.0.0.1:5080/file-browser.html`
3. Select the PDF using any method (drag/drop or browse)
4. Click "View Pages" to see thumbnails
5. Click "View File" to open the PDF

## Dependencies

- **PDF.js**: Bundled locally from `pdfjs-dist` 6.5.438 under Apache 2.0
  - Renders page thumbnails in the browser; no separate renderer installation is required

- **.NET Runtime**:
  - Target Framework: .NET 9.0
  - ASP.NET Core: 9.0

- **Frontend**: 
  - Pure JavaScript (no frameworks required)
  - CSS3 for styling
  - HTML5 for structure

## Notes

- PDF.js fetches PDF data from the local server and renders page canvases in the browser
- Page navigation remains responsive even during thumbnail generation

## License

Same as PDFTool project

---

**Created**: December 2026
**Purpose**: Proof of concept for browser-based PDF file selection and page thumbnail viewing
