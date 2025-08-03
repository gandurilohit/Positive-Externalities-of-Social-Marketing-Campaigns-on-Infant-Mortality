
// ---------------------------------------------------------------------------
// MECHANISM ANALYSIS: NO TOILET, NO BRIDE CAMPAIGN
// Objective: Examine the gendered impact of the campaign through multiple
//            health and demographic input channels
// ---------------------------------------------------------------------------

// ---------------------------------------------------------------------------
// STEP 1: Setup - Load Data and Define Key Variables
// ---------------------------------------------------------------------------
cd "D:\4rth year\Thesis\2015-16 DHS\Duplicate"

use "C:\Users\Lohit\Downloads\idhs_00002 (1).dta\idhs_00002.dta", replace

// Treatment indicator: post-campaign births
gen post = 0 if kidbirthyr < 2005
replace post = 1 if kidbirthyr >= 2005

// Urban dummy: 1 = Urban, 0 = Rural
replace urban = 1 if urban == 1
replace urban = 0 if urban == 2

// Standardize state variable
rename dhs_ipumsi_ia v024

// Haryana indicator
gen haryana = 0
replace haryana = 1 if (v024 == 6)

// Caste dummies
drop if (ethnicityia == 97 | ethnicityia == 98)
drop ethnicityia2
tabulate ethnicityia, gen(ethnicityia)
drop ethnicityia4
rename ethnicityia1 sch_caste
rename ethnicityia2 sch_tribe
rename ethnicityia3 obc

// Religion dummy: Muslim
gen muslim = 0
replace muslim = 1 if (religion == 1000)

// Interactions for DiDiD
gen haryana_x_post = haryana * post
egen new_state = group(v024)

gen female = 0
replace female = 1 if (kidsex == 2)

gen post_x_sex = post * female
gen haryana_x_sex = haryana * female
gen haryana_x_post_x_Sex = haryana * post * female


// ---------------------------------------------------------------------------
// MECHANISM 1: Tetanus Injections During Pregnancy
// ---------------------------------------------------------------------------

replace antetnusno = . if inlist(antetnusno, 97, 98, 99)
eststo reg873: reg antetnusno haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// MECHANISM 2: Tetanus Injection Received (Yes/No)
// ---------------------------------------------------------------------------
replace antetnus = . if inlist(antetnus, 7, 8, 9)
eststo reg888: reg antetnus haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// MECHANISM 3: Antenatal Care 
// ---------------------------------------------------------------------------


// ---------------------------------------------------------------------------
// 1. Clean: Number of Antenatal Visits (Topcoded values)
// ---------------------------------------------------------------------------
replace anvisnotop20 = . if inlist(anvisnotop20, 97, 98, 99)

// Regression: Does campaign increase number of antenatal visits?
eststo reg887: reg anvisnotop20 ///
    haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// 2. Clean: ANC Received – Yes/No
// ---------------------------------------------------------------------------
replace ancare = 0 if inlist(ancare, 8, 9)

// Regression: Was ANC received at all?
eststo reg874: reg ancare ///
    haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// 3. ANC by Type of Provider: Doctor
// ---------------------------------------------------------------------------
replace ancaredoc = 0 if inlist(ancaredoc, 8, 9)

eststo reg875: reg ancaredoc ///
    haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// 4. ANC by Type of Provider: Traditional Birth Attendant (TBA)
// ---------------------------------------------------------------------------
replace ancaretba = 0 if inlist(ancaretba, 8, 9)

eststo reg876: reg ancaretba ///
    haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// 5. ANC by Other/Unclassified Sources
// ---------------------------------------------------------------------------
replace ancarenone = 0 if inlist(ancarenone, 8, 9)

eststo reg878: reg ancarenone ///
    haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// Combine all ANC regressions into a single table for export
// ---------------------------------------------------------------------------
esttab reg887 reg874 reg875 reg876 reg878 using Table_382_Mechanisms_Antenatal_Care.rtf, ///
    replace ///
    cells(b(star fmt(3)) se(par fmt(3))) ///
    keep(haryana_x_post_x_Sex haryana_x_sex post_x_sex haryana_x_post urban sch_caste sch_tribe obc muslim) ///
    star(* 0.10 ** 0.05 *** 0.01) ///
    label ///
    mtitle("No. of Antenatal Visits" "ANC Received (Yes/No)" "Doctor" "TBA" "Other") ///
    title("Effect of No Toilet, No Bride Policy on Antenatal Care Access")



// ---------------------------------------------------------------------------
// MECHANISM 4: Delivery Assistance – Various Providers
// ---------------------------------------------------------------------------
replace deldoc = . if (deldoc == 8)
eststo reg879: reg deldoc haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)

replace deltba = . if (deltba == 8)
eststo reg880: reg deltba haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)

replace delrel = . if (delrel == 8)
eststo reg881: reg delrel haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)

replace deloth = . if (deloth == 8)
eststo reg882: reg deloth haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)


// ---------------------------------------------------------------------------
// MECHANISM 5: Illness Indicators (Recent Symptoms)
// ---------------------------------------------------------------------------

replace courecent = 0 if (courecent == 10)
replace courecent = 1 if (courecent == 24)
replace courecent = . if inlist(courecent, 97, 98, 99)
eststo reg889: reg courecent haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)

replace fevrecent = 0 if (fevrecent == 10)
replace fevrecent = 1 if (fevrecent == 21)
replace fevrecent = . if inlist(fevrecent, 97, 98, 99)
eststo reg890: reg fevrecent haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)

replace diarrecent = 0 if (diarrecent == 10)
replace diarrecent = 1 if (diarrecent == 23)
replace diarrecent = . if inlist(diarrecent, 97, 98, 99)
eststo reg891: reg diarrecent haryana_x_post_x_Sex haryana_x_sex post_x_sex ///
    haryana_x_post female urban sch_caste sch_tribe obc muslim ///
    i.kidbirthyr i.new_state i.kidbirthyr i.kidbord i.kidbirthmo i.wealthq ///
    i.new_state#c.kidbirthyr, cluster(v024)
