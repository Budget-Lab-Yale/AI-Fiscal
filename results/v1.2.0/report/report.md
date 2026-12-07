---
title: "How potential AI futures would play out in the current tax system"
author: "John Iselin and Ryan Nunn"
date: "July 20, 2026. Updated with model Version 1.2 (draft, December 2026)."
---

<!--
Source of the Version 1.2 report. Built by report/build_report.R into
results/v1.2.0/report/ (report.md, report.html, report.pdf). Lines of the
form {{table:<name>}} are replaced by tables the build script writes from
the release run. Numbers in the prose are typed by hand; the build writes
numbers.csv beside the report with the value of each one from the run.
-->

## Key Takeaways

1. It is widely expected that AI-induced economic growth would make federal debt more sustainable, in part through increased tax revenue, but the way such growth accrues to capital versus labor income may mitigate the revenue gains.
2. We project that by 2030, in a rapid AI growth scenario (3.3 percent annualized GDP growth and a growing capital share), federal revenues could grow by up to \$308 billion, a 4.7 percent increase on top of CBO's 2026 baseline.
3. However, higher GDP growth due to AI could skew away from labor. We estimate that—in the rapid growth scenario—total revenue gains from AI would be about 70 percent larger if we held the capital and labor shares fixed at their 2025 levels.
4. This gap exists because the US taxes capital income at a lower rate than labor income, and because large swaths of capital income (unrealized gains, retirement benefits, etc.) are excluded from the tax base.
5. There remains great uncertainty about the fiscal implications of AI, but AI should not be expected to solve fiscal sustainability problems on its own, in part because it will likely not raise revenues as much as expected.

