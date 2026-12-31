#!/usr/bin/env python3
"""Draw a performance status board from a JSON file.

    board.py data.json            print it once
    board.py data.json --watch    redraw whenever the file or the pane size changes

Only the title is required. The default metric is time in ms.

    {
      "title": "Save a page",
      "goal": "Under 1 s. Today: 1.5 s",
      "problem": "Agents save 20 times per task, about a third of their wait",
      "unit": "ms",
      "steps": [{"name": "load", "time": 97, "waits_on": "database"}],
      "strategies": [
        {"name": "today", "time": 1500, "cpu": "47 ms", "memory": "8 MB", "calls": 4, "status": "baseline"},
        {"name": "skip the lookup", "prediction": "-300 ms", "time": 1150, "calls": 3, "status": "kept"}
      ],
      "insights": ["Skipping a lookup saved 350 ms"],
      "assumptions": ["A direct trip takes 10 ms, not measured"],
      "next": ["Run the integration tests"]
    }

"waits_on" is cpu, memory, disk, database, network, queue, lock or unknown.
Step times can overlap. Supply the measured whole task separately in each
strategy. For a different target, set e.g. "metric": "memory", "unit": "MB"
and use numeric "memory" values. Step times then stay in ms.

List strategies in order, baseline first. Each trial starts from the last
kept version. Only "kept" advances it. Other statuses are "idea", "simulated"
"inconclusive" and "reverted". Negative deltas mean lower cost.
"""

import argparse
import json
import os
import shutil
import sys
import textwrap
import time
from datetime import datetime

RESET, BOLD, DIM = "\033[0m", "\033[1m", "\033[2m"
if not sys.stdout.isatty():
    RESET = BOLD = DIM = ""
WAIT_COLORS = {
    "cpu": 168,
    "memory": 140,
    "disk": 75,
    "database": 75,
    "network": 179,
    "queue": 173,
    "lock": 173,
    "unknown": 245,
}
STATUS_COLORS = {
    "baseline": 245,
    "idea": 245,
    "simulated": 75,
    "inconclusive": 179,
    "kept": 71,
    "reverted": 167,
}


def paint(text, color):
    return f"\033[38;5;{color}m{text}{RESET}" if RESET else text


def bar(value, largest, width, color):
    filled = min(width, max(1, round(value / largest * width))) if value > 0 else 0
    return paint("█" * filled, color) + DIM + "·" * (width - filled) + RESET


def fit(text, width):
    return text.ljust(width) if len(text) <= width else text[: width - 1] + "…"


def bullets(title, items, width):
    if not items:
        return []
    lines = ["", f"{BOLD}{title}{RESET}"]
    for item in items:
        lines += textwrap.wrap(item, width, initial_indent="• ", subsequent_indent="  ")
    return lines


def draw(data, width):
    metric = data.get("metric", "time")
    unit = data.get("unit", "ms")
    title = fit(data["title"].upper(), width - 15).rstrip()
    lines = [f"{BOLD}{title}{RESET}  {DIM}updated {datetime.now():%H:%M}{RESET}"]
    for key in ("goal", "problem"):
        if key in data:
            lines += textwrap.wrap(f"{key.capitalize()}: {data[key]}", width)

    steps = data.get("steps", [])
    if steps:
        step_unit = unit if metric == "time" else "ms"
        total = sum(step["time"] for step in steps)
        largest = max(step["time"] for step in steps) or 1
        name_width = width // 3
        bar_width = width - name_width - 18 - len(step_unit)
        lines += ["", f"{BOLD}STEP TIMES{RESET}"]
        for step in steps:
            color = WAIT_COLORS[step["waits_on"]]
            if bar_width < 4:
                lines += textwrap.wrap(
                    f"{step['name']} {step['time']:g} {step_unit} {step['waits_on']}", width
                )
            else:
                lines.append(
                    f"{fit(step['name'], name_width)} {bar(step['time'], largest, bar_width, color)}"
                    f" {step['time']:>6g} {step_unit} {paint(step['waits_on'], color)}"
                )
        by_wait = {}
        for step in steps:
            by_wait[step["waits_on"]] = by_wait.get(step["waits_on"], 0) + step["time"]
        shares = [
            f"{kind} {time_spent / (total or 1):.0%}"
            for kind, time_spent in sorted(by_wait.items(), key=lambda item: -item[1])
        ]
        lines += textwrap.wrap(
            f"Share of {total:g} {step_unit} summed across steps (includes overlap): "
            + ", ".join(shares),
            width,
        )

    strategies = data.get("strategies", [])
    if strategies:
        baseline = kept = None
        largest = max(strategy.get(metric, 0) for strategy in strategies) or 1
        lines += ["", f"{BOLD}STRATEGIES · {metric.upper()}{RESET}"]
        for strategy in strategies:
            status = strategy["status"]
            color = STATUS_COLORS[status]
            title_width = width - len(status) - 1
            lines.append(f"{fit(strategy['name'], title_width)} {paint(status, color)}")
            if "prediction" in strategy:
                lines += textwrap.wrap(f"  Predicted {strategy['prediction']}", width)
            if metric in strategy:
                value = strategy[metric]
                label = f"{value:>6g} {unit}"
                lines.append(f"  {bar(value, largest, width - len(label) - 3, color)} {label}")
                if status == "baseline":
                    baseline = kept = value
                elif kept is not None:
                    change = f"round {value - kept:+g} {unit}, overall {value - baseline:+g} {unit}"
                    lines += textwrap.wrap(f"  {change}", width, subsequent_indent="  ")
                    if status == "kept":
                        kept = value
            costs = [
                f"{key} {strategy[key]}"
                for key in ("time", "cpu", "memory", "calls")
                if key != metric and key in strategy
            ]
            if costs:
                for line in textwrap.wrap("  " + ", ".join(costs), width, subsequent_indent="  "):
                    lines.append(f"{DIM}{line}{RESET}")

    lines += bullets("WHAT WE LEARNED", data.get("insights"), width)
    lines += bullets("ASSUMED, NOT MEASURED", data.get("assumptions"), width)
    lines += bullets("NEXT", data.get("next"), width)
    return "\n".join(lines)


def main():
    parser = argparse.ArgumentParser(description="Draw a performance status board.")
    parser.add_argument("data", help="path to the JSON file")
    parser.add_argument("--watch", action="store_true", help="redraw when the file changes")
    args = parser.parse_args()

    def render():
        with open(args.data, encoding="utf-8") as file:
            data = json.load(file)
        # One column short, so that a full line doesn't wrap.
        return draw(data, max(24, shutil.get_terminal_size((80, 24)).columns - 1))

    if not args.watch:
        print(render())
        return

    last = None
    while True:
        try:
            current = (os.stat(args.data).st_mtime_ns, shutil.get_terminal_size())
            if current != last:
                last = current
                board = render()
                print(f"\033[2J\033[3J\033[H{board}", end="", flush=True)
        except (OSError, ValueError, KeyError, TypeError) as error:
            # Keep watching: the file may be half written, and the next save redraws it.
            print(f"\n{paint(f'Cannot draw {args.data}: {error!r}', 167)}", file=sys.stderr)
        time.sleep(1)


if __name__ == "__main__":
    try:
        main()
    except KeyboardInterrupt:
        pass
