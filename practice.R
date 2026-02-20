## https://opendata.chmi.cz/meteorology/climate/historical_csv/data/1hour/precipitation/2025/


## fls_url <- "https://opendata.chmi.cz/meteorology/climate/historical_csv/data/1hour/precipitation/2025/"

base_url = "https://opendata.chmi.cz/meteorology/climate/historical_csv/data/1hour/precipitation/"
yr <- 2025

yrs <- readLines(con = base_url)

yrs

res <- readLines(con = paste0(base_url, yr, "/"))

# add \\ because regex ignores the dot in the pattern
res <- res[grep(pattern = "\\.csv",
                x = res)]

test <- strsplit(x = res, 
                 split = '"')

test[[1]][2]

res_1 <- strsplit(x = res, 
                  split = '"')

fls <- sapply(X = res_1,
         FUN = "[[",
         index = 2)


read.table(file = paste0(base_url, yr, "/", fls[42]), 
           sep = ",", 
           header = TRUE)

## import all prev data for all available years
## save it as an *.rds

## could also use paste0(pth, fls[1]) to get absolute path
## don't use both paste0 and full.names
dta <- read.table(file = fls[42], 
                  sep=",",
                  header=TRUE)

## convert data types: STATION -> factor, ELEMENT -> factor, DT -> date
dta$STATION <- as.factor(x = dta$STATION)
dta$ELEMENT <- as.factor(x = dta$ELEMENT)

## use gsub to replace T and Z in string to space
## specify format string to match provided date strings
dta$DT <- as.POSIXlt(x = gsub(pattern = "T|Z", 
                              replacement=" ",
                              x = dta$DT), 
                     format = "%Y-%m-%d %H:%M ")


## exploratory data analysis: explore data for inconsistencies
summary(object = dta)

plot(x = dta$DT,
     y = dta$VALUE,
     type = "h")

# iqr, mean, sd, boxplot
mean(x = dta$VALUE)
mean(x = dta$VALUE[dta$VALUE > 0])

## precipitation is an intermittent process
## need to calculate from the non-zero values
## if 0 is included then it will be including all the times that it is not raining, which is incorrect
sd(x = dta$VALUE)

## loop through years on previous page, create list of years, then loop through those and get all links for each

