# Statistical analysis: I Learn Better Alone! Collaborative and Individual Word Learning With a Child and Adult Robot

The data and the R code behind the statistics of our HRI 2023 paper. In the experiment, 69 Swedish middle school students learned English words in a card game with a Furhat robot. They played alone or in pairs, and the robot was either a child or an adult.

- **Analysis page:** [ali.mk/research/publications/kamelabad2023-learn-better-alone/statistical-analysis](https://ali.mk/research/publications/kamelabad2023-learn-better-alone/statistical-analysis/)
- **Paper:** [doi.org/10.1145/3568162.3577004](https://doi.org/10.1145/3568162.3577004)
- **Methodology and game:** [dev.ali.mk/Card-Game-21](https://dev.ali.mk/Card-Game-21/) and its [code](https://github.com/horotat/Card-Game-21)
- **OSF:** [osf.io/qusd9](https://doi.org/10.17605/OSF.IO/QUSD9)

> [!IMPORTANT]
> **Some numbers here differ from the published paper.** In the paper, a delayed productive test that a participant did not take was counted as 0 words learned. This was a mistake in the data preparation. It affected 24 of the 69 participants, 20 of them in pairs. Here, these tests are missing values (NA).
>
> | Productive test | This analysis | Paper |
> |---|---|---|
> | Delayed test, alone | 4.14 words | 3.48 words |
> | Delayed test, in pairs | 3.75 words | 2.05 words |
> | Effect of the number of learners | χ² = 4.38, p = .036 | χ² = 7.51, p = .006 |

## Data

The tables are in [`public data`](public%20data). Participants and pairs have random codes. An empty cell is a missing value.

| File | One row per | Join on |
|---|---|---|
| `participants.csv` | participant | `ID` |
| `improvement.csv` | participant, test, phase and word | `ID`, `word` |
| `word_list.csv` | word | `word` |
| `gap_mistakes.csv` | kind of mistake in the productive test | |

The most important columns:

| Column | Values |
|---|---|
| `NL` | number of learners: `single` or `pair` (individual and collaborative in the paper) |
| `RA` | robot's age: `adult` or `child` |
| `test` | `receptive` (choose the right picture) or `productive` (type the missing word) |
| `phase` | `immediate` (right after the game) or `delayed` (about a week later) |
| `before` | 1 if the participant said they knew the word before the game |
| `answer` | 1 if the answer in the test was right |
| `improvement` | 1 if the word was learned, 0 if not |
| `type` | `target` (in the game) or `distractor` (only in the tests) |
| `speech_rounds`, `speech_total` | speech during the game and in the whole recording, in milliseconds |

## Run the analysis

You need [R](https://www.r-project.org) and [Quarto](https://quarto.org).

```sh
Rscript install-packages.R
quarto render statistical-analysis.qmd
```

`make-page-and-pdf.sh` also makes the PDF. It uses Google Chrome on a Mac.

| File | What it is |
|---|---|
| `statistical-analysis.qmd` | the analysis |
| `statistical-analysis.pdf` | the finished analysis as a PDF |
| `statistics-style.R`, `statistics-style.scss`, `branding` | the look of the page |

## Cite

Please cite the paper. GitHub shows the citation under "Cite this repository", from [`CITATION.cff`](CITATION.cff).

## License

[Creative Commons Attribution 4.0 International](LICENSE)
