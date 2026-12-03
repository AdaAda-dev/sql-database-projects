# SQL Database Projects

Relational database design and SQL, from my M.S. in Biotechnology (Bioinformatics) at the University of Maryland Global Campus. SQL is one of my professional languages (used daily at the Nigeria Centre for Disease Control and Prevention); these projects are where I learned to *design* with it.

## Personal Health & Intermittent Fasting Tracker Database — DBST 651 (Summer 2025)

A complete database designed and built from a blank page: a system for logging fasting windows, meals, weight and health metrics as structured data.

- **Design first:** statement of work, business rules, and an entity-relationship model (User, FastingLog, Meal, WeightLog, HealthMetric) before any code.
- **Build (Oracle SQL):** DDL with primary/foreign keys, check constraints and defaults; sequences and triggers for ID generation and audit; indexes on join columns; two views (daily calorie-intake summary; user health summary).
- **Proof:** populated with test data and exercised with twenty queries — multi-table joins, grouping, filtering, and data-dictionary checks.

Files:
- `Chiori_Adanna_DDL.sql` — table, sequence, trigger, index and view definitions.
- `Chiori_Adanna_DML.sql` — test data and the twenty design-verification queries.

*Solo coursework project, DBST 651 Relational Database Systems, UMGC. A second database build (DBST 652, advanced object-relational systems) may be added later.*
