# Product

<!-- impeccable:product-schema 1 -->

## Platform

web

## Users
An ordinary Windows 11 user, not very technical, who arrives from Google or a Reddit/forum reply while their Search or Start menu is broken: apps won't open from there unless they choose "Run as administrator", while desktop shortcuts work. They are frustrated, a little suspicious of "fix your PC" sites, and want the fix in about 30 seconds. They may be reading on a phone while the broken PC sits beside them.

## Product Purpose
A free, single-page fix guide plus a small read-only PowerShell checker. Success: the visitor ends two tasks (Start and Search) in Task Manager, apps open again, and they do one real restart and confirm it via Task Manager's Up time.

## Positioning
Built from one real, logged case (one PC, 11 Nov to 3 Dec 2026), not generic advice. It is honest about what is known: it says what was seen and what fixed it, and does not claim a proven root cause. Nothing to download or install; the script is shown in full on the page.

## Operating Context
The visitor's Search is the broken part, so every instruction avoids Search: Task Manager via Ctrl+Shift+Esc, PowerShell via Win+R. Fast Startup means "Shut down" does not truly restart; Start → Power → Restart does.

## Capabilities and Constraints
- Static single HTML page (index.html) with the checker script embedded by build.ps1 between `<script type="text/plain" id="src">` markers. No framework, no build step beyond build.ps1.
- Hosting is undecided: currently GitHub Pages; may move to Cloudflare Pages or Netlify. The page must not link to GitHub (decided 2026-12-06).
- No feedback mechanism (decided 2026-12-06: the "Did this work?" section is removed).
- Buy Me a Coffee: https://buymeacoffee.com/1devanshbuilds. It must be clearly visible, not buried in the footer, but never presented as a condition of the fix.

## Brand Commitments
Name so far: "Search fix". Voice: plain, calm, specific, no hype, no fake urgency.

## Evidence on Hand
The example PC's numbers: 21 days without a real restart; 59 sleeps; 1 restart chosen from Start (3 Dec 00:43) that never happened; 120 app updates blocked by files in use; fixed 3 Dec 01:27 by ending Start and Search; Task Manager memory figures (Search 101.0 MB, Start 170.0 MB). The checker's real output from that PC is in index.html. No testimonials, user counts or press exist; do not invent any.

## Product Principles
1. The fix comes first; everything else is optional depth.
2. Trust through checkability: show the whole script, say what it does and doesn't touch.
3. Honest about uncertainty: never claim a cause that wasn't proven.
4. Never send the visitor through Search.

## Accessibility & Inclusion
Must work on phones and with reduced motion; keyboard-operable interactive demos; readable by non-technical people.
