# Taiwan GDP and CPI | P3 | data vintage: 2026-11-25
# 在 RStudio 開啟後按 Source。首次使用可在 Console 跑 install.packages("ggplot2")
library(ggplot2)

# 1. GDP 試算：先更新實質 GDP 水準，再換算年增率。
# 主計總處 8/14，Tables 1-1、2：https://eng.dgbas.gov.tw/News_Content.aspx?n=4438&s=236587
# 主計總處 10/30，Q3 概估：https://www.stat.gov.tw/News_Content.aspx?n=2677&s=236826
# GDP 水準單位：新台幣百萬元，實質、未季調。
q3_estimate <- 7484615
q3_august   <- 7292541
gap <- q3_estimate / q3_august - 1

# 每過一季保留多少「超出原預測的水準差距」？可試 0、0.5、1。
# 0.5 是情境假設。出口強支持部分延續，存貨波動使延續幅度不確定。
retention <- 0.5
h <- 1:4
august_level <- c(7479098, 7268681, 7524744, 7725831)  # 2026 Q4 至 2027 Q3
last_year    <- c(7097849, 6894264, 7066942, q3_estimate)
level <- august_level * (1 + gap * retention^h)
gdp_forecast <- 100 * (level / last_year - 1)

# 2. 季 CPI 年增率沿用主計總處 8 月預測。10 月 CPI 是單月數字。
cpi_forecast <- c(2.40, 2.38, 1.90, 1.69)
quarter <- c("26 Q1", "26 Q2", "26 Q3", "26 Q4", "27 Q1", "27 Q2", "27 Q3")
print(data.frame(quarter = quarter[4:7], GDP = round(gdp_forecast, 2), CPI = cpi_forecast))

# 3. 作圖。兩條線共用 Q3 端點，讓實線接到虛線。
quarter_plot <- function(actual, forecast, title, source) {
  d <- data.frame(x = 1:7, y = c(actual, forecast))
  ggplot(d, aes(x, y)) +
    geom_line(data = d[1:3, ], colour = "#254864", linewidth = 0.9) +
    geom_line(data = d[3:7, ], colour = "#254864", linewidth = 0.9, linetype = "dashed") +
    geom_point(size = 2.4, colour = "#254864") +
    scale_x_continuous(breaks = 1:7, labels = quarter) +
    expand_limits(y = 0) +
    labs(title = title, x = NULL, y = "Year-on-year change (%)",
         subtitle = "Solid = published data     Dashed = forecast",
         caption = source) +
    theme_classic(base_size = 13) +
    theme(plot.caption = element_text(hjust = 0, size = 9))
}

gdp <- quarter_plot(c(15.43, 12.93, 14.36), gdp_forecast,
                    "Taiwan real GDP growth",
                    sprintf("DGBAS, Aug and Oct 2026. Q3 advance estimate. P3 scenario: %.0f%% quarterly retention.", 100 * retention))
cpi <- quarter_plot(c(1.23, 2.15, 2.43), cpi_forecast,
                    "Taiwan CPI inflation",
                    "DGBAS, Aug and Oct 2026. Dashed line follows the August quarterly forecast.")

print(gdp)
print(cpi)
output_dir <- file.path(getwd(), "outputs", "p3_r")
dir.create(output_dir, recursive = TRUE, showWarnings = FALSE)
ggsave(file.path(output_dir, "GDP.png"), plot = gdp, width = 8, height = 4.5, dpi = 300, bg = "white")
ggsave(file.path(output_dir, "CPI.png"), plot = cpi, width = 8, height = 4.5, dpi = 300, bg = "white")
message("Saved figures to ", output_dir)
