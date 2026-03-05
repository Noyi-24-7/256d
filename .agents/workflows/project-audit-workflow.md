---
description: it creates Plan Artifacts and "Missions" that it can actually execute and verify
---

# MISSION: Flutter-to-NextJS Architectural Audit & Execution Plan

Analyze the entire Flutter/Dart project in @256d---Flutter folder to generate a high-fidelity `MIGRATION_MASTER_PLAN.md` for our Next.js/Tailwind frontend. 

## 1. Design System & Theme Extraction
- Analyze `ThemeData` and custom UI logic to extract hex codes, border-radii, and shadows.
- Map Flutter `TextTheme` directly to a Tailwind typography configuration.
- Identify all assets (SVG/Images) and define their new paths in the Next.js `/public` folder.

## 2. Responsive Shell & Navigation Strategy
- Analyze the layout logic for the two-panel system.
- Define the Tailwind breakpoints: `lg:flex-row` (Desktop Split) vs `flex-col` (Mobile Single).
- [cite_start]Map the URL state strategy: Define how clicking buttons (e.g., "Type UPI") updates the URL slug using `nuqs` without refreshing the page[cite: 40, 89].

## 3. Directory & Component Mapping
- [cite_start]Map every Flutter Widget file to a specific Next.js file path (e.g., `lib/widgets/upi_card.dart` -> `components/pay/upi-card.tsx`)[cite: 31, 60].
- [cite_start]Identify which components should be React Server Components (RSC) and which require `'use client'`[cite: 37, 41].

## 4. Execution Batches
Break the migration into 4 distinct, testable batches:
- **Batch 1**: Global Styles and the Responsive Shell Layout.
- **Batch 2**: Atomic UI Components (Buttons, Cards, Inputs).
- **Batch 3**: The Main Dashboard (Left Panel).
- **Batch 4**: Action-driven panels (Type UPI, QR Scan).

## 5. Verification Rules
- For each batch, define a "Verification Step" using the integrated browser to ensure a 1-to-1 pixel-perfect match with the Flutter design.

**Output Requirement**: Generate the `MIGRATION_MASTER_PLAN.md` file. Do not write implementation code yet. Refer to our `.antigravity/rules.md` for all coding standards.