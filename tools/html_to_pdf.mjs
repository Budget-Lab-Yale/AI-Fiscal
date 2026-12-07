// Print an HTML file to PDF with the headless Chromium the chart toolchain
// installs (report/build_report.R calls this).
//
//   node tools/html_to_pdf.mjs <in.html> <out.pdf>

import { resolve } from "node:path";
import { pathToFileURL } from "node:url";
import { chromium } from "playwright";

const [input, output] = process.argv.slice(2);
if (!input || !output) {
  console.error("Usage: node tools/html_to_pdf.mjs <in.html> <out.pdf>");
  process.exit(1);
}

const browser = await chromium.launch();
const page = await browser.newPage();
await page.goto(pathToFileURL(resolve(input)).href, { waitUntil: "load" });
await page.pdf({
  path: resolve(output),
  format: "Letter",
  margin: { top: "0.9in", bottom: "0.9in", left: "1in", right: "1in" },
  printBackground: true,
  displayHeaderFooter: true,
  headerTemplate: "<span></span>",
  footerTemplate:
    '<div style="width:100%;text-align:center;font-size:8px;color:#666;"><span class="pageNumber"></span></div>',
});
await browser.close();