The introduction and adoption of powerful new AI models are widely expected to have substantial economic effects, but their implications for the fiscal outlook of the United States are unclear. On the one hand, faster productivity growth would generate more tax revenue, all else equal. On the other hand, our current tax system may not be structured to efficiently collect revenue from the economic activity produced by AI. Economists have focused on two key dimensions that could influence our ability to access the gains from AI: the accrual of gains to the owners of capital (rather than workers) (Drozd and Tavares [2024](https://www.philadelphiafed.org/-/media/FRBP/Assets/Economy/Articles/economic-insights/2024/q1/eiq124-generative-ai-a-turning-point-for-labors-share.pdf)), and the uncertain effects of AI on the distribution of labor income (Jones [2026](https://web.stanford.edu/~chadj/AIandEconomicFuture.pdf)). Both academic researchers and government bodies like the [Congressional Budget Office](https://www.cbo.gov/publication/62050) have begun to consider what this might mean for both the immediate and long-run outlook of the fiscal system (Korinek and Lockwood [2026](https://www.cbo.gov/publication/62050)).

In this report, we quantify how the current US federal tax system could collect revenue from AI-induced economic growth. We build upon existing TBL infrastructure, namely our tax microsimulation and macro models, to estimate the effect of AI-driven shocks on federal revenue and the distribution of pre- and post-tax income.[^model]

We model a variety of scenarios that depend on how large the economic growth boom is, how the extra growth is distributed between capital and labor, and what the AI shock means for inequality in labor income. Other considerations are also important for understanding overall revenue impacts, but we begin with these first-order channels through which revenues could be affected. Considering them together—a task made much simpler with the scenario forecasts from a survey by Karger et al. (2026)—is important because of the offsetting effects that different aspects of an AI shock are likely to have.

In our scenarios, total revenue impacts are positive, reflecting the dominant influence of additional economic growth and the relatively muted reduction in labor share in the Karger et al. (2026) forecasts. We find that if rapid adoption of AI redistributes income from labor to capital, this would partially offset the additional tax revenues from faster growth. This is driven predominantly by the design of capital taxation, which both exempts large swaths of capital income from taxation (e.g., unrealized gains and retirement income) and applies lower rates to taxable capital income. Revenue effects would also depend on exactly who gains and/or loses labor income in the wake of AI.

We should note that this modeling does not include effects of AI on the spending side (except for outlays that are part of the tax code, like the Child Tax Credit). Previous Budget Lab analysis includes back-of-the-envelope, stylized calculations of increased spending to support workers in a post-AI labor market. That type of increased spending would offset some of the revenue gains we model, and in reality any effects on spending would occur in subtle ways through specific government programs.[^cbo2024] AI could also matter for tax administration, affecting the ease with which taxpayers avoid taxation and the effectiveness of federal efforts to enforce tax compliance.[^admin] However, we leave these considerations for future analysis, as they are inherently more difficult to assess in the early days of AI adoption.

The future could play out differently, but the scenario modeling we provide is helpful nonetheless: each scenario constitutes an internally consistent quantitative narrative of how tax revenues evolve in response to an AI shock. Together, those scenarios help us understand how economic shifts from AI are likely to filter through the tax system and represent the first step in building modeling infrastructure that will allow TBL to evaluate future AI scenarios, economic assumptions related to capital taxation, and even potential paths for tax reform.

*This version of the report uses Version 1.2 of the model. It corrects four features of the earlier estimates and changes how the survey's labor-share forecast is applied to the economy; the section "What changed in this update" in the appendix lists each change and its effect on the estimates.*

## Projected effects of AI

In this report, we implement our AI scenarios via three interrelated mechanisms: the effect of AI on GDP growth, the share of economic output accruing to capital versus labor, and the distribution of labor income.

The most direct potential economic impact of AI is on productivity and, consequently, on economic growth. All else equal, rising output can be expected to raise revenues (in dollar terms, though not as a share of output).[^gdp] Our quantitative analysis considers three scenarios for economic growth—Slow (2.0%), Moderate (2.6%), and Rapid (3.3%)—each drawn from survey responses of economists by Karger et al. (2026). We apply this economic growth to observed levels of taxable income in our data, producing an excess amount of income that is subject to taxation.[^macro]

Another widely discussed effect that AI might have is on the share of economic output accruing to capital versus labor. The labor share of national income has already fallen to some degree in recent decades, but labor income still makes up slightly more than half of national income. Because capital is typically taxed more lightly than labor, an income shift away from labor and towards capital will tend to reduce revenues. Again using the median forecasts of the economists surveyed by Karger et al. (2026), we assume the labor share of the nonfarm business sector would be 55.0%, 54.0%, or 52.0% in 2030 for the Slow, Moderate, or Rapid adoption scenarios, respectively. The survey's forecast is for nonfarm business, which is about three quarters of the economy; we apply the shift there and leave the rest of the economy (government, nonprofits, housing, and farms) unchanged.

Some of these forecasts for real GDP growth are unusual from an historical perspective. The Rapid scenario is the most optimistic: the 3.3% real GDP growth rate it assumes has rarely been reached on a five-year average basis since 1990, as shown in Appendix Figure 1. Real growth has more commonly exceeded the Slow and Moderate rates of 2.0% and 2.6%, respectively. However, the slow forecasted pace of labor force growth means that productivity growth would need to be commensurately larger to reach any of the Karger et al. (2026) scenario rates of GDP growth. Similarly, the forecasts for the labor share deviate from historical norms. Appendix Figure 2 shows that the assumed nonfarm business labor share in the Rapid scenario is lower than has ever been the case in postwar U.S. history, and the level in the Moderate scenario is close to the current historic low. However, the measured labor share has already declined markedly since 2000 and now stands at 53.0% in the third quarter of 2026, 1 percentage point above the Rapid scenario forecast of 52.0%.

The final factor we consider is that of a shift in the distribution of labor income. It is widely believed that the adoption of AI will affect inequality, though there is less agreement about the sign or magnitude of the effect. AI could either compress the distribution of labor income—if, say, LLMs make it easier for non-experts to access expert knowledge and skills—or expand it, if adoption of AI tools disproportionately augments the productivity of those with more education. In the absence of any compelling evidence or survey expectations about how AI will affect inequality, we widen the range of possibilities in our modeling to include negative, zero, and positive effects, defined to be proportional to the size of the output shock: for example, the Rapid adoption scenario features the most economic growth and the largest shift in inequality.[^lambda]

The implications of these key scenario assumptions are described in Table 1. Having stipulated (based on Karger et al. 2026) that GDP would grow at a particular rate from 2026–30, and that the labor share would fall to a given level by 2030, we back out the implied cumulative growth rates (in excess of CBO baseline growth) of GDP, capital income, and labor income.

![Table 1](figures/key-parameters.png)

## Scenario results

Putting all these pieces together, we now show estimates of revenue responses under the scenarios described above.[^assumptions]

### Effect of AI growth on federal revenue

Figure 1 shows the overall revenue effects across scenarios. In the Slow variant, federal revenues in 2030 barely change, the result of a nearly identical path when compared to the baseline level of economic growth. In the Moderate scenario, we see revenues are higher in 2030 by between \$108 and \$161 billion, depending on how labor income inequality changes. (The "Compressive" assumption is that labor income inequality declines; the "Expansive" assumption is that it increases.) Finally, we see the largest revenue gains in the Rapid growth scenario; a maximum of \$308 billion with Rapid growth and rising labor income inequality, or an increase in federal revenues of 4.7 percent.[^cborev]

![Figure 1](figures/revenue-headline.png)

Figure 2 shows how total revenues from corporate income tax, capital taxes, and labor taxes change in each scenario. Moving from the Slow to Moderate to Rapid scenarios, productivity growth and capital share both rise, causing revenue from corporate income tax (gold) and capital taxes (purple) to increase as well. In the Rapid scenario, the collective increase in those tax revenues amounts to about \$170 billion more annually than in the status quo.

![Figure 2](figures/revenue-by-income-type.png)

More complicated is the effect of AI growth on the revenue from labor taxation across scenarios. Fundamentally, there are two forces at work: a) the degree to which the labor share falls relative to the output increase and b) the change in labor income inequality. If the labor share falls sufficiently relative to GDP growth—as is the case in the Slow scenario—then we estimate there will be a cumulative reduction in labor income relative to the CBO baseline. In that scenario, labor income shrinks by 0.3 percent and tax revenue from labor income declines under every labor-inequality assumption. On the other hand, labor income grows in the Moderate and Rapid scenarios (by 1.2 and 1.7 percent, respectively) because the projected labor share decline is small relative to GDP growth, and tax revenue from labor income increases under every labor-inequality assumption. Within any of the Slow, Moderate, or Rapid scenarios, labor tax revenue is rising in the amount of labor income inequality, due to the progressive nature of the income tax system. These two forces can move either in the same direction or can oppose each other, depending on the mix of assumptions.

