# Third-Party Content and Attribution

The [MIT No Attribution License](LICENSE) applies to this project's original software and documentation. It does not replace the licenses or terms that apply to third-party content.

## Wikipedia-derived artifacts

The micro-theories and supporting artifacts under `asp/` and `data/` were produced from the English Wikipedia revisions listed below. Wikipedia text is available under the [Creative Commons Attribution-ShareAlike 4.0 International license](https://creativecommons.org/licenses/by-sa/4.0/), subject to the additional terms identified by Wikimedia. Each permanent revision link provides the article text and access to its contributor history.

| Article | Accepted revision |
|---|---|
| Chronic kidney disease | [1389207680](https://en.wikipedia.org/w/index.php?title=Chronic_kidney_disease&oldid=1389207680) |
| Chronic obstructive pulmonary disease | [1389748415](https://en.wikipedia.org/w/index.php?title=Chronic_obstructive_pulmonary_disease&oldid=1389748415) |
| Coronary artery disease | [1389747072](https://en.wikipedia.org/w/index.php?title=Coronary_artery_disease&oldid=1389747072) |
| Dementia | [1389917052](https://en.wikipedia.org/w/index.php?title=Dementia&oldid=1389917052) |
| Diabetes | [1390069526](https://en.wikipedia.org/w/index.php?title=Diabetes&oldid=1390069526) |
| Diarrhea | [1388485884](https://en.wikipedia.org/w/index.php?title=Diarrhea&oldid=1388485884) |
| Hypertension | [1389538797](https://en.wikipedia.org/w/index.php?title=Hypertension&oldid=1389538797) |
| Lower respiratory tract infection | [1384544105](https://en.wikipedia.org/w/index.php?title=Lower_respiratory_tract_infection&oldid=1384544105) |
| Lung cancer | [1390127342](https://en.wikipedia.org/w/index.php?title=Lung_cancer&oldid=1390127342) |
| Stroke | [1390048897](https://en.wikipedia.org/w/index.php?title=Stroke&oldid=1390048897) |

The automated build pipeline splits article text into sentences, decontextualizes sentences, extracts question-answer pairs, translates claims into Answer Set Programming, reconciles names, and generates evaluation artifacts. These are modifications of or adaptations based on the cited source revisions. The repository identifies the changes and preserves each accepted revision URL and SHA-256 digest in `data/sentences/*.source.json`.

When redistributing or modifying Wikipedia-derived artifacts, preserve this attribution, link to the applicable license, identify further changes, and distribute adaptations under compatible share-alike terms where required.

Wikipedia is a trademark of the Wikimedia Foundation. Its name is used only to identify the source; no endorsement is implied.

## Mortality ranking source

`data/medicine_pages.json` maps the ten topics using the World Health Organization's [The top 10 causes of death](https://www.who.int/news-room/fact-sheets/detail/the-top-10-causes-of-death). The repository records the mapping and source citation; it does not claim WHO endorsement.
