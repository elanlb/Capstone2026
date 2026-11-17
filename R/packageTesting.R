require(StemAnalysis)
require(knitr)
require(xlsx)

stem_data <- read.xlsx("data/stemdataTesting.xlsx", sheetIndex = 1, skipEmptyRows = TRUE)

#data(BEFdata)

stemgrowth <- stemanalysism(xtree = 1, stemgrowth = TRUE, stemdata = stem_data)
knitr::kable(stemgrowth)