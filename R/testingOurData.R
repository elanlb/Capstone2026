library(dplR)
require(StemAnalysis)
require(knitr)
require(xlsx)

# read the Tucson file from data
rwlData <- read.rwl("data/measured_cleaned_11-16.txt")

# calculate diameters from each column's ring widths
# each column has the function applied to it
# the function takes the column (as a vector), replaces all NA's with 0's, and multiples by 2 and converts to cm
# the cleaned and multiplied vector is cumulative-summed
# the output vector is converted to df
dia <- as.data.frame(lapply(rwlData, function(x) {
  cumsum(replace(x, is.na(x), 0) * 2 / 10)
}))

# set row names from the original ring width df
rownames(dia) <- rownames(rwlData)

# make a list that contains grouped column names based on cookie name

# sub() removes the ending S or W from each column and returns a list of all column names
# sub() returns A1, A1, A2, A2, etc, whereas names(dia) returns A1S, A1W, etc
# split() groups column names by output from sub() and returns a list of grouped column names
# items in the output list are named according to the group's criteria
cookie_groups <- split(names(dia), sub("[SW]$", "", names(dia)))

# order cookie_groups by letter then by number
# get the letter then number from each group in cookie_groups by deleting the other part
# these lists are in the same order as the original cookie_groups
prefix <- sub("^([A-Z]+)[0-9]+$", "\\1", names(cookie_groups))
number <- as.integer(sub("^[A-Z]+([0-9]+)$", "\\1", names(cookie_groups)))
cookie_groups <- cookie_groups[order(prefix, number)]

# for each group of column names, average those columns
# column names are assigned from item names in cookie_groups
dia_avg <- as.data.frame(lapply(cookie_groups, function(cols) {
  rowMeans(dia[cols], na.rm = TRUE)
}))

# transpose the data and reverse the columns (years) so they are new to old
stemdata_out <- rev(as.data.frame(t(dia_avg)))
write.xlsx2(stemdata_out, file = "data/stemdata_out.xlsx")


stemgrowth <- stemanalysism(xtree = 1, stemgrowth = TRUE, stemdata = stem_data)
knitr::kable(stemgrowth)
