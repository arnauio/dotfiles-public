# The Picker

The picker's appearance is **not a design decision** — it is this spec. Copy
the markup, CSS, and wiring below verbatim; the only things that change per
run are the variant names, the state names, and their counts. It stays
identical across every project so it always reads as harness chrome, never as
part of the design being judged. Do not restyle it with the project's tokens,
fonts, colours, or theme.

It is a floating dark pill, bottom-centre. Dark glass works on top of any page
— light or dark — which is why it is deliberately not theme-aware.

It carries two controls: **which variant** is on stage, and **which state**
that variant is rendered in. The state selection is held across variant
switches, so flipping always compares like with like.

## Markup

The sliding highlight first, one button per variant, a hairline divider, then
the state cycler and the replay button:

```html
<nav class="proto-picker" aria-label="Prototype variants">
  <span class="proto-picker-highlight" aria-hidden="true"></span>
  <button class="proto-picker-btn proto-picker-variant" data-active aria-current="true">Current</button>
  <button class="proto-picker-btn proto-picker-variant">Grouped</button>
  <button class="proto-picker-btn proto-picker-variant">Progressive</button>
  <span class="proto-picker-divider" aria-hidden="true"></span>
  <button class="proto-picker-btn proto-picker-state" aria-label="Cycle state (S)">
    <span class="proto-picker-state-label" aria-live="polite">Default</span>
  </button>
  <button class="proto-picker-btn proto-picker-replay" aria-label="Replay animation (R)">↻</button>
</nav>
```

When a current surface exists, put `Current` first and render it unmodified.
For a new surface without a baseline, use the first proposal's name in the
button and variant list. In a framework, keep the class names and structure; only the
rendering syntax changes.

## Styles

```css
.proto-picker {
  position: fixed;
  bottom: 24px;
  left: 50%;
  transform: translateX(-50%);
  z-index: 2147483647;
  display: flex;
  align-items: center;
  gap: 2px;
  padding: 4px;
  border-radius: 999px;
  background: rgba(10, 10, 10, 0.82);
  -webkit-backdrop-filter: blur(12px) saturate(1.4);
  backdrop-filter: blur(12px) saturate(1.4);
  box-shadow:
    0 0 0 1px rgba(255, 255, 255, 0.08) inset,
    0 8px 24px rgba(0, 0, 0, 0.24),
    0 2px 6px rgba(0, 0, 0, 0.12);
  font-family: -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
  font-size: 13px;
  line-height: 1;
  -webkit-font-smoothing: antialiased;
  user-select: none;
  -webkit-user-select: none;
}

.proto-picker-highlight {
  position: absolute;
  top: 4px;
  left: 0;
  height: 28px;
  border-radius: 999px;
  background: rgba(255, 255, 255, 0.12);
  will-change: transform;
}

/* The slide is enabled only after first paint (data-ready), so load doesn't animate. */
.proto-picker[data-ready] .proto-picker-highlight {
  transition:
    transform 250ms cubic-bezier(0.23, 1, 0.32, 1),
    width 250ms cubic-bezier(0.23, 1, 0.32, 1);
}

@media (prefers-reduced-motion: reduce) {
  .proto-picker[data-ready] .proto-picker-highlight { transition: none; }
}

.proto-picker-btn {
  position: relative; /* sits above the highlight */
  display: flex;
  align-items: center;
  height: 28px;
  padding: 0 12px;
  border: 0;
  border-radius: 999px;
  background: transparent;
  color: rgba(255, 255, 255, 0.55);
  font: inherit;
  cursor: pointer;
  transition: color 150ms ease-out;
}

.proto-picker-btn:hover {
  color: rgba(255, 255, 255, 0.85);
}

.proto-picker-btn:active {
  transform: scale(0.97);
}

.proto-picker-btn:focus-visible {
  outline: 2px solid rgba(255, 255, 255, 0.4);
  outline-offset: 2px;
}

.proto-picker-variant[data-active] {
  color: #fff;
}

.proto-picker-divider {
  width: 1px;
  height: 16px;
  margin: 0 4px;
  background: rgba(255, 255, 255, 0.12);
}

/* The state cycler reads as metadata, not as a peer of the variants. */
.proto-picker-state {
  gap: 6px;
  padding: 0 10px;
  color: rgba(255, 255, 255, 0.5);
  font-size: 12px;
  font-variant-numeric: tabular-nums;
}

.proto-picker-state::before {
  content: "state";
  color: rgba(255, 255, 255, 0.3);
}

.proto-picker-state[data-non-default] {
  color: rgba(255, 235, 150, 0.9); /* a non-default state is worth noticing */
}

.proto-picker-replay {
  padding: 0 10px;
  font-size: 14px;
}

.proto-picker[data-position="top"] {
  bottom: auto;
  top: 24px;
}
```

## Rules

- **Verbatim.** These values are the spec. No project fonts, no brand colours,
  no theme switching, no extra shadows or borders.
- **The highlight slides; the variant swap stays instant.** The active pill
  animates between variant buttons (250ms, strong ease-out) as spatial
  feedback on the picker itself — the variant on stage still switches with no
  transition. The `width` transition is a deliberate exception to a
  transform/opacity-only rule: the element is 28px tall, absolutely
  positioned, and has no layout dependents, so the paint cost is negligible.
