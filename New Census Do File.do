// ===========================================================================
// CENSUS 2001 – DISTRICT-LEVEL PREPARATION AND RATIOS
// Project: No Toilet, No Bride – Mechanism Construction from Census (Haryana + others)
// Author: Lohit Ganduri
// Purpose: Clean and aggregate Census tables to district-level male/female totals,
//          compute age-bin ratios (e.g., 20–29 males / total males), and create
//          rural/urban splits. The script standardizes names, fills prior totals,
//          and outputs tidy files for merging with DHS-based analysis.
// Notes:
//  - Commands using [_n-1] forward-fill totals from the prior row within groups.
//  - 97/98/99 codes are treated as missing when present.
//  - collapse reduces data to grouped levels; keep originals if needed elsewhere.
// ===========================================================================

// Set working directory for input/output below
cd "D:\4rth year\Thesis\Census 2001"


// ---------------------------------------------------------------------------
// SECTION: HARYANA
// ---------------------------------------------------------------------------
//HARYANA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Hayana.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 20

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Haryana"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Hayana(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: BIHAR
// ---------------------------------------------------------------------------
//BIHAR//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Bihar.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 38

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Bihar"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Bihar(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: CHANDIGARH
// ---------------------------------------------------------------------------
//CHANDIGARH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Chandigarh.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 2

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Chandigarh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Chandigarh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: CHHATTISGARH
// ---------------------------------------------------------------------------
//CHHATTISGARH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Chhatisgarh.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 17

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Chhattisgarh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Chhatisgarh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: DELHI
// ---------------------------------------------------------------------------
//DELHI//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Delhi.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 10

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Delhi"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Delhi(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: GUJURAT
// ---------------------------------------------------------------------------
//GUJURAT//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Gujarat.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 26

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Gujarat"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Gujarat(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: HIMACHAL PRADESH
// ---------------------------------------------------------------------------
//HIMACHAL PRADESH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Himachal Pradesh.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 13

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Himachal Pradesh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Himachal Pradesh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: JAMMU AND KASHMIR
// ---------------------------------------------------------------------------
//JAMMU AND KASHMIR//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Jammu and Kashmir.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 15

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Jammu and Kashmir"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Jammu and Kashmir(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: JHARKHAND
// ---------------------------------------------------------------------------
//JHARKHAND//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Jharkhand.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 19

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Jharkhand"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Jharkhand(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: MADHYA PRADESH
// ---------------------------------------------------------------------------
//MADHYA PRADESH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Madhya pradesh.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 46

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Madhya Pradesh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Madhya pradesh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: ORISSA
// ---------------------------------------------------------------------------
//ORISSA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Orissa.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 31

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Orissa"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Orissa(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: PUNJAB
// ---------------------------------------------------------------------------
//PUNJAB//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Punjab.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 18

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Punjab"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Punjab(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: RAJASTHAN
// ---------------------------------------------------------------------------
//RAJASTHAN//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Rajasthan.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 33

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Rajasthan"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Rajasthan(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: UTTAR PRADESH
// ---------------------------------------------------------------------------
//UTTAR PRADESH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Uttar Pradesh.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 71

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Uttar Pradesh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Uttar Pradesh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: UTTARAKHAND
// ---------------------------------------------------------------------------
//UTTARAKHAND//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Uttarakhand.dta", replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 14

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "Uttarkhand"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Uttarakhand(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: WEST BENGAL
// ---------------------------------------------------------------------------
//WEST BENGAL//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\West Bengal.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 19

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "West Bengal"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\West Bengal(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: ANDHRA PRADESH
// ---------------------------------------------------------------------------
//ANDHRA PRADESH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Andhra Pradesh.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 24

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "andhra pradesh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Andhra Pradesh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: ARUNACHAL PRADESH
// ---------------------------------------------------------------------------
//ARUNACHAL PRADESH//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Arunachal Pradesh.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 14

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "arunachal pradesh"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Arunachal Pradesh(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: ASSAM
// ---------------------------------------------------------------------------
//ASSAM//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Assam.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 24

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "assam"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Assam(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: DADRA AND NAGAR HAVELI
// ---------------------------------------------------------------------------
//DADRA AND NAGAR HAVELI//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Dadra and Nagar Haveli.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 2

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "dadra and nagar haveli"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Dadra and Nagar Haveli(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: DAMAN AND DIU
// ---------------------------------------------------------------------------
//DAMAN AND DIU//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Daman and Diu.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 3

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "daman and diu"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Daman and Diu(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: GOA
// ---------------------------------------------------------------------------
//GOA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Goa.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 3

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "goa"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Goa(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: KARNATAKA
// ---------------------------------------------------------------------------
//KARNATAKA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Karnataka.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 28

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "karnataka"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Karnataka(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: KERALA
// ---------------------------------------------------------------------------
//KERALA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Kerala.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 15

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "kerala"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Kerala(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: LAKSHADWEEP
// ---------------------------------------------------------------------------
//LAKSHADWEEP//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Lakshadweep.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 2

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "lakshwadeep"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Lakshadweep(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: MAHARASTRA
// ---------------------------------------------------------------------------
//MAHARASTRA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Maharastra.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 36

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "maharastra"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Maharastra(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: MANIPUR
// ---------------------------------------------------------------------------
//MANIPUR//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Manipur.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 10

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "manipur"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Manipur(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: MEGHALAYA
// ---------------------------------------------------------------------------
//MEGHALAYA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Meghalaya.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 8

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "meghalaya"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Meghalaya(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: MIZORAM
// ---------------------------------------------------------------------------
//MIZORAM//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Mizoram.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 9

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "mizoram"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Mizoram(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: NAGALAND
// ---------------------------------------------------------------------------
//NAGALAND//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Nagaland.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 9

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "nagaland"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Nagaland(NEW).dta", replace


//PUDUCHERRY
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Puducherry.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 5

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "puducherry"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Puducherry(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: SIKKIM
// ---------------------------------------------------------------------------
//SIKKIM//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Sikkim.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 5

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "sikkim"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Sikkim(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: TAMIL NADU
// ---------------------------------------------------------------------------
//TAMIL NADU//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Tamil Nadu.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 31

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "tamil nadu"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Tamil Nadu(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: TRIPURA
// ---------------------------------------------------------------------------
//TRIPURA//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Tripura.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 5

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "tripura"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Tripura(NEW).dta", replace


// ---------------------------------------------------------------------------
// SECTION: ANDAMAN AND NICOBAR ISLANDS
// ---------------------------------------------------------------------------
//ANDAMAN AND NICOBAR ISLANDS//
// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Andaman and Nicobar islands.dta", replace

tostring stat_co, replace

// Drop listed variables/observations (data cleaning)
drop ill_prsn ill_mls ill_femls lit_prsn lit_mls lit_fmls lit_wel_prsn lit_wel_mls lit_wel_fmls bpry_prsn bpry_mls bpry_fmls pry_prsn pry_mls pry_fmls mid_prsn mid_mls mid_fmls elms_prsn elms_mls elms_fmls hsipuss_prsn hsipuss_mls hsipuss_fmls ntdcned_prsn ntdcned_mls ntdcned_fmls tdcned_prsn tdcned_mls tdcned_fmls gabv_prsn gabv_mls gabv_fmls ucd_prsn ucd_mls ucd_fmls

encode are_na, generate (Area_name)
// Drop listed variables/observations (data cleaning)
drop if Area_name == 3

encode age_grp, generate (Age_group)
encode to_ru_ur, generate (Tot_Rur_Urb)

// Drop listed variables/observations (data cleaning)
drop if (Age_group <=11 | Age_group >= 14 & Age_group <= 28)

//   //
// Create a new variable
gen All_ages_Tot_per_Dist = to_prsn if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Dist = All_ages_Tot_per_Dist[_n-1] if All_ages_Tot_per_Dist >= .

// Create a new variable
gen All_ages_Tot_per_Rur = to_prsn if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n+3] if All_ages_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Rur = All_ages_Tot_per_Rur[_n-1] if All_ages_Tot_per_Rur >= .

// Create a new variable
gen All_ages_Tot_per_Urb = to_prsn if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n+6] if All_ages_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_per_Urb = All_ages_Tot_per_Urb[_n-1] if All_ages_Tot_per_Urb >= .


// Create a new variable
gen All_ages_Tot_males_Dist = to_mls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Dist = All_ages_Tot_males_Dist[_n-1] if All_ages_Tot_males_Dist >= .

// Create a new variable
gen All_ages_Tot_males_Rur = to_mls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n+3] if All_ages_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Rur = All_ages_Tot_males_Rur[_n-1] if All_ages_Tot_males_Rur >= .

// Create a new variable
gen All_ages_Tot_males_Urb = to_mls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n+6] if All_ages_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_males_Urb = All_ages_Tot_males_Urb[_n-1] if All_ages_Tot_males_Urb >= .


// Create a new variable
gen All_ages_Tot_females_Dist = to_femls if (Age_group==29 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Dist = All_ages_Tot_females_Dist[_n-1] if All_ages_Tot_females_Dist >= .

// Create a new variable
gen All_ages_Tot_females_Rur = to_femls if (Age_group==29 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n+3] if All_ages_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Rur = All_ages_Tot_females_Rur[_n-1] if All_ages_Tot_females_Rur >= .

// Create a new variable
gen All_ages_Tot_females_Urb = to_femls if (Age_group==29 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n+6] if All_ages_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace All_ages_Tot_females_Urb = All_ages_Tot_females_Urb[_n-1] if All_ages_Tot_females_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twenfour_Tot_per_Dist = to_prsn if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n+1] if Twen_to_Twenfour_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist[_n-1] if Twen_to_Twenfour_Tot_per_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Rur = to_prsn if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n+4] if Twen_to_Twenfour_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur[_n-1] if Twen_to_Twenfour_Tot_per_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_per_Urb = to_prsn if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n+7] if Twen_to_Twenfour_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb[_n-1] if Twen_to_Twenfour_Tot_per_Urb >= .


// Create a new variable
gen Twen_to_Twenfour_Tot_males_Dist = to_mls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n+1] if Twen_to_Twenfour_Tot_males_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist[_n-1] if Twen_to_Twenfour_Tot_males_Dist >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Rur = to_mls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n+4] if Twen_to_Twenfour_Tot_males_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur[_n-1] if Twen_to_Twenfour_Tot_males_Rur >= .

// Create a new variable
gen Twen_to_Twenfour_Tot_males_Urb = to_mls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n+7] if Twen_to_Twenfour_Tot_males_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twenfour_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb[_n-1] if Twen_to_Twenfour_Tot_males_Urb >= .


// Create a new variable
gen Twen_to_Twefour_Tot_females_Dist = to_femls if (Age_group==12 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n+1] if Twen_to_Twefour_Tot_females_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist[_n-1] if Twen_to_Twefour_Tot_females_Dist >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Rur = to_femls if (Age_group==12 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n+4] if Twen_to_Twefour_Tot_females_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur[_n-1] if Twen_to_Twefour_Tot_females_Rur >= .

// Create a new variable
gen Twen_to_Twefour_Tot_females_Urb = to_femls if (Age_group==12 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n+7] if Twen_to_Twefour_Tot_females_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twen_to_Twefour_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb[_n-1] if Twen_to_Twefour_Tot_females_Urb >= .


//    //
// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Dist = to_prsn if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n+2] if Twenfive_to_Twenine_Tot_per_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Dist = Twenfive_to_Twenine_Tot_per_Dist[_n-1] if Twenfive_to_Twenine_Tot_per_Dist >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Rur = to_prsn if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n+5] if Twenfive_to_Twenine_Tot_per_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Rur = Twenfive_to_Twenine_Tot_per_Rur[_n-1] if Twenfive_to_Twenine_Tot_per_Rur >= .

// Create a new variable
gen Twenfive_to_Twenine_Tot_per_Urb = to_prsn if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n+8] if Twenfive_to_Twenine_Tot_per_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twenfive_to_Twenine_Tot_per_Urb = Twenfive_to_Twenine_Tot_per_Urb[_n-1] if Twenfive_to_Twenine_Tot_per_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_male_Dist = to_mls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n+2] if Twefive_to_Twenine_Tot_male_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Dist = Twefive_to_Twenine_Tot_male_Dist[_n-1] if Twefive_to_Twenine_Tot_male_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Rur = to_mls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n+5] if Twefive_to_Twenine_Tot_male_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Rur = Twefive_to_Twenine_Tot_male_Rur[_n-1] if Twefive_to_Twenine_Tot_male_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_male_Urb = to_mls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n+8] if Twefive_to_Twenine_Tot_male_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_male_Urb = Twefive_to_Twenine_Tot_male_Urb[_n-1] if Twefive_to_Twenine_Tot_male_Urb >= .


// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Dist = to_femls if (Age_group==13 & Tot_Rur_Urb==2)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n+2] if Twefive_to_Twenine_Tot_fem_Dist >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Dist = Twefive_to_Twenine_Tot_fem_Dist[_n-1] if Twefive_to_Twenine_Tot_fem_Dist >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Rur = to_femls if (Age_group==13 & Tot_Rur_Urb==1)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n+5] if Twefive_to_Twenine_Tot_fem_Rur >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Rur = Twefive_to_Twenine_Tot_fem_Rur[_n-1] if Twefive_to_Twenine_Tot_fem_Rur >= .

// Create a new variable
gen Twefive_to_Twenine_Tot_fem_Urb = to_femls if (Age_group==13 & Tot_Rur_Urb==3)
// Modify existing variable values conditionally
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n+8] if Twefive_to_Twenine_Tot_fem_Urb >= .
// Modify existing variable values conditionally
// Carry-forward (last observation carried forward) to fill previous total
replace Twefive_to_Twenine_Tot_fem_Urb = Twefive_to_Twenine_Tot_fem_Urb[_n-1] if Twefive_to_Twenine_Tot_fem_Urb >= .

//   //
// Create a new variable
gen Twen_to_Twennine_Tot_per_Dist = Twen_to_Twenfour_Tot_per_Dist + Twenfive_to_Twenine_Tot_per_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_per_Rur = Twen_to_Twenfour_Tot_per_Rur + Twenfive_to_Twenine_Tot_per_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_per_Urb = Twen_to_Twenfour_Tot_per_Urb + Twenfive_to_Twenine_Tot_per_Urb
// Create a new variable
gen Twen_to_Twennine_Tot_males_Dist = Twen_to_Twenfour_Tot_males_Dist + Twefive_to_Twenine_Tot_male_Dist
// Create a new variable
gen Twen_to_Twennine_Tot_males_Rur = Twen_to_Twenfour_Tot_males_Rur + Twefive_to_Twenine_Tot_male_Rur
// Create a new variable
gen Twen_to_Twennine_Tot_males_Urb = Twen_to_Twenfour_Tot_males_Urb + Twefive_to_Twenine_Tot_male_Urb
// Create a new variable
gen Twen_to_Twenine_Tot_females_Dist = Twen_to_Twefour_Tot_females_Dist + Twefive_to_Twenine_Tot_fem_Dist
// Create a new variable
gen Twen_to_Twenine_Tot_females_Rur = Twen_to_Twefour_Tot_females_Rur + Twefive_to_Twenine_Tot_fem_Rur
// Create a new variable
gen Twen_to_Twenine_Tot_females_Urb = Twen_to_Twefour_Tot_females_Urb + Twefive_to_Twenine_Tot_fem_Urb

// Drop listed variables/observations (data cleaning)
drop Twen_to_Twenfour_Tot_per_Dist Twen_to_Twenfour_Tot_per_Rur Twen_to_Twenfour_Tot_per_Urb Twen_to_Twenfour_Tot_males_Dist Twen_to_Twenfour_Tot_males_Rur Twen_to_Twenfour_Tot_males_Urb Twen_to_Twefour_Tot_females_Dist Twen_to_Twefour_Tot_females_Rur Twen_to_Twefour_Tot_females_Urb Twenfive_to_Twenine_Tot_per_Dist Twenfive_to_Twenine_Tot_per_Rur Twenfive_to_Twenine_Tot_per_Urb Twefive_to_Twenine_Tot_male_Dist Twefive_to_Twenine_Tot_male_Rur Twefive_to_Twenine_Tot_male_Urb Twefive_to_Twenine_Tot_fem_Dist Twefive_to_Twenine_Tot_fem_Rur Twefive_to_Twenine_Tot_fem_Urb

// Remove duplicate observations to ensure unique records
duplicates drop are_na, force

// Drop listed variables/observations (data cleaning)
drop to_mls to_femls to_prsn

// Create a new variable
gen State = "andaman and nicobar islands"
// Reorder variables for readability
order tab_na stat_co dist_co tnsl_co State

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\Andaman and Nicobar islands(NEW).dta", replace

// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\Andaman and Nicobar islands(NEW).dta", replace

// Append additional data (stack rows)
// .dta file path detected
append using "D:\4rth year\Thesis\Census 2001\Hayana(NEW).dta" "D:\4rth year\Thesis\Census 2001\Bihar(NEW).dta" "D:\4rth year\Thesis\Census 2001\Chandigarh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Chhatisgarh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Delhi(NEW).dta" "D:\4rth year\Thesis\Census 2001\Gujarat(NEW).dta" "D:\4rth year\Thesis\Census 2001\Himachal Pradesh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Jammu and Kashmir(NEW).dta" "D:\4rth year\Thesis\Census 2001\Jharkhand(NEW).dta" "D:\4rth year\Thesis\Census 2001\Madhya pradesh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Orissa(NEW).dta" "D:\4rth year\Thesis\Census 2001\Punjab(NEW).dta" "D:\4rth year\Thesis\Census 2001\Rajasthan(NEW).dta" "D:\4rth year\Thesis\Census 2001\Uttar Pradesh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Uttarakhand(NEW).dta" "D:\4rth year\Thesis\Census 2001\Andhra Pradesh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Arunachal Pradesh(NEW).dta" "D:\4rth year\Thesis\Census 2001\Assam(NEW).dta" "D:\4rth year\Thesis\Census 2001\Dadra and Nagar Haveli(NEW).dta" "D:\4rth year\Thesis\Census 2001\Daman and Diu(NEW).dta" "D:\4rth year\Thesis\Census 2001\Goa(NEW).dta" "D:\4rth year\Thesis\Census 2001\Karnataka(NEW).dta" "D:\4rth year\Thesis\Census 2001\Kerala(NEW).dta" "D:\4rth year\Thesis\Census 2001\Lakshadweep(NEW).dta" "D:\4rth year\Thesis\Census 2001\Maharastra(NEW).dta" "D:\4rth year\Thesis\Census 2001\Manipur(NEW).dta" "D:\4rth year\Thesis\Census 2001\Meghalaya(NEW).dta" "D:\4rth year\Thesis\Census 2001\Mizoram(NEW).dta" "D:\4rth year\Thesis\Census 2001\Nagaland(NEW).dta" "D:\4rth year\Thesis\Census 2001\Puducherry(NEW).dta" "D:\4rth year\Thesis\Census 2001\Sikkim(NEW).dta" "D:\4rth year\Thesis\Census 2001\Tamil Nadu(NEW).dta" "D:\4rth year\Thesis\Census 2001\Tripura(NEW).dta" "D:\4rth year\Thesis\Census 2001\West Bengal(NEW).dta" "D:\4rth year\Thesis\Census 2001\Sikkim(NEW).dta", force

// Drop listed variables/observations (data cleaning)
drop to_ru_ur age_grp Age_group Tot_Rur_Urb Area_name

// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\STATES(NEW).dta", replace

// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\STATES(NEW).dta", replace
// Create a new variable
gen state = strlower(State)
// Reorder variables for readability
order state, before(are_na)
// Drop listed variables/observations (data cleaning)
drop State

// Modify existing variable values conditionally
replace are_na = subinstr(are_na, "District", "", .)
// Modify existing variable values conditionally
replace are_na = subinstr(are_na, " -", "", .)

forval n = 0/9{
// Modify existing variable values conditionally
    replace are_na = subinstr(are_na, "`n'", "",.)
}

// Modify existing variable values conditionally
replace are_na = subinstr(are_na, "*", "", .)
// Modify existing variable values conditionally
replace are_na = ustrrtrim(are_na)
// Modify existing variable values conditionally
replace are_na = strltrim(are_na)

//replace are_na = subinstr(are_na, " ", "", .)//

// Create a new variable
gen district = strlower(are_na)
// Reorder variables for readability
order district, before(are_na)
// Drop listed variables/observations (data cleaning)
drop are_na

// Create a new variable
gen dist_c = district

//Jammu and Kashmir//
// Modify existing variable values conditionally
replace dist_c = "doda + udhampur" if (district == "doda" | district == "udhampur")
// Modify existing variable values conditionally
replace dist_c = "jammu + kathua" if (district == "jammu" | district == "kathua")

//Punjab//
// Modify existing variable values conditionally
replace dist_c = "rupnagar + patiala" if (district == "rupnagar" | district == "patiala")

//Rajasthan//
// Modify existing variable values conditionally
replace dist_c = "chittaurgarh + udaipur + banswara" if (district == "chittaurgarh" | district == "udaipur" | district == "banswara")

//Assam//
// Modify existing variable values conditionally
replace dist_c = "kok + bon + bar + kam + nal" if (district == "kokrajhar" | district == "bongaigaon" | district == "barpeta" | district == "kamrup" | district == "nalbari")
// Modify existing variable values conditionally
replace dist_c = "darrang + sonitpur" if (district == "darrang" | district == "sonitpur")

//Tamil Nadu//
// Modify existing variable values conditionally
replace dist_c = "erode + coimbatore" if (district == "erode" | district == "coimbatore")



// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totper_Dist = sum(All_ages_Tot_per_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totper_Rur = sum(All_ages_Tot_per_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totper_Urb = sum(All_ages_Tot_per_Urb)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totmales_Dist = sum(All_ages_Tot_males_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totmales_Rur = sum(All_ages_Tot_males_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totmales_Urb = sum(All_ages_Tot_males_Urb)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totfemales_Dist = sum(All_ages_Tot_females_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totfemales_Rur = sum(All_ages_Tot_females_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Allages_Totfemales_Urb = sum(All_ages_Tot_females_Urb)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totper_Dist = sum(Twen_to_Twennine_Tot_per_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totper_Rur = sum(Twen_to_Twennine_Tot_per_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totper_Urb = sum(Twen_to_Twennine_Tot_per_Urb)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totmales_Dist = sum(Twen_to_Twennine_Tot_males_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totmales_Rur = sum(Twen_to_Twennine_Tot_males_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totmales_Urb = sum(Twen_to_Twennine_Tot_males_Urb)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totfemales_Dist = sum(Twen_to_Twenine_Tot_females_Dist)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totfemales_Rur = sum(Twen_to_Twenine_Tot_females_Rur)
// Extended generate (egen): create grouped IDs or row/column operations
// bysort: run the following command within each group (e.g., district)
bysort state district: egen Twen_to_Twennine_Totfemales_Urb = sum(Twen_to_Twenine_Tot_females_Urb)

// Create a new variable
// Construct ratio/share variables for intensity measures
gen Ratio_1 = (Twen_to_Twennine_Totmales_Dist / Allages_Totmales_Dist)
// Create a new variable
// Construct ratio/share variables for intensity measures
gen Ratio_2 = (Twen_to_Twennine_Totmales_Dist / Allages_Totper_Dist)
// Create a new variable
// Construct ratio/share variables for intensity measures
gen Ratio_3 = (Twen_to_Twennine_Totmales_Dist / Allages_Totfemales_Dist)


// Rename variable for consistency
rename state state_c

// Extended generate (egen): create grouped IDs or row/column operations
egen state_dist = group (state_c dist_c)

// Remove duplicate observations to ensure unique records
duplicates drop state_dist, force

// Drop listed variables/observations (data cleaning)
drop district All_ages_Tot_per_Dist All_ages_Tot_per_Rur All_ages_Tot_per_Urb All_ages_Tot_males_Dist All_ages_Tot_males_Rur All_ages_Tot_males_Urb All_ages_Tot_females_Dist All_ages_Tot_females_Rur All_ages_Tot_females_Urb Twen_to_Twennine_Tot_per_Dist Twen_to_Twennine_Tot_per_Rur Twen_to_Twennine_Tot_per_Urb Twen_to_Twennine_Tot_males_Dist Twen_to_Twennine_Tot_males_Rur Twen_to_Twennine_Tot_males_Urb Twen_to_Twenine_Tot_females_Dist Twen_to_Twenine_Tot_females_Rur Twen_to_Twenine_Tot_females_Urb


// Save the prepared dataset for downstream merges/analysis
// .dta file path detected
save "D:\4rth year\Thesis\Census 2001\STATES(NEW)1.dta", replace

clear

// Load source dataset for this state/segment
use "D:\4rth year\Thesis\2015-16 DHS\Duplicate\IABR74FL(NEW).DTA", replace

decode sdistri, generate (district)

// Create a new variable
gen dist_c = district

//JAMMU & KASHMIR//
// Modify existing variable values conditionally
replace dist_c = "doda + udhampur" if (district == "doda" | district == "udhampur" | district == "ramban")
// Modify existing variable values conditionally
replace dist_c = "doda + udhampur" if (district == "kishtwar")
// Modify existing variable values conditionally
replace dist_c = "jammu + kathua" if (district == "jammu" | district == "kathua" | district == "samba")
// Modify existing variable values conditionally
replace dist_c = "doda + udhampur" if (district == "reasi")
// Modify existing variable values conditionally
replace dist_c = "baramula" if (district == "bandipore")
// Modify existing variable values conditionally
replace dist_c = "anantnag" if (district == "kulgam")
// Modify existing variable values conditionally
replace dist_c = "srinagar" if (district == "ganderbal")
// Modify existing variable values conditionally
replace dist_c = "pulwama" if (district == "shupiyan")
// Modify existing variable values conditionally
replace dist_c = "leh (ladakh)" if (district == "leh")
// Modify existing variable values conditionally
replace dist_c = "rajauri" if (district == "rajouri")

//HIMACHAL PRADESH had no changes//
// Modify existing variable values conditionally
replace dist_c = "lahul & spiti" if (district == "lahul and spiti")

// ---------------------------------------------------------------------------
// SECTION: PUNJAB
// ---------------------------------------------------------------------------
//PUNJAB//
// Modify existing variable values conditionally
replace dist_c = "amritsar" if (district == "tarn taran")
// Modify existing variable values conditionally
replace dist_c = "sangrur" if (district == "barnala")
// Modify existing variable values conditionally
replace dist_c = "rupnagar + patiala" if (district == "sahibzada ajit singh nagar" | district == "rupnagar" | district == "patiala")
// Modify existing variable values conditionally
replace dist_c = "nawanshahr" if (district == "shahid bhagat singh nagar")

//CHANDIGARH had no changes//

//UTTARAKHAND had no changes//

// ---------------------------------------------------------------------------
// SECTION: HARYANA
// ---------------------------------------------------------------------------
//HARYANA//
// Modify existing variable values conditionally
replace dist_c = "gurgaon" if (district == "mewat")
// Modify existing variable values conditionally
replace dist_c = "faridabad" if (district == "palwal")

//NCT OF DELHI had no changes//

// ---------------------------------------------------------------------------
// SECTION: RAJASTHAN
// ---------------------------------------------------------------------------
//RAJASTHAN//
// Modify existing variable values conditionally
replace dist_c = "chittaurgarh + udaipur + banswara" if (district == "chittaurgarh" | district == "udaipur" | district == "banswara" | district == "pratapgarh" & v024 == 29)

// ---------------------------------------------------------------------------
// SECTION: UTTAR PRADESH
// ---------------------------------------------------------------------------
//UTTAR PRADESH//
// Modify existing variable values conditionally
replace dist_c = "etah" if (district == "kanshiram nagar")
// Modify existing variable values conditionally
replace dist_c = "barabanki" if (district == "bara banki")
// Modify existing variable values conditionally
replace dist_c = "hathras" if (district == "mahamaya nagar")
// Modify existing variable values conditionally
replace dist_c = "maharajganj" if (district == "mahrajganj")
//replace dist_c = "pratapgarh" if (district == "rampur")//
// Modify existing variable values conditionally
replace dist_c = "sant ravidas nagar" if (district == "sant ravidas nagar (bhadohi)")
// Modify existing variable values conditionally
replace dist_c = "siddharthnagar" if (district == "siddharth nagar")

// ---------------------------------------------------------------------------
// SECTION: BIHAR
// ---------------------------------------------------------------------------
//BIHAR//
// Modify existing variable values conditionally
replace dist_c = "jehanabad" if (district == "arwal")

//SIKKIM had no changes//
// Modify existing variable values conditionally
replace dist_c = "north" if (district == "north  district")
// Modify existing variable values conditionally
replace dist_c = "east" if (district == "east district")
// Modify existing variable values conditionally
replace dist_c = "south" if (district == "south district")
// Modify existing variable values conditionally
replace dist_c = "west" if (district == "west district")

// ---------------------------------------------------------------------------
// SECTION: ARUNACHAL PRADESH
// ---------------------------------------------------------------------------
//ARUNACHAL PRADESH//
// Modify existing variable values conditionally
replace dist_c = "lower subansiri" if (district == "kurung kumey")
// Modify existing variable values conditionally
replace dist_c = "dibang valley" if (district == "lower dibang valley")
// Modify existing variable values conditionally
replace dist_c = "lohit" if (district == "anjaw")
// Modify existing variable values conditionally
replace dist_c = "papum pare" if (district == "papumpare")

// ---------------------------------------------------------------------------
// SECTION: NAGALAND
// ---------------------------------------------------------------------------
//NAGALAND//
// Modify existing variable values conditionally
replace dist_c = "kohima" if (district == "peren")
// Modify existing variable values conditionally
replace dist_c = "tuensang" if (district == "kiphire")
// Modify existing variable values conditionally
replace dist_c = "tuensang" if (district == "longleng")

//MANIPUR had no changes//
// Modify existing variable values conditionally
replace dist_c = "senapati" if (district == "senapati (excluding 3 sub-divisions)")

//MIZORAM had no changes//

//TRIPURA had no changes//

//MEGHALAYA had no changes//
// Modify existing variable values conditionally
replace dist_c = "ri bhoi" if (district == "ribhoi")

// ---------------------------------------------------------------------------
// SECTION: ASSAM ask ma'am about this
// ---------------------------------------------------------------------------
//ASSAM// //ask ma'am about this//
// Modify existing variable values conditionally
replace dist_c = "kok + bon + bar + kam + nal" if (district == "kokrajhar" | district == "bongaigaon" | district == "barpeta" | district == "chirang" | district == "baksa" | district == "kamrup" | district == "nalbari" | district == "kamrup metropolitan")
// Modify existing variable values conditionally
replace dist_c = "darrang + sonitpur" if (district == "darrang" | district == "sonitpur" | district == "udalguri")
// Modify existing variable values conditionally
replace dist_c = "marigaon" if (district == "morigaon")
// Modify existing variable values conditionally
replace dist_c = "sibsagar" if (district == "sivasagar")
// Modify existing variable values conditionally
replace dist_c = "north cachar hills" if (district == "dima hasao")


// ---------------------------------------------------------------------------
// SECTION: WEST BENGAL
// ---------------------------------------------------------------------------
//WEST BENGAL//
// Modify existing variable values conditionally
replace dist_c = "medinipur" if (district == "purba medinipur")
// Modify existing variable values conditionally
replace dist_c = "medinipur" if (district == "paschim medinipur")
// Modify existing variable values conditionally
replace dist_c = "south  twenty four parganas" if (district == "south twenty four parganas")


// ---------------------------------------------------------------------------
// SECTION: JHARKHAND
// ---------------------------------------------------------------------------
//JHARKHAND//
// Modify existing variable values conditionally
replace dist_c = "palamu" if (district == "latehar")
// Modify existing variable values conditionally
replace dist_c = "hazaribag" if (district == "ramgarh")
// Modify existing variable values conditionally
replace dist_c = "dumka" if (district == "jamtara")
// Modify existing variable values conditionally
replace dist_c = "ranchi" if (district == "khunti")
// Modify existing variable values conditionally
replace dist_c = "gumla" if (district == "simdega")
// Modify existing variable values conditionally
replace dist_c = "pashchimi singhbhum" if (district == "saraikela kharsawan")
// Modify existing variable values conditionally
replace dist_c = "hazaribag" if (district == "hazaribagh")
// Modify existing variable values conditionally
replace dist_c = "pakaur" if (district == "pakur")

//ORISSA had no changes//
// Modify existing variable values conditionally
replace dist_c = "sonapur" if (district == "subarnapur")

// ---------------------------------------------------------------------------
// SECTION: CHHATTISGARH
// ---------------------------------------------------------------------------
//CHHATTISGARH//
// Modify existing variable values conditionally
replace dist_c = "bastar" if (district == "narayanpur")
// Modify existing variable values conditionally
replace dist_c = "dantewada" if (district == "bijapur" & v024 == 7)
// Modify existing variable values conditionally
replace dist_c = "dantewada" if (district == "dakshin bastar dantewada")
// Modify existing variable values conditionally
replace dist_c = "janjgir champa" if (district == "janjgir - champa")
// Modify existing variable values conditionally
replace dist_c = "kanker" if (district == "uttar bastar kanker")
// Modify existing variable values conditionally
replace dist_c = "kawardha" if (district == "kabirdham")
// Modify existing variable values conditionally
replace dist_c = "koriya" if (district == "korea (koriya)")


// ---------------------------------------------------------------------------
// SECTION: MADHYA PRADESH
// ---------------------------------------------------------------------------
//MADHYA PRADESH//
// Modify existing variable values conditionally
replace dist_c = "guna" if (district == "ashoknagar")
// Modify existing variable values conditionally
replace dist_c = "shahdol" if (district == "anuppur")
// Modify existing variable values conditionally
replace dist_c = "east nimar" if (district == "burhanpur")
// Modify existing variable values conditionally
replace dist_c = "jhabua" if (district == "alirajpur")
// Modify existing variable values conditionally
replace dist_c = "sidhi" if (district == "singrauli")
// Modify existing variable values conditionally
replace dist_c = "west nimar" if (district == "khargone (west nimar)")
// Modify existing variable values conditionally
replace dist_c = "east nimar" if (district == "khandwa (east nimar)")

// ---------------------------------------------------------------------------
// SECTION: GUJARAT
// ---------------------------------------------------------------------------
//GUJARAT//
// Modify existing variable values conditionally
replace dist_c = "surat" if (district == "tapi")
// Modify existing variable values conditionally
replace dist_c = "banas kantha" if (district == "banaskantha")
// Modify existing variable values conditionally
replace dist_c = "panch mahals" if (district == "panchmahal")
// Modify existing variable values conditionally
replace dist_c = "sabar kantha" if (district == "sabarkantha")

//DAMAN & DIU had no changes//

//DADRA & NAGAR HAVELI had no changes//

//MAHARASHTRA had no changes//
// Modify existing variable values conditionally
replace dist_c = "mumbai (suburban)" if (district == "mumbai suburban")

//ANDHRA PRADESH had no changes//
// Modify existing variable values conditionally
replace dist_c = "cuddapah" if (district == "y.s.r.")
// Modify existing variable values conditionally
replace dist_c = "nellore" if (district == "sri potti sriramulu nellore")
// Modify existing variable values conditionally
replace dist_c = "rangareddi" if (district == "rangareddy")

// ---------------------------------------------------------------------------
// SECTION: KARNATAKA
// ---------------------------------------------------------------------------
//KARNATAKA//
// Modify existing variable values conditionally
replace dist_c = "bangalore rural" if (district == "ramanagara")
// Modify existing variable values conditionally
replace dist_c = "kolar" if (district == "chikkaballapura")
// Modify existing variable values conditionally
replace dist_c = "gulbarga" if (district == "yadgir")

//GOA had no changes//

//LAKSHWADEEP had no changes//


//KERALA had no changes//

// ---------------------------------------------------------------------------
// SECTION: TAMIL NADU
// ---------------------------------------------------------------------------
//TAMIL NADU//
// Modify existing variable values conditionally
replace dist_c = "dharmapuri" if (district == "krishnagiri")
// Modify existing variable values conditionally
replace dist_c = "erode + coimbatore" if (district == "tiruppur" | district == "erode" | district == "coimbatore")

//PUDUCHERRY had no changes//
// Modify existing variable values conditionally
replace dist_c = "pondicherry" if (district == "puducherry")

//ANDAMAN & NICOBAR ISLANDS//
// Modify existing variable values conditionally
replace dist_c = "andamans" if (district == "south andaman")
// Modify existing variable values conditionally
replace dist_c = "andamans" if (district == "north & middle andaman")



decode v024, generate (state_c) 
// Modify existing variable values conditionally
replace state_c = "andhra pradesh" if (state_c == "telangana")
// Modify existing variable values conditionally
replace state_c = "lakshwadeep" if (state_c == "lakshadweep")
// Modify existing variable values conditionally
replace state_c = "maharastra" if (state_c == "maharashtra")
// Modify existing variable values conditionally
replace state_c = "orissa" if (state_c == "odisha")
// Modify existing variable values conditionally
replace state_c = "uttarkhand" if (state_c == "uttarakhand")

// Save the prepared dataset for downstream merges/analysis
save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\IABR74FL(NEW)1.DTA", replace

// Load source dataset for this state/segment
// .dta file path detected
use "D:\4rth year\Thesis\Census 2001\STATES(NEW)1.dta", replace
// Merge datasets (join) – check _merge after this step
merge 1:m state_c dist_c using "D:\4rth year\Thesis\2015-16 DHS\Duplicate\IABR74FL(NEW)1.DTA"

// Save the prepared dataset for downstream merges/analysis
save "D:\4rth year\Thesis\2015-16 DHS\Duplicate\MERGED_DATA.DTA", replace






