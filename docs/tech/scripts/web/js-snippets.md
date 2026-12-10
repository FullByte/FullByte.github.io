---
date: 2026-01-05
modified: 2026-12-10
description: A custom element that checks for cosmetic ad blocking and displays a configurable message.
tags:
- Tech
- Scripting
---

# JS Snippets

## Detect Missing AdBlocker

Shows a message based on whether an ad-like element is hidden by cosmetic filtering. This is a heuristic, not a definitive test for every ad-blocking extension: CSS can hide the bait for other reasons, and some blockers only filter network requests.

Serve the HTML and module from the same directory:

``` html
<!doctype html>
<html lang="en">
<head>
    <title>Example</title>
    <meta charset="UTF-8">
    <script type="module" src="./detect-missing-adblocker.js"></script>
</head> 
<body>
    <detect-missing-adblocker>
        <span slot="message">No cosmetic ad blocking was detected.</span>
    </detect-missing-adblocker>
</body>
</html>
```

The `detect-missing-adblocker.js` looks like this:

``` js
class DetectMissingAdBlocker extends HTMLElement {
  constructor() {
    super();
    this.detectionRun = 0;
    const root = this.attachShadow({ mode: 'open' });
    root.innerHTML = `
      <div id="ftf-dma-note" style="display:none;">
        <slot name="message">This site doesn't display ads. Consider using an ad blocker.</slot>
      </div>
      <div id="ftf-dma-success" style="display:none;">
        <slot name="success">Cosmetic ad blocking detected. This site doesn't display ads.</slot>
      </div>`;
    this.note = root.getElementById('ftf-dma-note');
    this.successNote = root.getElementById('ftf-dma-success');
  }

  async connectedCallback() {
    const run = ++this.detectionRun;
    this.hideAll();
    const hasAdblocker = await this.detectAdblocker();
    if (!this.isConnected || run !== this.detectionRun) return;
    if (hasAdblocker) this.showSuccess(); else this.showNotice();
  }

  disconnectedCallback() {
    ++this.detectionRun;
  }

  async detectAdblocker() {
    const bait = document.createElement('div');
    bait.className = 'adsbox ad-banner ad_unit ad-banner-top sponsor adsbygoogle';
    bait.style.cssText = 'position:absolute; left:-9999px; width:1px; height:1px;';
    // Document-level filter CSS must be able to match the bait.
    document.body.appendChild(bait);
    try {
      await new Promise((resolve) => window.setTimeout(resolve, 100));
      const style = window.getComputedStyle(bait);
      return style.display === 'none' || style.visibility === 'hidden'
        || bait.offsetParent === null || bait.offsetHeight === 0;
    } finally {
      bait.remove();
    }
  }

  showSuccess() { this.hideAll(); this.successNote.style.display = 'block'; }
  showNotice() { this.hideAll(); this.note.style.display = 'block'; }
  hideAll() { this.note.style.display = 'none'; this.successNote.style.display = 'none'; }
}

customElements.define('detect-missing-adblocker', DetectMissingAdBlocker);
export { DetectMissingAdBlocker as default };
```

The shadow root makes named slots work and keeps each instance's message IDs separate. Disconnecting or reconnecting the element invalidates older results; each probe removes its bait after the check.

Unlike the earlier network probe, this version does not download or execute Google's advertising script, and a network or CSP error is no longer reported as proof of an ad blocker. Use the `message` and `success` slots to customize the text.
