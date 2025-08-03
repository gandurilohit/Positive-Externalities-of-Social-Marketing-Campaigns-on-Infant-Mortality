// ------------------------------------------------------
// Project: No Toilet, No Bride Campaign - Infant Mortality
// Author: Lohit Ganduri
// Purpose: Create interaction terms and clean dataset for Triple Diff model
// ------------------------------------------------------

// Set working directory
cd "D:\4rth year\Thesis\2015-16 DHS\Duplicate"

// Load merged DHS dataset
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MERGED_DATA(1).DTA", replace

// ------------------------------------------------------
// Filter sample: Drop births before 1995 and during 2005-2006
// ------------------------------------------------------
drop if (b2 < 1995)
drop if (b2 == 2005 | b2 == 2006)

// ------------------------------------------------------
// Exclude infants less than 1 year old
// ------------------------------------------------------
gen vari = (v008 - b3)  // Age in months
drop if (vari <= 12)    // Drop infants ≤ 1 year

// ------------------------------------------------------
// Create outcome variable: Neonatal Mortality (within 1 month)
// ------------------------------------------------------
gen neo_nat_mort = 0
replace neo_nat_mort = 1 if (b7 == 0)  // b7 = age at death in months

// ------------------------------------------------------
// Create male population share ratios for treatment intensity
// ------------------------------------------------------
gen Ratio_1 = (Twen_to_Twennine_Totmales_Dist / Allages_Totmales_Dist)
gen Ratio_2 = (Twen_to_Twennine_Totmales_Dist / Allages_Totper_Dist)
gen Ratio_3 = (Twen_to_Twennine_Totmales_Dist / Allages_Totfemales_Dist)

// ------------------------------------------------------
// Create female indicator variable
// ------------------------------------------------------
gen female = 0
replace female = 1 if (b4 == 2)  // b4 = 2 → female child

// ------------------------------------------------------
// Interaction terms: Post-period × Ratio
// ------------------------------------------------------
gen post_x_Ratio_1 = post * Ratio_1
gen post_x_Ratio_2 = post * Ratio_2
gen post_x_Ratio_3 = post * Ratio_3

// Interaction: Haryana × Post × Ratio
gen haryana_x_post_x_Ratio_1 = haryana_x_post * Ratio_1
gen haryana_x_post_x_Ratio_2 = haryana_x_post * Ratio_2
gen haryana_x_post_x_Ratio_3 = haryana_x_post * Ratio_3

// 4-way interaction: Haryana × Post × Ratio × Female
gen haryana_x_post_x_Ratio_1_x_Sex = haryana_x_post_x_Ratio_1 * female
gen haryana_x_post_x_Ratio_2_x_Sex = haryana_x_post_x_Ratio_2 * female
gen haryana_x_post_x_Ratio_3_x_Sex = haryana_x_post_x_Ratio_3 * female

// Additional 3-way interactions
gen haryana_x_post_x_Sex     = haryana_x_post * female
gen post_x_Ratio_1_x_Sex     = post_x_Ratio_1 * female
gen post_x_Ratio_2_x_Sex     = post_x_Ratio_2 * female
gen post_x_Ratio_3_x_Sex     = post_x_Ratio_3 * female

gen haryana_x_Ratio_1_x_Sex  = haryana * Ratio_1 * female
gen haryana_x_Ratio_2_x_Sex  = haryana * Ratio_2 * female
gen haryana_x_Ratio_3_x_Sex  = haryana * Ratio_3 * female

// ------------------------------------------------------
// Save cleaned and prepared dataset for subsample analysis
// ------------------------------------------------------
save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NEONATAL_SAMPLE.dta", replace


use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

keep if (state_c == "haryana" | state_c == "uttar pradesh" | state_c == "uttarkhand" | state_c == "delhi" | state_c == "punjab" | state_c == "rajasthan")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (urban==0)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\URBAN.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (urban==1)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\RURAL.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (muslim==0)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MUSLIM.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (muslim==1)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NON-MUSLIMS.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (sch_caste == 0 & sch_tribe == 0 & obc == 0)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\SC CASTE, SC TRIBE AND OBC.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (sch_caste == 1 | sch_tribe == 1 | obc == 1)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\OTHERS.DTA", replace
//done//


//regressions//
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//
//ALL INDIA//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

