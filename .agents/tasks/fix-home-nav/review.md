# Bottom nav bar anchored to screen bottom in HomeView

The nav bar in `HomeView` was floating at the bottom of the content instead of the bottom of the screen. Without `StackFit.expand`, the `Stack` sized itself to its content child (`SingleChildScrollView`), so `Positioned(bottom: 0)` placed the nav bar immediately after the last store card rather than at the viewport edge. Adding `fit: StackFit.expand` forces the `Stack` to fill the full `SafeArea`, making `Positioned(bottom: 0)` refer to the screen bottom. The 100 px bottom padding on the scroll view, already present, prevents content from being obscured under the nav bar.

This is a one-line layout fix that directly mirrors the same fix applied to `shopkeeper_dashboard_view.dart` in commit 341438c. No navigation logic, controller code, or routing was changed.

**Watch for:** The selected nav item has no `onTap` handler (confirmed), so tapping the already-active tab does nothing.

**Verdict**: APPROVED

---

## High-level view

The root cause was `Stack` defaulting to `StackFit.loose`, shrink-wrapping its largest child. Because a `SingleChildScrollView` reports content height rather than viewport height, the Stack height tracked content, pulling `Positioned(bottom: 0)` with it. `StackFit.expand` binds the Stack's size to its parent `SafeArea`, which always covers the full display area minus system insets.

The selected-tab branch in `_buildNavItem` renders a plain `Container` with no `onTap`. Tapping the active tab is a silent no-op. The unselected branch uses `InkWell → controller.changeBottomNav(index)`. This asymmetry is worth flagging if re-selecting the current tab should scroll to the top or give visual feedback.

---

<details>
<summary>Issues (1)</summary>

1. **Selected nav item is not tappable** — The `isSelected` branch in `_buildNavItem` renders a `Container` with no gesture handler (confirmed, lines 382–395). Tapping the already-selected tab silently does nothing. Add an `onTap` if re-selecting should trigger an action (e.g., scroll to top), or add a comment if the no-op is deliberate.

</details>

<details>
<summary>Details</summary>

### Stack sizing and nav bar positioning

```
SafeArea
└── Stack (fit: StackFit.expand)   ← fills SafeArea height
    ├── SingleChildScrollView
    │   └── Column (content + 100px bottom padding)
    └── Positioned(bottom: 0)
        └── floating nav bar        ← anchored to SafeArea bottom edge
```

### Selected tab item has no tap handler

`_buildNavItem` has two branches: `isSelected` returns a bare `Container`; non-selected returns `InkWell(onTap: controller.changeBottomNav(index), ...)`. The active tab item absorbs no gesture. If re-selecting the current tab should scroll the list to the top or give feedback, the selected container needs an `onTap`.

</details>

---

<details>
<summary>File map</summary>

- `lib/modules/customer/home/views/home_view.dart` — `StackFit.expand` added to the outer Stack, matching the layout pattern from `shopkeeper_dashboard_view.dart` (commit 341438c).

Full diff: `git diff HEAD~1...HEAD`

</details>