Figure 3 provides a different perspective, decomposing revenue effects by tax instruments, allowing us to observe how payroll and individual income tax receipts vary across AI scenarios, along with corporate tax and tax credit outlays.[^iit] Payroll and individual income tax revenues change in very different ways across the scenarios. As inequality rises (left to right within a cluster of bars), revenue from the income tax rises, reflecting the progressivity of that tax schedule. In sharp contrast, payroll tax revenue declines as one moves left to right within a cluster of bars. When inequality is higher, more labor income exceeds the Social Security earnings cap and is consequently subject to a much lower tax rate.

![Figure 3](figures/revenue-by-instrument.png)

Simulating corporate and capital tax receipts requires several additional assumptions, described in the next section and appendix. One of them is that we assume that the additional capital income, generated by the AI shock, is realized at the same rate as capital income at baseline. We make this assumption because our estimate of the excess flow of capital income is based on the observed (realized) capital income in our tax data that grows as specified in our scenarios.

### Capital income and growth

Figures 1, 2, and 3 showed only receipts themselves, and not the underlying income flows that are subject to tax. This misses some useful context for the revenue implications: how much of new income is being captured as tax revenue? The most important qualitative answer to this question is that output growth skewed towards capital will tend to lower the share of gross income that is collected as tax revenue. Figure 4 provides a quantitative answer, showing changes in gross income (horizontal axis) along with the revenue changes from Figure 3 (vertical axis).[^pretax]

![Figure 4](figures/revenue-vs-factor-income.png)

We note that while revenue grows with the size of the GDP shock, the rate of that growth is higher when labor income is distributed more unequally. In the Rapid scenario, the average tax rate (with gross factor-income as the denominator) varies from 23% (with falling inequality) to 35% (with rising inequality).[^onreturn]

Guided by survey respondents' expectations about how the labor share will fall, our AI scenarios imply that excess economic growth skews heavily towards capital and away from labor. This has a pronounced effect on our revenue calculations, as shown in Figure 5. In the Slow scenario, almost all of the revenue increase that would have occurred with an unchanged labor share disappears, and with a reduction in labor income inequality revenue falls slightly below baseline. In the Moderate and Rapid scenarios with proportional labor income growth, the revenue increase above baseline is 35% and 41% lower than it would have been if the labor share had not changed. In every scenario variant, total revenues are lower than they would be had we assumed that the labor share remained constant, and excess economic growth was more balanced between labor and capital.

![Figure 5](figures/revenue-fixed-vs-reallocated.png)

The stark difference in these revenue projections is driven by two factors. First, capital income faces a much lower average statutory tax rate than labor. This factor is explicit in our tax simulations. Second, implicit in our model is the fact that many forms of capital income are not subject to taxation at all: this includes unrealized gains, preferential treatment for retirement income, and other factors like the holding of equities by non-US citizens.

### The distribution of income gains and additional revenues

Our AI scenarios make specific assumptions about how labor income inequality evolves. They also make assumptions about how the capital share rises, which has implications for overall income inequality. It is helpful to understand the implications of these assumptions for inequality as well as the distributional breakdown of changes in tax burden.