//DiD//
//Infant Mortality//
eststo reg1: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg1, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg2: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg2, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg3: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg3, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg4: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg4, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

//DiDiD//
//Infant Mortality//
eststo reg5: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg5, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg6: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg6, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg7: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg7, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg8: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg8, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg9: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg9, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg10: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg10, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg11: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg11, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg12: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg12, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg13: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg13, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg14: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg14, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg15: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg15, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg16: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg16, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//DDDD//
//Infant Mortality//
eststo reg17: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg17, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg18: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg18, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg19: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg19, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg20: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg20, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg21: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg21, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg22: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg22, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg23: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg23, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg24: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg24, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg25: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg25, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg26: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg26, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg27: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg27, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg28: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg28, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//BORDERING STATES//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES.DTA", replace

//DiD//
//Infant Mortality//
eststo reg29: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg29, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg30: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg30, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg31: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg31, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg32: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg32, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

//DiDiD//
//Infant Mortality//
eststo reg33: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg33, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg34: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg34, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg35: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg35, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg36: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg36, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg37: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg37, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg38: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg38, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg39: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg39, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg40: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg40, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg41: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg41, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg42: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg42, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg43: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg43, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg44: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg44, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//DDDD//
//Infant Mortality//
eststo reg45: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg45, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg46: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg46, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg47: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg47, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg48: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg48, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg49: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg49, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg50: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg50, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg51: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg51, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg52: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg52, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg53: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg53, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg54: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg54, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg55: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg55, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg56: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg56, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//URBAN//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\URBAN.DTA", replace

//DiD//
//Infant Mortality//
eststo reg57: reg inf_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg57, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

eststo reg58: reg inf_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg58, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg59: reg neo_nat_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg59, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

eststo reg60: reg neo_nat_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg60, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

//DiDiD//
//Infant Mortality//
eststo reg61: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg61, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg62: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg62, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg63: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg63, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg64: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg64, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg65: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg65, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg66: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg66, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg67: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg67, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg68: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg68, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg69: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg69, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg70: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg70, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg71: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg71, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg72: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg72, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//DDDD//
//Infant Mortality//
eststo reg73: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg73, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg74: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg74, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg75: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg75, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg76: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg76, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg77: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg77, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg78: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg78, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg79: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg79, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg80: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg80, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg81: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg81, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg82: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg82, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg83: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg83, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg84: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg84, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\URBAN.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//RURAL//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\RURAL.DTA", replace

//DiD//
//Infant Mortality//
eststo reg85: reg inf_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg85, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

eststo reg86: reg inf_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg86, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg87: reg neo_nat_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg87, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

eststo reg88: reg neo_nat_mort haryana_x_post sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg88, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post sch_caste sch_tribe obc muslim)

//DiDiD//
//Infant Mortality//
eststo reg89: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg89, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg90: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg90, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg91: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg91, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg92: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg92, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg93: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg93, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg94: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg94, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg95: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg95, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg96: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg96, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg97: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg97, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg98: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg98, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg99: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg99, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg100: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg100, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//DDDD//
//Infant Mortality//
eststo reg101: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg101, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg102: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg102, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg103: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg103, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

eststo reg104: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg104, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg105: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg105, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg106: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg106, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg107: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg107, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

eststo reg108: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg108, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg109: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg109, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg110: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg110, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg111: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg111, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

eststo reg112: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg112, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\RURAL.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//MUSLIM//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MUSLIM.DTA", replace

//DiD//
//Infant Mortality//
eststo reg113: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg113, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

eststo reg114: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg114, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg115: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg115, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

eststo reg116: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg116, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

//DiDiD//
//Infant Mortality//
eststo reg117: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg117, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg118: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg118, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg119: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg119, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg120: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg120, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg121: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg121, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg122: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg122, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg123: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg123, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg124: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg124, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg125: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg125, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg126: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg126, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg127: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg127, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg128: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg128, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//DDDD//
//Infant Mortality//
eststo reg129: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg129, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg130: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg130, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg131: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg131, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg132: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg132, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg133: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg133, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg134: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg134, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg135: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg135, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg136: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg136, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg137: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg137, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg138: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg138, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg139: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg139, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg140: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg140, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MUSLIM.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//NON-MUSLIMS//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NON-MUSLIMS.DTA", replace

