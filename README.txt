BUDHANA ENERGY AUDIT PRO — CORE v0.3.1
======================================

Correction / clarification:
- November 2026 Flow Diagram workbook contains all 29 substations.
- These are represented in 28 station sheets because KHANPUR and MOHAMMADPUR RAISINGH share one combined sheet: "Khanpur M.Raisingh ".
- Sheet-1 monthly Energy Account has 27 named rows. That is the count in the monthly account table only; it is NOT the total number of Flow Diagram substations.
- The app's station selector has 29 station entries, with the combined Khanpur / Mohammadpur Raisingh source sheet clearly identified.

v0.3 features retained:
- November 2026 source reference for the 29 master station entries.
- Source sheet names, cell coordinates, and source text/formulas preserved.
- Selected station's complete source cells can be exported to CSV.
- All 29 station source cells can be exported to one CSV.

Data qualifications:
- Source formulas are retained as text and are not recalculated by this app section.
- Some source values may be formulas; verify them in Excel before treating them as calculated readings.
- Login, Firebase cloud sync, push notifications, PDF/SLD export, and full PWA installation are not activated in this version.
- Existing readings and maintenance notes remain browser-local (localStorage). Back up before replacing an older local copy.