Figure 6 shows how overall inequality (including both capital and labor income) shifts in each AI scenario. Interestingly, inequality is only moderately increased by more-rapid AI adoption when labor income is assumed to accrue proportionally.[^ineq] More important in our simulations is the assumption about how labor income inequality changes along with an AI shock: overall inequality rises when labor inequality does. However, this comparison depends entirely on what we assume about the magnitude of the labor inequality change, for which there is very little guidance in the research literature.

![Figure 6](figures/inequality-gini.png)

With the mix of income and tax revenue changes in each scenario, it is not immediately obvious how average tax rates might change across the distribution of taxpayers. Figure 7 shows the percentage point change in average tax rate for the Moderate scenario, assuming a proportional shock to the distribution of labor income. Average tax rates grow modestly for almost all deciles, reflecting the accumulation of income in higher tax brackets. We also see that this effect tapers off at the top of the income distribution due to the income mix for tax filers in the top decile being especially capital heavy. Figure 7 leaves the corporate income tax out; Appendix Figure 6 shows the corporate tax change assigned to income deciles.

![Figure 7](figures/atr-by-decile.png)

The analysis above is focused on the revenue and distributional implications of different AI shocks. This leaves unanswered some important questions about the overall fiscal picture that depend on how net interest payments and non-interest outlays respond to the AI shock. In Appendix Figure 4, we show how debt-to-GDP shares in 2030 deviate from baseline in each AI scenario.[^blsmm1] The most important driver of those deviations is the assumed output growth rate through 2030. However, we do not attempt to model how federal expenditures would respond in AI scenarios, which would have important implications for the debt trajectory.[^blsmm2]

## AI holds promise and peril for the fiscal system

Unfortunately, the additional output growth that is often expected from AI—a clear positive for the fiscal picture—is not the only potential impact that matters. Another widely expected consequence of AI adoption is a reduction in the labor share of income. This bias in AI-induced growth reduces the revenue increase one would otherwise expect, given the preferential tax treatment afforded to capital income. Further, any labor inequality effects of AI could increase revenues (in the case of increasing inequality) or reduce them (in the case of decreasing inequality).

Because these channels are of first-order importance for understanding AI effects on tax revenues, our analysis focuses on their roles. Other channels, not considered here, could also turn out to have meaningful revenue implications. One such channel could be labor supply changes, to the extent that they are not effectively captured by our various assumptions about overall economic growth, labor share, and labor inequality. Another factor is the effect of AI on tax avoidance and enforcement, where it is unclear if increased access to these tools will provide more assistance to the IRS or to noncompliant taxpayers.

Some assumptions in our analysis could also be inadequate to the reality of future AI-related changes. For example, a wealthier post-AI world could be one in which taxpayers realize a smaller or larger share of their capital income. AI-generated capital income may also flow disproportionately to certain taxpayers and assets, with consequences for overall tax revenues. Appendix Table 3 shows how far our estimates move under alternatives of this kind. And our stylized assumptions about AI effects on labor income inequality include a wide range of possibilities, which further work could aim to narrow. We at The Budget Lab aim to expand our modeling capacity to address these and other analytical challenges. We also plan to update as more information about the effects of AI becomes available.

*The authors are grateful to Ben Harris and Walker Lewis for insightful feedback on an earlier draft.*

*Erratum: In the original version of this article, the GDP and labor share assumptions were drawn from the economist and total subsamples, respectively, of the Karger et al. (2026) survey. For consistency, the labor share assumptions were revised on October 9, 2026 to reflect the economist subsample; assumed labor share is now moderately higher. The pattern of results is not qualitatively different.*

*Update (Version 1.2): The estimates in this version differ from those published on October 9, 2026. Four features of the earlier model were corrected and the survey's labor-share change is now applied within the nonfarm business sector. Under the Moderate scenario with proportional labor income growth, the estimated 2030 revenue gain is \$134 billion, against \$113 billion before. See "What changed in this update" in the appendix.*

## Appendix