//DiD//
//Infant Mortality//
eststo reg141: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg141, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

eststo reg142: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg142, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg143: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg143, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

eststo reg144: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg144, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc)

//DiDiD//
//Infant Mortality//
eststo reg145: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg145, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg146: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg146, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg147: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg147, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg148: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg148, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg149: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg149, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg150: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg150, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg151: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg151, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg152: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg152, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg153: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg153, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg154 reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg154, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg155: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg155, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg156: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg156, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//DDDD//
//Infant Mortality//
eststo reg157: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg157, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg158: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg158, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg159: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg159, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

eststo reg160: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg160, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg161: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg161, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg162: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg162, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg163: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg163, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

eststo reg164: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg164, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)

//Infant Mortality//
eststo reg165: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg165, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg166: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg166, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

//Neo Natal Mortality//
eststo reg167: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg167, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

eststo reg168: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg168, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NON-MUSLIMS.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//SC, ST AND OBC//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\SC CASTE, SC TRIBE AND OBC.DTA", replace

//DiD//
//Infant Mortality//
eststo reg169: reg inf_mort haryana_x_post urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg169, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe muslim)

eststo reg170: reg inf_mort haryana_x_post urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg170, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg171: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg171, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe muslim)

eststo reg172: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg172, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe muslim)

//DiDiD//
//Infant Mortality//
eststo reg173: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg173, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

eststo reg174: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg174, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg175: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg175, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

eststo reg176: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg176, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

//Infant Mortality//
eststo reg177: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg177, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

eststo reg178: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg178, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg179: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg179, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

eststo reg180: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg180, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

//Infant Mortality//
eststo reg181: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg181, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

eststo reg182: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg182, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg183: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg183, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

eststo reg184: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg184, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

//DDDD//
//Infant Mortality//
eststo reg185: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg185, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

eststo reg186: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg186, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg187: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg187, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

eststo reg188: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg188, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)

//Infant Mortality//
eststo reg189: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg189, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

eststo reg190: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg190, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg191: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg191, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

eststo reg192: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg192, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)

//Infant Mortality//
eststo reg193: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg193, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

eststo reg194: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg194, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

//Neo Natal Mortality//
eststo reg195: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg195, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

eststo reg196: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg196, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\SC CASTE, SC TRIBE AND OBC.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

//OTHERS//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\OTHERS.DTA", replace

//DiD//
//Infant Mortality//
eststo reg197: reg inf_mort haryana_x_post urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg197, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban muslim)

eststo reg198: reg inf_mort haryana_x_post urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg198, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban muslim)

//Neo Natal Mortality//
eststo reg199: reg neo_nat_mort haryana_x_post urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg199, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban muslim)

eststo reg200: reg neo_nat_mort haryana_x_post urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg200, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban muslim)

//DiDiD//
//Infant Mortality//
eststo reg201: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg201, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim)

eststo reg202: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg202, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim)

//Neo Natal Mortality//
eststo reg203: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg203, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim)

eststo reg204: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg204, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim)

//Infant Mortality//
eststo reg205: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg205, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim)

eststo reg206: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg206, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim)

//Neo Natal Mortality//
eststo reg207: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg207, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim)

eststo reg208: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg208, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim)

//Infant Mortality//
eststo reg209: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg209, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim)

eststo reg210: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg210, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim)

//Neo Natal Mortality//
eststo reg211: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg211, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim)

eststo reg212: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg212, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim)

//DDDD//
//Infant Mortality//
eststo reg213: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg213, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim)

eststo reg214: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg214, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim)

//Neo Natal Mortality//
eststo reg215: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg215, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim)

eststo reg216: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg216, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim)

//Infant Mortality//
eststo reg217: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg217, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim)

eststo reg218: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg218, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim)

//Neo Natal Mortality//
eststo reg219: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg219, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim)

eststo reg220: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg220, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim)

//Infant Mortality//
eststo reg221: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg221, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim)

eststo reg222: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg222, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim)

//Neo Natal Mortality//
eststo reg223: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(new_district)
esttab reg223, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim)

eststo reg224: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg224, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\OTHERS.DTA", replace
//----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

