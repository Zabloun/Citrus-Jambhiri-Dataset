#Dataset
#Heights(cm)####
leaf_heights1 <- c(7.7, 8.5, 7.5, 6.0, 10.0, 11.3, 8.4, 8.3, 8.5, 7.9, 6.7, 7.2, 6.9, 7.3, 5.2, 8.6, 3.5, 5.8, 9.2, 8.9, 9.6, 5.5,
                   7.3, 10.3, 7.4, 5.8, 5.0, 3.8, 7.8, 6.5)
leaf_heights2 <- c(9.4, 7.7, 6.9, 5.3, 6.2, 7.8, 4.9, 7.7, 4.1, 5.8, 7.4, 6.2, 4.9, 4.0, 6.3, 6.7, 7.3, 7.2, 4.8, 6.2, 5.7, 7.1, 
                   4.9, 4.7, 5.4, 3.6, 4.2, 3.6, 4.6, 3.6)
leaf_heights3 <- c(4.2, 3.2, 3.9)

leaf_heights <- c(leaf_heights1, leaf_heights2, leaf_heights3)

#Width(cm)####
leaf_width1 <- c(4.3, 4.8, 4.9, 2.6, 6.0, 5.1, 3.8, 4.1, 4.5, 3.9, 3.7, 3.4, 3.2, 3.4, 2.5, 4.1, 2.1, 2.9, 4.5, 4.1, 4.2, 2.8,
                 3.5, 6.1, 4.4, 3.0, 2.9, 2.0, 4.6, 4.0)
leaf_width2 <- c(5.4, 4.3, 4.0, 3.0, 3.1, 3.6, 2.3, 3.8, 2.1, 2.8, 3.6, 4.0, 2.8, 1.9, 3.5, 3.8, 3.9, 3.6, 2.2, 3.0, 2.7, 2.9,
                 3.0, 4.5, 2.3, 3.0, 1.7, 2.5, 1.9, 2.0)
leaf_width3 <- c(2.1, 2.0, 1.5)

leaf_widths <- c(leaf_width1, leaf_width2, leaf_width3)

#Creating the dataset
citrus_jambhiri <- data.frame(leaf_heights, leaf_widths)

par(mfrow = c(1, 2))

# --- Histogram of Heights with fitted Normal curve ---
# Pre-compute curve to set ylim tall enough to show the full distribution
x_heights    <- seq(min(citrus_jambhiri$leaf_heights),
                    max(citrus_jambhiri$leaf_heights),
                    length.out = 200)
n_h          <- length(citrus_jambhiri$leaf_heights)

# Temporary hist (not plotted) to get bin width before the real plot
tmp_h        <- hist(citrus_jambhiri$leaf_heights, breaks = seq(0, 14, by = 2), plot = FALSE)
bin_width_h  <- diff(tmp_h$breaks[1:2])
normal_curve <- dnorm(x_heights, mean = fit_heights_mean, sd = fit_heights_sd) * n_h * bin_width_h

histogram_heights <- hist(citrus_jambhiri$leaf_heights,
                          breaks = seq(0, 14, by = 2),
                          main   = "Histogram of Heights",
                          xlab   = "Height (cm)",
                          ylab   = "Frequency",
                          col    = "steelblue",
                          border = "black",
                          ylim   = c(0, max(max(tmp_h$counts), max(normal_curve)) * 1.1))

lines(x_heights, normal_curve, col = "red", lwd = 2)

legend("topright",
       legend = "Normal fit",
       col    = "red",
       lwd    = 2,
       bty    = "n")

# --- Histogram of Widths with fitted Gamma curve ---
# Pre-compute curve to set ylim tall enough to show the full distribution
x_widths    <- seq(min(citrus_jambhiri$leaf_widths),
                   max(citrus_jambhiri$leaf_widths),
                   length.out = 200)
n_w         <- length(citrus_jambhiri$leaf_widths)

tmp_w       <- hist(citrus_jambhiri$leaf_widths, breaks = seq(0, 8), plot = FALSE)
bin_width_w <- diff(tmp_w$breaks[1:2])
gamma_curve <- dgamma(x_widths, shape = fit_widths_shape, rate = fit_widths_rate) * n_w * bin_width_w

histogram_widths <- hist(citrus_jambhiri$leaf_widths,
                         breaks = seq(0, 8),
                         main   = "Histogram of Widths",
                         xlab   = "Width (cm)",
                         ylab   = "Frequency",
                         col    = "steelblue",
                         border = "black",
                         ylim   = c(0, max(max(tmp_w$counts), max(gamma_curve)) * 1.1))

lines(x_widths, gamma_curve, col = "red", lwd = 2)

legend("topright",
       legend = "Gamma fit",
       col    = "red",
       lwd    = 2,
       bty    = "n")













