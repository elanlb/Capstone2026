require(StemAnalysis)
require(knitr)
require(xlsx)

#stem_data_test <- read.xlsx("data/stemdataTesting.xlsx", sheetIndex = 1, skipEmptyRows = TRUE)

stem_data <- read.xlsx("data/stemdataReal.xlsx", sheetIndex = 1, skipEmptyRows = TRUE)
stemgrowth <- stemanalysism(xtree = 4, stemgrowth = TRUE, stemdata = stem_data)
#knitr::kable(stemgrowth)
#write.xlsx2(stemgrowth, file = "output/TreeG-4.xlsx")