---
name: Search fix
description: A home-computing magazine's Help desk page for one Windows 11 fault, printed in four process inks on white stock.
colors:
  paper: "#ffffff"
  ink: "#141414"
  process-cyan: "#00a0e3"
  cyan-ink: "#00679a"
  cyan-tint: "#e6f6fd"
  process-magenta: "#e4007c"
  process-yellow: "#ffe600"
  powershell-navy: "#012456"
typography:
  display:
    fontFamily: "Barlow Condensed, Arial Narrow, sans-serif"
    fontSize: "clamp(3.4rem, 7.2vw, 6.6rem)"
    fontWeight: 900
    lineHeight: 0.88
    letterSpacing: "0"
  headline:
    fontFamily: "Barlow Condensed, Arial Narrow, sans-serif"
    fontSize: "clamp(2.4rem, 4.4vw, 3.8rem)"
    fontWeight: 900
    lineHeight: 0.92
    letterSpacing: "0"
  title:
    fontFamily: "Barlow Condensed, Arial Narrow, sans-serif"
    fontSize: "2rem"
    fontWeight: 900
    lineHeight: 1
    letterSpacing: "0"
  badge:
    fontFamily: "Barlow Condensed, Arial Narrow, sans-serif"
    fontSize: "1.55rem"
    fontWeight: 800
    lineHeight: 1
  body:
    fontFamily: "Source Serif 4, Georgia, serif"
    fontSize: "1.125rem"
    fontWeight: 400
    lineHeight: 1.55
    fontFeature: "tnum"
  label:
    fontFamily: "Barlow, Segoe UI, system-ui, sans-serif"
    fontSize: "1rem"
    fontWeight: 700
    lineHeight: 1.3
  label-small:
    fontFamily: "Barlow, Segoe UI, system-ui, sans-serif"
    fontSize: "0.875rem"
    fontWeight: 600
    lineHeight: 1.2
  code:
    fontFamily: "ui-monospace, Consolas, monospace"
    fontSize: "0.9rem"
    lineHeight: 1.5
rounded:
  none: "0"
  keycap: "4px"
  fragment: "8px"
  full: "50%"
spacing:
  page-pad: "clamp(16px, 3.4vw, 48px)"
  column-gap: "44px"
  section-gap: "96px"
  section-gap-phone: "64px"
  masthead: "58px"
  container: "1360px"
components:
  button-primary:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.paper}"
    typography: "{typography.label}"
    rounded: "{rounded.none}"
    padding: "0 22px"
    height: "48px"
  button-primary-hover:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
  button-coffee:
    backgroundColor: "{colors.process-yellow}"
    textColor: "{colors.ink}"
    rounded: "{rounded.none}"
    padding: "0 24px"
  button-coffee-hover:
    backgroundColor: "{colors.ink}"
    textColor: "{colors.process-yellow}"
  button-outline-small:
    backgroundColor: "transparent"
    textColor: "{colors.ink}"
    typography: "{typography.label-small}"
    rounded: "{rounded.none}"
    padding: "5px 12px"
  callout-circle:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.process-magenta}"
    rounded: "{rounded.full}"
    size: "46px"
  callout-circle-active:
    backgroundColor: "{colors.process-magenta}"
    textColor: "{colors.paper}"
  quick-fix-box:
    backgroundColor: "{colors.process-yellow}"
    textColor: "{colors.ink}"
    rounded: "{rounded.none}"
    padding: "8px 18px 4px"
  letter-box:
    backgroundColor: "{colors.cyan-tint}"
    textColor: "{colors.ink}"
    rounded: "{rounded.none}"
    padding: "14px 20px 16px"
  box-header:
    backgroundColor: "{colors.process-cyan}"
    textColor: "{colors.ink}"
    typography: "{typography.title}"
    rounded: "{rounded.none}"
    padding: "14px 24px 12px"
  roundel:
    backgroundColor: "{colors.process-yellow}"
    textColor: "{colors.ink}"
    rounded: "{rounded.full}"
    size: "132px"
  keycap:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.ink}"
    rounded: "{rounded.keycap}"
    padding: "0 0.38em"
---

# Design System: Search fix

## Overview

**Creative North Star: "The Help Desk Page"**

The page is a spread from a home-computing magazine's reader help column: a reader's letter, a straight answer, an annotated screenshot with numbered callouts, a yellow Quick fix box, a badge strip and a cover-flash roundel. Everything is printed in four process inks (cyan, magenta, yellow, ink) on white stock, held together by thick 3px ink box rules. It is confident, plain and a little loud, the way a printed help page is, and it never imitates a support blog or a Windows landing page.

The real Windows parts (Task Manager, the Search panel, PowerShell) are rebuilt at true 1:1 size and sit inside the magazine page like pasted-in screenshots. They keep Windows' own greys, radii and Segoe type; the magazine annotates them from outside with magenta callouts and never restyles them.

