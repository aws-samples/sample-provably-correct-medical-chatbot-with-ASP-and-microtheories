% s0: Chronic kidney disease (CKD) is a type of long-term kidney disease, defined by the sustained presence of abnormal kidney function and/or abn
is_a(chronic_kidney_disease,long_term_kidney_disease).
defined_by(chronic_kidney_disease,abnormal_kidney_function).
defined_by(chronic_kidney_disease,abnormal_kidney_structure).
sustained(abnormal_kidney_function,chronic_kidney_disease).
sustained(abnormal_kidney_structure,chronic_kidney_disease).
alias(ckd,chronic_kidney_disease).
% s1: To meet the criteria for CKD, the abnormalities in kidney function and/or kidney structure must be present for at least three months.
criteria_duration(chronic_kidney_disease,abnormal_kidney_function,at_least,3,months).
criteria_duration(chronic_kidney_disease,abnormal_kidney_structure,at_least,3,months).
% s2: Early in the course of CKD, patients are usually asymptomatic, but can be diagnosed via proteinuria.
asymptomatic(patient,chronic_kidney_disease,early_stage) :- not -asymptomatic(patient,chronic_kidney_disease,early_stage).
{ diagnosed_via(chronic_kidney_disease,proteinuria) }.
% s3: At later stages of CKD, the symptoms may include leg swelling, feeling tired, vomiting, loss of appetite, and confusion.
{ symptom(leg_swelling,chronic_kidney_disease,later_stage) }.
{ symptom(tiredness,chronic_kidney_disease,later_stage) }.
{ symptom(vomiting,chronic_kidney_disease,later_stage) }.
{ symptom(loss_of_appetite,chronic_kidney_disease,later_stage) }.
{ symptom(confusion,chronic_kidney_disease,later_stage) }.
% s4: Complications of CKD can relate to hormonal dysfunction of the kidneys and include high blood pressure (often related to activation of the r
{ relates_to(complication,hormonal_dysfunction_of_kidney) }.
complication(high_blood_pressure,chronic_kidney_disease).
complication(insulin_resistance,chronic_kidney_disease).
complication(bone_disease,chronic_kidney_disease).
complication(anemia,chronic_kidney_disease).
related_to(high_blood_pressure,renin_angiotensin_system_activation) :- not -related_to(high_blood_pressure,renin_angiotensin_system_activation).
% s5: Additionally CKD patients have markedly increased cardiovascular complications with increased risks of death and hospitalization.
complication(cardiovascular_disease,chronic_kidney_disease).
risk(chronic_kidney_disease_patient,cardiovascular_complication,increased).
risk(chronic_kidney_disease_patient,death,increased).
risk(chronic_kidney_disease_patient,hospitalization,increased).
% s6: CKD can lead to end-stage kidney failure requiring kidney dialysis or kidney transplantation.
{ leads_to(chronic_kidney_disease,end_stage_kidney_failure) }.
requires(end_stage_kidney_failure,dialysis).
requires(end_stage_kidney_failure,kidney_transplantation).
% s7: Causes of chronic kidney disease include diabetes, high blood pressure, glomerulonephritis, and polycystic kidney disease.
causes(diabetes,chronic_kidney_disease).
causes(high_blood_pressure,chronic_kidney_disease).
causes(glomerulonephritis,chronic_kidney_disease).
causes(polycystic_kidney_disease,chronic_kidney_disease).
% s8: Risk factors for chronic kidney disease include a family history of chronic kidney disease.
risk_factor(family_history_of_ckd,chronic_kidney_disease).
% s9: Diagnosis of chronic kidney disease is by blood tests to measure the estimated glomerular filtration rate (eGFR), and a urine test to measur
diagnosed_by(chronic_kidney_disease,blood_test).
measures(blood_test,gfr).
diagnosed_by(chronic_kidney_disease,urine_test).
measures(urine_test,albumin).
% s10: Ultrasound or kidney biopsy may be performed to determine the underlying cause of chronic kidney disease.
{ performed_to_determine_cause(kidney_ultrasonography,chronic_kidney_disease) }.
{ performed_to_determine_cause(kidney_biopsy,chronic_kidney_disease) }.
% s11: Several severity-based staging systems for chronic kidney disease are in use.
has_many(chronic_kidney_disease,staging_system,several).
based_on(staging_system,severity).
in_use(staging_system).
% s12: Testing people with risk factors for chronic kidney disease (case-finding) is recommended.
recommended(testing,people_with_risk_factors,chronic_kidney_disease).
alias(case_finding,testing).
% s13: Initial treatments for chronic kidney disease may include medications to lower blood pressure, blood sugar, and cholesterol.
{ initial_treatment(medication_to_lower_cholesterol,chronic_kidney_disease) }.
{ initial_treatment(medication,chronic_kidney_disease) }.
{ lowers(medication,blood_pressure) }.
{ lowers(medication,blood_sugar) }.
% s14: Angiotensin converting enzyme inhibitors (ACEIs) or angiotensin II receptor antagonists (ARBs) are generally first-line agents for blood pre
first_line_for(acei,blood_pressure_control) :- not -first_line_for(acei,blood_pressure_control).
first_line_for(arb,blood_pressure_control) :- not -first_line_for(arb,blood_pressure_control).
slows(acei,kidney_disease_progression).
slows(arb,kidney_disease_progression).
reduces(acei,heart_disease_risk).
reduces(arb,heart_disease_risk).
% s15: Loop diuretics may be used to control edema and, if needed, to further lower blood pressure.
{ used_to(loop_diuretic,control_edema) }.
{ used_to(loop_diuretic,lower_blood_pressure_further) } :- needed(lower_blood_pressure_further).
% s16: NSAIDs should be avoided in chronic kidney disease.
should_avoid(nsaid,chronic_kidney_disease).
% s17: Other recommended measures for chronic kidney disease include staying active, and "to adopt healthy and diverse diets with a higher consumpt
recommended_measure(chronic_kidney_disease,staying_active).
recommended_measure(chronic_kidney_disease,healthy_diverse_diet).
consumption(plant_based_food,higher,compared_to,animal_based_food).
consumption(ultraprocessed_food,lower,recommended,chronic_kidney_disease).
% s18: Plant-based diets are feasible and are associated with improved intermediate outcomes and biomarkers.
feasible(plant_based_diet).
associated_with(plant_based_diet,improved_intermediate_outcome).
associated_with(plant_based_diet,improved_biomarker).
% s19: An example of a general, healthy diet, suitable for people with CKD who do not require restrictions, is the Canada Food Guide Diet.
example_of(canada_food_guide_diet,general_healthy_diet).
suitable_for(canada_food_guide_diet,chronic_kidney_disease_patient).
requires_restriction(chronic_kidney_disease_patient,none) :- suitable_for(canada_food_guide_diet,chronic_kidney_disease_patient).
% s20: People with CKD who require dietary restrictions or who have other specific nutritional problems should be referred to a dietitian.
should_refer(chronic_kidney_disease_patient,dietitian) :- requires(chronic_kidney_disease_patient,dietary_restriction).
should_refer(chronic_kidney_disease_patient,dietitian) :- has(chronic_kidney_disease_patient,specific_nutritional_problem).
% s21: Treatments for anemia and bone disease may also be required in chronic kidney disease.
{ required_treatment(anemia_treatment,chronic_kidney_disease) }.
{ required_treatment(bone_disease_treatment,chronic_kidney_disease) }.
% s22: Severe chronic kidney disease requires hemodialysis, peritoneal dialysis, or a kidney transplant for survival.
requires_for_survival(severe_chronic_kidney_disease,hemodialysis).
requires_for_survival(severe_chronic_kidney_disease,peritoneal_dialysis).
requires_for_survival(severe_chronic_kidney_disease,kidney_transplantation).
% s23: 8–16% of the world's population has chronic kidney disease.
prevalence(chronic_kidney_disease,world_population,between,8,16,percent).
% s24: Other estimates have chronic kidney disease affecting 753 million people globally in 2016 (417 million females and 336 million males).
affects(chronic_kidney_disease,people,753000000,year_2016).
affects(chronic_kidney_disease,females,417000000,year_2016).
affects(chronic_kidney_disease,males,336000000,year_2016).
% s25: In 2015, chronic kidney disease caused 1.2 million deaths, up from 409,000 in 1990.
deaths_in_year(chronic_kidney_disease,2015,12,tenth_million).
deaths_in_year(chronic_kidney_disease,1990,409000,count).
higher_than(deaths_in_year_2015,deaths_in_year_1990).
% s26: The causes of chronic kidney disease that contribute to the greatest number of deaths are high blood pressure at 550,000, followed by diabet
deaths_by_cause(chronic_kidney_disease,high_blood_pressure,550000).
deaths_by_cause(chronic_kidney_disease,diabetes,418000).
deaths_by_cause(chronic_kidney_disease,glomerulonephritis,238000).
greatest_deaths_cause(high_blood_pressure,1).
greatest_deaths_cause(diabetes,2).
greatest_deaths_cause(glomerulonephritis,3).
% s27: CKD is initially without symptoms and is usually detected on routine screening blood work by either an increase in serum creatinine, or prot
initially_without_symptoms(chronic_kidney_disease).
detected_by(chronic_kidney_disease,serum_creatinine_increase) :- not -detected_by(chronic_kidney_disease,serum_creatinine_increase).
detected_by(chronic_kidney_disease,urine_protein) :- not -detected_by(chronic_kidney_disease,urine_protein).
detected_on(chronic_kidney_disease,routine_screening_blood_work).
% s28: As the kidney function decreases in chronic kidney disease, more unpleasant symptoms may emerge:
{ symptom(unpleasant_symptom,chronic_kidney_disease,decreased_kidney_function) }.
% s29: The most common causes of CKD are diabetes mellitus, hypertension, and glomerulonephritis.
most_common_cause(diabetes,chronic_kidney_disease).
most_common_cause(high_blood_pressure,chronic_kidney_disease).
most_common_cause(glomerulonephritis,chronic_kidney_disease).
% s30: About one of five adults with hypertension and one of three adults with diabetes have CKD.
ratio(people_with_hypertension,chronic_kidney_disease,1,5).
ratio(people_with_diabetes,chronic_kidney_disease,1,3).
% s31: If the cause of chronic kidney disease is unknown, it is called idiopathic.
called(chronic_kidney_disease,idiopathic) :- unknown_cause(chronic_kidney_disease).
% s32: Diagnosis of chronic kidney disease (CKD) is largely based on history, examination, and urine dipstick combined with the measurement of the 
diagnosis_based_on(chronic_kidney_disease,history,largely).
diagnosis_based_on(chronic_kidney_disease,examination,largely).
diagnosis_based_on(chronic_kidney_disease,urine_dipstick,largely).
combined_with(urine_dipstick,serum_creatinine_measurement).
% s33: Differentiating CKD from acute kidney injury (AKI) is important because AKI can be reversible.
important(differentiating(chronic_kidney_disease,acute_kidney_injury)).
important_because(differentiating(chronic_kidney_disease,acute_kidney_injury),reversible(acute_kidney_injury)).
{ reversible(acute_kidney_injury) }.
% s34: One diagnostic clue that helps differentiate CKD from AKI is a gradual rise in serum creatinine (over several months to years) rather than a
diagnostic_clue(chronic_kidney_disease,acute_kidney_injury,serum_creatinine_rise,gradual).
-diagnostic_clue(chronic_kidney_disease,acute_kidney_injury,serum_creatinine_rise,sudden).
duration(serum_creatinine_rise,chronic_kidney_disease,between,several,months,years).
duration(serum_creatinine_rise,acute_kidney_injury,between,several,days,weeks).
% s35: In many people with CKD, previous kidney disease or other underlying diseases are already known.
proportion(chronic_kidney_disease_patient,known_previous_kidney_disease,many).
proportion(chronic_kidney_disease_patient,known_underlying_disease,many).
% s36: A significant number of people present with CKD of unknown cause.
proportion(chronic_kidney_disease_patient,unknown_cause,several).
% s37: Screening people who have neither symptoms nor risk factors for CKD is not recommended.
-recommended(screening,people,chronic_kidney_disease).
-has(people,symptom).
-has(people,risk_factor).
% s38: People who should be screened for CKD include:
should_be_screened(chronic_kidney_disease,people).
% s39: those with hypertension or history of cardiovascular disease, those with diabetes or marked obesity, those aged > 60 years, subjects with Af
should_be_screened(chronic_kidney_disease,people_with_hypertension).
should_be_screened(chronic_kidney_disease,people_with_diabetes).
should_be_screened(chronic_kidney_disease,people_with_marked_obesity).
should_be_screened_age(chronic_kidney_disease,people,age(above,60,years)).
should_be_screened(chronic_kidney_disease,african_american_ancestry).
should_be_screened(chronic_kidney_disease,relatives_of_dialysis_patients).
should_be_screened(chronic_kidney_disease,people_with_cvd).
history_of(people_with_cvd,cardiovascular_disease).
should_be_screened(chronic_kidney_disease,people_with_ckd_history).
history_of(people_with_ckd_history,kidney_disease).
% s40: Screening for CKD should include calculation of the estimated GFR (eGFR) from the serum creatinine level, and measurement of urine albumin-t
screening_includes(chronic_kidney_disease,egfr_calculation).
calculated_from(gfr,serum_creatinine).
screening_includes(chronic_kidney_disease,urine_acr_measurement).
specimen(urine_acr_measurement,first_morning_urine).
reflects(acr,urine_albumin).
screening_includes(chronic_kidney_disease,urine_dipstick_for_hematuria).
% s41: The GFR is derived from the serum creatinine and is proportional to 1/creatinine, i.e., the GFR has a reciprocal relationship with serum cre
derived_from(gfr,serum_creatinine).
proportional_to(gfr,reciprocal_of_creatinine).
relationship(gfr,serum_creatinine,reciprocal).
higher(serum_creatinine) :- lower(gfr).
% s42: The GFR reflects one aspect of kidney function, how efficiently the glomeruli – the filtering units – work.
reflects(gfr,kidney_function_aspect).
measures(gfr,glomeruli_efficiency).
is_a(glomeruli,filtering_unit).
% s43: The normal GFR is >90 ml/min.
normal_value(gfr,above,90,ml_per_min).
% s44: The units of creatinine vary between countries, but since the glomeruli comprise <5% of the kidneys' mass, the GFR does not reflect all aspe
varies_between(creatinine_unit,countries).
comprises(glomeruli,kidney_mass,below,5,percent).
-reflects(gfr,all_kidney_health_aspects).
reason(-reflects(gfr,all_kidney_health_aspects),glomeruli_small_mass).
% s45: This can be done by combining the GFR level with a clinical assessment, including fluid status, and measuring hemoglobin, potassium, phospha
combined_with(gfr,clinical_assessment).
includes(clinical_assessment,fluid_status).
measured(hemoglobin).
measured(potassium).
measured(phosphate).
measured(parathyroid_hormone).
% s46: Kidney ultrasonography is useful for diagnostic and prognostic purposes in chronic kidney disease.
useful_for(kidney_ultrasonography,diagnosis,chronic_kidney_disease).
useful_for(kidney_ultrasonography,prognosis,chronic_kidney_disease).
% s47: Whether the underlying pathologic change in chronic kidney disease is glomerular sclerosis, tubular atrophy, interstitial fibrosis, or infla
result(kidney_ultrasonography,increased_cortical_echogenicity,chronic_kidney_disease) :- not -result(kidney_ultrasonography,increased_cortical_echogenicity,chronic_kidney_disease).
pathologic_change(chronic_kidney_disease,glomerular_sclerosis).
pathologic_change(chronic_kidney_disease,tubular_atrophy).
pathologic_change(chronic_kidney_disease,interstitial_fibrosis).
pathologic_change(chronic_kidney_disease,inflammation).
% s48: The echogenicity of the kidney should be related to the echogenicity of the liver or the spleen.
should_relate(kidney_echogenicity,liver_echogenicity).
should_relate(kidney_echogenicity,spleen_echogenicity).
% s49: Moreover, decreased kidney size and cortical thinning are often seen on kidney ultrasonography in chronic kidney disease, especially when th
seen_on(kidney_ultrasonography,decreased_kidney_size,chronic_kidney_disease) :- not -seen_on(kidney_ultrasonography,decreased_kidney_size,chronic_kidney_disease).
seen_on(kidney_ultrasonography,cortical_thinning,chronic_kidney_disease) :- not -seen_on(kidney_ultrasonography,cortical_thinning,chronic_kidney_disease).
especially_when(progresses,chronic_kidney_disease).
% s50: However, kidney size correlates to height, and short persons tend to have small kidneys; thus, kidney size as the only parameter is unreliab
correlates_with(kidney_size,height).
small_kidneys(short_persons) :- not -small_kidneys(short_persons).
unreliable(kidney_size,only_parameter).
% s51: Additional tests for chronic kidney disease may include nuclear medicine MAG3 scan to confirm blood flow and establish the differential func
{ additional_test(chronic_kidney_disease,mag3_scan) }.
used_to(mag3_scan,confirm_blood_flow).
used_to(mag3_scan,establish_differential_function).
% s52: Dimercaptosuccinic acid (DMSA) scans are also used in kidney imaging, with both MAG3 and DMSA being used chelated with the radioactive eleme
used_in(dmsa_scan,kidney_imaging).
chelated_with(mag3_scan,technetium_99).
chelated_with(dmsa_scan,technetium_99).
is_a(technetium_99,radioactive_element).
% s53: A glomerular filtration rate (GFR) ≥ 60 mL/min/1.73 m2 is considered normal without chronic kidney disease if there is no kidney damage pres
normal(gfr(at_least,60,ml_per_min_173),chronic_kidney_disease_absent) :- no_kidney_damage.
% s54: Kidney damage is defined as signs of damage seen in blood, urine, or imaging studies, which include a urine albumin/creatinine ratio (ACR) ≥
includes(signs_of_damage,acr(at_least,30)).
defined_as(kidney_damage,signs_of_damage).
seen_in(signs_of_damage,blood).
seen_in(signs_of_damage,urine).
seen_in(signs_of_damage,imaging_studies).
% s55: All people with a GFR <60 mL/min/1.73 m2 for 3 months are defined as having chronic kidney disease.
defined_as(chronic_kidney_disease,gfr(below,60,ml_per_min_173),duration(3,months)).
% s56: Protein in the urine is regarded as an independent marker for the worsening of kidney function and cardiovascular disease.
independent_marker(urine_protein,kidney_function_worsening).
independent_marker(urine_protein,cardiovascular_disease).
% s57: Hence, British guidelines append the letter "P" to the stage of chronic kidney disease if protein loss is significant.
appends_letter(british_guidelines,p,chronic_kidney_disease_stage) :- significant_protein_loss.
because(appends_letter(british_guidelines,p),independent_marker(urine_protein,kidney_function_worsening)).
% s58: The term "non-dialysis-dependent chronic kidney disease" (NDD-CKD) is a designation used to encompass the status of those persons with an es
alias(ndd_ckd,non_dialysis_dependent_ckd).
includes(kidney_replacement_therapy,maintenance_dialysis).
includes(kidney_replacement_therapy,kidney_transplantation).
alias(rrt,kidney_replacement_therapy).
designation(ndd_ckd,established_ckd).
-requires(established_ckd,kidney_replacement_therapy).
% s59: The condition of individuals with CKD, who require either of the two types of kidney replacement therapy (dialysis or transplant), is referr
includes(replacement_therapy_types,dialysis).
includes(replacement_therapy_types,kidney_transplantation).
referred_to_as(ckd_patient_on_rrt,end_stage_kidney_disease).
requires(ckd_patient_on_rrt,kidney_replacement_therapy).
% s60: Hence, the start of the ESKD is practically the irreversible conclusion of the NDD-CKD.
irreversible_conclusion(ndd_ckd,start_of_eskd).
% s61: Even though the NDD-CKD status refers to the status of persons with earlier stages of CKD (stages 1 to 4), people with advanced stages of CK
refers_to(ndd_ckd,ckd_stage,between,1,4).
refers_to(ndd_ckd,ckd_stage,5).
not_started(ckd_stage_5_patient,kidney_replacement_therapy).
% s62: Chronic kidney disease (CKD) is a serious condition often linked to diabetes and high blood pressure.
is_a(chronic_kidney_disease,serious_condition).
linked_to(chronic_kidney_disease,diabetes) :- not -linked_to(chronic_kidney_disease,diabetes).
linked_to(chronic_kidney_disease,high_blood_pressure) :- not -linked_to(chronic_kidney_disease,high_blood_pressure).
% s63: There is no cure for chronic kidney disease, but a combination of lifestyle changes and medications can help slow chronic kidney disease's p
-cure(chronic_kidney_disease).
{ slows_progression(lifestyle_intervention,chronic_kidney_disease) }.
{ slows_progression(medication,chronic_kidney_disease) }.
{ slows_progression(lifestyle_change_and_medication,chronic_kidney_disease) }.
% s64: This might include a plant-dominant diet with less protein and salt, medications to control blood pressure and sugar, and potentially newer 
{ includes(treatment_plan,plant_dominant_diet) }.
diet_component(plant_dominant_diet,protein,less).
diet_component(plant_dominant_diet,salt,less).
{ includes(treatment_plan,blood_pressure_medication) }.
{ includes(treatment_plan,blood_sugar_medication) }.
used_to(blood_pressure_medication,control_blood_pressure).
used_to(blood_sugar_medication,control_blood_sugar).
{ includes(treatment_plan,anti_inflammatory_drug) }.
property(anti_inflammatory_drug,newer).
treatment_plan_for(treatment_plan,chronic_kidney_disease).
% s65: Doctors may also focus on managing heart disease risk, preventing infections, and avoiding further kidney damage.
{ focus_of(doctors,managing_heart_disease_risk) }.
{ focus_of(doctors,preventing_infection) }.
{ focus_of(doctors,avoiding_kidney_damage) }.
damage_kind(kidney_damage,further).
% s66: While dialysis may eventually be needed in chronic kidney disease, a gradual transition to dialysis can help preserve remaining kidney funct
{ needed(dialysis,chronic_kidney_disease,eventually) }.
{ helps(gradual_transition_to_dialysis,preserve_remaining_kidney_function) }.
% s67: Further research is ongoing to improve CKD management and patient outcomes.
ongoing(research,chronic_kidney_disease_management).
used_to(research,improve_ckd_management).
used_to(research,improve_patient_outcomes).
% s68: Angiotensin converting enzyme inhibitors (ACEIs) or angiotensin II receptor antagonists (ARBs) are recommended as first-line agents since th
recommended_as(acei,first_line_agent,chronic_kidney_disease).
recommended_as(arb,first_line_agent,chronic_kidney_disease).
recommended_because(acei,slows_kidney_function_decline).
recommended_because(arb,slows_kidney_function_decline).
found_to(acei,slow_kidney_function_decline).
found_to(arb,slow_kidney_function_decline).
decline_rate(kidney_function,more_rapid,not_on_agent).
not_on(population,acei).
not_on(population,arb).
% s69: ACEIs and ARBs have also been found to reduce the risk of major cardiovascular events such as myocardial infarction, stroke, heart failure, 
compared_with(acei,placebo,chronic_kidney_disease).
compared_with(arb,placebo,chronic_kidney_disease).
major_cardiovascular_event(myocardial_infarction).
major_cardiovascular_event(stroke).
major_cardiovascular_event(heart_failure).
major_cardiovascular_event(cardiovascular_death).
found_to(acei,reduce_risk,major_cardiovascular_event).
found_to(arb,reduce_risk,major_cardiovascular_event).
% s70: ACEIs may be superior to ARBs for protection against progression to kidney failure and death from any cause in those with CKD.
{ superior_to(acei,arb,protection_against,kidney_failure_progression,chronic_kidney_disease) }.
{ superior_to(acei,arb,protection_against,death_any_cause,chronic_kidney_disease) }.
% s71: Aggressive blood pressure lowering decreases the risk of death in people with CKD.
decreases_risk(aggressive_blood_pressure_lowering,death,chronic_kidney_disease).
% s72: Obesity may have a negative impact in CKD, increasing the risk of CKD progression to ESKD or kidney failure compared to controls with health
{ negative_impact(obesity,chronic_kidney_disease) }.
{ increases_risk(obesity,ckd_progression_to_eskd) }.
compared_with(obesity,healthy_weight_controls,ckd_progression_to_eskd).
{ hinders(obesity,kidney_transplant_eligibility,advanced_ckd) }.
% s73: For example, the consumption of high calorie and high fructose beverages can make an individual "60% more likely to develop CKD".
example_of(high_calorie_beverage,obesity_risk_factor).
more_likely(high_fructose_beverage_consumption,chronic_kidney_disease,60,percent).
more_likely(high_calorie_beverage_consumption,chronic_kidney_disease,60,percent).
% s74: The cause would be a combination of inflammation, hemodynamic, and metabolic alterations, with visceral obesity being the main driver of the
{ cause_of(inflammation,kidney_damage_in_obesity) }.
{ cause_of(hemodynamic_alteration,kidney_damage_in_obesity) }.
{ cause_of(metabolic_alteration,kidney_damage_in_obesity) }.
main_driver(visceral_obesity,kidney_damage_in_obesity).
% s75: Weight management interventions in overweight and obese adults with CKD include lifestyle interventions (dietary changes, physical activity/
includes(weight_management_intervention,lifestyle_intervention).
includes(lifestyle_intervention,dietary_change).
includes(lifestyle_intervention,physical_activity).
includes(lifestyle_intervention,exercise).
includes(lifestyle_intervention,behavioural_strategy).
includes(weight_management_intervention,pharmacological_intervention).
used_to(pharmacological_intervention,reduce_absorption).
used_to(pharmacological_intervention,suppress_appetite).
includes(weight_management_intervention,surgical_intervention).
applies_to(weight_management_intervention,overweight_and_obese_adults,chronic_kidney_disease).
% s76: Any of these weight management interventions can help people with CKD lose weight; however, it is not known if the interventions can also pr
{ helps(weight_management_intervention,lose_weight) }.
unknown(prevents(weight_management_intervention,death)).
unknown(prevents(weight_management_intervention,cardiovascular_event)).
% s77: It is recommended that weight management interventions should be individualised, according to a thorough patient assessment regarding clinic
recommended(individualised_weight_management_intervention).
based_on(individualisation,patient_assessment).
assessment_covers(patient_assessment,clinical_condition).
assessment_covers(patient_assessment,motivation).
assessment_covers(patient_assessment,preference).
% s78: High dietary sodium intake may increase the risk of hypertension and cardiovascular disease.
{ increases_risk(high_dietary_sodium_intake,hypertension) }.
{ increases_risk(high_dietary_sodium_intake,cardiovascular_disease) }.
% s79: The effect of dietary salt restriction in foods has been investigated in people with chronic kidney disease.
investigated(dietary_salt_restriction,chronic_kidney_disease).
% s80: For people with CKD, including those on dialysis, reduced dietary salt intake may help to lower both systolic and diastolic blood pressure, 
{ lowers(reduced_dietary_salt_intake,systolic_blood_pressure,chronic_kidney_disease) }.
{ lowers(reduced_dietary_salt_intake,diastolic_blood_pressure,chronic_kidney_disease) }.
{ lowers(reduced_dietary_salt_intake,albuminuria,chronic_kidney_disease) }.
{ lowers(reduced_dietary_salt_intake,systolic_blood_pressure,dialysis_patient) }.
{ lowers(reduced_dietary_salt_intake,diastolic_blood_pressure,dialysis_patient) }.
{ lowers(reduced_dietary_salt_intake,albuminuria,dialysis_patient) }.
% s81: Some people with CKD may experience low blood pressure and associated symptoms, such as dizziness, with lower salt intake.
proportion(chronic_kidney_disease_patient,low_blood_pressure,some).
condition_of(low_blood_pressure,salt_intake,lower).
{ symptom(dizziness,low_blood_pressure) }.
% s82: The effect of salt restriction on extracellular fluid, oedema, and total body weight reduction in people with CKD is unknown.
unknown(effect(salt_restriction,extracellular_fluid,chronic_kidney_disease)).
unknown(effect(salt_restriction,oedema,chronic_kidney_disease)).
unknown(effect(salt_restriction,total_body_weight_reduction,chronic_kidney_disease)).
% s83: EHealth interventions may improve dietary sodium intake and fluid management for people with CKD.
{ improves(ehealth_intervention,dietary_sodium_intake) }.
{ improves(ehealth_intervention,fluid_management) }.
% s84: In people with CKD who require hemodialysis, there is a risk that vascular blockage due to clotting, may prevent dialysis therapy from being
{ prevents(vascular_blockage,dialysis_therapy) }.
caused_by(vascular_blockage,clotting).
applies_to(vascular_blockage,hemodialysis_patient,chronic_kidney_disease).
% s85: Even though Omega-3 fatty acids contribute to the production of eicosanoid molecules that reduce clotting, Omega-3 fatty acids do not have a
contributes_to(omega_3_fatty_acid,eicosanoid_production).
reduces(eicosanoid,clotting).
-prevents(omega_3_fatty_acid,vascular_blockage).
% s86: Regular consumption of oral protein-based nutritional supplements may increase serum albumin levels slightly in people with CKD, especially 
{ increases(oral_protein_supplement,serum_albumin,slightly) }.
applies_to(oral_protein_supplement,chronic_kidney_disease_patient,regular_consumption).
especially_in(oral_protein_supplement,hemodialysis_patient).
especially_in(oral_protein_supplement,malnourished_patient).
% s87: Prealbumin level and mid-arm muscle circumference may also be increased following oral protein-based nutritional supplementation in people w
{ increases(oral_protein_supplement,prealbumin_level) }.
{ increases(oral_protein_supplement,mid_arm_muscle_circumference) }.
% s88: Despite possible improvement in prealbumin level, mid-arm muscle circumference, and serum albumin level as indicators of nutritional status,
indicator_of(prealbumin_level,nutritional_status).
indicator_of(mid_arm_muscle_circumference,nutritional_status).
indicator_of(serum_albumin,nutritional_status).
unknown(affects(oral_protein_supplement,quality_of_life)).
unknown(affects(oral_protein_supplement,life_expectancy)).
unknown(affects(oral_protein_supplement,inflammation)).
unknown(affects(oral_protein_supplement,body_composition)).
% s89: Intravenous (IV) iron therapy may help more than oral iron supplements in reaching target hemoglobin levels.
{ more_helpful_than(iv_iron_therapy,oral_iron_supplement,reaching_target_hemoglobin) }.
% s90: However, allergic reactions may also be more likely following IV-iron therapy.
{ more_likely(allergic_reaction,iv_iron_therapy) }.
% s91: Individuals with CKD have increased prevalence of sleep apnea compared to the general population (both obstructive sleep apnea and central s
higher_prevalence(chronic_kidney_disease,sleep_apnea,general_population).
includes(sleep_apnea,obstructive_sleep_apnea).
includes(sleep_apnea,central_sleep_apnea).
% s92: The presence of sleep apnea in CKD has been associated with an increased risk of cardiovascular events and mortality.
associated_with(sleep_apnea_in_ckd,increased_risk,cardiovascular_event).
associated_with(sleep_apnea_in_ckd,increased_risk,mortality).
% s93: People with CKD also experience sleep disorders and are thus unable to get quality sleep.
experience(chronic_kidney_disease_patient,sleep_disorder).
unable_to(chronic_kidney_disease_patient,get_quality_sleep).
caused_by(inability_to_sleep,sleep_disorder).
inability_to_sleep(chronic_kidney_disease_patient,quality_sleep).
% s94: Several strategies could help people with CKD get quality sleep, such as relaxation techniques, exercise, and medication.
{ helps(relaxation_technique,quality_sleep) }.
{ helps(exercise,quality_sleep) }.
{ helps(medication,quality_sleep) }.
applies_to(sleep_strategy,chronic_kidney_disease_patient).
% s95: Exercise may be helpful with sleep regulation and may decrease fatigue and depression in people with CKD.
{ helps(exercise,sleep_regulation) }.
{ decreases(exercise,fatigue) }.
{ decreases(exercise,depression) }.
% s96: However, none of these options (relaxation techniques, exercise, and medication) has been proven to be effective in the treatment of sleep d
-proven_effective(relaxation_technique,sleep_disorder_treatment).
-proven_effective(exercise,sleep_disorder_treatment).
-proven_effective(medication,sleep_disorder_treatment).
% s97: It is unknown what the best guidance is to improve sleep quality in this population.
unknown(best_guidance,improve_sleep_quality).
% s98: Guidelines for referral to a nephrologist for chronic kidney disease vary between countries.
varies_between(referral_guideline,countries).
% s99: Most guidelines agree that nephrology referral is required by Stage 4 CKD (when eGFR/1.73m2 is less than 30 mL/min; or decreasing by more th
defined_as(stage_4_ckd,egfr(below,30,ml_per_min)).
proportion(guideline,nephrology_referral_stage_4,most).
required_by(nephrology_referral,stage_4_ckd).
defined_as(stage_4_ckd,egfr_decline(above,3,ml_per_min_year)).
% s100: Nephrology referral may also be useful at an earlier stage (e.g., CKD3) when the urine albumin-to-creatinine ratio is more than 30 mg/mmol, 
{ useful(nephrology_referral,ckd_stage_3) }.
useful_when(nephrology_referral,uacr(above,30,mg_per_mmol)).
useful_when(nephrology_referral,difficult_blood_pressure_control).
useful_when(nephrology_referral,hematuria).
useful_when(nephrology_referral,findings_suggesting_glomerular_disorder).
useful_when(nephrology_referral,findings_suggesting,secondary_disease).
amenable_to(secondary_disease,specific_treatment).
% s101: Other benefits of early nephrology referral include proper education regarding options for kidney replacement therapy, as well as pre-emptiv
benefit(early_nephrology_referral,education_on_preemptive_transplantation).
benefit(early_nephrology_referral,education,kidney_replacement_therapy).
benefit(early_nephrology_referral,timely_workup,arteriovenous_fistula).
benefit(early_nephrology_referral,timely_placement,arteriovenous_fistula).
applies_to(arteriovenous_fistula,chronic_kidney_disease_patient,future_hemodialysis).
% s102: At stage 5 CKD, kidney replacement therapy is usually required, in the form of either dialysis or a kidney transplant.
required(kidney_replacement_therapy,stage_5_ckd) :- not -required(kidney_replacement_therapy,stage_5_ckd).
form_of(kidney_replacement_therapy,dialysis).
form_of(kidney_replacement_therapy,kidney_transplantation).
% s103: In CKD, numerous uremic toxins accumulate in the blood.
proportion(uremic_toxin,accumulate_in_blood,many).
occurs_in(uremic_toxin_accumulation,chronic_kidney_disease).
% s104: Even when ESKD (largely synonymous with CKD5) is treated with dialysis, the uremic toxin levels do not return to normal, as dialysis is not 
largely_synonymous(end_stage_kidney_disease,stage_5_ckd).
-returns_to_normal(uremic_toxin_level,dialysis_treated_eskd).
reason(dialysis_efficiency,not_that_efficient).
% s105: Similarly, after a kidney transplant, the uremic toxin levels may not go back to normal as the transplanted kidney may not work 100%.
{ -returns_to_normal(uremic_toxin_level,kidney_transplantation) }.
{ -works_fully(transplanted_kidney) }.
% s106: If it does, the creatinine level is often normal.
normal(creatinine_level,working_transplanted_kidney) :- not -normal(creatinine_level,working_transplanted_kidney).
% s107: The toxins have various cytotoxic activities in serum and have different molecular weights, and some are bound to other proteins, primarily 
activity(uremic_toxin,cytotoxic,various).
molecular_weight(uremic_toxin,different).
proportion(uremic_toxin,bound_to_protein,some).
primarily_bound_to(uremic_toxin,albumin).
% s108: Uremic toxins are classified into three groups: small water-soluble solutes, middle molecular-weight solutes, and protein-bound solutes.
classified_as(uremic_toxin,small_water_soluble_solute).
classified_as(uremic_toxin,middle_molecular_weight_solute).
classified_as(uremic_toxin,protein_bound_solute).
% s109: Hemodialysis with high-flux dialysis membrane, long or frequent treatment, and increased blood/dialysate flow has improved removal of water-
removes_more_effectively(high_flux_hemodialysis,uremic_toxin,water_soluble_small).
removes_more_effectively(long_hemodialysis,uremic_toxin,water_soluble_small).
removes_more_effectively(frequent_hemodialysis,uremic_toxin,water_soluble_small).
removes_more_effectively(increased_blood_dialysate_flow,uremic_toxin,water_soluble_small).
% s110: Middle molecular weight uremic toxins are removed more effectively with hemodialysis using a high-flux membrane, hemodiafiltration, and hemo
removes_more_effectively(high_flux_hemodialysis,uremic_toxin,middle_molecule).
removes_more_effectively(hemodiafiltration,uremic_toxin,middle_molecule).
removes_more_effectively(hemofiltration,uremic_toxin,middle_molecule).
% s111: However, conventional dialysis treatment is limited in its ability to remove protein-bound uremic toxins.
limited_ability(conventional_dialysis,removal,protein_bound_uremic_toxin).
% s112: CKD increases the risk of cardiovascular disease, and people with CKD often have other risk factors for heart disease, such as high blood li
increases_risk(chronic_kidney_disease,cardiovascular_disease).
has_risk_factor(chronic_kidney_disease_patient,high_blood_lipids) :- not -has_risk_factor(chronic_kidney_disease_patient,high_blood_lipids).
risk_factor_for(high_blood_lipids,heart_disease).
% s113: People with both CKD and cardiovascular disease have significantly worse prognoses than those with only cardiovascular disease.
prognosis(ckd_with_cardiovascular_disease,worse,cardiovascular_disease_only).
% s114: People with CKD have a higher prevalence of cardiovascular disease (65% compared to 32% in a Medicare population of people older than 66.
higher_prevalence(chronic_kidney_disease,cardiovascular_disease,medicare_population).
prevalence(chronic_kidney_disease,cardiovascular_disease,65,percent).
prevalence(no_ckd,cardiovascular_disease,32,percent).
population_age(medicare_population,age(above,66,years)).
% s115: People with CKD in the Medicare population of people older than 66 also had worse 2-year survival after a heart attack, atrial fibrillation,
worse_survival(chronic_kidney_disease,myocardial_infarction,2,years).
worse_survival(chronic_kidney_disease,atrial_fibrillation,2,years).
worse_survival(chronic_kidney_disease,stroke,2,years).
worse_survival(chronic_kidney_disease,transient_ischemic_attack,2,years).
worse_survival(chronic_kidney_disease,heart_failure,2,years).
worse_survival(chronic_kidney_disease,coronary_artery_disease,2,years).
known_as(transient_ischemic_attack,mini_stroke).
% s116: Rapidly progressive CKD (rapid declines in the GFR or increasing albuminuria), uncontrolled hypertension, severe electrolyte abnormalities, 
associated_with(rapidly_progressive_ckd,poor_prognosis).
associated_with(uncontrolled_hypertension,poor_prognosis).
associated_with(severe_electrolyte_abnormality,poor_prognosis).
associated_with(structural_kidney_abnormality,poor_prognosis).
associated_with(hereditary_kidney_disease,poor_prognosis).
associated_with(hematuria,poor_prognosis).
associated_with(recurrent_severe_kidney_stones,poor_prognosis).
associated_with(nephrotic_syndrome,poor_prognosis).
associated_with(rapidly_progressive_ckd,rapid_progression_to_eskd).
associated_with(uncontrolled_hypertension,rapid_progression_to_eskd).
associated_with(severe_electrolyte_abnormality,rapid_progression_to_eskd).
associated_with(structural_kidney_abnormality,rapid_progression_to_eskd).
associated_with(hereditary_kidney_disease,rapid_progression_to_eskd).
associated_with(hematuria,rapid_progression_to_eskd).
associated_with(recurrent_severe_kidney_stones,rapid_progression_to_eskd).
associated_with(nephrotic_syndrome,rapid_progression_to_eskd).
defined_as(rapidly_progressive_ckd,rapid_gfr_decline).
defined_as(rapidly_progressive_ckd,increasing_albuminuria).
urine_protein(nephrotic_syndrome,high).
% s117: Chronic kidney disease results in worse all-cause mortality (the overall death rate) which increases as kidney function decreases.
mortality(chronic_kidney_disease,all_cause_mortality,worse).
increases_as(all_cause_mortality,kidney_function_decrease).
% s118: The leading cause of death in chronic kidney disease is cardiovascular disease, regardless of whether there is progression to stage 5 chroni
leading_cause_of_death(cardiovascular_disease,chronic_kidney_disease).
holds_regardless_of(leading_cause_of_death,progression_to_stage_5).
% s119: While kidney replacement therapies can maintain people with chronic kidney disease indefinitely and prolong life, the quality of life is neg
can_maintain_indefinitely(kidney_replacement_therapy,chronic_kidney_disease_patient).
prolongs_life(kidney_replacement_therapy,chronic_kidney_disease_patient).
quality_of_life(kidney_replacement_therapy,negatively_affected).
% s120: Kidney transplantation increases the survival of people with stage 5 CKD when compared to other options; however, kidney transplantation is 
increases_survival(kidney_transplantation,stage_5_ckd_patient).
compared_with(kidney_transplantation,other_options,survival).
associated_with(kidney_transplantation,increased_short_term_mortality).
caused_by(increased_short_term_mortality,surgical_complication).
% s121: Transplantation aside, high-intensity home hemodialysis appears to be associated with improved survival and quality of life compared to the 
{ associated_with(high_intensity_home_hemodialysis,improved_survival) }.
{ associated_with(high_intensity_home_hemodialysis,improved_quality_of_life) }.
compared_with(high_intensity_home_hemodialysis,conventional_hemodialysis,three_times_weekly).
compared_with(high_intensity_home_hemodialysis,peritoneal_dialysis,none).
excludes(comparison,transplantation).
% s122: People with ESKD are at increased overall risk for cancer.
increased_risk(eskd_patient,cancer,overall).
% s123: The increased cancer risk in people with ESKD is particularly high in younger people and gradually diminishes with age.
risk_level(cancer,eskd_patient,particularly_high,younger_people).
risk_trend(cancer,eskd_patient,diminishes_gradually,age).
% s124: Medical specialty professional organizations recommend that physicians do not perform routine cancer screening in people with limited life e
recommends_against(medical_specialty_organization,routine_cancer_screening,limited_life_expectancy).
cause_of(end_stage_kidney_disease,limited_life_expectancy).
recommended_because(no_routine_cancer_screening,no_improved_outcomes).
% s125: In children and adolescents, growth failure is a common complication of CKD.
common(growth_failure).
complication(growth_failure,chronic_kidney_disease,children_and_adolescents).
% s126: Children with CKD will be shorter than 97% of children the same age and sex.
shorter_than(children_with_ckd,children,97,percent).
matched_on(children,age).
matched_on(children,sex).
% s127: Growth failure in children with CKD can be treated with additional nutritional support or medication such as growth hormone.
treatable_with(growth_failure,nutritional_support).
treatable_with(growth_failure,medication).
example_of(growth_hormone,medication).
applies_to(growth_failure_treatment,children_with_ckd).
% s128: Survival rates of CKD are generally longer with dialysis than without (having only conservative kidney management).
longer_survival(chronic_kidney_disease,dialysis,conservative_kidney_management) :- not -longer_survival(chronic_kidney_disease,dialysis,conservative_kidney_management).
defined_as(conservative_kidney_management,only_conservative_care).
% s129: However, from the age of 80 and in elderly patients with comorbidities, there is no difference in survival between the two groups.
-difference(survival,dialysis,conservative_kidney_management,age(at_least,80,years)).
-difference(survival,dialysis,conservative_kidney_management,elderly_patients_with_comorbidities).
% s130: Quality of life might be better for people without dialysis.
{ better(quality_of_life,people_without_dialysis,people_with_dialysis) }.
% s131: People who had decided against dialysis treatment when reaching end-stage chronic kidney disease could survive several years and experience 
{ experience_improvement(people_declining_dialysis,mental_well_being) }.
{ sustained(people_declining_dialysis,physical_well_being) }.
{ sustained(people_declining_dialysis,quality_of_life) }.
duration_of_benefit(people_declining_dialysis,until_late_illness_course).
{ survive(people_declining_dialysis,several,years) }.
has_condition(people_declining_dialysis,end_stage_ckd).
decided_against(people_declining_dialysis,dialysis).
% s132: However, use of acute care services in the cases of people who decided against dialysis treatment for end-stage chronic kidney disease is co
common(acute_care_use,people_declining_dialysis).
variability(end_of_life_care,people_declining_dialysis,high).
% s133: About one in ten people has chronic kidney disease.
ratio(chronic_kidney_disease,people,1,10).
% s134: In Canada, 1.9 to 2.3 million people were estimated to have chronic kidney disease (CKD) in 2008.
estimated_cases(chronic_kidney_disease,canada,between,19,23,tenth_million).
estimated_in_year(chronic_kidney_disease,canada,2008).
% s135: Chronic kidney disease (CKD) affected an estimated 13.9% of U.S. adults aged 18 years and older in the period from 2017 to 2020.
prevalence(chronic_kidney_disease,us_adults,age(at_least,18,years),139,tenth_percent).
estimated_in_period(chronic_kidney_disease,us_adults,2017,2020).
% s136: In 2007 8.8% of the population of Great Britain and Northern Ireland had symptomatic chronic kidney disease (CKD).
prevalence_in_year(symptomatic_ckd,2007).
prevalence(symptomatic_ckd,population,88,tenth_percent).
location(population,great_britain).
location(population,northern_ireland).
% s137: Chronic kidney disease was the cause of 956,000 deaths globally in 2013, up from 409,000 deaths in 1990.
deaths(chronic_kidney_disease,globally,956000,2013).
deaths(chronic_kidney_disease,globally,409000,1990).
higher_than(deaths(chronic_kidney_disease,2013),deaths(chronic_kidney_disease,1990)).
% s138: The cause of chronic kidney disease is sometimes unknown; chronic kidney disease with an unknown cause is referred to as chronic kidney dise
{ unknown_cause(chronic_kidney_disease) }.
is_a(ckdu,chronic_kidney_disease).
defined_as(ckdu,chronic_kidney_disease,unknown_cause).
% s139: As of 2020, a rapidly progressive chronic kidney disease, unexplained by diabetes and hypertension, had increased dramatically in prevalence
progression(mesoamerican_nephropathy,rapid).
-explained_by(mesoamerican_nephropathy,diabetes_mellitus).
-explained_by(mesoamerican_nephropathy,hypertension).
prevalence_trend(mesoamerican_nephropathy,central_america_and_mexico,increased_dramatically,2020).
is_a(mesoamerican_nephropathy,ckdu).
proportion(regions,prevalence_increase_men,several).
located_in(regions,central_america).
located_in(regions,mexico).
% s140: It was estimated in 2013 that at least 20,000 men in Central America and Mexico had died prematurely from Mesoamerican nephropathy (MeN), so
premature_deaths(mesoamerican_nephropathy,men_central_america_mexico,at_least,20000,2013).
{ age_of_death(mesoamerican_nephropathy,age_twenties_thirties) }.
proportion(men_deaths_mesoamerican_nephropathy,age_twenties_thirties,some).
estimated_deaths_per_year(mesoamerican_nephropathy,40000,2020).
% s141: In some areas affected by Mesoamerican nephropathy (MeN), chronic kidney disease (CKD) mortality was five times the national rate.
mortality_multiple(chronic_kidney_disease,mesoamerican_nephropathy_areas,national_rate,5,times).
proportion(mesoamerican_nephropathy_areas,high_mortality,some).
% s142: Mesoamerican nephropathy (MeN) primarily affects men working as sugarcane labourers.
primarily_affects(mesoamerican_nephropathy,sugarcane_labourers).
primarily_affects(mesoamerican_nephropathy,men).
% s143: The cause is unknown, but in 2020 the science found a clearer connection between heavy labour in high temperatures and incidence of CKDu; im
unknown_cause(ckdu).
clearer_connection(heavy_labour,ckdu,2020).
condition(heavy_labour,high_temperatures).
{ decreases(regular_water_access,incidence,ckdu) }.
{ decreases(rest,incidence,ckdu) }.
{ decreases(shade,incidence,ckdu) }.
% s144: CKDu also affects people in Sri Lanka where CKDu is the eighth largest cause of in-hospital mortality.
affects(ckdu,people,sri_lanka).
rank_cause(ckdu,in_hospital_mortality,sri_lanka,8).
% s145: African, Hispanic, and South Asian (particularly those from Pakistan, Sri Lanka, Bangladesh, and India) populations are at high risk of deve
high_risk(africans,chronic_kidney_disease).
high_risk(hispanic_populations,chronic_kidney_disease).
high_risk(south_asian_populations,chronic_kidney_disease).
particularly(south_asian_populations,pakistan).
particularly(south_asian_populations,sri_lanka).
particularly(south_asian_populations,bangladesh).
particularly(south_asian_populations,india).
% s146: Africans are at greater risk of chronic kidney disease due to the number of people affected by hypertension among Africans.
greater_risk(africans,chronic_kidney_disease).
caused_by(greater_risk_africans,hypertension_prevalence_among_africans).
% s147: As an example, 37% of ESKD cases in African Americans can be attributed to high blood pressure, compared with 19% among Caucasians.
attributable_to(end_stage_kidney_disease,african_americans,high_blood_pressure,37,percent).
attributable_to(end_stage_kidney_disease,caucasians,high_blood_pressure,19,percent).
higher_than(attributable_to_african_americans,attributable_to_caucasians).
% s148: Chronic kidney disease treatment efficacy also differs between racial groups.
differs(treatment_efficacy,chronic_kidney_disease,racial_groups).
% s149: Administration of antihypertensive drugs generally halts chronic kidney disease progression in white populations but has little effect in sl
halts_progression(antihypertensive_drugs,chronic_kidney_disease,white_populations) :- not -halts_progression(antihypertensive_drugs,chronic_kidney_disease,white_populations).
effect(antihypertensive_drugs,slowing_kidney_disease,black_people,little).
often_required(bicarbonate_therapy,black_people).
% s150: While lower socioeconomic status contributes to the number of people affected by CKD, differences in the number of people affected by CKD ar
contributes_to(lower_socioeconomic_status,chronic_kidney_disease_prevalence).
differs_when_controlled(chronic_kidney_disease_prevalence,africans,whites,environmental_factors).
% s151: Although CKD was of unknown etiology when CKD was first documented among sugar cane workers in Costa Rica in the 1970s, CKD may well have af
{ affected(chronic_kidney_disease,plantation_laborers,since_1600s) }.
introduced_in_year(sugar_cane_farming,caribbean,1600).
unknown_cause(chronic_kidney_disease,sugar_cane_workers,costa_rica).
documented_in_decade(chronic_kidney_disease,sugar_cane_workers,costa_rica,1970).
% s152: In colonial times, the death records of slaves on sugar plantations were much higher than for slaves forced into other labor.
higher_than(death_records(slaves_sugar_plantations,colonial_times),death_records(slaves_other_labor,colonial_times)).
% s153: The International Society of Nephrology is an international body representing specialists in kidney diseases.
is_a(international_society_of_nephrology,international_body).
represents(international_society_of_nephrology,kidney_disease_specialists).
% s154: Chronic kidney disease was said to be costing the National Health Service about £1.5 billion a year in 2020.
cost_per_year(chronic_kidney_disease,national_health_service,15,tenth_billion_gbp,2020).
reported_as(cost_per_year,said).
% s155: Kidney Care UK and The UK National Kidney Federation represent people with chronic kidney disease.
represents(kidney_care_uk,chronic_kidney_disease_patient).
represents(uk_national_kidney_federation,chronic_kidney_disease_patient).
has_condition(chronic_kidney_disease_patient,chronic_kidney_disease).
% s156: The Renal Association represents Kidney physicians and works closely with the National Service Framework for kidney disease.
represents(renal_association,kidney_physicians).
works_closely_with(renal_association,nsf,kidney_disease).
% s157: The incidence rate of CKD in dogs was 15.8 cases per 10,000 dog years at risk.
incidence_rate(chronic_kidney_disease,dogs,158,tenth_cases,10000,dog_years).
% s158: The mortality rate of CKD in dogs was 9.7 deaths per 10,000 dog years at risk.
mortality_rate(chronic_kidney_disease,dogs,97,tenth_deaths,10000,dog_years).
% s159: (The incidence and mortality rates of CKD in dogs were developed from a population of 600,000 insured Swedish dogs; one dog year at risk is 
derived_from(incidence_rate_dogs,insured_swedish_dogs,600000).
derived_from(mortality_rate_dogs,insured_swedish_dogs,600000).
defined_as(dog_year_at_risk,dogs,at_risk,1,years).
% s160: The dog breeds with the highest chronic kidney disease rates were the Bernese mountain dog, miniature schnauzer, and boxer.
highest_rate(chronic_kidney_disease,bernese_mountain_dog).
highest_rate(chronic_kidney_disease,miniature_schnauzer).
highest_rate(chronic_kidney_disease,boxer).
% s161: The Swedish elkhound, Siberian husky, and Finnish spitz were the dog breeds with the lowest chronic kidney disease rates.
lowest_rate(chronic_kidney_disease,swedish_elkhound).
lowest_rate(chronic_kidney_disease,siberian_husky).
lowest_rate(chronic_kidney_disease,finnish_spitz).
% s162: Cats with chronic kidney disease may have a buildup of waste products usually removed by the kidneys.
removed_by(waste_products,kidneys) :- not -removed_by(waste_products,kidneys).
{ buildup(cats,waste_products,chronic_kidney_disease) }.
% s163: Cats with chronic kidney disease may appear lethargic, unkempt, and lose weight, and may have hypertension.
{ appearance(cats,lethargic,chronic_kidney_disease) }.
{ appearance(cats,unkempt,chronic_kidney_disease) }.
{ weight_loss(cats,chronic_kidney_disease) }.
{ has(cats,hypertension,chronic_kidney_disease) }.
% s164: Chronic kidney disease can prevent the appropriate concentration of urine, causing cats to urinate in greater volumes and drink more water t
{ prevents(chronic_kidney_disease,urine_concentration) }.
{ causes(chronic_kidney_disease,increased_urination_in_cats) }.
{ causes(chronic_kidney_disease,increased_drinking_in_cats) }.
used_to(increased_drinking,compensate_urine_concentration_loss).
% s165: In cats with chronic kidney disease, loss of important proteins and vitamins through urine may cause abnormal metabolism and loss of appetit
{ causes(urinary_protein_loss,abnormal_metabolism,cats) }.
{ causes(urinary_protein_loss,appetite_loss,cats) }.
{ causes(urinary_vitamin_loss,abnormal_metabolism,cats) }.
{ causes(urinary_vitamin_loss,appetite_loss,cats) }.
% s166: In cats with chronic kidney disease, the buildup of acids within the blood can result in acidosis, which can lead to anemia (which can somet
{ results_in(acid_buildup_in_blood,acidosis) }.
{ leads_to(acidosis,anemia) }.
{ leads_to(acidosis,lethargy) }.
{ indicated_by(anemia,pink_or_whitish_gums) }.
-guarantees(normal_gum_color,absence_of_anemia).
