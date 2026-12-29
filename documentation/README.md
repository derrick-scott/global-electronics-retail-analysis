# Documentation Guide
 
## Purpose
 
This guide defines a consistent documentation approach for analytical projects, so that each is understandable, reproducible, and auditable.
 
## Documents in This Project
 
| File | Responsibility |
|---|---|
| [`../README.md`](../README.md) | Overview, business questions, workflow, highlights, setup, deliverables, author |
| [`data_dictionary.md`](data_dictionary.md) | Source-provided field descriptions, plus separate notes on grain, keys, and relationships |
| [`methodology.md`](methodology.md) | Data preparation, quality checks, calculations, modeling, tools, limitations |
| [`findings.md`](findings.md) | Results, comparisons, interpretation, caveats |
| [`analytical_workflow.mmd`](analytical_workflow.mmd) | Editable Mermaid source for `images/analytical_workflow.png` |
 
The analysis notebook is `python/data_analysis.ipynb`.
 
To regenerate the diagram after editing it (requires Mermaid CLI), run from the repository root:
 
```bash
mmdc -i documentation/analytical_workflow.mmd -o images/analytical_workflow.png -b white -s 3
```
 
## Documentation Principles
 
1. **Start with the business context.** Explain the problem, audience, and questions before tools or code.
2. **Separate method from findings.** Summarize in the README and keep detail in supporting documents.
3. **Define the grain of every important table.** State what one row represents before describing metrics.
4. **Make calculations explicit.** Give the formula, unit, aggregation level, and assumptions.
5. **Separate observations from explanations.** Do not present a trend or unexplained change as a proven cause.
6. **Disclose limitations near the relevant result** and summarize them in a limitations section.
7. **Preserve reproducibility.** Record sources, tables, scripts, notebook names, requirements, and assumptions.
8. **Keep documentation synchronized.** When analysis changes, update code and documents together.
 
## Writing and Formatting Conventions
 
- Use descriptive headings, concise paragraphs, and tables for structured comparisons.
- Define abbreviations and non-obvious terms.
- Name tables, columns, measures, and files consistently.
- Include units, currency, date ranges, and denominators.
- Use `snake_case` file names unless an existing convention differs.
- Use relative paths for repository assets.
- Keep machine paths, credentials, and customer-identifying data out of public documentation.
- Put author and professional links in the README only, and list only relevant credentials.
 
## Review Checklist
 
Before publishing:
 
- [ ] README reflects the actual repository structure and deliverables.
- [ ] Business questions match the analyses performed.
- [ ] Grain, keys, and relationships are documented.
- [ ] Calculations and assumptions are explicit.
- [ ] Findings reconcile to SQL, Python, and Power BI outputs.
- [ ] Limitations are visible and not overstated.
- [ ] Setup instructions work on a different machine.
- [ ] Screenshots and linked assets exist at the referenced paths.
- [ ] No local paths, secrets, or unnecessary personal data are exposed.
- [ ] All documents agree on date ranges, terminology, and metric definitions.
 