esttab reg1 reg2 reg3 reg4 using Table_1_DiD_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg5 reg6 reg7 reg8 using Table_2_DidiD_1_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg9 reg10 reg11 reg12 using Table_3_DidiD_2_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg13 reg14 reg15 reg16 using Table_4_DidiD_3_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg17 reg18 reg19 reg20 using Table_5_DDDD_1_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg21 reg22 reg23 reg24 using Table_6_DDDD_2_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg25 reg26 reg27 reg28 using Table_7_DDDD_3_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES.DTA", replace

esttab reg29 reg30 reg31 reg32 using Table_8_DiD_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg33 reg34 reg35 reg36 using Table_9_DidiD_1_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg37 reg38 reg39 reg40 using Table_10_DidiD_2_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg41 reg42 reg43 reg44 using Table_11_DidiD_3_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg45 reg46 reg47 reg48 using Table_12_DDDD_1_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg49 reg50 reg51 reg52 using Table_13_DDDD_2_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg53 reg54 reg55 reg56 using Table_14_DDDD_3_BORDERING_STATES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\URBAN.DTA", replace

esttab reg57 reg58 reg59 reg60 using Table_15_DiD_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg61 reg62 reg63 reg64 using Table_16_DidiD_1_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg65 reg66 reg67 reg68 using Table_17_DidiD_2_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg69 reg70 reg71 reg72 using Table_18_DidiD_3_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg73 reg74 reg75 reg76 using Table_19_DDDD_1_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg77 reg78 reg79 reg80 using Table_20_DDDD_2_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg81 reg82 reg83 reg84 using Table_21_DDDD_3_URBAN.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\URBAN.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\RURAL.DTA", replace

esttab reg85 reg86 reg87 reg88 using Table_22_DiD_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg89 reg90 reg91 reg92 using Table_23_DidiD_1_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg93 reg94 reg95 reg96 using Table_24_DidiD_2_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg97 reg98 reg99 reg100 using Table_25_DidiD_3_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg101 reg102 reg103 reg104 using Table_26_DDDD_1_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg105 reg106 reg107 reg108 using Table_27_DDDD_2_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg109 reg110 reg111 reg112 using Table_28_DDDD_3_RURAL.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\RURAL.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MUSLIM.DTA", replace

esttab reg113 reg114 reg115 reg116 using Table_29_DiD_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg117 reg118 reg119 reg120 using Table_30_DidiD_1_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg121 reg122 reg123 reg124 using Table_31_DidiD_2_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc ) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg125 reg126 reg127 reg128 using Table_32_DidiD_3_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg129 reg130 reg131 reg132 using Table_33_DDDD_1_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg133 reg134 reg135 reg136 using Table_34_DDDD_2_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg137 reg138 reg139 reg140 using Table_35_DDDD_3_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MUSLIM.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NON-MUSLIMS.DTA", replace

esttab reg141 reg142 reg143 reg144 using Table_36_DiD_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg145 reg146 reg147 reg148 using Table_37_DidiD_1_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg149 reg150 reg151 reg152 using Table_38_DidiD_2_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc ) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg153 reg155 reg156 using Table_39_DidiD_3_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg157 reg158 reg159 reg160 using Table_40_DDDD_1_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg161 reg162 reg163 reg164 using Table_41_DDDD_2_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg165 reg166 reg167 reg168 using Table_42_DDDD_3_NON_MUSLIM.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\NON-MUSLIMS.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\SC CASTE, SC TRIBE AND OBC.DTA", replace

esttab reg169 reg170 reg171 reg172 using Table_43_DiD_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg173 reg174 reg175 reg176 using Table_44_DidiD_1_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg177 reg178 reg179 reg180 using Table_45_DidiD_2_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg181 reg182 reg183 reg184 using Table_46_DidiD_3_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg185 reg186 reg187 reg188 using Table_47_DDDD_1_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg189 reg190 reg191 reg192 using Table_48_DDDD_2_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg193 reg194 reg195 reg196 using Table_49_DDDD_3_SC_ST_OBC.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\SC CASTE, SC TRIBE AND OBC.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\OTHERS.DTA", replace

esttab reg197 reg198 reg199 reg200 using Table_50_DiD_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg201 reg202 reg203 reg204 using Table_51_DidiD_1_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg205 reg206 reg207 reg208 using Table_52_DidiD_2_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg209 reg210 reg211 reg212 using Table_53_DidiD_3_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg213 reg214 reg215 reg216 using Table_54_DDDD_1_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg217 reg218 reg219 reg220 using Table_55_DDDD_2_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg221 reg222 reg223 reg224 using Table_56_DDDD_3_OTHERS.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\OTHERS.DTA", replace
//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

