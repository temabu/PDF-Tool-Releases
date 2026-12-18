import * as pdfjsLib from './lib/pdfjs/build/pdf.mjs';

const pdfjsRoot = new URL('./lib/pdfjs/', import.meta.url);

pdfjsLib.GlobalWorkerOptions.workerSrc = new URL('build/pdf.worker.mjs', pdfjsRoot).href;

export function loadPdfDocument(path) {
  return pdfjsLib.getDocument({
    url: `/api/file?path=${encodeURIComponent(path)}`,
    cMapUrl: new URL('cmaps/', pdfjsRoot).href,
    cMapPacked: true,
    standardFontDataUrl: new URL('standard_fonts/', pdfjsRoot).href,
    wasmUrl: new URL('wasm/', pdfjsRoot).href,
  }).promise;
}

export async function renderPageToCanvas(pdfDocument, pageNumber, canvas, maxDimension = 600) {
  const page = await pdfDocument.getPage(pageNumber);
  const initialViewport = page.getViewport({ scale: 96 / 72 });
  const scale = typeof maxDimension === 'number'
    ? Math.min(1, maxDimension / Math.max(initialViewport.width, initialViewport.height))
    : Math.min(maxDimension.width / initialViewport.width, maxDimension.height / initialViewport.height);
  const viewport = page.getViewport({ scale: (96 / 72) * scale });

  canvas.width = Math.ceil(viewport.width);
  canvas.height = Math.ceil(viewport.height);
  const context = canvas.getContext('2d', { alpha: false });
  if (!context) throw new Error('Could not create a canvas context.');

  try {
    await page.render({ canvasContext: context, viewport }).promise;
  } finally {
    page.cleanup();
  }
}
