% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
also_known_as(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has_condition(arteries,hypertension).
% s1: High blood pressure usually does not cause symptoms itself.
-causes(hypertension,symptoms) :- not causes(hypertension,symptoms).
% s2: High blood pressure is, however, a major risk factor for stroke, coronary artery disease, heart failure, atrial fibrillation, peripheral art
risk_factor(hypertension,stroke).
risk_factor(hypertension,coronary_artery_disease).
risk_factor(hypertension,heart_failure).
risk_factor(hypertension,atrial_fibrillation).
risk_factor(hypertension,peripheral_arterial_disease).
risk_factor(hypertension,vision_loss).
risk_factor(hypertension,chronic_kidney_disease).
risk_factor(hypertension,dementia).
importance(hypertension,risk_factor,major).
% s3: Hypertension is a major cause of premature death worldwide.
cause_of(hypertension,premature_death,worldwide).
importance(hypertension,cause_of_premature_death,major).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,primary_hypertension).
classified_as(hypertension,secondary_hypertension).
also_known_as(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_percent(primary_hypertension,hypertension,between,90,95,percent).
defined_as(primary_hypertension,high_blood_pressure_due_to(non_specific_lifestyle_factors)).
due_to(primary_hypertension,non_specific_lifestyle_factors).
due_to(primary_hypertension,non_specific_genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increased_risk(excess_dietary_salt,primary_hypertension).
increased_risk(excess_body_weight,primary_hypertension).
increased_risk(smoking,primary_hypertension).
increased_risk(physical_inactivity,primary_hypertension).
increased_risk(alcohol_use,primary_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_percent(secondary_hypertension,hypertension,between,5,10,percent).
due_to(secondary_hypertension,clearly_identifiable_cause).
example_cause(secondary_hypertension,chronic_kidney_disease).
example_cause(secondary_hypertension,renal_artery_stenosis).
example_cause(secondary_hypertension,endocrine_disorder).
example_cause(secondary_hypertension,birth_control_pills).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
position(systolic_pressure,first_number).
position(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
defined_as(normal_blood_pressure,systolic_blood_pressure(below,120,mmhg),diastolic_blood_pressure(below,80,mmhg)).
defined_as(elevated_blood_pressure,systolic_blood_pressure(between,120,129,mmhg),diastolic_blood_pressure(below,80,mmhg)).
defined_as(stage_1_hypertension,blood_pressure(at_least,130,80,mmhg)).
defined_as(stage_2_hypertension,blood_pressure(at_least,140,90,mmhg)).
applies_to(adult_blood_pressure_definitions,most_adults).
condition_state(hypertension,persistent_resting).
% s10: Different blood pressure numbers apply to children.
differs_for(blood_pressure_numbers,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_blood_pressure_monitoring,office_blood_pressure_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
{ more_accurate(ambulatory_blood_pressure_monitoring,office_blood_pressure_measurement) }.
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
{ decreases_risk(lifestyle_changes,health_complications) }.
{ decreases_risk(medications,health_complications) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise_training,blood_pressure).
lowers(reducing_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used_when(blood_pressure_medications,insufficient_lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,90,percent_of_people).
number_of_medications(blood_pressure_control,at_most,3).
administered(blood_pressure_medications,concurrently).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
defined_as(moderate_hypertension,blood_pressure(above,160,100,mmhg)).
associated_with(blood_pressure_medications,improved_life_expectancy,moderate_hypertension).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(reviews,finding_benefit,some).
proportion(reviews,finding_unclear_benefit,some).
proportion(reviews,finding_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,global_population,33,percent).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(people_with_hypertension,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
factor_in_deaths(hypertension,2019,19,percent).
deaths(hypertension,2019,104,tenth_million).
scope(deaths,globally).
believed(factor_in_deaths(hypertension,2019)).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s22: Half of all people with hypertension are unaware that they have hypertension.
proportion(people_with_hypertension,unaware_of_hypertension,half).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,healthcare_for_unrelated_problem) :- not -identified_during(hypertension,healthcare_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
symptom(headaches,hypertension).
symptom(lightheadedness,hypertension).
symptom(vertigo,hypertension).
symptom(tinnitus,hypertension).
symptom(altered_vision,hypertension).
symptom(fainting_episodes,hypertension).
proportion(people_with_hypertension,reports_headaches,some).
description(tinnitus,buzzing_in_ears).
description(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headaches,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting_episodes,anxiety) }.
{ -related(headaches,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(long_standing_untreated_hypertension,organ_damage) }.
sign(optic_fundus_changes,organ_damage).
detected_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_roughly(hypertensive_retinopathy_severity,hypertension_duration).
correlates_roughly(hypertensive_retinopathy_severity,hypertension_severity).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
is_a(chronic_kidney_disease,organ_damage).
is_a(heart_muscle_thickening,organ_damage).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,additional_signs_and_symptoms) }.
defined_as(secondary_hypertension,hypertension).
caused_by(secondary_hypertension,clearly_identifiable_cause).
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushings_syndrome,truncal_obesity) :- not -causes(cushings_syndrome,truncal_obesity).
causes(cushings_syndrome,glucose_intolerance) :- not -causes(cushings_syndrome,glucose_intolerance).
causes(cushings_syndrome,moon_face) :- not -causes(cushings_syndrome,moon_face).
causes(cushings_syndrome,buffalo_hump) :- not -causes(cushings_syndrome,buffalo_hump).
causes(cushings_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushings_syndrome,purple_abdominal_stretch_marks).
causes(cushings_syndrome,hypertension).
description(buffalo_hump,fat_hump).
location(buffalo_hump,behind_neck).
location(buffalo_hump,behind_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
accompanied_by(weight_loss,hyperthyroidism,increased_appetite) :- not -accompanied_by(weight_loss,hyperthyroidism,increased_appetite).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
causes(renal_artery_stenosis,secondary_hypertension).
{ associated_with(renal_artery_stenosis,localized_abdominal_bruit) }.
location(localized_abdominal_bruit,left_of_midline).
location(localized_abdominal_bruit,right_of_midline).
location(localized_abdominal_bruit,both_sides_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,decreased_leg_pressure) :- not -causes(coarctation_of_aorta,decreased_leg_pressure).
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episodes) }.
{ accompanied_by(abrupt_hypertension_episodes,headache) }.
{ accompanied_by(abrupt_hypertension_episodes,palpitations) }.
{ accompanied_by(abrupt_hypertension_episodes,pale_appearance) }.
{ accompanied_by(abrupt_hypertension_episodes,excessive_sweating) }.
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
defined_as(hypertensive_crisis,systolic_blood_pressure(at_least,180,mmhg)).
defined_as(hypertensive_crisis,diastolic_blood_pressure(at_least,120,mmhg)).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
categorized_as(hypertensive_crisis,hypertensive_urgency).
categorized_as(hypertensive_crisis,hypertensive_emergency).
distinguished_by(hypertensive_urgency,end_organ_damage,absent).
distinguished_by(hypertensive_emergency,end_organ_damage,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence_of(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medications,lower_blood_pressure_gradually).
used_in(oral_medications,hypertensive_urgency).
duration(blood_pressure_lowering,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence_of(hypertensive_emergency,direct_organ_damage).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
most_affected_organ(hypertensive_emergency,brain) :- not -most_affected_organ(hypertensive_emergency,brain).
most_affected_organ(hypertensive_emergency,kidney) :- not -most_affected_organ(hypertensive_emergency,kidney).
most_affected_organ(hypertensive_emergency,heart) :- not -most_affected_organ(hypertensive_emergency,heart).
most_affected_organ(hypertensive_emergency,lungs) :- not -most_affected_organ(hypertensive_emergency,lungs).
{ symptom(confusion,hypertensive_emergency) }.
{ symptom(drowsiness,hypertensive_emergency) }.
{ symptom(chest_pain,hypertensive_emergency) }.
{ symptom(breathlessness,hypertensive_emergency) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
used_to(rapid_reduction,stop_ongoing_organ_damage).
-evidence(randomized_controlled_trials,rapid_reduction,hypertensive_emergency).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancies,between,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure_measurements(above,140,90,mmhg),pregnancy_hypertension).
measurements_count(hypertension_in_pregnancy_diagnosis,2).
interval(hypertension_in_pregnancy_diagnosis,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(women_with_chronic_hypertension,premature_birth).
increased_risk(women_with_chronic_hypertension,low_birthweight).
increased_risk(women_with_chronic_hypertension,stillbirth).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
relative_risk(hypertensive_women,cardiovascular_disease,3,times).
has_condition(hypertensive_women,pregnancy_complications).
compared_to(hypertensive_women,normotensive_women).
-has_condition(normotensive_women,pregnancy_complications).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterized_by(pre_eclampsia,higher_blood_pressure).
characterized_by(pre_eclampsia,protein_in_urine).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent).
scope(maternal_deaths,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
relative_risk(pre_eclampsia,perinatal_death_of_baby,2,times).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptom(pre_eclampsia,symptoms) :- not symptom(pre_eclampsia,symptoms).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
most_common_symptom(pre_eclampsia,headache) :- not -most_common_symptom(pre_eclampsia,headache).
most_common_symptom(pre_eclampsia,visual_disturbance) :- not -most_common_symptom(pre_eclampsia,visual_disturbance).
most_common_symptom(pre_eclampsia,vomiting) :- not -most_common_symptom(pre_eclampsia,vomiting).
most_common_symptom(pre_eclampsia,pain_over_stomach) :- not -most_common_symptom(pre_eclampsia,pain_over_stomach).
most_common_symptom(pre_eclampsia,swelling) :- not -most_common_symptom(pre_eclampsia,swelling).
often(visual_disturbance,flashing_lights).
% s52: Pre-eclampsia can occasionally progress to a life-threatening condition called eclampsia, which is a hypertensive emergency and has several 
{ progresses_to(pre_eclampsia,eclampsia) }.
is_a(eclampsia,life_threatening_condition).
is_a(eclampsia,hypertensive_emergency).
complication(eclampsia,vision_loss).
complication(eclampsia,brain_swelling).
complication(eclampsia,seizures).
complication(eclampsia,kidney_failure).
complication(eclampsia,pulmonary_edema).
complication(eclampsia,disseminated_intravascular_coagulation).
is_a(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
-present(protein_in_urine,gestational_hypertension).
defined_as(gestational_hypertension,new_onset_hypertension).
onset_period(gestational_hypertension,second_half_of_pregnancy).
-has_finding(gestational_hypertension,protein_in_urine).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complications) }.
{ improves(exercise,hypertension_outcomes,pregnancy) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ associated_with(failure_to_thrive,hypertension_in_newborns) }.
{ associated_with(seizures,hypertension_in_newborns) }.
{ associated_with(irritability,hypertension_in_newborns) }.
{ associated_with(lack_of_energy,hypertension_in_newborns) }.
{ associated_with(difficulty_breathing,hypertension_in_newborns) }.
% s56: In older infants and children, hypertension can cause headache, unexplained irritability, fatigue, failure to thrive, blurred vision, nosebl
{ causes(hypertension_in_older_infants,headache) }.
{ causes(hypertension_in_older_infants,unexplained_irritability) }.
{ causes(hypertension_in_older_infants,fatigue) }.
{ causes(hypertension_in_older_infants,failure_to_thrive) }.
{ causes(hypertension_in_older_infants,blurred_vision) }.
{ causes(hypertension_in_older_infants,nosebleeds) }.
{ causes(hypertension_in_older_infants,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
results_from(primary_hypertension,gene_environment_interaction).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
identified_variants(common_genetic_variants,blood_pressure,above,2000).
effect_size(common_genetic_variants,small).
proportion(genetic_variants,rare_with_large_effect,some).
effect_size(rare_genetic_variants,large).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation_cpg_sites,sequence_variation,blood_pressure) }.
{ via(dna_methylation,vascular_function) }.
{ via(dna_methylation,renal_function) }.
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_societies).
proportion(western_societies,substantial_hypertension_risk,most).
risk(later_life_hypertension,substantial).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_lifestyle_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diets,blood_pressure).
lowers(increased_potassium_intake,blood_pressure).
lowers(high_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
clarity(caffeine_consumption,blood_pressure,less_clear).
clarity(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(average_blood_pressure,winter,summer).
blood_pressure(average,higher_in_winter).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,blood_pressure_high).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure,blood_pressure,elevated).
exposure_route(arsenic_exposure,drinking_water).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure,hypertension)).
unknown(causal(air_pollution,hypertension)).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_blood_uric_acid,hypertension).
evidence_from(mendelian_randomization_studies,causal(gout,hypertension)).
evidence_from(clinical_trials,causal(gout,hypertension)).
evidence_from(mendelian_randomization_studies,causal(elevated_blood_uric_acid,hypertension)).
evidence_from(clinical_trials,causal(elevated_blood_uric_acid,hypertension)).
causal(gout,hypertension) :- not -causal(gout,hypertension).
causal(elevated_blood_uric_acid,hypertension) :- not -causal(elevated_blood_uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,blood_pressure_elevated).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,primary_hypertension) }.
{ risk_factor(maternal_smoking,primary_hypertension) }.
{ risk_factor(lack_of_breastfeeding,primary_hypertension) }.
life_stage(low_birth_weight,early_life).
life_stage(maternal_smoking,early_life).
life_stage(lack_of_breastfeeding,early_life).
relationship_strength(early_life_events,primary_hypertension,weak).
unknown(mechanisms_linking(early_life_events,primary_hypertension)).
% s73: Secondary hypertension results from an identifiable cause.
results_from(secondary_hypertension,identifiable_cause).
% s74: Kidney disease is the most common secondary cause of hypertension.
causes(kidney_disease,secondary_hypertension) :- not -causes(kidney_disease,secondary_hypertension).
most_common_cause(kidney_disease,secondary_hypertension).
% s75: Hypertension can also be caused by endocrine conditions, such as Cushing's syndrome, hyperthyroidism, hypothyroidism, acromegaly, Conn's syn
{ causes(cushings_syndrome,hypertension) }.
{ causes(hyperthyroidism,hypertension) }.
{ causes(hypothyroidism,hypertension) }.
{ causes(acromegaly,hypertension) }.
{ causes(conn_syndrome,hypertension) }.
{ causes(hyperaldosteronism,hypertension) }.
{ causes(renal_artery_stenosis,hypertension) }.
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
causes(atherosclerosis,renal_artery_stenosis).
causes(fibromuscular_dysplasia,renal_artery_stenosis).
type_of(cushings_syndrome,endocrine_condition).
type_of(hyperthyroidism,endocrine_condition).
type_of(hypothyroidism,endocrine_condition).
type_of(acromegaly,endocrine_condition).
type_of(conn_syndrome,endocrine_condition).
type_of(hyperparathyroidism,endocrine_condition).
type_of(pheochromocytoma,endocrine_condition).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(liquorice_eating,secondary_hypertension).
amount(liquorice_eating,excessive).
causes(alcohol_drinking,secondary_hypertension).
amount(alcohol_drinking,excessive).
causes(prescription_medicines,secondary_hypertension).
qualifier(prescription_medicines,certain).
causes(herbal_remedies,secondary_hypertension).
causes(stimulants,secondary_hypertension).
example_of(cocaine,stimulants).
example_of(methamphetamine,stimulants).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
review_year(alcohol_blood_pressure_review,2018).
increases(alcohol,blood_pressure,males,any_amount).
increases_risk(alcohol,hypertension,females,drinks(above,1,drinks,daily)).
alternative_amount(females,drinks(above,2,drinks,daily)).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
proportion(essential_hypertension_patients,peripheral_resistance_increase,most).
accounts_for(total_peripheral_resistance,hypertension,established_essential_hypertension).
cardiac_output(established_essential_hypertension,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence_for(hyperkinetic_borderline_hypertension).
proportion(younger_people_with_prehypertension,hyperkinetic_borderline_hypertension,some).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
synonym(prehypertension,borderline_hypertension).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops_later(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output(later_life,falling).
peripheral_resistance(later_life,rising).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all(hyperkinetic_pattern,hypertension)).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable(peripheral_resistance_increase,small_artery_narrowing).
{ contributes_to(capillary_reduction,peripheral_resistance_increase) }.
mainly_attributable(peripheral_resistance,increased,small_artery_narrowing).
narrowing_type(small_artery_narrowing,structural).
affects(small_artery_narrowing,small_arteries).
affects(small_artery_narrowing,arterioles).
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unknown(role_of(arteriolar_vasoconstriction,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,peripheral_venous_compliance_decreased).
{ increases(decreased_venous_compliance,venous_return) }.
{ increases(decreased_venous_compliance,cardiac_preload) }.
{ causes(decreased_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor(heart_rate_variability_high,atrial_fibrillation,people_with_hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
pulse_pressure(older_people_with_hypertension,increased) :- not -pulse_pressure(older_people_with_hypertension,increased).
defined_as(pulse_pressure,difference_systolic_diastolic).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(increased_pulse_pressure,isolated_systolic_hypertension) }.
systolic_pressure(isolated_systolic_hypertension,abnormally_high).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(pulse_pressure_high,increased_arterial_stiffness).
accompanied_by(arterial_stiffness,aging) :- not -accompanied_by(arterial_stiffness,aging).
{ exacerbated_by(arterial_stiffness,hypertension) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proportion(mechanisms,proposed_for_resistance_rise,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(sympathetic_nervous_system_abnormality,peripheral_resistance_rise) :- not -implicated_in(sympathetic_nervous_system_abnormality,peripheral_resistance_rise).
implicated_in(kidney_salt_handling,peripheral_resistance_rise) :- not -implicated_in(kidney_salt_handling,peripheral_resistance_rise).
implicated_in(kidney_water_handling,peripheral_resistance_rise) :- not -implicated_in(kidney_water_handling,peripheral_resistance_rise).
disturbance(kidney_salt_handling,present).
disturbance(kidney_water_handling,present).
part_of(intrarenal_ras_abnormality,kidney_salt_handling).
part_of(intrarenal_ras_abnormality,kidney_water_handling).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension) :- not -contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension).
-mutually_exclusive(kidney_salt_handling,sympathetic_abnormality).
-mutually_exclusive(kidney_water_handling,sympathetic_abnormality).
contributes_to(kidney_salt_handling,primary_hypertension) :- not -contributes_to(kidney_salt_handling,primary_hypertension).
contributes_to(kidney_water_handling,primary_hypertension) :- not -contributes_to(kidney_water_handling,primary_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
{ contributes_to(endothelial_dysfunction,peripheral_resistance_increase) }.
{ contributes_to(vascular_inflammation,peripheral_resistance_increase) }.
{ contributes_to(endothelial_dysfunction,vascular_damage) }.
{ contributes_to(vascular_inflammation,vascular_damage) }.
% s93: Interleukin 17 has garnered interest for its role in increasing the production of several other immune system chemical signals thought to be
increases_production(interleukin_17,tumor_necrosis_factor_alpha).
increases_production(interleukin_17,interleukin_1).
increases_production(interleukin_17,interleukin_6).
increases_production(interleukin_17,interleukin_8).
{ involved_in(tumor_necrosis_factor_alpha,hypertension) }.
{ involved_in(interleukin_1,hypertension) }.
{ involved_in(interleukin_6,hypertension) }.
{ involved_in(interleukin_8,hypertension) }.
% s94: Excessive sodium or insufficient potassium in the diet leads to excessive intracellular sodium, which contracts vascular smooth muscle, rest
leads_to(excessive_dietary_sodium,excessive_intracellular_sodium).
leads_to(insufficient_dietary_potassium,excessive_intracellular_sodium).
contracts(excessive_intracellular_sodium,vascular_smooth_muscle).
restricts(vascular_smooth_muscle_contraction,blood_flow).
increases(excessive_intracellular_sodium,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
type_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response,angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
applies_to(non_modulating_essential_hypertension,sodium_intake).
% s96: They make up 25% of the hypertensive population.
proportion_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,elevated_blood_pressure_measurements,occasions(at_least,2,separate_occasions)).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for(proper_measurement_technique,accurate_diagnosis_of_hypertension).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
improper_measurement(blood_pressure) :- not -improper_measurement(blood_pressure).
{ changes_reading(improper_measurement,blood_pressure,at_most,10,mmhg) }.
{ leads_to(improper_measurement,misdiagnosis_of_hypertension) }.
{ leads_to(improper_measurement,misclassification_of_hypertension) }.
% s101: The correct blood pressure measurement technique involves several steps.
proportion(blood_pressure_measurement_technique,involves_steps,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly(at_least,5,minutes)).
followed_by(sitting_quietly,cuff_application).
cuff_property(cuff_application,properly_fitted).
cuff_site(cuff_application,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
recommended_position(measured_person,back_supported).
recommended_position(measured_person,feet_flat_on_floor).
recommended_position(measured_person,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(measured_person,talking).
should_avoid(measured_person,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
recommended_position(measured_arm,flat_surface).
recommended_position(measured_arm,heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
recommended_setting(blood_pressure_measurement,quiet_room).
reason(quiet_room,hear_korotkoff_sounds).
used_for(stethoscope,listening_to_brachial_artery).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
deflation_rate(blood_pressure_cuff,between,2,3,mmhg_per_second).
deflate_speed(blood_pressure_cuff,slow).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should_do(empty_bladder,before_blood_pressure_measurement).
{ increases_blood_pressure(full_bladder,15,10,at_most,mmhg) }.
recommended_because(empty_bladder,increases_blood_pressure).
cause_of_increase(full_bladder,blood_pressure,15,10,mmhg,at_most).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
recommended(blood_pressure_readings,count(at_least,2)).
recommended(blood_pressure_readings,spacing(between,1,2,minutes)).
recommended_because(multiple_readings,accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_diagnosis_of_hypertension).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
especially_exception(poor_organ_function).
exception(most_accurate_method(ambulatory_blood_pressure_monitoring),very_high_readings).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
led_to(importance_of_correct_diagnosis,protocol_change).
availability(ambulatory_monitor,home_monitor).
duration(ambulatory_monitor,24,hours).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_practice(united_kingdom,home_monitoring,7,days).
best_practice(united_kingdom,single_raised_reading,ambulatory_blood_pressure_monitoring).
best_practice_less_ideal(united_kingdom,single_raised_reading,home_monitoring).
duration(home_monitoring,7,days).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,outside_clinic_measurement).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension_in_elderly,diagnosing_hypertension) }.
{ requires_consideration(noncompressibility_artery_syndrome,diagnosing_hypertension) }.
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
due_to(pseudohypertension,arterial_calcification) :- not -due_to(pseudohypertension,arterial_calcification).
causes(arterial_calcification,blood_pressure_cuff_reading,abnormally_high).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
defined_as(orthostatic_hypertension,pressure_increase_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing(hypertension,find_secondary_hypertension) }.
{ further_testing(hypertension,identify_comorbidities) }.
{ further_testing(hypertension,identify_organ_damage) }.
{ further_testing(hypertension,cardiovascular_risk_stratification) }.
example_of(diabetes,comorbidity).
example_of(chronic_kidney_disease,hypertension_organ_damage).
example_of(heart_muscle_thickening,hypertension_organ_damage).
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(secondary_hypertension_children,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(primary_hypertension,adolescents).
more_common_in(primary_hypertension,adults).
risk_factor(obesity,primary_hypertension).
risk_factor(family_history_of_hypertension,primary_hypertension).
synonym(primary_hypertension,essential_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
recommended_initial_assessment(hypertension,complete_history).
recommended_initial_assessment(hypertension,physical_examination).
% s122: The World Health Organization suggests the following initial tests for hypertension: serum electrolytes, serum creatinine, lipid panel, HbA1
suggests_initial_test(who,hypertension,serum_electrolytes).
suggests_initial_test(who,hypertension,serum_creatinine).
suggests_initial_test(who,hypertension,lipid_panel).
suggests_initial_test(who,hypertension,hba1c).
suggests_initial_test(who,hypertension,fasting_glucose).
suggests_initial_test(who,hypertension,urine_dipstick).
suggests_initial_test(who,hypertension,electrocardiogram).
% s123: Serum creatinine is measured to assess for the presence of kidney disease, which can be either the cause or the result of hypertension.
used_to(serum_creatinine,assess_kidney_disease).
{ causes(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
{ provides_baseline(egfr,kidney_function) }.
used_to(egfr,monitor_drug_kidney_effects).
drug_class(monitor_drug_kidney_effects,antihypertensive).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
secondary_indicator_of(urine_protein_test,kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_comorbidities).
used_to(glucose_test,identify_comorbidities).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
example_of(hyperlipidemia,comorbidity).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
example_of(heart_muscle_thickening,heart_strain_evidence).
example_of(silent_heart_attack,prior_minor_heart_disturbance).
used_to(electrocardiogram,check_heart_strain).
causes(hypertension,heart_strain).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(measurement_circumstances,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure,different).
uses_thresholds(hypertension_guidelines,home_blood_pressure,different).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure,different).
synonym(office_blood_pressure,clinic_blood_pressure).
defined_as(ambulatory_blood_pressure,automated_device_measurement).
duration(ambulatory_blood_pressure,24,hours).
measured_by(home_blood_pressure,patient).
measured_at(home_blood_pressure,home).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence(hypertension,newborns,between,2,30,tenth_percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common_in(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
must_consider(gestational_age,normal_blood_pressure_assessment,newborns).
must_consider(postconceptional_age,normal_blood_pressure_assessment,newborns).
must_consider(birth_weight,normal_blood_pressure_assessment,newborns).
must_consider(various_factors,normal_blood_pressure_assessment,newborns).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
defined_as(hypertension,blood_pressure(elevated,several_visits)).
prevalence(hypertension,children_and_adolescents,between,1,5,percent).
associated_with(hypertension,long_term_ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,children).
defined_as(hypertension_in_children,average_blood_pressure(at_least,95,percentile,occasions,3)).
depends_on(blood_pressure_percentile,sex,children).
depends_on(blood_pressure_percentile,age,children).
depends_on(blood_pressure_percentile,height,children).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm(hypertension,repeated_visits).
required_before(confirm_high_blood_pressure,diagnosis_hypertension,children).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(hypertension_diagnosis_criteria,same_as_adults,adolescents).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
burden_experienced_by(hypertension,non_hypertensive_people).
proportion(high_blood_pressure_burden,experienced_by_non_hypertensive,most).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_hbp_consequences).
required(population_strategies,reduce_drug_need).
reduces(population_strategies,consequences,hypertension).
reduces(population_strategies,need,antihypertensive_medication).
recommended_because(population_strategies,burden_in_non_hypertensive).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_to(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ equivalent_effect(lifestyle_modification,single_antihypertensive_medication,blood_pressure) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_effect(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_dietary_salt,lowers_blood_pressure,considerable).
uncertain(reducing_dietary_salt,reduces_mortality).
uncertain(reducing_dietary_salt,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(sodium_adverse_association,people_with_hypertension).
association_observed(high_sodium_intake,adverse_outcomes,people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake(below,3,g,daily)).
-available(randomized_controlled_trial_results,reducing_sodium_intake).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,associated_with(periodontitis,poor_cardiovascular_health)).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
recommends(nhbpep,blood_pressure_measurement,children,age(at_least,3,years),every_visit,2004).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf_insufficient_evidence).
insufficient_evidence(screening_hypertension,benefit_harm_balance,asymptomatic_children).
insufficient_evidence(screening_hypertension,benefit_harm_balance,asymptomatic_adolescents).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends_screening(uspstf,adults,age(at_least,18,years),hypertension,office_blood_pressure).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
source_year(review,2003).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),stroke,34,percent).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent).
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),dementia) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),heart_failure) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),cardiovascular_mortality) }.
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target,treated_hypertension).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,blood_pressure(below,140,90,160,100,mmhg)).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,cvd_history_patients).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
found_outweighed(cochrane_reviews,benefits_of_lower_target,risk_of_intervention,older_individuals).
risk_level(older_individuals,moderate_to_high,cardiovascular_risk).
lower_target(blood_pressure(at_most,140,90,mmhg)).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_finding_lower_target,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommends_target_150_90,many).
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
proportion(jnc_8_experts,disagree_with_recommendation,some).
proportion(acp_experts,disagree_with_recommendation,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
proportion(expert_groups,recommend_same_target,some).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(high_risk_targets).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_guidelines_2025,adults,average_blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(aha_guidelines_2025,adults,blood_pressure(at_least,130,80,mmhg),cardiovascular_risk(at_least,10,years,75,tenth_percent)).
recommends_medication(aha_guidelines_2025,adults,blood_pressure(at_least,130,80,mmhg),cardiovascular_risk(below,10,years,75,tenth_percent),blood_pressure_after_lifestyle(above,130,80,mmhg,between,3,6,months)).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line(lifestyle_changes,hypertension).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(dietary_changes,scientific_advisories).
recommended_in(physical_activity,scientific_advisories).
recommended_in(weight_loss,scientific_advisories).
-evidence(weight_loss_diets,effect_on_mortality,hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,hypertension).
reason(no_evidence,lack_of_data).
-evidence(weight_loss_diets,long_term_complications,hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
decreases(weight_loss_diets,body_weight).
decreases(weight_loss_diets,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication,severe_hypertension).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11,umbrella_review).
full_name(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommends(clinical_guideline_2024,dietary_fiber_intake(at_least,28,g,daily),women_with_hypertension).
recommends(clinical_guideline_2024,dietary_fiber_intake(at_least,38,g,daily),men_with_hypertension).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ reduces_risk(increased_dietary_potassium,hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated(dgac_2015,under_consumed(potassium,united_states)).
shortfall_nutrient(potassium).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
recommended_because(avoid_potassium_supplements,risk_of_high_potassium).
-recommended(potassium_supplements,ace_inhibitor_users).
-recommended(potassium_,arb_users).
-recommended(potassium_enriched_salt,ace_inhibitor_users).
-recommended(potassium_enriched_salt,arb_users).
% s173: Physical exercise regimens which are shown to reduce blood pressure include isometric resistance exercise, aerobic exercise, resistance exer
reduces(isometric_resistance_exercise,blood_pressure).
reduces(aerobic_exercise,blood_pressure).
reduces(resistance_exercise,blood_pressure).
reduces(device_guided_breathing,blood_pressure).
% s174: A 2020 Cochrane review examined the impact of walking on blood pressure and heart rate in adults.
examined(cochrane_review_2020,walking,blood_pressure,adults).
examined(cochrane_review_2020,walking,heart_rate,adults).
% s175: The 2020 Cochrane review found that walking likely reduces systolic blood pressure, with consistent effects across different age groups and 
reduces(walking,systolic_blood_pressure) :- not -reduces(walking,systolic_blood_pressure).
consistent_effect(walking,age_groups).
consistent_effect(walking,both_sexes).
% s176: There was also some evidence that walking may lower diastolic blood pressure and heart rate.
{ lowers(walking,diastolic_blood_pressure) }.
{ lowers(walking,heart_rate) }.
% s177: Overall, the certainty of evidence in the 2020 Cochrane review on walking ranged from moderate to low, depending on the outcome and subgroup
certainty_of_evidence(cochrane_review_2020,walking,between_moderate_and_low).
depends_on(certainty_of_evidence,outcome).
depends_on(certainty_of_evidence,subgroup).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
safe(walking) :- not -safe(walking).
accessible(walking) :- not -accessible(walking).
{ effective_for(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ considered_add_on(stress_reduction_techniques,hypertension_treatment) }.
includes(stress_reduction_techniques,biofeedback).
includes(stress_reduction_techniques,transcendental_meditation).
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease,alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminders,blood_pressure_control) }.
needs_further_evaluation(self_monitoring).
needs_further_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
proportion(medication_classes,antihypertensive_medication,several).
used_for(antihypertensive_medication,hypertension).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line(thiazide_diuretics,hypertension).
first_line(calcium_channel_blockers,hypertension).
first_line(ace_inhibitors,hypertension).
first_line(arbs,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_antihypertensives) }.
{ used_in_combination(first_line_antihypertensives) }.
-recommended_together(ace_inhibitors,arbs).
{ minimizes(combination_therapy,counter_regulatory_mechanisms) }.
evidence(first_line_combination_therapy,not_strong_enough).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,blood_pressure_medication,target_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
-evidence(withdrawal_of_medication,effect_on_mortality,strong).
-evidence(withdrawal_of_medication,effect_on_myocardial_infarction,strong).
-evidence(withdrawal_of_medication,effect_on_stroke,strong).
recommended_because(considering_withdrawal,weak_evidence).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_effect_first_line,hypertension).
example_of(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
found_inferior(cochrane_review,beta_blockers,other_antihypertensives,preventing_cardiovascular_disease).
included_trials(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
evidence(antihypertensive_medication,children_with_hypertension,limited).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
evidence(antihypertensive_vs_placebo,children_with_hypertension,limited).
effect(antihypertensive_medication,blood_pressure,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces(higher_dose_antihypertensive,blood_pressure_further,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,blood_pressure_status(remains_above_target)).
prescribed_drugs(resistant_hypertension,antihypertensive_drug,at_least,3,drugs).
administered(resistant_hypertension,antihypertensive_drug,simultaneously).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
cause(nonadherence,resistant_hypertension,important).
defined_as(nonadherence,failing_to_take,prescribed_medication).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
required_for(drug_regimen_dose(optimal_or_best_tolerated),confirm_true_resistant_hypertension).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_verify(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_confirm(resistant_hypertension,adherence_to_therapy).
should_exclude(resistant_hypertension,secondary_causes_of_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(apparent_resistant_hypertension) :- not addressed(adherence_to_therapy); not addressed(secondary_causes_of_hypertension).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension,common).
secondary_cause(primary_aldosteronism,resistant_hypertension,common).
secondary_cause(renal_artery_stenosis,resistant_hypertension,common).
secondary_cause(pheochromocytoma,resistant_hypertension,rare).
secondary_cause(coarctation_of_aorta,resistant_hypertension,rare).
proportion(secondary_cause,resistant_hypertension,some).
common(secondary_cause,resistant_hypertension).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension_patients,primary_aldosteronism,1,5).
characteristic(primary_aldosteronism,treatable).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,autonomic_nervous_system_activity) }.
activity_level(autonomic_nervous_system,chronically_high).
known_as(autonomic_nervous_system_activity,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
under_study(baroreflex_electrical_therapy,lowering_blood_pressure,resistant_hypertension).
mechanism(baroreflex_electrical_therapy,stimulates_baroreflex).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_by_source(refractory_hypertension,elevated_blood_pressure_unmitigated).
prescribed_drugs(refractory_hypertension,antihypertensive_drug,at_least,5,drugs).
administered(refractory_hypertension,antihypertensive_drug,concurrently).
drug_classes(refractory_hypertension,different).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
sympathetic_nervous_system_activity(refractory_hypertension,increased) :- not -sympathetic_nervous_system_activity(refractory_hypertension,increased).
risk(refractory_hypertension,cardiovascular_disease,high) :- not -risk(refractory_hypertension,cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high) :- not -risk(refractory_hypertension,all_cause_mortality,high).
severity(cardiovascular_disease_risk,refractory_hypertension,more_severe).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
estimated_prevalence(hypertension,world_population,2024,33,percent).
ratio(hypertension,world_population,1,3).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
unaware_proportion(hypertension,44,percent).
proportion(people_with_hypertension,unaware_of_hypertension,almost_half).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,1990,650,million).
diagnosed_count(hypertension,2024,14,tenth_billion).
increased(diagnosed_count,1990,2024).
caused_by(increase_in_hypertension,rise_in_older_adults,mostly).
location(rise_in_older_adults,low_middle_income_countries).
% s207: Hypertension is slightly more frequent in men.
frequency(hypertension,men,slightly_more).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men,age(below,50,years),women,age(below,50,years)).
equal_prevalence(hypertension,men,women,age(above,50,years)).
% s209: In ages above 65 years, more women than men have hypertension.
more_frequent(hypertension,women,age(above,65,years),men,age(above,65,years)).
% s210: Hypertension becomes more common with age.
more_common_with(hypertension,age).
% s211: Hypertension is common in high, medium, and low-income countries.
common_in(hypertension,high_income_countries).
common_in(hypertension,medium_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
more_common_in(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
frequency_ratio(hypertension,diabetics,2,times).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
rate(hypertension,africa,2019,30,percent,both_sexes).
highest_rate(hypertension,africa,2019).
rate(hypertension,americas,2019,18,percent,both_sexes).
lowest_rate(hypertension,americas,2019).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension_rates,markedly).
rate(hypertension,peru_men,228,tenth_percent).
rate(hypertension,peru_women,184,tenth_percent).
lowest_country_rate(hypertension,peru).
rate(hypertension,paraguay_men,616,tenth_percent).
rate(hypertension,paraguay_women,509,tenth_percent).
highest_country_rate(hypertension,paraguay).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_treatment,united_states,1995,24,percent).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
estimated_prevalence(hypertension_or_treatment,united_states,2004,29,percent).
estimated_prevalence(hypertension_or_treatment,united_states,2017,32,percent).
count(hypertension,us_adults,2017,76,million).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
estimated_prevalence(hypertension,united_states,2017,46,percent).
reason_for_change(american_guidelines,hypertension_definition).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
prevalence(hypertension,african_american_adults,44,percent).
proportion(african_american_adults,highest_hypertension_rates,some).
rate_rank(african_american_adults,hypertension,among_highest).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_than(hypertension_rate(russians),hypertension_rate(black_americans)).
higher_than(hypertension_rate(eastern_europeans),hypertension_rate(black_americans)).
degree(higher_than,markedly).
argues(other_research,myopic_perspective).
subject_of(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
cause(differences_in_hypertension_rates,multifactorial).
under_study(differences_in_hypertension_rates).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(rate(hypertension,children_and_adolescents,united_states)).
period(increase,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(hypertension,childhood,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children_and_adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_cases_in_children,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
risk_factor(hypertension,premature_death,most_important_preventable).
% s227: Hypertension increases the risk of ischemic heart disease, stroke, peripheral vascular disease, and other cardiovascular diseases, including
increased_risk(hypertension,ischemic_heart_disease).
increased_risk(hypertension,stroke).
increased_risk(hypertension,peripheral_vascular_disease).
increased_risk(hypertension,heart_failure).
increased_risk(hypertension,aortic_aneurysm).
increased_risk(hypertension,diffuse_atherosclerosis).
increased_risk(hypertension,chronic_kidney_disease).
increased_risk(hypertension,atrial_fibrillation).
increased_risk(hypertension,cancer).
increased_risk(hypertension,leukemia).
increased_risk(hypertension,pulmonary_embolism).
increased_risk(hypertension,other_cardiovascular_disease).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_cardiovascular_understanding,work_of_william_harvey).
lifespan(william_harvey,1578,1657).
occupation(william_harvey,physician).
described(william_harvey,circulation_of_blood).
described_in(circulation_of_blood,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_published_measurement(blood_pressure,stephen_hales,1733).
occupation(stephen_hales,english_clergyman).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
came_into_its_own(hypertension,clinical_entity).
invented_in_year(cuff_sphygmomanometer,1896).
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
caused_by(hypertension_clinical_entity,cuff_sphygmomanometer_invention).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement,systolic_pressure,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
condition_of_sounds(korotkoff_sounds,sphygmomanometer_cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,measurement_of_systolic_pressure).
permitted(korotkoff_sounds_description,measurement_of_diastolic_pressure).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(hypertensive_crisis_like_symptoms,medieval_persian_medical_texts).
chapter(hypertensive_crisis_like_symptoms,fullness_disease).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(heaviness_in_head,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_to_touch,fullness_disease).
symptom(prominent_distended_tense_vessels,fullness_disease).
symptom(full_pulse,fullness_disease).
symptom(skin_distension,fullness_disease).
symptom(coloured_dense_urine,fullness_disease).
symptom(loss_of_appetite,fullness_disease).
symptom(weak_eyesight,fullness_disease).
symptom(impairment_of_thinking,fullness_disease).
symptom(yawning,fullness_disease).
symptom(drowsiness,fullness_disease).
symptom(vascular_rupture,fullness_disease).
symptom(hemorrhagic_stroke,fullness_disease).
% s238: Fullness disease was presumed to be due to an excessive amount of blood within the blood vessels.
presumed_cause(fullness_disease,excessive_blood_in_vessels).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_hypertension(thomas_young,1808).
described_hypertension(richard_bright,1836).
contribution(richard_bright,especially_important).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
without(elevated_blood_pressure,kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
valid_until(systolic_hypertension_definition,1990,decade).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_as_threshold(who_ish,1993,hypertension,systolic_blood_pressure(at_least,140,mmhg)).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,bloodletting).
historical_treatment(hard_pulse_disease,leeches).
used_to(bloodletting,reduce_quantity_of_blood).
used_to(leeches,reduce_quantity_of_blood).
% s244: Reducing the quantity of blood by bloodletting or the application of leeches was advocated by The Yellow Emperor of China, Cornelius Celsus,
advocated_by(bloodletting,yellow_emperor).
advocated_by(bloodletting,cornelius_celsus).
advocated_by(bloodletting,galen).
advocated_by(bloodletting,hippocrates).
advocated_by(leeches,yellow_emperor).
advocated_by(leeches,cornelius_celsus).
advocated_by(leeches,galen).
advocated_by(leeches,hippocrates).
% s245: The therapeutic approach for the treatment of hard pulse disease included lifestyle changes (staying away from anger and sexual intercourse)
treatment(hard_pulse_disease,avoid_anger).
treatment(hard_pulse_disease,avoid_sexual_intercourse).
treatment(hard_pulse_disease,avoid_wine).
treatment(hard_pulse_disease,avoid_meat).
treatment(hard_pulse_disease,avoid_pastries).
treatment(hard_pulse_disease,reduce_meal_volume).
treatment(hard_pulse_disease,low_energy_diet).
treatment(hard_pulse_disease,spinach).
treatment(hard_pulse_disease,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
used_in_period(strict_sodium_restriction,nineteenth_twentieth_centuries).
used_in_period(sympathectomy,nineteenth_twentieth_centuries).
used_in_period(pyrogen_therapy,nineteenth_twentieth_centuries).
side_effects(strict_sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example_of(rice_diet,strict_sodium_restriction).
defined_as(sympathectomy,surgical_ablation,sympathetic_nervous_system_parts).
defined_as(pyrogen_therapy,injection,fever_causing_substances).
mechanism(pyrogen_therapy,fever,indirectly_reducing_blood_pressure).
% s247: The first chemical for hypertension, sodium thiocyanate, was used in 1900 but had many side effects and was unpopular.
first_chemical_for_hypertension(sodium_thiocyanate).
used_in_year(sodium_thiocyanate,1900).
side_effects(sodium_thiocyanate,many).
popularity(sodium_thiocyanate,unpopular).
% s248: Several other agents were developed after the Second World War, the most popular and reasonably effective of which were tetramethylammonium 
developed_after(tetramethylammonium_chloride,second_world_war).
developed_after(hexamethonium,second_world_war).
developed_after(hydralazine,second_world_war).
developed_after(reserpine,second_world_war).
popular_and_reasonably_effective(tetramethylammonium_chloride).
popular_and_reasonably_effective(hexamethonium).
popular_and_reasonably_effective(hydralazine).
popular_and_reasonably_effective(reserpine).
derived_from(reserpine,rauvolfia_serpentina).
proportion(post_ww2_agents,several,several).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
major_breakthrough(first_oral_agents).
property(first_oral_agents,well_tolerated).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
instance_of(chlorothiazide,thiazide_diuretic).
first_of_class(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
instance_of(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as_antihypertensive(beta_blocker).
developed_as_antihypertensive(calcium_channel_blocker).
developed_as_antihypertensive(ace_inhibitor).
developed_as_antihypertensive(angiotensin_receptor_blocker).
developed_as_antihypertensive(renin_inhibitor).
developed_subsequently(antihypertensive_agents,after_chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_by(who,hypertension,leading_mortality_cause).
mortality_type(leading_mortality_cause,cardiovascular).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
umbrella_organization(world_hypertension_league,national_hypertension_societies).
member_count(world_hypertension_league,85,national_societies).
recognized_by(world_hypertension_league,unaware_proportion(hypertension,above,50,percent)).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated_in_year(whl_global_awareness_campaign,2005).
initiated_by(whl_global_awareness_campaign,world_hypertension_league).
reason_for(whl_global_awareness_campaign,unawareness_of_hypertension).
dedicated_date(world_hypertension_day,17,may,annually).
dedicated_by(world_hypertension_day,world_hypertension_league).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common(hypertension,chronic_medical_problem,prompting_primary_care_visits,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost_of_hypertension,american_heart_association).
cost(hypertension,direct_and_indirect,2010,766,tenth_billion_usd).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
proportion_aware(hypertension,united_states,80,percent).
proportion_takes_medication(hypertension,united_states,71,percent).
proportion_controlled_among_aware(hypertension,united_states,48,percent).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,inadequate_diagnosis) }.
{ hampered_by(hypertension_management,inadequate_treatment) }.
{ hampered_by(hypertension_management,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(health_care_providers,blood_pressure_control,many).
obstacle_example(blood_pressure_control,resistance_to_multiple_medications).
used_to(multiple_medications,reach_blood_pressure_goals).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
{ achievable(blood_pressure_goals) }.
reduces(lowering_blood_pressure,risk_of_death_stroke).
reduces(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
degree(reduces(lowering_blood_pressure),significantly).
reduces_risk(lowering_blood_pressure,death,heart_disease).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,patients_continuing_medication).
proportion(patients,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicated_by(hypertension_in_cats,systolic_blood_pressure(above,150,mmhg)).
first_line(amlodipine,hypertension_in_cats) :- not -first_line(amlodipine,hypertension_in_cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
defined_as(hypertensive_cat,systolic_blood_pressure(above,170,mmhg)).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ monitored(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_problem(cats,kidney_disease).
{ monitored(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_problem(cats,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between(normal_blood_pressure,dog_breeds,substantially).
diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed_if(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_inhibitors,hypertension_in_dogs) :- not -treats(renin_angiotensin_inhibitors,hypertension_in_dogs).
treats(calcium_channel_blockers,hypertension_in_dogs) :- not -treats(calcium_channel_blockers,hypertension_in_dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension) }.