- **The highlight spans variant buttons only.** The state cycler and replay
  button sit outside it; they are not positions the highlight can occupy.
- **State is sticky.** Switching variant preserves the selected state.
  Switching state preserves the selected variant. Neither ever resets the
  other — that is what makes the comparison valid.
- **A non-default state is visibly flagged** (`data-non-default`), so a
  screenshot or a shared link is never mistaken for the happy path.
- **One allowed modification:** if a variant occupies the bottom-centre of the
  screen (a toast stack, a bottom sheet, a dock), set `data-position="top"` so
  the picker never covers the work. Nothing else about it may move or change.
- **Replay is conditional.** Render the replay button only when at least one
  variant has an entrance or state animation worth re-triggering; a static
  comparison gets a shorter pill.
- **The state cycler is conditional too.** With a single state in the matrix,
  omit it and its divider. That should be rare — see the state matrix in
  SKILL.md.

## Behaviour contract

Fixed regardless of how the harness renders:

- Number keys `1–N` and `←`/`→` switch variants. `S` cycles state forward,
  `shift+S` backward. `R` replays. Ignore key events when focus is in an
  input, textarea, select, or contenteditable, or when a modifier other than
  shift is held.
- Clicking a variant switches to it; exactly one variant carries `data-active`
  and `aria-current="true"` at all times, and the highlight slides to it.
- Clicking the state cycler advances one state and re-mounts.
- Both selections persist across reload via URL params (`?v=2&s=long-labels`),
  falling back to variant 1 and the first state. The highlight takes its
  initial position without animating (`data-ready` is added after first
  paint).
- Switching variant or state **re-mounts** the stage, so entrance animations
  re-run and component state resets cleanly. `R` re-mounts without changing
  either selection.

## Reference wiring

Verbatim for the standalone-HTML branch. In a framework, keep the same
behaviour but express it idiomatically — component state instead of
`innerHTML`, a key combining the variant and state indices for the re-mount,
refs plus a layout effect for the highlight measurement.

```js
// variants: [{ name, render(stateKey) -> HTML string }]  — put Current first when available
// states:   [{ key, label }]                             — states[0] is the default
const stage = document.getElementById('stage');
const picker = document.querySelector('.proto-picker');
const highlight = picker.querySelector('.proto-picker-highlight');
const items = [...picker.querySelectorAll('.proto-picker-variant')];
const stateBtn = picker.querySelector('.proto-picker-state');
const stateLabel = picker.querySelector('.proto-picker-state-label');
const replay = picker.querySelector('.proto-picker-replay');

let variant = 0;
let state = 0;

function moveHighlight() {
  const el = items[variant];
  highlight.style.width = el.offsetWidth + 'px';
  highlight.style.transform = `translateX(${el.offsetLeft}px)`;
}

function mount() {
  stage.innerHTML = '';
  // Clear first, render next frame, so entrance animations re-run.
  requestAnimationFrame(() => {
    stage.innerHTML = variants[variant].render(states[state].key);
  });
}

function syncUrl() {
  const url = new URL(location);
  url.searchParams.set('v', variant + 1);
  url.searchParams.set('s', states[state].key);
  history.replaceState(null, '', url);
}

function render() {
  items.forEach((el, i) => {
    el.toggleAttribute('data-active', i === variant);
    if (i === variant) el.setAttribute('aria-current', 'true');
    else el.removeAttribute('aria-current');
  });
  if (stateLabel) stateLabel.textContent = states[state].label;
  stateBtn?.toggleAttribute('data-non-default', state !== 0);
  moveHighlight();
  syncUrl();
  mount();
}

function setVariant(i) {
  if (i < 0 || i >= variants.length || i === variant) return;
  variant = i;            // state deliberately untouched
  render();
}

function setState(j) {
  state = (j + states.length) % states.length;   // variant deliberately untouched
  render();
}

items.forEach((el, i) => el.addEventListener('click', () => setVariant(i)));
stateBtn?.addEventListener('click', () => setState(state + 1));
replay?.addEventListener('click', mount);
window.addEventListener('resize', moveHighlight);

document.addEventListener('keydown', (e) => {
  if (/^(INPUT|TEXTAREA|SELECT)$/.test(e.target.tagName) || e.target.isContentEditable) return;
  if (e.metaKey || e.ctrlKey || e.altKey) return;
  const num = parseInt(e.key, 10);
  if (num >= 1 && num <= variants.length) setVariant(num - 1);
  else if (e.key === 'ArrowRight') setVariant((variant + 1) % variants.length);
  else if (e.key === 'ArrowLeft') setVariant((variant - 1 + variants.length) % variants.length);
  else if (e.key === 's' || e.key === 'S') setState(state + (e.shiftKey ? -1 : 1));
  else if (e.key === 'r' || e.key === 'R') mount();
});

// Restore both selections from the URL, then enable the slide after first paint.
const params = new URLSearchParams(location.search);
variant = Math.min(Math.max((parseInt(params.get('v'), 10) || 1) - 1, 0), variants.length - 1);
const s = states.findIndex((x) => x.key === params.get('s'));
state = s === -1 ? 0 : s;
render();
requestAnimationFrame(() => requestAnimationFrame(() => picker.setAttribute('data-ready', '')));
```
