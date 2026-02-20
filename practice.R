## https://opendata.chmi.cz/meteorology/climate/historical_csv/data/1hour/precipitation/2025/

getwd()

## main path
pth <- "C:/Users/xferz003/Documents/r-lesson2/"

## full names provides absolute path for use in read.table function
fls <- list.files(path = pth, 
                  pattern = ".csv",
                  full.names = TRUE)

fls

## could also use paste0(pth, fls[1]) to get absolute path
## don't use both paste0 and full.names
dta <- read.table(file = fls[1], 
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

## write R object to file, saving structure of file and maintaining data types
saveRDS(object = dta,
        file = paste(pth, "data_precipitation_1h.rds"))

## exploratory data analysis: explore data for inconsistencies
summary(object = dta)

plot(x = dta$DT,
     y = dta$VALUE,
     type = "h")

# iqr, mean, sd, boxplot
mean(x = dta$VALUE)

## precipitation is an intermittent process
## need to calculate from the non-zero values
## if 0 is included then it will be including all the times that it is not raining, which is incorrect
sd(x = dta$VALUE)