Density is magazine-dense: tight condensed caps headlines, short serif reading measures (42 to 68ch), boxes butted against rules. Hierarchy comes from one size ramp and from ink weight, not from tinted cards or shadows.

**Key Characteristics:**
- Four process inks on white; cyan for fills, magenta for numbers and emphasis, yellow for the fix and the coffee.
- Heavy condensed uppercase headlines over a serif reading body.
- 3px ink rules box every editorial unit; 1px hairlines divide lists inside them.
- Numbered magenta circles annotate 1:1 interface fragments.
- Flat print: no shadows, no gradients, square boxes, round only where a printed circle would be.

## Colors

Four process inks and white stock, used as flat solids with no gradients or opacity washes.

### Primary
- **Process Cyan** (`process-cyan`): the masthead band, the header bar of each boxed article, timeline "running" bars and the legend swatch. A fill colour only; it never carries text on white.
- **Cyan Ink** (`cyan-ink`): cyan darkened for anything that is text or a line on white: the reader's Q marks, the global focus ring.
- **Cyan Tint** (`cyan-tint`): the reader's letter box and the screenshot mount behind interface fragments; also the "fresh" restart word on the black Up time panel.

### Secondary
- **Process Magenta** (`process-magenta`): numbered callout circles, the answer A marks, the magenta second line of the hero headline, the case-file figures, the timeline restart marker, the active step number and the text caret.

### Tertiary
- **Process Yellow** (`process-yellow`): the Quick fix box, the Buy me a coffee block and roundel, the single highlighted PowerShell line, text selection, and every accent on black (Up time word, input rule, focus ring on black).

### Neutral
- **Paper** (`paper`): the page stock and the inside of empty callout circles and keycaps.
- **Ink** (`ink`): all text, every rule, the logo block, primary buttons, the Up time panel and the footer.
- **PowerShell Navy** (`powershell-navy`): the PowerShell console fragments only, taken from Windows itself.

### Named Rules
**The Cyan Is Fill Rule.** Process cyan fills bands and bars and carries ink text; when cyan has to be text or an outline on white, use cyan ink instead.

**The One Highlight Rule.** The yellow highlighter mark appears exactly once on the page, on the PowerShell command line. Emphasis everywhere else is magenta or weight.

**The Fragment Palette Rule.** Windows fragments keep Windows' own greys, blues and status colours and are scoped to those fragments. Those values are not system colours and never appear in the magazine layer.

## Typography

**Display Font:** Barlow Condensed 800/900 (with Arial Narrow)
**Body Font:** Source Serif 4 400/600 (with Georgia)
**Label Font:** Barlow 600/700 (with Segoe UI, system-ui)
**Mono:** ui-monospace, Consolas

**Character:** Shouting condensed caps over a calm book serif: the headline grabs, the serif explains. Barlow carries every functional word (nav, labels, buttons, step names, captions) so reading text and interface text never blur.

### Hierarchy
- **Display** (900, clamp 3.4 to 6.6rem, line-height 0.88, uppercase): the hero headline only, set in stacked lines with the second in magenta.
- **Headline** (900, clamp 2.4 to 3.8rem, 0.92, uppercase): one per spread.
- **Title** (900, 1.6 to 2.1rem, 1.0, uppercase): box headers, Quick fix, sub-heads.
- **Badge** (800, 1.55rem, uppercase): badge-strip values; the coffee block uses the same face at 19px.
- **Body** (400, 1.125rem, 1.55, tabular figures): reading text, measures capped between 42ch and 68ch.
- **Label** (700, 1rem; 600 at 0.875 to 0.95rem for small labels): nav, buttons, step names, captions, legend, footer.
- **Mark** (900, 2.2 to 3rem, line-height 0.85): the Q and A letters that open a letter, an answer or a FAQ row.

### Named Rules
**The One Ramp Rule.** Hierarchy is carried by size steps in Barlow Condensed alone; no colour-coded headings, no tracked-out small caps above headlines.

**The Two Voices Rule.** Serif is for reading, Barlow is for doing. Instructions inside a step get the serif; the step's name gets Barlow.

## Layout

One centred column at most 1360px wide with side padding of clamp(16px, 3.4vw, 48px). The hero splits 7fr/5fr; every spread below sits on a 12-column grid with a 44px column gap (letter and answer at 6/6, Up time 5/7, FAQ 4/8 with the heading pinned left). Spreads are separated by a 96px gap (64px on phones). A sticky 58px masthead sits on top and the scroll offset accounts for it.

Responsive behaviour steps down at observed breakpoints: 959px stacks the restart spread; 899px drops the hero, spread 1, FAQ and the two boxes to one column and moves the Quick fix above the screenshot; 760px hides the nav links and running head; 640px turns the badge strip into 2x2, tightens box padding and hides the first column of the Search fragment.

## Elevation & Depth

Completely flat, like print. There are no shadows anywhere. Depth comes from stacking printed units: an ink-ruled box on white, a tint mount under a fragment, a callout circle or the roundel overlapping a box edge. The only "raised" object is the keycap, drawn with a 4px bottom border.

