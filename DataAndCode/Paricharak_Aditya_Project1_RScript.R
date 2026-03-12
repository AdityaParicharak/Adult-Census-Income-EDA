#___DATA511 
#___Project 1 R Code
#___February 21, 2026
#___Aditya Paricharak
#_______________________________________________________
#___DATA511 
#___Project 1 R Code
#___February 21, 2026
#___Aditya Paricharak
#_______________________________________________________






#libraries
library(caret)        # preProcess(knnImpute)
library(rpart)        # decision tree
library(rpart.plot)   # tree plot
library(RANN)
library(ggplot2)

#seed
set.seed(12345)

#reading data
proj1 <- read.csv("proj1.csv", stringsAsFactors = TRUE)







#---------------
# Problem 2 code) 
#---------------

#set "missing" 99999 to NA
proj1$capital.gain[proj1$capital.gain == 99999] <- NA

#compute mean/sd (post replacement of 99999)
cgm <- mean(proj1$capital.gain, na.rm = TRUE)
cgsd <- sd(proj1$capital.gain, na.rm = TRUE)
cgm
cgsd

#KNN imputation using caret: preProcess(knnImpute)
proj1_num <- proj1
proj1_num[] <- lapply(proj1_num, function(x) {
  if(is.factor(x)) as.numeric(x) else x
})

#fitting imputation model
set.seed(12345)
imputation_model <- preProcess(proj1_num, method = "knnImpute")
proj1.imp <- predict(imputation_model, proj1_num)
proj1$cg.imp <- round(proj1.imp$capital.gain * cgsd + cgm, 5)

#mean and std dev after imputing
mean_imp <- mean(proj1$cg.imp)
sd_imp   <- sd(proj1$cg.imp)
mean_imp
sd_imp







#---------------
# Problem 3 code) 
#---------------

# create flag variable: 1 if capital.gain is missing, 0 otherwise
proj1$cg.miss <- ifelse(is.na(proj1$capital.gain), 1, 0)

# convert to factor for contingency table
proj1$cg.miss <- factor(proj1$cg.miss, levels = c(0,1))

# contingency table
tab3 <- table(proj1$income, proj1$cg.miss)
tab3

# column proportions
prop.table(tab3, margin = 2)







#---------------
# Problem 4 code) 
#---------------

#locating entry 2001
proj1$ID <- 1:nrow(proj1)
proj1[2001, c("education", "sex", "income", "marital.status")]







#---------------
# Problem 5 code) 
#---------------

#renaming 
(names(proj1)[names(proj1) == "marital.status"] <- "marital.status.old")

#recode marital status into Married vs Other
proj1$marital.status <- ifelse(
  proj1$marital.status.old %in% c("Married-civ-spouse",
                                  "Married-spouse-absent",
                                  "Married-AF-spouse"),
  "Married",
  "Other")
proj1$marital.status <- factor(proj1$marital.status)

#table
tab5 <- table(proj1$income, proj1$marital.status)
tab5_colprop <- prop.table(tab5, margin = 2)
round(100 * tab5_colprop, 2)







#---------------
# Problem 6 code) 
#---------------

#capgl Flag
proj1$capgl <- ifelse(proj1$cg.imp > 0 | proj1$capital.loss > 0, 1, 0)
proj1$capgl <- factor(proj1$capgl, levels = c(0,1))

#column Proportion Table
tab6 <- table(proj1$income, proj1$capgl)
tab6_colprop <- prop.table(tab6, margin = 2)
round(100 * tab6_colprop, 2)







#---------------
# Problem 7 code) 
#---------------

# high income is greater than 50k so...
high_label <- ">50K"

#overall proportion
p_high_overall <- mean(proj1$income == high_label)
p_high_overall

#outlier cutoff
cl_mean <- mean(proj1$capital.loss)
cl_sd   <- sd(proj1$capital.loss)
cutoff <- cl_mean + 3 * cl_sd
cutoff

#select outlier records
outliers <- proj1[proj1$capital.loss > cutoff, ]
n_outliers <- nrow(outliers)
n_outliers

#High Income Among Outliers proportion
p_high_outliers <- mean(outliers$income == high_label)
p_high_outliers







#---------------
# Problem 8 code) 
#---------------

#decision tree
set.seed(12345)
tree <- rpart(income ~ education,
              data = proj1,
              method = "class",
              cp = 0.01)
rpart.plot(tree)

#split
tree$splits
summary(tree)

#educ.bin using cut()
proj1$educ.bin <- cut(proj1$education,
                      breaks = c(-Inf, 9.5, 12.5, 13.5, Inf),
                      right = TRUE,
                      include.lowest = TRUE)

#contingency table
tab_counts <- table(proj1$income, proj1$educ.bin)
tab_counts
tab_colprop <- prop.table(tab8_counts, margin = 2)
round(100 * tab_colprop, 2)






#---------------
# Problem 9 code) 
#---------------

#non-normalized stacked bar chart (counts)
ggplot(proj1, aes(x = educ.bin, fill = income)) +
  geom_bar() +
  labs(x = "educ.bin", y = "Count",
       title = "educ.bin by income (Counts)") +
  theme_minimal()

#normalized stacked bar chart (proportions)
ggplot(proj1, aes(x = educ.bin, fill = income)) +
  geom_bar(position = "fill") +
  scale_y_continuous(labels = scales::percent_format(accuracy = 1)) +
  labs(x = "educ.bin", y = "Proportion",
       title = "educ.bin by income (Normalized)") +
  theme_minimal()






#---------------
# Problem 10 code) 
#---------------

#counts table
tab_counts <- table(proj1$income, proj1$sex)
addmargins(tab_counts)


#proportions table
tab_colprop <- prop.table(tab10_counts, margin = 2)
round(100 * tab_colprop, 2)






