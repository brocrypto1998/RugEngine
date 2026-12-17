# LaunchTools

A single-page Solana coin launcher. Fill in the form, pay the launch fee, and the coin is
deployed. No backend, no account, no database — everything runs in the browser.

## Running it

Windows: double-click `start.bat`.
macOS / Linux: `chmod +x start.sh` once, then `./start.sh`.

Both start a local server on port 8080 and open the browser at http://localhost:8080/.

A local server is required instead of opening the file directly, because browsers block
some features on `file://` URLs.

## Flow

1. Welcome screen, then the terms.
2. Coin form: logo, name, ticker, description, supply, decimals, dev allocation,
   max wallet, buy tax, sell tax, LP lock, ownership, links.
3. Launch Coin, choose SOL or USDC.
4. Send the shown amount to the shown address — the QR code and the copy button are in
   the same panel.
5. Confirm with "Check for transaction".

The launch fee scales with the taxes you set. Every field has an info icon with a short
explanation.

## Notes

- Port 8080. Change it in both start files if it is taken.
- Requires Python 3 for the local server.
- The QR code is generated in the browser from the address. The library is loaded from a
  CDN, so the machine needs internet for the QR to render.
- Payment addresses are set at the top of the script block in `index.html`.
- The Rug Manager tab is present but has no logic behind it yet.
