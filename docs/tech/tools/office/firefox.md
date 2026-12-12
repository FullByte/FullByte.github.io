---
date: 2023-12-22
modified: 2026-12-12
description: Firefox bookmarks, Android remote debugging and bookmarklets.
tags:
- Tech
- Tools
---

# Firefox

| What          | Where                                                      |
|---------------|------------------------------------------------------------|
| Official Page | <https://www.mozilla.org/en-US/firefox/browsers>          |
| Source        | <https://github.com/mozilla-firefox/firefox>               |
| Download      | <https://www.mozilla.org/en-US/firefox/download>          |
| Docs          | <https://developer.mozilla.org/en-US/docs/Mozilla/Firefox> |
| Windows       | `choco install firefox`                                |
| Ubuntu        | `sudo apt -y install firefox`                          |

## Firefox remote debugging

For **Firefox on Android**, using desktop Firefox (not an arbitrary desktop browser):

1. Enable Android **Developer options > USB debugging**.
2. In Android Firefox's advanced settings, enable **Remote debugging via USB**.
3. Connect a data-capable USB cable, unlock the device and authorize only your trusted computer.
4. In desktop Firefox, open `about:debugging#/setup` and select **Enable USB Devices** if needed.
5. Select **Connect** next to the device, select the connected runtime, then **Inspect** next to the desired tab.

Keep desktop/mobile Firefox versions compatible. If the device is missing, check USB authorization/cable and the [official troubleshooting guide](https://firefox-source-docs.mozilla.org/devtools-user/about_colon_debugging/index.html). Turn debugging off and revoke unneeded computer authorizations afterward. These Android instructions do not apply to Firefox on iOS.

## Bookmarks

- Toggle the bookmarks toolbar: **Ctrl + Shift + B** on Windows/Linux.
- Bookmark the current tab: **Ctrl + D**.
- Bookmark multiple tabs: right-click a tab, choose **Select All Tabs**, then **Bookmark Tabs** and provide a folder name. Labels can vary by version.

## Addons

- [uBlock Origin](https://addons.mozilla.org/firefox/addon/ublock-origin/)
- [Privacy Badger](https://addons.mozilla.org/firefox/addon/privacy-badger17/)
- [Ghostery](https://addons.mozilla.org/firefox/addon/ghostery/)

These are alternatives, not a requirement to install all three. Overlapping blockers can cause site breakage; start with Firefox's built-in tracking protection and add tools deliberately.

## Script Bookmarks

Bookmarklets run with access to the current page. Use only trusted code; the Detector and Sheep load third-party scripts, which a site's content security policy may block. Do not run them on pages containing sensitive data. **Censor is visual masking, not secure redaction**: original data can remain in the DOM/application state, SVGs or inaccessible frames. Reload to restore the original page.

- <a title="bullshit" href="javascript:(function(){var d=document,s=d.createElement('script');s.crossOrigin='anonymous';s.src='https://unpkg.com/@mourner/bullshit@1.3.0/bullshit.js';s.onerror=function(){console.error('Detector script could not be loaded.');};d.body.appendChild(s);}())">Bullshit Detector</a>
- <a title="Censor" href="javascript:(function (dummyze, entry) {function textWalker(node, cbck) {var i = -1,n,s,b;if (!node) {return}if (node.nodeType === 3) {cbck(node, 'nodeValue');return}if (node.tagName == 'IFRAME') {try {if (node.contentDocument) {textWalker(node.contentDocument.documentElement, cbck)} else {console.warn('Censor: inaccessible frame was not masked.')}} catch (e) {if (e.name != 'SecurityError') {throw e}console.warn('Censor: inaccessible frame was not masked.')}return}if (node.tagName == 'STYLE' || node.tagName == 'SCRIPT' || node.tagName == 'SVG') {return}if (node.tagName == 'IMG') {s = getComputedStyle(node);node.style.width = (parseInt(s.width) || 10) + 'px';node.style.height = (parseInt(s.height) || 10) + 'px';node.removeAttribute('srcset');if (node.parentNode &amp;&amp; node.parentNode.tagName == 'PICTURE') {node.parentNode.querySelectorAll('source').forEach(function(source){source.removeAttribute('srcset')})}node.alt = '';node.src = 'data:image/svg+xml,%3Csvg xmlns=%22http://www.w3.org/2000/svg%22 width=%221%22 height=%221%22%3E%3Crect width=%221%22 height=%221%22 fill=%22gray%22/%3E%3C/svg%3E';return}if (node.tagName == 'INPUT' || node.tagName == 'TEXTAREA') {cbck(node, 'placeholder');cbck(node, 'value');return}if (node.tagName) {s = getComputedStyle(node).backgroundImage;if (s &amp;&amp; s != 'none') {node.style.backgroundImage = 'none';node.style.backgroundColor = 'gray'}if ((b = getComputedStyle(node, '::before').content) &amp;&amp; b.indexOf('attr(') == 0 &amp;&amp; b.endsWith(')')) {cbck(node, b.slice(5,-1))}if ((b = getComputedStyle(node, '::after').content) &amp;&amp; b.indexOf('attr(') == 0 &amp;&amp; b.endsWith(')')) {cbck(node, b.slice(5,-1))}while (n = node.childNodes[++i]) {textWalker(n, cbck)}}}textWalker(entry, dummyze)})(function (n, p, a, w) {p = p || 'nodeValue';a = n[p];if (a) {w = a.replace(/\S/g, '\u2591');if (a != w) {n[p] = w}} else {a = n.getAttribute &amp;&amp; n.getAttribute(p);if (a) {w = a.replace(/\S/g, '\u2591');if (a != w) {n.setAttribute(p, w)}}}}, document.documentElement);">Censor</a>
- <a href="javascript:(function(){'use strict';var s=document.createElement('script');s.addEventListener('load',function(){var sheep=new window.eSheep();sheep.Start();});s.addEventListener('error',function(){console.error('Sheep script could not be loaded.');});s.src='https://adrianotiger.github.io/web-esheep/dist/esheep.min.js';document.head.appendChild(s);})();">Sheep</a>
- <a href="javascript:(function(){window.open('https://home.omg.lol/address/yolo/statuslog-bookmarklet?title='+encodeURIComponent(document.title)+'&amp;url='+encodeURIComponent(document.location.href),'status.lol','width=700,height=670')})();">Post on OMG LOL</a>

Replace `yolo` with your own omg.lol address. The posting window receives the page title and URL, so check for private query parameters before sharing.