gen haryana_x_sex = (haryana * female)
gen post_x_sex = (post * female)
gen Ratio_1_x_sex = (Ratio_1 * female)
gen Ratio_2_x_sex = (Ratio_2 * female)
gen Ratio_3_x_sex = (Ratio_3 * female)

//DiD//
//Infant Mortality//
eststo reg225: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg225, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg226: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg226, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Neo Natal Mortality//
eststo reg227: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg227, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg228: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg228, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim) stats(r2 N)

//DiDiD//
//Infant Mortality//
eststo reg229: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024) 
esttab reg229, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg230: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg230, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Neo Natal Mortality//
eststo reg231: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg231, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg232: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg232, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Infant Mortality//
eststo reg233: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg233, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg234: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(new_district)
esttab reg234, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Neo Natal Mortality//
eststo reg235: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg235, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg236: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg236, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Infant Mortality//
eststo reg237: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg237, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg238: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg238, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//Neo Natal Mortality//
eststo reg239: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg239, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) stats(r2 N)

eststo reg240: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg240, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) stats(r2 N)

//DDDD//
//Infant Mortality//
eststo reg241: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg241, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) 

eststo reg242: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg242, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) 

//Neo Natal Mortality//
eststo reg243: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg243, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg244: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg244, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg245: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg245, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg246: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg246, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg247: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg247, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg248: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg248, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg249: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg249, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg250: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg250, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg251: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg251, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg252: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg252, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

esttab reg225 reg226 reg227 reg228 using Table_57_DiD_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg229 reg230 reg231 reg232 using Table_58_DidiD_1_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg233 reg234 reg235 reg236 using Table_59_DidiD_2_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg237 reg238 reg239 reg240 using Table_60_DidiD_3_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg241 reg242 reg243 reg244 using Table_61_DDDD_1_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg245 reg246 reg247 reg248 using Table_62_DDDD_2_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg249 reg250 reg251 reg252 using Table_63_DDDD_3_ALL_INDIA.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace
//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (b4 == 1)

//DiDiD//
//Infant Mortality//
eststo reg253: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg253, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg254: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg254, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg255: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg255, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg256: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg256, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg257: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg257, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg258: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg258, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg259: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg259, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg260: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg260, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg261: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg261, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg262: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg262, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg263: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg263, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg264: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg264, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

esttab reg253 reg254 reg255 reg256 using Table_64_DidiD_1_FEMALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg257 reg258 reg259 reg260 using Table_65_DidiD_2_FEMALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg261 reg262 reg263 reg264 using Table_66_DidiD_3_FEMALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\FEMALES.DTA", replace
//--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------//

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

drop if (b4 == 2)

//DiDiD//
//Infant Mortality//
eststo reg265: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg265, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg266: reg inf_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg266, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg267: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg267, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg268: reg neo_nat_mort haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg268, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg269: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg269, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg270: reg inf_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg270, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg271: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg271, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg272: reg neo_nat_mort haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg272, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg273: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg273, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg274: reg inf_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg274, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg275: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg275, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg276: reg neo_nat_mort haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg276, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

esttab reg265 reg266 reg267 reg268 using Table_67_DidiD_1_MALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg269 reg270 reg271 reg272 using Table_68_DidiD_2_MALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg273 reg274 reg275 reg276 using Table_69_DidiD_3_MALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MALES.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

label variable inf_mort "Infant Mortality"
label variable neo_nat_mort "Neonatal Mortality"
label variable urban "Urban"
label variable sch_caste "Scheduled Caste"
label variable sch_tribe "Scheduled Tribe"
label variable obc "OBC"
label variable muslim "Muslim"
//label variable _cons "Constant"//
label variable r2 "R-square"