This appendix provides additional details that are helpful for understanding and interpreting the results. For the full details, see the accompanying [methodology document](https://github.com/Budget-Lab-Yale/AI-Fiscal/blob/main/docs/ai_fiscal_methodology.md). The model is available on [GitHub](https://github.com/Budget-Lab-Yale/AI-Fiscal), but the data used to analyze the scenarios cannot be released publicly.

We begin with the tax-unit level data created for and used by The Budget Lab's [tax microsimulation model](https://budgetlab.yale.edu/research/tax-microsimulation-budget-lab), based on the 2015 IRS Public Use File, which is aged to the baseline year (2030 in our case) through SSA population weights and the CBO economic forecast. We impute asset values onto these tax units using the Survey of Consumer Finances (SCF) and a random-forest machine-learning approach. Notably, our baseline incorporates the CBO's [assessment](https://www.cbo.gov/publication/62105) of the growth effects of AI, which in 2026 were approximately 10 basis points per year on average.

Based on the particular scenario we adjust overall labor and capital income to account for AI effects on the GDP growth path, labor share of income, and distribution of labor income. We then apportion these changes to individual tax returns on the PUF. Using our tax microsimulation model and a simple representation of the corporate income tax, we then obtain revenue and distributional estimates by comparing the data before and after these adjustments.

Below, we show some of the key calculations for implementing the Karger et al. (2026) scenarios. Second, we describe additional economic assumptions not discussed above. Third, we discuss our process for combining these results with our macro modeling capacity to estimate debt-to-GDP ratios. Fourth, we describe what changed in this update. Finally, we present additional figures and tables.

### Technical details

Table 1 (reproduced below with variable symbols) provides the values for key variables that are implied by our implementation of Karger et al. (2026) economic forecasts. These include the output increase and the decline in labor share. Because survey respondents were asked about three consistent scenarios (Slow, Moderate, and Rapid), we can link the labor share and economic growth changes together. Further, while our calculations for the change in labor income inequality were not directly taken from the Karger et al. (2026) paper, we use their GDP growth projections as inputs to estimate the scale of labor income compression or expansion. The calculations underlying Table 1 values were conducted as follows:

![Appendix Table 1](figures/key-parameters-symbols.png)

We begin with a CBO baseline level of cumulative real GDP growth from 2025 through 2030 of 9.9%, taken from CBO's projected real GDP by calendar year ($G_{CBO}$). We also have pre-shock labor ($\theta_{0}^{L}$) and capital ($\theta_{0}^{K} = 1 - \theta_{0}^{L}$) shares of nonfarm business income. From the aged PUF, we have a pre-shock distribution of labor income.

For any scenario, we begin by scaling up the cumulative CBO growth rate by the annualized rate ($r_{ai}$) from Karger et al. (2026).

$$g_{Y} = \frac{\left( 1 + r_{ai} \right)^{5}}{G_{CBO}} - 1.$$

The survey's labor share describes the nonfarm business sector. We apply the share change, and all of the growth in excess of baseline, within that sector, and hold the rest of the economy at its baseline income and labor share. Let $n$ be nonfarm business's share of baseline GDP (77% in 2030) and $\theta_{o}$ the labor share of the rest of the economy. With baseline GDP normalized to one, labor income before and after the shock is

$$L_{0} = \theta_{0}^{L}\, n + \theta_{o}\,(1 - n), \quad\quad L_{1} = \theta_{1}^{L}\,(n + g_{Y}) + \theta_{o}\,(1 - n),$$

and the growth rates of capital ($g_{K}$) and labor ($g_{L}$) follow:

$$g_{K} = \frac{1 + g_{Y} - L_{1}}{1 - L_{0}} - 1,\quad\quad g_{L} = \frac{L_{1}}{L_{0}} - 1.$$

The economy-wide labor share falls from 54.9% to 54.5%, 53.8%, or 52.2% in the Slow, Moderate, or Rapid scenario. The labor growth rate ($g_{L}$) is negative for Slow because the labor share ($\theta_{1}^{L}$) falls fast enough to outweigh productivity gains over the five-year horizon.

The aggregate capital income flow added by the shock is:

$$Y_{1}^{K} = Y_{0}^{K} \cdot (1 + g_{K})$$

where $Y_{0}^{K}$ is the baseline level of realized, taxable capital income observed on the PUF. Because we are defining our AI shock as a function of taxable income, we are assuming that the rate of realization of capital income is unchanged by the AI shock. We then apportion the added income to individuals based on their financial, business, and investment-property assets (imputed from the SCF; the primary residence, cash, and vehicles are left out) and within individuals across types of capital income (capital gains, dividends, pass-through income, and retirement accounts) proportional to types of assets. Interest income is held at its baseline level.

The aggregate labor income flow added by the shock is:

$$Y_{1}^{L} = Y_{0}^{L} \cdot (1 + g_{L})$$

The "labor income inequality parameter ($\lambda$)" rows govern the within-tax-unit dispersion of the labor shock under the compressive or expanding specifications. For the proportional model, we simply scale up all positive labor income by a single multiplier to target post-shock aggregate labor income (a function of $g_{L}$).

For the expansive and compressive scenarios, we re-estimate labor income for tax unit *i* ($Y_{1,i}^{L}$) using the following specification:

$$\ln Y_{1,i}^{L} = \mu_{1} + \lambda \cdot \left( \ln Y_{0,i}^{L} - \mu_{0} \right).$$

Where $\lambda$ is the ratio of the post- to pre-shock standard deviation of $\ln Y_{j,i}^{L}$ restricting attention to only those tax units with positive labor income. Here, $\mu_{0}$ is the weighted log-mean of positive baseline labor income and $\mu_{1}$ is solved so the positive-subset aggregate matches $Y_{1}^{L}$ after scaling.

Under the assumption that any shift in distribution will be correlated with the size of the AI shock, we estimate $\lambda$ as a function of the GDP shock $g_{Y}$ so that: $\lambda = 1 \pm k \cdot g_{Y}$, where $1 - k \cdot g_{Y}$ is compressive and $1 + k \cdot g_{Y}$ is expansive. The default $k = 1$ is the proportional-to-$g_{Y}$ mapping.

Results are for fiscal year 2030, which draws about a quarter of its individual income tax receipts from tax year 2029 and three quarters from tax year 2030. We apply the shock in both tax years. Tax year 2029 takes its values from a path between 2025 and the survey's 2030 forecast: the survey's growth rate applies in each year, and the labor share moves in a straight line from its 2025 level to its 2030 level.

### Economic assumptions and limitations

To calculate the additional revenue in our AI scenarios, we require several assumptions about how additional income flows through the tax system. These relate to how corporate income is taxed and how capital is realized.

First, corporate income tax (CIT) operates upstream of household realizations, so in order to capture the effect of an AI shock on corporate income tax revenue, we need to estimate what growth in C-corporation income is implied by $X$, the capital income added by the shock. We proceed simply by multiplying the change in capital income by the ratio of CBO's baseline level of CIT revenue ($R_{CBO}^{CIT}$) to baseline (2030 in this case) realized capital income ($Y_{0}^{K}$), implying that the AI CIT delta then scales linearly with $X$:

$$\Delta R^{CIT} = X \cdot \frac{R_{CBO}^{CIT}}{Y_{0}^{K}}$$

This assumes that the effective tax rate on corporate income is constant.

The allocation and taxation of excess capital income poses a few complicated challenges. The most basic question is how that excess income should be distributed across assets. One could reasonably assume that the income accrues only to assets that AI has directly made more productive. However, this approach would run into sharp data limitations, and we choose to distribute excess capital income proportionally across the asset types that earn a business return. In doing so, we use the Survey of Consumer Finances data to make allocations across households, proportionally to their asset holdings (some but not all of which are observable in the public-use tax records). Subsequent to this allocation, each household's new income is allocated to income from asset classes that are observable in the tax records: equities, pass-through equity, and retirement accounts. Households that hold none of these receive none of the new income.

Income generated by business passthroughs (S-corporations and partnerships) is a mixture of capital and labor income. We follow [Saez and Zucman (2020)](https://gabriel-zucman.eu/files/SaezZucman2020NBER.pdf) by allocating passthrough profits up through the 99.99th percentile of wages in a 25% (capital) – 75% (labor) split; profits above that threshold are allocated 75% (capital) – 25% (labor).[^passive]

### Debt-to-GDP

To further explore the fiscal picture, we calculate scenario-specific changes in revenue-to-GDP shares using the approach described above. We then use the Budget Lab's Small Macro Model (BLSMM) to determine what these revenue changes mean for the debt-to-GDP ratio in 2030. To keep things as consistent as possible between the BLSMM and tax models, we simultaneously raise the potential output growth rate assumed in BLSMM until actual GDP growth in 2030 is equal to the rate assumed in the scenario-specific Karger et al. (2026) forecast.[^blsmm3] Importantly, the BLSMM model assumes CBO's so-called rules of thumb, which dictate how outlays (as a share of GDP) respond to changes in potential output. As discussed in prior Budget Lab [analysis](https://budgetlab.yale.edu/research/what-might-ai-adoption-mean-fiscal-and-economic-outlook), an AI shock could be different than others in the sense that policymakers might want to spend on displaced worker support. If that occurs, outlays would likely rise more than expected by BLSMM, increasing debt relative to our calculations.

### What changed in this update

Version 1.2 of the model makes four corrections to the version behind the October 9, 2026 estimates, and one change in design.

1. **Growth is measured against CBO's calendar-year path.** The survey forecasts average annual GDP growth. We had compared it with the rounded growth rates in CBO's report table (2.2% for 2026 and 1.8% afterwards); we now use CBO's projected real GDP by calendar year, on which 2026 growth is 2.4%. The growth attributed to AI by 2030 is therefore smaller: 3.4% in the Moderate scenario, against 3.6% before.
2. **Fiscal year 2030 carries a full year's effect.** We had changed incomes in tax year 2030 only, which left about a quarter of fiscal year 2030 individual income tax at its baseline level. Tax year 2029 now changes as well.
3. **Households with no financial assets receive no AI capital income.** They had been assigned a share of it as retirement income.
4. **Homes, cash, and vehicles earn none of the AI capital income, and interest income does not rise with it.**
5. **The shift from labor to capital happens within nonfarm business** (the change in design). We had applied the survey's labor-share change to the whole economy. Applied to nonfarm business alone, the economy-wide labor share falls by less, so less income moves to capital and more of the added growth is paid to workers.

Appendix Figure 5 and Appendix Table 2 show the effect of each step on the Moderate scenario. Each step is a full model run that differs from the one before by a single change. The last step raises revenue when the labor share falls even though less income goes to capital, because labor income carries payroll tax as well as income tax.

![Appendix Figure 5](figures/bridge.png)

**Appendix Table 2. Change in federal revenue in fiscal year 2030 at each step, proportional labor income growth (\$ billions)**

| Step | Labor share falls | Change | Shares fixed | Change  |
|----------------------------------------------------------------------|-----------------:|------:|------------:|-------:|
| Version 1.0.1 (October 9, 2026) | 113.3 |  | 179.4 |  |
| 1. Growth measured against CBO's calendar-year path | 104.8 | −8.5 | 170.8 | −8.6 |
| 2. Fiscal year 2030 carries a full year's effect | 116.5 | +11.7 | 204.6 | +33.8 |
| 3. No AI capital income to households without financial assets | 115.5 | −0.9 | 204.1 | −0.4 |
| 4. Homes, cash, and vehicles out of the allocation; interest unchanged | 114.7 | −0.8 | 203.7 | −0.4 |
| 5. Shift from labor to capital within nonfarm business (Version 1.2) | 133.8 | +19.2 | 204.9 | +1.2 |

### Corporate tax by income decile

The distributional results in the main text count the individual income and payroll taxes that each tax unit pays and leave the corporate income tax out. Appendix Figure 6 assigns the corporate tax change to households using the convention of The Budget Lab's tax model for corporate tax changes: a share of the burden falls on labor income, rising from zero in the first year of the change to 20% after ten years, and the rest falls on income from capital. The change begins in 2026 in our scenarios, so labor's share in 2030 is 8%. Households are grouped by their baseline pre-tax income.

![Appendix Figure 6](figures/corporate-tax-by-decile.png)

### Alternative assumptions

Appendix Table 3 shows how far the estimated 2030 revenue gain moves under each alternative the model carries, for the three scenarios with a falling labor share and proportional labor income growth. The alternatives are: holding factor shares fixed; the two other labor-income assumptions; taxing the retirement-account share of AI capital income only as it is withdrawn; a lower realization rate for AI capital gains, paired with an allocation of AI capital income that is more concentrated at the top of the wealth distribution; a quarter of the additional corporate income paid out as deductible interest or booked abroad; and the concentrated allocation alone.

**Appendix Table 3. Change in fiscal year 2030 revenue gain under alternative assumptions (\$ billions)**

| Alternative assumption | Slow | Moderate | Rapid |
|----------------------------------------------------------|-----:|--------:|------:|
| Factor shares held fixed | +22.9 | +71.0 | +173.0 |
| Labor income inequality rises (expansive) | +3.0 | +27.2 | +58.2 |
| Labor income inequality falls (compressive) | −3.0 | −25.5 | −51.2 |
| Retirement-account income taxed as withdrawn | −3.6 | −16.8 | −37.9 |
| 25% of AI capital gains realized (concentrated allocation) | −2.0 | −9.6 | −21.2 |
| 25% of added corporate income paid as interest | −1.5 | −7.2 | −16.0 |
| 50% of AI capital gains realized (concentrated allocation) | −1.3 | −6.4 | −14.1 |
| 75% of AI capital gains realized (concentrated allocation) | −0.7 | −3.2 | −7.0 |
| 25% of added corporate income booked abroad | −0.5 | −2.4 | −5.3 |
| AI capital income concentrated at the top | +0.2 | +1.0 | +2.3 |

### The shock in the national accounts

Appendix Table 4 places the Moderate scenario in the national accounts for 2030. GDP is split into labor income, capital income, and the remainder (depreciation, taxes on production, and smaller items), at baseline and under the shock, next to the labor and capital income that appears on tax returns. Tax returns carry about 38% of the increase in profit-type income; most of the rest is corporate profit that is not paid out in the year it is earned, and the corporate tax on it enters our estimates through the corporate income tax calculation above.

**Appendix Table 4. The Moderate scenario in the national accounts, 2030, labor share falling (\$ billions)**

| Component | Baseline | Change under the shock |
|----------------------------------|--------:|----------------------:|
| GDP | 37,742 | +1,288 |
| Compensation of employees | 19,224 | +239 |
| Proprietors' income, labor part | 2,061 | +26 |
| Corporate profits | 4,296 | +653 |
| Proprietors' income, capital part | 406 | +62 |
| Rental income | 1,394 | 0 |
| Net interest | 1,367 | 0 |
| Surplus of government enterprises | −53 | 0 |
| Depreciation | 6,183 | +211 |
| Taxes on production less subsidies | 2,582 | +88 |
| Business transfers | 340 | +12 |
| Statistical discrepancy | −57 | −2 |
| On tax returns: labor income | 15,586 | +194 |
| On tax returns: capital income | 4,511 | +273 |

### Additional figures

![Appendix Figure 1](figures/gdp-growth-history.png)

![Appendix Figure 2](figures/labor-share-history.png)

![Appendix Figure 3](figures/revenue-vs-pretax-income.png)

![Appendix Figure 4](figures/debt-to-gdp.png)

[^model]: The model is available via [GitHub](https://github.com/Budget-Lab-Yale/AI-Fiscal), and a full methodology document is available [here](https://github.com/Budget-Lab-Yale/AI-Fiscal/blob/main/docs/ai_fiscal_methodology.md).

[^cbo2024]: See CBO ([2024](https://www.cbo.gov/publication/61147)) for further discussion of potential revenue and outlay implications.

[^admin]: Federal government implementation of AI could improve IRS monitoring and audits, making them cheaper and more effective. But taxpayers could also make use of AI tools to find and exploit avoidance opportunities. In the short run, the relative pace of adoption will likely be a factor that helps determine whether AI makes tax administration more or less effective on net.

[^gdp]: We chose to implement the Karger et al. (2026) scenarios in terms of GDP growth (in excess of baseline growth) in order to abstract from the offsetting dynamics of productivity increase and labor supply decline. See prior Budget Lab [analysis](https://budgetlab.yale.edu/research/what-might-ai-adoption-mean-fiscal-and-economic-outlook) for a different approach that unpacks those two channels. But note that the current analysis is not directly comparable to that prior work, one reason for which is that different elements of the Karger et al. (2026) scenarios are used in each analysis.

[^macro]: Alternatively, one could apply the shock to GDP directly and—via some macroeconomic model—have the shock flow into factor income, inclusive of types of capital income not observed on tax returns (e.g. unrealized gains). We adopt our current approach for simplicity but anticipate building a more comprehensive model in future work. Appendix Table 4 compares the two.

[^lambda]: This is operationalized as a reduction or increase in the standard deviation of log labor income, such that the incremental reduction/increase in each taxpayer's log labor income is a constant percent of their existing deviation from the overall mean.

[^assumptions]: Several assumptions about realization, retirement income, the corporate income tax, and other relevant considerations are described in the appendix.

[^cborev]: CBO's estimate of total FY 2030 revenue was \$6,595 billion.

[^iit]: Remember that the individual income tax is levied on both labor income (e.g., wages and salaries) and capital income (e.g., dividends, interest, and capital gains). It is also levied on taxable distributions from pensions and IRAs, which we treat as capital income.

[^pretax]: Appendix Figure 3 provides the same analysis as Figure 4, but with a horizontal axis showing pre-tax income.

[^onreturn]: The story is roughly similar when limiting the analysis to income that appears on a tax return, i.e., excluding untaxed interest income and corporate tax, as is clear when comparing Figure 4 and Appendix Figure 3.

[^ineq]: Part of the reason for this is that excess capital income in our scenarios remains fairly small compared to baseline labor and capital income. A longer-term simulation would yield larger effects on inequality.

[^blsmm1]: The baseline used is the Budget Lab's small macro model baseline, which is designed to approximate the most-recent CBO baseline.

[^blsmm2]: We use The Budget Lab's small macro model for these calculations. It incorporates CBO's rules of thumb, which imply a non-interest outlay response that may differ substantially from what would actually occur in AI scenarios.

[^passive]: Passive profits are uniformly allocated 75% (capital) / 25% (labor).

[^blsmm3]: Specifically, we layer the tax simulation's implied decrease in the revenues-to-GDP ratio on the BLSMM revenue baseline. This has little to no effect on GDP growth rate in 2030.
