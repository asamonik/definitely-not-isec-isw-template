# definitely-not-isec-isw-template

An unofficial Typst template for the Introduction to Scientific Working report at
TU Graz’s Institute of Information Security.

## Start a report

Run these commands from the repository root with Typst 0.15 or newer.

```sh
make install
typst init @local/definitely-not-isec-isw-template:1.0.0 my-report
cd my-report
typst watch report.typ
```

Edit `report.typ` and open `report.pdf` to see your changes. Set the title and
author at the top. The year, supervisor, abstract and keywords are optional.

To include references, add your own `bibliography.bib` beside `report.typ`,
cite entries with `@key` and append `#bibliography("bibliography.bib")` to the
report. The template applies the ISW citation style automatically.

## Local installation and preview

On Linux, `make install` links the package into Typst’s local package directory.
It respects `TYPST_PACKAGE_PATH` and `XDG_DATA_HOME`. Keep this checkout in
place while using the link.

Run `make` to compile a fresh copy of the [starter report](1.0.0/template/report.typ)
to `output/pdf/report.pdf` without installing the package.