esttab reg226 reg225 reg228 reg227 using Table_76_DiD_ALL_INDIA.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim) stats(r2 N) star(* 0.10 ** 0.05 *** 0.01) label mgroups("Infant Mortality" "Neo-Natal Mortality", pattern(1 0 1 0) prefix(\multicolumn{@span}{c}{) suffix({) span erepeat(\cmidrule(lr){@span})) mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends") eqlabel("\textbf{Variables}") title("Difference-in-Difference Results") postfoot("Notes: Robust standard errors are reported in parentheses. Each column of the table presents a separate equation. * p < 0.10, ** p < 0.05, *** p < 0.01")
		
		//mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends" ) title("Table 1: DiD Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")//

/*booktabs alignment(D{.}{.}{-1})
	   odep nonum noparen label
	   coefl(haryana_x_post "Haryana x Post"
	         urban "Urban"
			 sch_caste "Scheduled Caste"
			 sch_tribe "Scheduled Tribe"
			 obc "OBC"
			 muslim "Muslim"
			 _cons "Constant")
		title("Table 2: DiD model for estimating the policy effect")	
		mgroups("Infant Mortality" "Neo-Natal Mortality", pattern(1 0 1 0) prefix(\multicolumn{@span}{c}{) suffix({) span erepeat(\cmidrule(lr){@span}))
		mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends") eqlabel("\textbf{Variables}")
		note("Notes: Each cell represents a separate regression.")*/

esttab reg230 reg229 reg232 reg231 using Table_77_DidiD_1_ALL_INDIA.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1 haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) stats(r2 N) star(* 0.10 ** 0.05 *** 0.01) label mgroups("Infant Mortality" "Neo-Natal Mortality", pattern(1 0 1 0) prefix(\multicolumn{@span}{c}{) suffix({) span erepeat(\cmidrule(lr){@span})) mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends") eqlabel("\textbf{Variables}") title(Triple Difference Results: Ratio 1) postfoot("Notes: Robust standard errors are reported in parentheses. Each column of the table presents a separate equation. * p < 0.10, ** p < 0.05, *** p < 0.01")


esttab reg234 reg233 reg236 reg235 using Table_78_DidiD_2_ALL_INDIA.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2 haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim) stats(r2 N) star(* 0.10 ** 0.05 *** 0.01) label mgroups("Infant Mortality" "Neo-Natal Mortality", pattern(1 0 1 0) prefix(\multicolumn{@span}{c}{) suffix({) span erepeat(\cmidrule(lr){@span})) mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends") eqlabel("\textbf{Variables}") title(Triple Difference Results: Ratio 2) postfoot("Notes: Robust standard errors are reported in parentheses. Each column of the table presents a separate equation. * p < 0.10, ** p < 0.05, *** p < 0.01")

esttab reg238 reg237 reg240 reg239 using Table_79_DidiD_3_ALL_INDIA.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3 haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim) stats(r2 N) star(* 0.10 ** 0.05 *** 0.01) label mgroups("Infant Mortality" "Neo-Natal Mortality", pattern(1 0 1 0) prefix(\multicolumn{@span}{c}{) suffix({) span erepeat(\cmidrule(lr){@span})) mtitle("No Linear Trends" "Linear Trends" "No Linear Trends" "Linear Trends") eqlabel("\textbf{Variables}") title(Triple Difference Results: Ratio 3) postfoot("Notes: Robust standard errors are reported in parentheses. Each column of the table presents a separate equation. * p < 0.10, ** p < 0.05, *** p < 0.01")

sutex inf_mort neo_nat_mort urban sch_caste sch_tribe obc muslim, labels

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

eststo reg409: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg409, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg410: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg410, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg411: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg411, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg412: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg412, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

esttab reg409 reg410 reg411 reg412 using Table_243_DidiD_Haryana_x_Post_x_Sex.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MERGED_DATA(1).DTA", replace

replace post = 0 if b2<2005
replace post = 1 if b2 >= 2005

drop if (b2 < 1985)
drop if (b2==2005 | b2==2006)

gen vari = (v008-b3)
drop if (vari<=12)

gen neo_nat_mort = 0
replace neo_nat_mort = 1 if (b7==0)

gen Ratio_1 = (Twen_to_Twennine_Totmales_Dist / Allages_Totmales_Dist)
gen Ratio_2 = (Twen_to_Twennine_Totmales_Dist / Allages_Totper_Dist)
gen Ratio_3 = (Twen_to_Twennine_Totmales_Dist / Allages_Totfemales_Dist)

gen female=0
replace female = 1 if (b4 == 2)

replace haryana_x_post = (haryana*post)

gen post_x_Ratio_1 = (post * Ratio_1)
gen post_x_Ratio_2 = (post * Ratio_2)
gen post_x_Ratio_3 = (post * Ratio_3)

gen haryana_x_post_x_Ratio_1 = (haryana_x_post * Ratio_1)
gen haryana_x_post_x_Ratio_2 = (haryana_x_post * Ratio_2)
gen haryana_x_post_x_Ratio_3 = (haryana_x_post * Ratio_3)

gen  haryana_x_post_x_Ratio_1_x_Sex = ( haryana_x_post_x_Ratio_1 * female)
gen  haryana_x_post_x_Ratio_2_x_Sex = ( haryana_x_post_x_Ratio_2 * female)
gen  haryana_x_post_x_Ratio_3_x_Sex = ( haryana_x_post_x_Ratio_3 * female)

gen haryana_x_post_x_Sex = (haryana_x_post * female)

gen post_x_Ratio_1_x_Sex = (post_x_Ratio_1 * female)
gen post_x_Ratio_2_x_Sex = (post_x_Ratio_2 * female)
gen post_x_Ratio_3_x_Sex = (post_x_Ratio_3 * female)

gen haryana_x_Ratio_1_x_Sex = (haryana * Ratio_1 * female)
gen haryana_x_Ratio_2_x_Sex = (haryana * Ratio_2 * female)
gen haryana_x_Ratio_3_x_Sex = (haryana * Ratio_3 * female)

//DDDD//
//Infant Mortality//
eststo reg413: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg413, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) 

eststo reg414: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg414, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim) 

//Neo Natal Mortality//
eststo reg415: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg415, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

eststo reg416: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg416, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg417: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg417, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg418: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg418, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg419: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg419, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

eststo reg420: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg420, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg421: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg421, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg422: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg422, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg423: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg423, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)

eststo reg424: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.b4 i.bord i.b0 i.v190, cluster(v024)
esttab reg424, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 urban sch_caste sch_tribe obc muslim)


save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\FEMALES.DTA", replace

replace post = 1 if b2 >= 2005
replace post = 0 if b2 < 2005

replace haryana_x_post = (haryana*post)

eststo reg437: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg437, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg438: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg438, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg439: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg439, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg440: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg440, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

esttab reg437 reg438 reg439 reg440 using Table_250_DiD_FEMALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\FEMALES.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MALES.DTA", replace

replace post = 1 if b2 >= 2005
replace post = 0 if b2 < 2005

replace haryana_x_post = (haryana*post)

eststo reg441: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg441, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg442: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg442, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg443: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg443, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

eststo reg444: reg neo_nat_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg444, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

esttab reg441 reg442 reg443 reg444 using Table_251_DiD_MALES.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MALES.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

eststo reg445: reg inf_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg445, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg446: reg inf_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg446, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg447: reg neo_nat_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg447, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg448: reg neo_nat_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg448, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

esttab reg445 reg446 reg447 reg448 using Table_252_DiD_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

keep if (state_c == "haryana" | state_c == "uttar pradesh" | state_c == "uttarkhand" | state_c == "delhi" | state_c == "punjab" | state_c == "rajasthan")

eststo reg449: reg inf_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg449, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg450: reg inf_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg450, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg451: reg neo_nat_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg451, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

eststo reg452: reg neo_nat_mort haryana_x_post female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg452, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post female urban sch_caste sch_tribe obc muslim)

