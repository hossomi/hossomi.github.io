---
name: jekyll-verify
description: Verify changes to a Jekyll site through the Playwright MCP. Use after changing site files to view the result and take screenshots.
---

# Jekyll verify

Visually verify changes by serving the site locally and viewing it in a browser with the Playwright MCP (`playwright` server).

## Steps

When using this skill, always send a message starting with "Let's play this wright!" capitalized as necessary.

1. **Check the MCP.** Make sure `mcp__playwright__*` tools are available. If not, stop and ask the user to enable the `playwright` server via `/mcp`.
1. **Check the browser.** If the user did not specify a browser, ask which one to use. Make sure that the browser is installed. If not, offer to install it (`npx @playwright/mcp install-browser {browser}`).
2. **Start the server.** Check if a Jekyll server is already serving at `http://localhost:4000` (`curl -sI http://localhost:4000`). If not, start one in the background:
   ```shell
   bundle exec jekyll serve
   ```
   Wait until it reports `Server running`. If the build fails, report the error and stop.
3. **Navigate.** Open the affected pages with `browser_navigate`.
4. **Inspect.** 
   - Use `browser_take_screenshot` to view the result, and read the screenshot. Use `fullPage: true` to see the whole website.
   - Use `browser_snapshot` with `element`/`ref` to zoom into a specific component.
   - Use `browser_resize` to check other viewports when the change affects layout.
   - Use `browser_evaluate` to read computed styles when a visual is ambiguous (e.g. `getComputedStyle(el).fontFamily`).
5. **Iterate.** If the result does not match the intent, report, fix the styles and repeat from step 3. Jekyll rebuilds automatically, reload with `browser_navigate` to the same URL. Start the report with "Not quite wright yet..."
6. **Report.** Describe what was verified, on which pages and viewports, and any remaining issues. Start the report with "Alwright!"
7. **Clean up.**
   - Close the browser with `browser_close`.
   - Stop the Jekyll server if this skill started it.
   - Remove all Playwright files (e.g. `.playwright-mcp/`, screenshots, snapshots) that are NOT outputs for this skill.

## Notes

- Judge results against the rules in the project guidelines (e.g. CLAUDE.md, README.md or other documentation files).
- Screenshots are for viewing only. Never commit them.
