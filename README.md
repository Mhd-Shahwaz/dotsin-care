# Health Data Hub

A Flutter implementation of the **Health Data Hub** Figma — a dark, "holographic"
health dashboard where a user can open one place and understand their health at a
glance: organ conditions, health scores, blood metrics, genomics, and personalized
recommendations.

The focus is **exact UI replication** of the provided designs with clean,
production-quality, reusable Flutter code. There is no backend — all content is
loaded from a bundled JSON fixture.

## Screens

| Screen | Highlights |
| --- | --- |
| **Health Overview** (Phenotype / Genotype) | Procedural holographic body on a glowing portal, pinned condition callouts, animated medication line chart (Dopamine ⇄ Serotonin), DNA genomic-score card, immune-strength ring gauge, strengths/weakness grids, and the "Organ Metrics" dropdown. |
| **Organ Detail** (Heart / Lungs) | Floating 3D organ hero + portal, animated radial **tick-ring score gauge**, recommendation card, strengths/weakness chips, and the "Chronic … Disease Risk Assessment" list. |
| **Metric Detail** (Mentzer) | Animated half-circle **speedometer** risk meter, "RANGES" legend, expandable parameter cards, and an About section. |

## Architecture

Feature-first, with a clear separation of concerns. State is managed with
**Cubit (flutter_bloc)**; every gauge, ring and chart is drawn with a pure
**`CustomPainter`** (no charting/gauge packages).

```
lib/
├── app/                     # MaterialApp, theme wiring, router + transitions
│   └── router/              # named routes, typed args, shared page transition
├── core/
│   ├── constants/           # asset paths, animation durations
│   ├── theme/               # colors, typography, ThemeData, spacing/corners
│   ├── utils/               # hex parsing, score→color mapping
│   ├── painters/            # ★ TickRingGauge, Speedometer, LineChart, Portal, DNA, HumanBody
│   └── widgets/             # reusable UI (glass card, gauges, chips, callouts, …)
├── data/
│   ├── models/              # immutable Equatable models + fromJson
│   ├── datasources/         # asset-bundle JSON reader (interface + impl)
│   └── repositories/        # HealthRepository (caches parsed data)
└── features/
    ├── health_overview/     # cubit + view + widgets
    ├── organ_detail/        # cubit + view + widgets
    └── metric_detail/       # cubit + view + widgets
```

### Custom painting (the "extra points")

- **`TickRingGaugePainter`** — the radial "loading ring" score gauge (Heart 76 %,
  Lungs 66 %, Immune 30 %): ~68 radial ticks, animated fill, glow, needle, top
  reference marker and scale labels.
- **`SpeedometerPainter`** — six-segment half-circle risk meter with a tapered,
  animated needle and pivot knob.
- **`LineChartPainter`** — smooth Catmull–Rom curve with a green→amber→red
  vertical gradient, area fill, dashed grid, axis labels and a draw-on animation.
- **`PortalRingPainter`** — the perspective holographic portal beneath the heroes.
- **`DnaHelixPainter`** & **`HumanBodyPainter`** — procedural genomic helix and the
  holographic body (no body art shipped in the asset pack, so it is drawn).

### Animations & micro-interactions

Gauge sweeps, needle settle, chart draw-on, staggered callout entry, floating
organ art, slowly-rotating portal, breathing body glow, animated
Genotype/Phenotype toggle, the scale/fade organ dropdown, expandable parameter
cards, and shared fade-through + slide page transitions. All are subtle and
purposeful — no motion "for its own sake."

## Data

`assets/data/health_data.json` holds every string, score and threshold, parsed
into typed models by `HealthRepository`. Swapping in a real API is a single
data-source change.

## Running

```bash
fvm flutter pub get
fvm flutter run          # or: flutter run
```

## Tests

```bash
fvm flutter test
```

Covers JSON→model parsing, repository lookups, gauge value normalization, status
mapping, and the overview cubit's behaviour (loading flow, tab/series/menu
toggles) with `bloc_test`.