esttab reg449 reg450 reg451 reg452 using Table_253_DiD_BORDERING_STATES_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")


save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES_EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES_EXTENDED_DATASET.DTA", replace

eststo reg453: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg453, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg454: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg454, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg455: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg455, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg456: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg456, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

esttab reg453 reg454 reg455 reg456 using Table_254_DidiD_BORDERING_STATES_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES_EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

eststo reg457: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg457, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg458: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg458, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg459: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg459, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

eststo reg460: reg neo_nat_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg460, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

esttab reg457 reg458 reg459 reg460 using Table_255_DidiD_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

//DDDD//
//Infant Mortality//
eststo reg461: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg461, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

eststo reg462: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg462, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg463: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg463, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

eststo reg464: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg464, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg465: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg465, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

eststo reg466: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg466, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg467: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg467, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

eststo reg468: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg468, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg469: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg469, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

eststo reg470: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg470, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg471: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg471, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

eststo reg472: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg472, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

esttab reg461 reg462 reg463 reg464 using Table_256_DDDD_1_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg465 reg466 reg467 reg468 using Table_257_DDDD_2_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg469 reg470 reg471 reg472 using Table_258_DDDD_3_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\EXTENDED_DATASET.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES_EXTENDED_DATASET.DTA", replace

