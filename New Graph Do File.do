// ------------------------------------------------------
// Graphing Trends in Latrine Adoption (1992–2015)
// Source: IPUMS DHS data
// ------------------------------------------------------

// Load dataset with toilet type information
use "C:\Users\Lohit\Downloads\idhs_00005.dta\idhs_00005.dta", replace

// ------------------------------------------------------
// Drop duplicate household IDs to ensure one obs per household
// ------------------------------------------------------
duplicates drop idhshid, force

// ------------------------------------------------------
// BINARY INDICATOR: Household has any toilet (vs. open defecation)
// ------------------------------------------------------
gen toilet_1 = 1
replace toilet_1 = 0 if toilettype == 0  // 0 = No facility
replace toilet_1 = . if inlist(toilettype, 9998, 9999)  // Missing or unknown

// ------------------------------------------------------
// BINARY INDICATOR: Household has private toilet (excludes public/shared)
// ------------------------------------------------------
gen toilet_2 = 1
replace toilet_2 = 0 if inlist(toilettype, 1130, 3121)  // Public flush & pit toilets
replace toilet_2 = . if inlist(toilettype, 9998, 9999)

// ------------------------------------------------------
// Generate yearly means for Haryana and rest of India
// ------------------------------------------------------
bysort year geo_ia1992_2015: egen mean_haryana = mean(toilet_1) if geo_ia1992_2015 == 12
bysort year: egen mean_rest_of_india = mean(toilet_1) if geo_ia1992_2015 != 12

label variable mean_haryana "Haryana Latrine Adoption"
label variable mean_rest_of_india "Rest of India Latrine Adoption"
label variable year "Year of Sample"

// ------------------------------------------------------
// PLOT 1: Trend in Basic Latrine Adoption (Any toilet)
// ------------------------------------------------------
twoway ///
    (line mean_haryana year, sort) ///
    (line mean_rest_of_india year, sort), ///
    title("Plot of Latrine Adoption from 1992–2015") ///
    legend(label(1 "Haryana") label(2 "Rest of India")) ///
    ytitle("Proportion of Households with Toilets") ///
    xtitle("Year")

// ------------------------------------------------------
// PLOT 2: Trend in Private Latrine Adoption
// ------------------------------------------------------
bysort year geo_ia1992_2015: egen mean_haryana_1 = mean(toilet_2) if geo_ia1992_2015 == 12
bysort year: egen mean_rest_of_india_1 = mean(toilet_2) if geo_ia1992_2015 != 12

label variable mean_haryana_1 "Haryana Latrine Adoption"
label variable mean_rest_of_india_1 "Rest of India Latrine Adoption"

twoway ///
    (line mean_haryana_1 year, sort) ///
    (line mean_rest_of_india_1 year, sort), ///
    title("Private Latrine Adoption: Haryana vs. Rest of India") ///
    legend(label(1 "Haryana") label(2 "Rest of India")) ///
    ytitle("Proportion with Private Toilets") ///
    xtitle("Year")