### Named Rules
**The Flat Print Rule.** No box-shadow, no blur, no gradient. If something needs to stand forward, it overlaps a rule edge or takes a solid ink.

## Shapes

Rectangles are square-cornered (0 radius) and outlined with a 3px ink rule; a 1px ink hairline divides rows inside a box. Circles are full circles: numbered callouts (30 to 46px, 3px magenta ring), step numbers (34px, ink ring), the 132px roundel tilted 10 degrees. The two exceptions are keycaps (4px radius) and the Windows fragments, which keep Windows' own 8px window radius and 20px search pill.

## Components

### Buttons
Solid, square and heavy, like a printed coupon.
- **Shape:** square (0) with a 3px ink rule, min-height 48px.
- **Primary:** ink fill, paper text, Barlow 700 1rem, 0 22px padding.
- **Hover / Focus:** inverts to paper with ink text over 0.15s; the same inverted look marks "Copied". Focus is a 3px cyan-ink outline offset 3px.
- **Outline small:** 2px ink border, transparent, Barlow 700 0.875rem (the Quick fix Pause control); fills with ink and yellow text on hover. On the black panel the outline is white and fills white on hover.

### Buy me a coffee
- **Masthead block:** a full-height yellow block at the right of the masthead, divided by a 3px ink rule, condensed 800 uppercase 19px with a stroked cup icon; inverts to ink with yellow text on hover. In the footer it gains a 3px yellow border.
- **Roundel:** a 132px yellow cover flash pinned over the corner of the Quick fix box, rotated 10 degrees; straightens to 4 degrees and scales 1.04 on hover.

### Cards / Containers
- **Corner Style:** square (0).
- **Border:** 3px ink rule on every editorial box.
- **Box article:** a cyan header bar with the title, ruled off from a white body padded 22px 24px.
- **Letter:** cyan tint box with a cyan-ink Q mark; the answer beneath is unboxed with a magenta A.
- **Quick fix:** yellow box, numbered steps divided by hairlines, the current step's number filled magenta and its progress drawn as a 3px ink bar along the bottom.
- **Screenshot mount:** cyan tint with 12px padding behind a 1:1 fragment; magenta callouts hang over its left or right edge.
- **Up time panel:** solid ink box, white text, yellow accents, a huge condensed numeral input on a 3px yellow underline.

### Inputs / Fields
- **Style:** borderless, transparent, a single 3px underline; numerals in Barlow Condensed 800 at clamp(3rem, 4.6vw, 4rem), tabular.
- **Focus:** 3px outline in the panel's accent (yellow on ink) offset 4px.

### Navigation
- Cyan masthead band with a 3px ink bottom rule: ink logo block ("Search fix", condensed 900 uppercase), Barlow 700 links that underline on hover, a sentence-case running head pushed right, then the yellow coffee block. Below 760px only the logo and the coffee block remain.

### Callout Circle (signature)
Numbered magenta circles that annotate interface fragments and number lists: paper fill with a 3px magenta ring and magenta condensed 900 numerals; filled magenta with white numerals when active or final. They pop in with a 0.24s scale from 0.55.

### Badge Strip
A four-cell grid ruled in 3px ink: a small Barlow 600 label over a condensed 800 uppercase value. 2x2 on phones.

### Q and A Rows
FAQ rows ruled top and bottom in 3px ink; a cyan-ink Q, a Barlow 700 question and a plus that turns to a minus. Answers open by animating grid rows over 0.35s and open fully without JavaScript.

### Keycap
Inline key names in Barlow 700 0.78em, paper fill, 2px ink border with a 4px bottom border, 4px radius.

### Motion
One easing, cubic-bezier(.33,1,.68,1), for everything. Colour inversions take 0.15s, callout pops 0.24s, accordions 0.35s, timeline bars 0.6s staggered. The demos play themselves. Under reduced motion every animation and transition is removed and final states show at once.

## Do's and Don'ts

### Do:
- **Do** box every editorial unit in a 3px ink rule (`--rule`) and divide inside it with 1px hairlines.
- **Do** keep cyan as a fill and switch to cyan ink for any cyan text or outline on white.
- **Do** number steps and annotations with magenta callout circles, filled when active.
- **Do** rebuild interface fragments at true 1:1 size in Windows' own styling and annotate them from outside.
- **Do** set headlines in Barlow Condensed 900 uppercase and reading text in Source Serif 4 at 1.125rem/1.55.
- **Do** use the single easing cubic-bezier(.33,1,.68,1) and honour reduced motion with final states.

### Don't:
- **Don't** add shadows, gradients, blur or glass; the page is flat print.
- **Don't** round rectangles; corners are square, circles are full circles.
- **Don't** use the yellow highlighter mark more than once on a page.
- **Don't** set cyan text on white or a fifth accent colour beside cyan, magenta and yellow.
- **Don't** let Windows fragment greys and radii leak into the magazine layer.
- **Don't** put small tracked uppercase labels above headlines.