//DDDD//
//Infant Mortality//
eststo reg473: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg473, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

eststo reg474: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg474, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg475: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg475, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

eststo reg476: reg neo_nat_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg476, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg477: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg477, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

eststo reg478: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg478, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg479: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg479, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

eststo reg480: reg neo_nat_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg480, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg481: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg481, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

eststo reg482: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg482, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

//Neo Natal Mortality//
eststo reg483: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg483, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

eststo reg484: reg neo_nat_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190, cluster(v024)
esttab reg484, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

esttab reg473 reg474 reg475 reg476 using Table_259_DDDD_1_BORDERING_STATES_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg477 reg478 reg479 reg480 using Table_260_DDDD_2_BORDERING_STATES_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

esttab reg481 reg482 reg483 reg484 using Table_261_DDDD_3_BORDERING_STATES_EXTENDED.rtf, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Linear Trends" "No Linear Trends" "Linear Trends" "No Linear Trends" ) title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")

save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\BORDERING_STATES_EXTENDED_DATASET.DTA", replace


use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

eststo reg409: reg inf_mort haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg409, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim)

esttab reg409 using Table_388_DidiD_Haryana_x_Post_x_Sex.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Sex haryana_x_post post_x_sex haryana_x_sex female urban sch_caste sch_tribe obc muslim) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Infant Mortality") title("Triple Difference Results") 

eststo reg892: reg inf_mort haryana_x_post urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
esttab reg892, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post urban sch_caste sch_tribe obc muslim)

esttab reg892 using Table_389_DiD_Haryana_x_Post.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post) star(* 0.10 ** 0.05 *** 0.01) label mtitle("Infant Mortality") title("Effect of 'No Toilet, No Bride' Campaign on Infant Mortality")

//DDDD//
//Infant Mortality//
eststo reg893: reg inf_mort haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 haryana_x_sex post_x_sex Ratio_1_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
//esttab reg473, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_1 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg894: reg inf_mort haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 haryana_x_sex post_x_sex Ratio_2_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
//esttab reg477, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_2 female urban sch_caste sch_tribe obc muslim)

//Infant Mortality//
eststo reg895: reg inf_mort haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 haryana_x_sex post_x_sex Ratio_3_x_sex female urban sch_caste sch_tribe obc muslim i.b2 i.new_district i.b1 i.bord i.b0 i.v190 i.new_district#c.b2, cluster(v024)
//esttab reg481, cells(b(star fmt(3)) se(par fmt(3))) keep(haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex haryana_x_post_x_Sex haryana_x_post post_x_Ratio_3 female urban sch_caste sch_tribe obc muslim)

esttab reg893 reg894 reg895 using Table_392_DDDD_ALL_INDIA.tex, replace cells(b(star fmt(3)) se(par fmt(3)))  keep(haryana_x_post_x_Ratio_1_x_Sex haryana_x_post_x_Ratio_1 haryana_x_Ratio_1_x_Sex post_x_Ratio_1_x_Sex post_x_Ratio_1 Ratio_1_x_sex haryana_x_post_x_Ratio_2_x_Sex haryana_x_post_x_Ratio_2 haryana_x_Ratio_2_x_Sex post_x_Ratio_2_x_Sex post_x_Ratio_2 Ratio_2_x_sex haryana_x_post_x_Ratio_3_x_Sex haryana_x_post_x_Ratio_3 haryana_x_Ratio_3_x_Sex post_x_Ratio_3_x_Sex post_x_Ratio_3 Ratio_3_x_sex haryana_x_post_x_Sex haryana_x_sex post_x_sex haryana_x_post)  star(* 0.10 ** 0.05 *** 0.01) label mtitle("Ratio 1" "Ratio 2" "Ratio 3") title("Effect of No Toilet, No Bride Policy on Infant Mortality and Neo Natal Mortality")


save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA", replace

use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\ALL_INDIA.DTA"















