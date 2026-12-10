# OpenShift AI 3.6 Markdown DITA

Edit Markdown DITA topics in `docs/` and change the site navigation by editing the DITA maps. [OpenShift AI 3.6 navigation map](docs/rhoai-3-6-navigation.ditamap)

## Build and preview

Install Java 17, Python 3.12, and DITA Open Toolkit (DITA-OT) 4.3.1. Add the DITA-OT `bin/` directory to your `PATH`. [DITA-OT downloads](https://www.dita-ot.org/download)

Install the Python dependencies, replace the bundled Markdown reader with the `aireilly/org.lwdita` fork, and install the Zensical plug-in.

```bash
$ python3 -m venv .venv
$ source .venv/bin/activate
$ python -m pip install -r requirements.txt
$ dita install https://github.com/aireilly/org.lwdita/releases/download/v7.1.0/org.lwdita-7.1.0.zip --force
$ dita install https://github.com/aireilly/com.redhat.zensical/releases/download/0.8.2/com.redhat.zensical.zip
```

Build the site from the root map. The home page template renders a card for each top-level navigation category and links it to the category's first published topic. Set card icons and descriptions in the `project.extra.category_cards` table in `zensical.toml`.

```bash
$ bash scripts/build-site.sh
$ python -m http.server 8000 --directory out/zensical/site
```

Open <http://localhost:8000> to preview the site. Pass `-Dzensical.stage=sources` to `scripts/build-site.sh` to inspect the generated `out/zensical/zensical.toml` and `out/zensical/docs/` before rendering the HTML. [Zensical plug-in guide](https://github.com/aireilly/com.redhat.zensical/tree/0.8.2/docs)

## Package DITA

Install `xsltproc` and `zip` to package the DITA files. The script runs DITA-OT to convert the Markdown topics and validate the generated XML against the DITA 1.3 document type definitions (DTDs).

```bash
$ bash scripts/package-dita.sh
```

Extract `out/rhoai-3-6-dita.zip` and open `rhoai-3-6-navigation.ditamap` at the archive root. The ZIP includes the child maps, normalized DITA topics, and images at their relative paths. DITA-OT expands content references in the normalized topics.

## Author Markdown DITA

- Use `.md` for topics and set `format="markdown"` on their `<topicref>` elements. Put `$schema: urn:oasis:names:tc:dita:xsd:concept.xsd` first in the YAML front matter, replacing `concept` with `task`, `reference`, or `topic` as appropriate. Set a stable topic ID in the YAML `id` field or in the title's `{#id}` attribute. The `.mdita` extension and the `urn:oasis:names:tc:mdita:…` schemas select a Lightweight DITA profile with a smaller element set. [Fork authoring reference](https://github.com/aireilly/org.lwdita/tree/v7.1.0#readme) · [DITA-OT Markdown syntax](https://www.dita-ot.org/dev/reference/markdown/markdown-dita-syntax) · [DITA schemas](https://www.dita-ot.org/dev/reference/markdown/markdown-schemas)
- Use one H1 title and a single short description paragraph immediately after it. In a concept or reference, H2 headings open sections. To nest a topic explicitly, put its type class on the heading and place it after the parent topic's sections. [Topic structure and examples](https://gitlab.cee.redhat.com/documentation-red-hat-openshift-data-science-documentation/rhai-docs-agentic-workspace/-/blob/main/.agents/skills/mdita-write/reference/markdown-dita-syntax.md#topic-structure)
- In a task, use `Prerequisites`, `About this task`, `Procedure` or `Steps`, `Verification`, and `Next steps` as H2 headings in that order. Put any introduction after the short description under `About this task` to avoid two DITA context elements. Indent continuation paragraphs, fenced code, admonitions, and substeps by 4 spaces per list level. Validate the XML for tasks with nested lists. [Task example](https://gitlab.cee.redhat.com/documentation-red-hat-openshift-data-science-documentation/rhai-docs-agentic-workspace/-/blob/main/.agents/skills/mdita-write/reference/markdown-dita-task.md)
- Link to a topic with `other-topic.md#topic-id` or to an element with `other-topic.md#topic-id/element-id`. End a topic with `## Additional resources` and a list with one link per item. For link descriptions, specialized inline markup, or a content reference that requires XML, use the fork's raw DITA syntax. [Links and keys](https://github.com/aireilly/mdita-lsp#links-and-keys) · [Related links and raw DITA](https://github.com/aireilly/org.lwdita/tree/v7.1.0#related-links)
- Define reusable link keys in the map and reference them in topics with `[link text][key]`. Use `data-conref` on a compatible HTML element or `conref` on the corresponding raw DITA element to reuse content. [Key and content reference syntax](https://github.com/aireilly/mdita-lsp#links-and-keys)
- Use fenced code blocks with a language, useful image alt text, and pipe tables for inline cells. Use a supported HTML table for cells that contain paragraphs, code blocks, or lists. Use `!!! note` and indent the note content by 4 spaces. Keep Markdown paragraphs on one source line. [Syntax reference and examples](https://gitlab.cee.redhat.com/documentation-red-hat-openshift-data-science-documentation/rhai-docs-agentic-workspace/-/tree/main/.agents/skills/mdita-write/reference)
- Use the checked-in XML maps for navigation, key definitions, relationship tables, and chunking. For a standalone Markdown map, use the map schema, one H1, and nested lists. Table and sequence support depends on the map reader. [Markdown map formats](https://github.com/aireilly/mdita-lsp#mdita-map-format)
- Run the build and package commands after editing. The Zensical build exercises map preprocessing and the package validates the XML after parsing. For editor diagnostics, use `mdita-lsp` with its default Markdown DITA profile for `.md` files. [Language server](https://github.com/aireilly/mdita-lsp) · [VS Code](https://github.com/aireilly/lsp-mdita-vscode) · [Sublime Text](https://github.com/aireilly/LSP-mdita)

For single-topic conversion and validation, see the [mdita-write workflow](https://gitlab.cee.redhat.com/documentation-red-hat-openshift-data-science-documentation/rhai-docs-agentic-workspace/-/tree/main/.agents/skills/mdita-write). For editing through Adobe Experience Manager (AEM) Guides, see [mdita-aem](https://gitlab.cee.redhat.com/aireilly/mdita-aem#conversion-pipeline).

Earlier experiments cover schema profiles, standalone Markdown publishing, and extended syntax. [markdown-dita-test](https://github.com/aireilly/markdown-dita-test) · [upstream-md-dita](https://github.com/aireilly/upstream-md-dita) · [redhat.mdita.extended](https://github.com/aireilly/redhat.mdita.extended)

## GitHub Actions

In the GitHub repository, open **Settings > Pages** and set **Source** to **GitHub Actions**.

Pull requests and pushes to `main` build the site, validate the DITA ZIP, and upload both as workflow artifacts. After a successful build from a push to `main`, the workflow deploys the site to Pages and updates `rhoai-3-6-dita.zip` on the rolling release tagged `rhoai-3.6-latest`. The tag points to the commit used to build the ZIP. [Documentation workflow](.github/workflows/docs.yml)

## Import source

The initial import uses `mapexport_rhoai-3-6-navigation_1796146430219.zip`, a December 1, 2026, AEM Guides export of `/content/dam/ccs-docs/openshift-ai/3/3-6/rhoai-3-6-navigation.ditamap`. The export's metadata provides the source file names and paths. Dependencies from other release directories are under `docs/_shared/`.

## Conversion findings

The first import kept 151 of 1,726 topics in XML. Repairs moved 49 of those topics to Markdown, leaving 102 XML topics. Counts below overlap where a topic had more than one issue.

| Finding | First import | Repair or reason to keep XML |
| --- | ---: | --- |
| Invalid task structure | 75 | A bare list after a substep command became a direct child of `<substep>`. A `<div>` around the Markdown list, with blank lines inside the wrapper, makes the reader put both an empty `<div>` and the list inside `<info>`. This recovered 34 tasks. The remaining 41 include 25 substep errors, 15 step errors, and one invalid `<info>` structure. [Repaired quota task](docs/administer/configuring-quota-management-for-distributed-workloads.md) · [Step missing a command](docs/configure/configure-maas-external-oidc.dita) |
| Lost element IDs | 55 | The conversion dropped IDs on elements such as lists and tables. These topics retain their XML so existing element targets stay available. [Example topic](docs/administer/managing-queues-outside-the-operator.dita) |
| Additional resources sections | 9 | Convert the link-only sections to a final `## Additional resources` heading followed by one link per bullet. The reader generates `<related-links>` for all nine topics. [Repaired SDK topic](docs/develop/working-with-pipelines-sdk.md) |
| Section links and link keys | 4 topics with changed section links and 6 with lost keys | Restore the topic ID in section fragments and use `[link text][key]` where a key became plain text. Three of the four topics with section link changes and four of the six topics with lost keys now use Markdown. [Repaired section links](docs/develop/evalhub-evalcard-schema-reference.md) · [Restored key reference](docs/optimize/select-a-training-dataset.md) |
| Draft markup and reused text | 6 topics with draft comments, 1 with a profiling attribute, and 1 variable topic | Keep draft comments and profiling values in XML. Keep the shared variable topic in XML so existing content references retain their target. [Variables](docs/shared/variables.dita) |

An inline code span at the end of a section title also picked up the section's ID. The repaired heading uses an inline `<codeph>` element with the ID on the heading. [Repaired SparkApplication reference](docs/develop/sparkapplication-batch-engine-configuration-reference.md)
