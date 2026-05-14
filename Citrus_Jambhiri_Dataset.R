#Dataset
#Heights(cm)####
leaf_heights1 <- c(7.7, 8.5, 7.5, 6.0, 10.0, 11.3, 8.4, 8.3, 8.5, 7.9, 6.7, 7.2, 6.9, 7.3, 5.2, 8.6, 3.5, 5.8, 9.2, 8.9, 9.6, 5.5,
                   7.3, 10.3, 7.4, 5.8, 5.0, 3.8, 7.8, 6.5)
leaf_heights2 <- c(9.4, 7.7, 6.9, 5.3, 6.2, 7.8, 4.9, 7.7, 4.1, 5.8, 7.4, 6.2, 4.9, 4.0, 6.3, 6.7, 7.3, 7.2, 4.8, 6.2, 5.7, 7.1, 
                   4.9, 4.7, 5.4, 3.6, 4.2, 3.6, 4.6, 3.6)
leaf_heights3 <- c(4.2, 3.2, 3.9)

leaf_heights <- c(leaf_heights1, leaf_heights2, leaf_heights3)

length(leaf_heights)

#Width(cm)####
leaf_width1 <- c(4.3, 4.8, 4.9, 2.6, 6.0, 5.1, 3.8, 4.1, 4.5, 3.9, 3.7, 3.4, 3.2, 3.4, 2.5, 4.1, 2.1, 2.9, 4.5, 4.1, 4.2, 2.8,
                 3.5, 6.1, 4.4, 3.0, 2.9, 2.0, 4.6, 4.0)
leaf_width2 <- c(5.4, 4.3, 4.0, 3.0, 3.1, 3.6, 2.3, 3.8, 2.1, 2.8, 3.6, 4.0, 2.8, 1.9, 3.5, 3.8, 3.9, 3.6, 2.2, 3.0, 2.7, 2.9,
                 3.0, 4.5, 2.3, 3.0, 1.7, 2.5, 1.9, 2.0)
leaf_width3 <- c(2.1, 2.0, 1.5)

leaf_widths <- c(leaf_width1, leaf_width2, leaf_width3)

length(leaf_widths)

#Creating the dataset
citrus_jambhiri <- data.frame(leaf_heights, leaf_widths)
citrus_jambhiri

write.csv(citrus_jambhiri, "Citrus_Jambhiri.csv", row.names = FALSE)


