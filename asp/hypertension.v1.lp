% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
known_as(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has(hypertension).
% s1: High blood pressure usually does not cause symptoms itself.
-causes(high_blood_pressure,symptoms) :- not causes(high_blood_pressure,symptoms).
% s2: High blood pressure is, however, a major risk factor for stroke, coronary artery disease, heart failure, atrial fibrillation, peripheral art
major_risk_factor(high_blood_pressure,stroke).
major_risk_factor(high_blood_pressure,coronary_artery_disease).
major_risk_factor(high_blood_pressure,heart_failure).
major_risk_factor(high_blood_pressure,atrial_fibrillation).
major_risk_factor(high_blood_pressure,peripheral_arterial_disease).
major_risk_factor(high_blood_pressure,vision_loss).
major_risk_factor(high_blood_pressure,chronic_kidney_disease).
major_risk_factor(high_blood_pressure,dementia).
% s3: Hypertension is a major cause of premature death worldwide.
major_cause(hypertension,premature_death,worldwide).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(high_blood_pressure,primary_hypertension).
classified_as(high_blood_pressure,secondary_hypertension).
known_as(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_range(hypertension,primary_hypertension,90,95,percent).
definition(primary_hypertension,high_blood_pressure).
due_to(primary_hypertension,nonspecific_lifestyle_factors).
due_to(primary_hypertension,genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increases_risk(excess_dietary_salt,primary_hypertension).
increases_risk(excess_body_weight,primary_hypertension).
increases_risk(smoking,primary_hypertension).
increases_risk(physical_inactivity,primary_hypertension).
increases_risk(alcohol_use,primary_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_range(hypertension,secondary_hypertension,5,10,percent).
definition(secondary_hypertension,high_blood_pressure).
due_to(secondary_hypertension,identifiable_cause).
example_cause(chronic_kidney_disease,secondary_hypertension).
example_cause(renal_artery_narrowing,secondary_hypertension).
example_cause(endocrine_disorder,secondary_hypertension).
example_cause(birth_control_pill_use,secondary_hypertension).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
position(systolic_pressure,first_number).
position(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
normal_range(adults,systolic,0,119,mmhg).
normal_range(adults,diastolic,0,79,mmhg).
elevated_range(adults,systolic,120,129,mmhg).
elevated_below(adults,diastolic,80,mmhg).
threshold_at_or_above(adults,stage_1,130,80,mmhg).
threshold_at_or_above(adults,stage_2,140,90,mmhg).
persistent(resting_blood_pressure,high_blood_pressure).
threshold_at_or_above(high_blood_pressure,stage_1,130,80,mmHg).
% s10: Different blood pressure numbers apply to children.
different_numbers_apply(blood_pressure,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_monitoring,office_measurement).
duration(ambulatory_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
lowers(lifestyle_changes,blood_pressure).
lowers(medications,blood_pressure).
decreases_risk(lifestyle_changes,health_complications).
decreases_risk(medications,health_complications).
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(physical_exercise,blood_pressure).
lowers(decreased_salt_intake,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications) :- -sufficient(lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,90,percent).
max_medications(concurrent,3).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
definition(moderately_high_pressure,above_160_100_mmhg).
associated_with(blood_pressure_medications,improved_life_expectancy).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,pressure_130_80_to_160_100,unclear).
proportion(reviews,finding_benefit,some).
proportion(reviews,finding_unclear_benefit,others).
proportion(reviews,finding_no_benefit,others).
% s18: High blood pressure affects 33% of the population globally.
prevalence(high_blood_pressure,population_globally,33,percent).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
ratio(high_blood_pressure,unaware_of_condition,1,2).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
factor_in_deaths(high_blood_pressure,2019,19,percent).
deaths_in_year(high_blood_pressure,2019,10400000).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s22: Half of all people with hypertension are unaware that they have hypertension.
ratio(hypertension,unaware_of_condition,1,2).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,care_for_unrelated_problem) :- not -identified_during(hypertension,care_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(high_blood_pressure_patient,reports_headache,some).
proportion(high_blood_pressure_patient,reports_lightheadedness,some).
proportion(high_blood_pressure_patient,reports_vertigo,some).
proportion(high_blood_pressure_patient,reports_tinnitus,some).
proportion(high_blood_pressure_patient,reports_altered_vision,some).
proportion(high_blood_pressure_patient,reports_fainting,some).
definition(tinnitus,buzzing_in_ears).
definition(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headache,associated_anxiety) }.
{ related_to(lightheadedness,associated_anxiety) }.
{ related_to(vertigo,associated_anxiety) }.
{ related_to(tinnitus,associated_anxiety) }.
{ related_to(altered_vision,associated_anxiety) }.
{ related_to(fainting,associated_anxiety) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(long_standing_untreated_hypertension,organ_damage) }.
sign(organ_damage,optic_fundus_changes).
detected_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_roughly(hypertensive_retinopathy_severity,hypertension_duration).
correlates_roughly(hypertensive_retinopathy_severity,hypertension_severity).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ results_in(secondary_hypertension,specific_additional_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushing_syndrome,high_blood_pressure).
causes(cushing_syndrome,truncal_obesity) :- not -causes(cushing_syndrome,truncal_obesity).
causes(cushing_syndrome,glucose_intolerance) :- not -causes(cushing_syndrome,glucose_intolerance).
causes(cushing_syndrome,moon_face) :- not -causes(cushing_syndrome,moon_face).
causes(cushing_syndrome,buffalo_hump) :- not -causes(cushing_syndrome,buffalo_hump).
causes(cushing_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushing_syndrome,purple_abdominal_stretch_marks).
definition(buffalo_hump,fat_hump).
location(buffalo_hump,behind_neck).
location(buffalo_hump,behind_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
co_occurs(weight_loss,increased_appetite) :- not -co_occurs(weight_loss,increased_appetite).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
cause_of(renal_artery_stenosis,secondary_hypertension).
{ associated_with(renal_artery_stenosis,localized_abdominal_bruit) }.
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
location(abdominal_bruit,both_sides).
nature(abdominal_bruit,localized).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,lower_extremity_pressure_decreased) :- not -causes(coarctation_of_aorta,lower_extremity_pressure_decreased).
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episodes) }.
accompanied_by(abrupt_hypertension_episodes,headache).
accompanied_by(abrupt_hypertension_episodes,palpitations).
accompanied_by(abrupt_hypertension_episodes,pale_appearance).
accompanied_by(abrupt_hypertension_episodes,excessive_sweating).
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
hypertensive_crisis(P) :- systolic(P,S); S >= 180.
hypertensive_crisis(P) :- diastolic(P,D); D >= 120.
threshold(hypertensive_crisis,systolic,180,mmhg).
threshold(hypertensive_crisis,diastolic,120,mmhg).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
categorized_as(hypertensive_crisis,hypertensive_urgency).
categorized_as(hypertensive_crisis,hypertensive_emergency).
end_organ_damage(hypertensive_urgency,absent).
end_organ_damage(hypertensive_emergency,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medications,lower_blood_pressure_gradually) :- hypertensive_urgency_case.
duration_range(blood_pressure_lowering,hypertensive_urgency,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
organs_damaged(hypertensive_emergency,one_or_more).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
most_affected(hypertensive_emergency,brain).
most_affected(hypertensive_emergency,kidney).
most_affected(hypertensive_emergency,heart).
most_affected(hypertensive_emergency,lungs).
{ symptom(hypertensive_emergency,confusion) }.
{ symptom(hypertensive_emergency,drowsiness) }.
{ symptom(hypertensive_emergency,chest_pain) }.
{ symptom(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
used_to(rapid_reduction,stop_ongoing_organ_damage).
-evidence(rapid_reduction,randomized_controlled_trial).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence_range(hypertension,pregnancies,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
interval(blood_pressure_measurements,6,hours).
blood_pressure_above(blood_pressure_measurements,140,90,mmhg).
diagnostic_of(repeated_measurements,hypertension_in_pregnancy).
measurement_count(repeated_measurements,2).
interval(repeated_measurements,6,hours).
blood_pressure_above(repeated_measurements,140,90,mmHg).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(hypertension_in_pregnancy,preexisting_hypertension).
classified_as(hypertension_in_pregnancy,gestational_hypertension).
classified_as(hypertension_in_pregnancy,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(women_with_chronic_hypertension,premature_birth).
increased_risk(women_with_chronic_hypertension,low_birthweight).
increased_risk(women_with_chronic_hypertension,stillbirth).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
group(hypertensive_complicated_women).
group(normotensive_uncomplicated_women).
blood_pressure(hypertensive_complicated_women,high).
complications_in_pregnancy(hypertensive_complicated_women,yes).
blood_pressure(normotensive_uncomplicated_women,normal).
-complications_in_pregnancy(normotensive_uncomplicated_women,yes).
risk_multiplier(hypertensive_complicated_women,cardiovascular_disease,3).
compared_to(hypertensive_complicated_women,normotensive_uncomplicated_women).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,increased_blood_pressure).
characterised_by(pre_eclampsia,urine_protein).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
risk_multiplier(pre_eclampsia,perinatal_infant_death,2).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptom(pre_eclampsia,any_symptom) :- not symptom(pre_eclampsia,any_symptom).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
most_common_symptom(pre_eclampsia,headache).
most_common_symptom(pre_eclampsia,visual_disturbance).
most_common_symptom(pre_eclampsia,vomiting).
most_common_symptom(pre_eclampsia,stomach_pain).
most_common_symptom(pre_eclampsia,swelling).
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
definition(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
-present(urine_protein,gestational_hypertension).
definition(gestational_hypertension,new_onset_hypertension).
onset_period(gestational_hypertension,second_half_of_pregnancy).
-present_in(protein,urine_of_gestational_hypertension).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ improves(exercise,outcomes_in_pregnancy_hypertension) }.
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complications) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ associated_with(failure_to_thrive,hypertension_in_newborns) }.
{ associated_with(seizures,hypertension_in_newborns) }.
{ associated_with(irritability,hypertension_in_newborns) }.
{ associated_with(lack_of_energy,hypertension_in_newborns) }.
{ associated_with(breathing_difficulty,hypertension_in_newborns) }.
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
identified_variants(common_genetic_variants,blood_pressure,2000,more_than).
effect_size(common_genetic_variants,small).
identified_variants(rare_genetic_variants,blood_pressure,some,exist).
effect_size(rare_genetic_variants,large).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ via(dna_methylation,vascular_or_renal_function) }.
{ links(dna_methylation,sequence_variation) }.
{ affects(dna_methylation,blood_pressure) }.
{ mediated_by(dna_methylation,vascular_function) }.
{ mediated_by(dna_methylation,renal_function) }.
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_societies).
proportion(western_societies,substantial_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_lifestyle_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(reduced_dietary_salt,blood_pressure).
lowers(exercise_training,blood_pressure).
lowers(vegetarian_diet,blood_pressure).
lowers(increased_potassium_intake,blood_pressure).
lowers(calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
role_clarity(caffeine_consumption,blood_pressure,unclear).
role_clarity(vitamin_d_deficiency,blood_pressure,unclear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(average_blood_pressure_winter,average_blood_pressure_summer).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,hypertension).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure_drinking_water,hypertension).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure_drinking_water,hypertension)).
unknown(causal(air_pollution,hypertension)).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_blood_uric_acid,hypertension).
evidence_from(gout,hypertension,mendelian_randomization_studies).
evidence_from(gout,hypertension,clinical_trials).
evidence_from(elevated_blood_uric_acid,hypertension,mendelian_randomization_studies).
evidence_from(elevated_blood_uric_acid,hypertension,clinical_trials).
causal(gout,hypertension) :- not -causal(gout,hypertension).
causal(elevated_blood_uric_acid,hypertension) :- not -causal(elevated_blood_uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity) :- not -common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,elevated_blood_pressure).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,adult_essential_hypertension) }.
{ risk_factor(maternal_smoking,adult_essential_hypertension) }.
{ risk_factor(lack_of_breastfeeding,adult_essential_hypertension) }.
strength_of_relationship(early_life_events,adult_essential_hypertension,weak).
unclear(mechanisms_linking(early_life_events,adult_essential_hypertension)).
% s73: Secondary hypertension results from an identifiable cause.
results_from(secondary_hypertension,identifiable_cause).
% s74: Kidney disease is the most common secondary cause of hypertension.
most_common_cause(kidney_disease,secondary_hypertension).
% s75: Hypertension can also be caused by endocrine conditions, such as Cushing's syndrome, hyperthyroidism, hypothyroidism, acromegaly, Conn's syn
{ causes(cushings_syndrome,hypertension) }.
{ causes(hyperthyroidism,hypertension) }.
{ causes(hypothyroidism,hypertension) }.
{ causes(acromegaly,hypertension) }.
{ causes(conns_syndrome,hypertension) }.
{ causes(hyperaldosteronism,hypertension) }.
{ causes(renal_artery_stenosis,hypertension) }.
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
category(cushings_syndrome,endocrine_condition).
category(hyperthyroidism,endocrine_condition).
category(hypothyroidism,endocrine_condition).
category(acromegaly,endocrine_condition).
category(conns_syndrome,endocrine_condition).
category(hyperaldosteronism,endocrine_condition).
category(hyperparathyroidism,endocrine_condition).
category(pheochromocytoma,endocrine_condition).
cause_of(atherosclerosis,renal_artery_stenosis).
cause_of(fibromuscular_dysplasia,renal_artery_stenosis).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
cause_of(obesity,secondary_hypertension).
cause_of(sleep_apnea,secondary_hypertension).
cause_of(pregnancy,secondary_hypertension).
cause_of(coarctation_of_aorta,secondary_hypertension).
cause_of(excessive_liquorice_eating,secondary_hypertension).
cause_of(excessive_alcohol_drinking,secondary_hypertension).
cause_of(certain_prescription_medicines,secondary_hypertension).
cause_of(herbal_remedies,secondary_hypertension).
cause_of(stimulants,secondary_hypertension).
example_of(cocaine,stimulants).
example_of(methamphetamine,stimulants).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
published_in_year(alcohol_blood_pressure_review,2018).
increases(any_alcohol,blood_pressure,males).
increases_risk(over_two_drinks,hypertension,females).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
accounts_for(increased_peripheral_resistance,high_pressure,established_essential_hypertension) :- not -accounts_for(increased_peripheral_resistance,high_pressure,established_essential_hypertension).
cardiac_output(established_essential_hypertension,normal).
proportion(established_essential_hypertension_patient,increased_peripheral_resistance_cause,most).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
proportion(younger_prehypertension_patient,hyperkinetic_borderline_hypertension,some).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops_into(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output_trend(hyperkinetic_borderline_hypertension,falls_with_age).
peripheral_resistance_trend(hyperkinetic_borderline_hypertension,rises_with_age).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all_hypertension_patients(hyperkinetic_borderline_hypertension)).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable_to(increased_peripheral_resistance,structural_narrowing_small_arteries).
mainly_attributable_to(increased_peripheral_resistance,structural_narrowing_arterioles).
{ contributes_to(reduced_capillary_number,increased_peripheral_resistance) }.
{ contributes_to(reduced_capillary_density,increased_peripheral_resistance) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unclear(role_in(arteriolar_vasoconstriction,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,decreased_peripheral_venous_compliance).
{ increases(decreased_peripheral_venous_compliance,venous_return) }.
{ increases(decreased_peripheral_venous_compliance,cardiac_preload) }.
{ causes(decreased_peripheral_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor_for(high_heart_rate_variability,atrial_fibrillation,hypertension_patients).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
definition(pulse_pressure,difference_systolic_diastolic).
increased(pulse_pressure,older_people_with_hypertension) :- not -increased(pulse_pressure,older_people_with_hypertension).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(increased_pulse_pressure,abnormally_high_systolic_pressure) }.
{ diastolic_pressure(older_people_with_hypertension,normal) }.
{ diastolic_pressure(older_people_with_hypertension,low) }.
term(isolated_systolic_hypertension,high_systolic_pressure).
{ term(isolated_systolic_hypertension,normal_diastolic_pressure) }.
{ term(isolated_systolic_hypertension,low_diastolic_pressure) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(high_pulse_pressure,increased_arterial_stiffness).
accompanies(increased_arterial_stiffness,aging) :- not -accompanies(increased_arterial_stiffness,aging).
{ exacerbated_by(increased_arterial_stiffness,high_blood_pressure) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proportion(proposed_mechanisms,peripheral_resistance_rise_hypertension,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(sympathetic_nervous_system_abnormality,peripheral_resistance_rise).
proportion(evidence,kidney_or_sympathetic_mechanisms,most).
implicated_in(kidney_salt_handling_disturbance,hypertension).
implicated_in(kidney_water_handling_disturbance,hypertension).
implicated_in(intrarenal_renin_angiotensin_abnormality,kidney_salt_handling_disturbance).
implicated_in(intrarenal_renin_angiotensin_abnormality,kidney_water_handling_disturbance).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
-mutually_exclusive(kidney_salt_water_disturbance,sympathetic_nervous_system_abnormality).
contributes_to(kidney_salt_water_disturbance,essential_hypertension) :- not -contributes_to(kidney_salt_water_disturbance,essential_hypertension).
contributes_to(sympathetic_nervous_system_abnormality,essential_hypertension) :- not -contributes_to(sympathetic_nervous_system_abnormality,essential_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
{ contributes_to(endothelial_dysfunction,increased_peripheral_resistance) }.
{ contributes_to(vascular_inflammation,increased_peripheral_resistance) }.
{ contributes_to(endothelial_dysfunction,vascular_damage) }.
{ contributes_to(vascular_inflammation,vascular_damage) }.
% s93: Interleukin 17 has garnered interest for its role in increasing the production of several other immune system chemical signals thought to be
increases_production(interleukin_17,tumor_necrosis_factor_alpha).
increases_production(interleukin_17,interleukin_1).
increases_production(interleukin_17,interleukin_6).
increases_production(interleukin_17,interleukin_8).
involved_in(tumor_necrosis_factor_alpha,hypertension).
involved_in(interleukin_1,hypertension).
involved_in(interleukin_6,hypertension).
involved_in(interleukin_8,hypertension).
% s94: Excessive sodium or insufficient potassium in the diet leads to excessive intracellular sodium, which contracts vascular smooth muscle, rest
leads_to(excessive_dietary_sodium,excessive_intracellular_sodium).
leads_to(insufficient_dietary_potassium,excessive_intracellular_sodium).
contracts(excessive_intracellular_sodium,vascular_smooth_muscle).
restricts(vascular_smooth_muscle_contraction,blood_flow).
increases(vascular_smooth_muscle_contraction,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
form_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response_angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
percentage_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,elevated_bp_measurements,2,occasions).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for_diagnosis(hypertension,proper_measurement_technique).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement) :- not -common(improper_blood_pressure_measurement).
{ changes_reading(improper_blood_pressure_measurement,10,mmHg) }.
{ leads_to(improper_blood_pressure_measurement,misdiagnosis) }.
{ leads_to(improper_blood_pressure_measurement,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
proportion(correct_measurement_technique,steps,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sit_quietly,5,minutes).
followed_by(sit_quietly,fitted_cuff_application).
applied_to(fitted_cuff,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
should(seated_back_supported).
should(feet_flat_on_floor).
should(legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(talking_during_measurement).
should_avoid(moving_during_measurement).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
should(arm_supported,flat_surface).
should(arm_level,heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should(measure_in_quiet_room).
reason(measure_in_quiet_room,hear_korotkoff_sounds).
used_to(stethoscope,listen_brachial_artery).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
should(deflate_cuff_slowly,2,3,mmHg_per_second).
purpose(deflate_cuff_slowly,listen_korotkoff_sounds).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should(empty_bladder_before_measurement).
recommended_because(empty_bladder_before_measurement,full_bladder_raises_pressure).
increase_amount(full_bladder,systolic_pressure,15,mmhg).
increase_amount(full_bladder,diastolic_pressure,10,mmhg).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should(multiple_readings,2,at_least).
spacing(readings,1,2,minutes).
purpose(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_hypertension_diagnosis).
duration(ambulatory_blood_pressure_monitoring,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
especially_when(exception_applies,poor_organ_function).
exception(ambulatory_monitoring,very_high_pressure_readings).
especially(exception(ambulatory_monitoring,poor_organ_function)).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_blood_pressure_monitors,24,hours).
available(home_blood_pressure_machines).
led_to(importance_avoiding_misdiagnosis,protocol_change).
misdiagnosis_concern(white_coat_hypertension,diagnosis_protocols).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_alternative(united_kingdom,home_monitoring,7,days).
best_practice(united_kingdom,ambulatory_monitoring,after_raised_clinic_reading).
less_ideal_alternative(united_kingdom,home_monitoring,after_raised_clinic_reading).
duration(home_monitoring,7,days).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,measurement_outside_healthcare).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension,diagnosing_hypertension) }.
{ requires_consideration(noncompressibility_artery_syndrome,diagnosing_hypertension) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
blood_pressure_cuff_reading(pseudohypertension,abnormally_high).
intra_arterial_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
definition(orthostatic_hypertension,pressure_increase_on_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing_after_diagnosis(find_secondary_hypertension) }.
{ further_testing_after_diagnosis(identify_diabetes_comorbidity) }.
{ further_testing_after_diagnosis(identify_chronic_kidney_disease) }.
{ further_testing_after_diagnosis(identify_heart_muscle_thickening) }.
{ further_testing_after_diagnosis(cardiovascular_risk_stratification) }.
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(secondary_hypertension_in_children,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(essential_hypertension,adolescents).
more_common_in(essential_hypertension,adults).
risk_factor(obesity,essential_hypertension).
risk_factor(family_history_of_hypertension,essential_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment,complete_history).
should_include(initial_assessment,physical_examination).
% s122: The World Health Organization suggests the following initial tests for hypertension: serum electrolytes, serum creatinine, lipid panel, HbA1
suggests(who,initial_test,serum_electrolytes).
suggests(who,initial_test,serum_creatinine).
suggests(who,initial_test,lipid_panel).
suggests(who,initial_test,hba1c_or_fasting_glucose).
suggests(who,initial_test,urine_dipstick).
suggests(who,initial_test,electrocardiogram).
% s123: Serum creatinine is measured to assess for the presence of kidney disease, which can be either the cause or the result of hypertension.
used_to(serum_creatinine,assess_kidney_disease).
{ cause_of(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
provides(egfr,baseline_kidney_function).
{ used_to(egfr,monitor_drug_side_effects) }.
{ side_effect_on(antihypertensive_drugs,kidney_function) }.
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_to(urine_protein_test,secondary_indicator_kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_diabetes).
used_to(lipid_panel,identify_hyperlipidemia).
used_to(glucose_test,identify_diabetes).
used_to(glucose_test,identify_hyperlipidemia).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
example_of(heart_muscle_thickening,heart_strain_evidence).
example_of(silent_heart_attack,prior_minor_heart_disturbance).
used_to(electrocardiogram,check_heart_strain).
cause_of(high_blood_pressure,heart_strain).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstances_of_measurement,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure,different).
uses_thresholds(hypertension_guidelines,home_blood_pressure,different).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure,different).
synonym(office_blood_pressure,clinic_blood_pressure).
measured_by(home_blood_pressure,patient,at_home).
measured_by(ambulatory_blood_pressure,automated_device,24,hours).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence_range(hypertension,newborns,"0.2",3,percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
must_consider(gestational_age,normal_blood_pressure,newborn).
must_consider(postconceptional_age,normal_blood_pressure,newborn).
must_consider(birth_weight,normal_blood_pressure,newborn).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
defined_as(hypertension,elevated_blood_pressure,several_visits).
prevalence_range(hypertension,children_and_adolescents,1,5,percent).
associated_with(hypertension,long_term_ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,childhood).
occasions_at_least(hypertension,children,3).
percentile_adjusted_for(sex).
percentile_adjusted_for(age).
percentile_adjusted_for(height).
applies_to(systolic_or_diastolic,hypertension_definition,children).
hypertension_definition(children,average_blood_pressure,95,percentile).
defined_as(hypertension,high_average_bp,children).
measured_on_occasions(hypertension,children,3,or_more).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm(high_blood_pressure,repeated_visits,child_hypertension).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(same_criteria_as_adults,hypertension_diagnosis,adolescents).
proposed(same_criteria_as_adults,hypertension_classification,adolescents).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
proportion(non_hypertensive_people,disease_burden_high_bp,most).
experienced_by(disease_burden,non_hypertensive_people).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_consequences,high_blood_pressure).
required(population_strategies,reduce_need,antihypertensive_medication).
recommended_because(population_strategies,burden_in_non_hypertensive).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ comparable_effect(effective_lifestyle_modification,individual_antihypertensive_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_salt_intake,lowers_blood_pressure,considerable).
uncertain(reducing_salt_intake,reduces_mortality).
uncertain(reducing_salt_intake,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
observed_only_in(sodium_adverse_outcome_association,people_with_hypertension).
associated_with(sodium_intake_6_g_day,high_risk,death_or_cvd).
associated_with(sodium_intake_3_g_day,high_risk,death_or_cvd).
sodium_intake_above(people,6,g_per_day).
sodium_intake_above(people,3,g_per_day).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(sodium_reduction,wisdom).
sodium_intake_below(sodium_reduction,3,g_per_day).
because(questioned_sodium_reduction,no_rct_results).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,periodontitis_cvd_association).
associated_with(periodontitis,poor_cardiovascular_health).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
recommended_in_year(nhbpep,2004,bp_measurement,children_aged_3_plus).
frequency(bp_measurement,every_visit,at_least_once).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_hypertension,asymptomatic_children,benefit_harm_balance).
insufficient_evidence(screening_hypertension,asymptomatic_adolescents,benefit_harm_balance).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
screening_method(hypertension,office_blood_pressure_measurement).
recommends(uspstf,screening_hypertension,adults_18_plus).
screening_method(screening_hypertension,office_bp_measurement).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
published_in_year(review_on_diastolic_reduction,2003).
reduction(diastolic_blood_pressure,5,mmHg).
decreases_risk(diastolic_reduction,stroke,34,percent).
decreases_risk(diastolic_reduction,ischemic_heart_disease,21,percent).
decreases_risk(diastolic_reduction,dementia,unspecified,percent).
decreases_risk(diastolic_reduction,heart_failure,unspecified,percent).
decreases_risk(diastolic_reduction,cardiovascular_mortality,unspecified,percent).
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,bp_target,hypertension_treatment).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target_below(expert_groups,general_population,140,160,90,100,mmHg).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_prior_cvd).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
lower_target_threshold(140,90,mmHg).
found(cochrane_reviews,lower_target_outweighed,older_moderate_high_risk).
outweighed_by(benefit_lower_target,intervention_risk).
target_at_or_below(lower_target,140,90,mmHg).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_finding_lower_target,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommends_target_150_90,many).
target(older_adults_60_to_80,150,90,mmHg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,over_60,150,90,mmHg).
recommends_target(american_college_of_physicians,over_60,150,90,mmHg).
proportion(experts_in_these_groups,disagree,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
applies_to(recommend_lower_target,diabetes).
applies_to(recommend_lower_target,chronic_kidney_disease).
proportion(expert_groups,recommend_same_target,some).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(different_targets,high_risk_individuals).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,all_adults,140,90,mmHg).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
lifestyle_trial_duration(aha_2025,3,6,months).
recommends_medication(aha_2025,adults,130,80,mmHg,risk_7_5_plus).
recommends_medication(aha_2025,adults,130,80,mmHg,risk_below_7_5_persisting).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(dietary_changes,scientific_advisories).
recommended_in(physical_activity,scientific_advisories).
recommended_in(weight_loss,scientific_advisories).
because(no_evidence,lack_of_data).
-evidence(weight_loss_diets,effect_on_death,hypertension).
-evidence(weight_loss_diets,effect_on_complications,hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found_decrease(cochrane_systematic_review,body_weight).
found_decrease(cochrane_systematic_review,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication) :- hypertension_requires_immediate_medication.
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,11,other_diets,umbrella_review).
expansion(dash,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_in_year(clinical_guideline,2024,increased_dietary_fiber).
minimum_fiber(women_with_hypertension,28,g_per_day).
minimum_fiber(men_with_hypertension,38,g_per_day).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ lowers_risk(increased_dietary_potassium,hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
shortfall_nutrient(potassium).
stated_in_year(dgac,2015,potassium_under_consumed,united_states).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
because(potassium_avoidance,risk_of_high_potassium).
-recommended(potassium_supplements,ace_inhibitor_users).
-recommended(potassium_supplements,arb_users).
-recommended(potassium_enriched_salts,ace_inhibitor_users).
-recommended(potassium_enriched_salts,arb_users).
% s173: Physical exercise regimens which are shown to reduce blood pressure include isometric resistance exercise, aerobic exercise, resistance exer
reduces(isometric_resistance_exercise,blood_pressure).
reduces(aerobic_exercise,blood_pressure).
reduces(resistance_exercise,blood_pressure).
reduces(device_guided_breathing,blood_pressure).
% s174: A 2020 Cochrane review examined the impact of walking on blood pressure and heart rate in adults.
examined_in_year(cochrane_review,2020,walking,blood_pressure,adults).
examined_in_year(cochrane_review,2020,walking,heart_rate,adults).
% s175: The 2020 Cochrane review found that walking likely reduces systolic blood pressure, with consistent effects across different age groups and 
reduces(walking,systolic_blood_pressure) :- not -reduces(walking,systolic_blood_pressure).
consistent_effect(walking,age_groups).
consistent_effect(walking,both_sexes).
% s176: There was also some evidence that walking may lower diastolic blood pressure and heart rate.
{ lowers(walking,diastolic_blood_pressure) }.
{ lowers(walking,heart_rate) }.
% s177: Overall, the certainty of evidence in the 2020 Cochrane review on walking ranged from moderate to low, depending on the outcome and subgroup
certainty_of_evidence(cochrane_walking_review,moderate_to_low).
depends_on(certainty_of_evidence,outcome).
depends_on(certainty_of_evidence,subgroup).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
appears(walking,safe).
appears(walking,accessible).
{ effective_for(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ add_on_treatment(biofeedback,hypertension) }.
{ add_on_treatment(transcendental_meditation,hypertension) }.
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease_alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminders,blood_pressure_control) }.
needs_further_evaluation(self_monitoring).
needs_further_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
proportion(medication_classes,antihypertensive,several).
treats(antihypertensive_medication,hypertension).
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
insufficient_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,blood_pressure_medication) :- target_not_reached.
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
because(withdrawal_consideration,no_strong_evidence,mortality).
because(withdrawal_consideration,no_strong_evidence,myocardial_infarction).
because(withdrawal_consideration,no_strong_evidence,stroke).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_benefit_first_line).
example(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
inferior_in_preventing(beta_blockers,other_antihypertensives,cardiovascular_disease).
trials_in_review(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication,children_with_hypertension).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(antihypertensive_vs_placebo,children_with_hypertension).
effect_on_blood_pressure(antihypertensive_medication,children,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces(higher_dose_antihypertensive,blood_pressure_further).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
blood_pressure(resistant_hypertension,high).
remains_above_target(resistant_hypertension,blood_pressure).
despite_drugs(resistant_hypertension,antihypertensive_drug,3,or_more).
administered_simultaneously(antihypertensive_drug,resistant_hypertension).
mechanism_of_action(antihypertensive_drug,different).
definition(resistant_hypertension,high_blood_pressure).
remains_above(high_blood_pressure,target_level).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
important_cause(non_adherence,resistant_hypertension).
is_a(non_adherence,failure_to_take_medication).
manner(failure_to_take_medication,not_as_directed).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
required_to_confirm(drug_regimen,true_resistant_hypertension).
should_consist_of(drug_regimen,doses).
dose_level(drug_regimen,optimal_or_tolerated).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_be_verified_by(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
used_to_exclude(out_of_office_measurement,white_coat_effect).
example_of(ambulatory_monitoring,out_of_office_measurement).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_be_confirmed(adherence_to_therapy,resistant_hypertension).
should_be_excluded(secondary_causes,resistant_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(pseudoresistant_hypertension,unaddressed_factors).
proposed_term(apparent_resistant_hypertension,unaddressed_factors).
-addressed(unaddressed_factors,adherence_and_secondary_causes).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
{ common_secondary_cause(obstructive_sleep_apnea,resistant_hypertension) }.
{ common_secondary_cause(primary_aldosteronism,resistant_hypertension) }.
{ common_secondary_cause(renal_artery_stenosis,resistant_hypertension) }.
{ rare_secondary_cause(pheochromocytoma,resistant_hypertension) }.
{ rare_secondary_cause(coarctation_of_aorta,resistant_hypertension) }.
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,1,5).
upper_bound(ratio_primary_aldosteronism,as_many_as).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,autonomic_activity) }.
level(autonomic_activity,high).
duration(autonomic_activity,chronic,long).
known_as(result_of_autonomic_activity,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
under_study(baroreflex_electrical_therapy,lowering_blood_pressure).
mechanism(baroreflex_electrical_therapy,stimulate_baroreflex).
studied_in(baroreflex_electrical_therapy,resistant_hypertension).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_by_source(refractory_hypertension,elevated_blood_pressure_unmitigated).
unmitigated_by(refractory_hypertension,antihypertensive_agent,5,or_more).
agents_classes(antihypertensive_agent,different).
agents_concurrent(antihypertensive_agent,refractory_hypertension).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(sympathetic_nervous_system,refractory_hypertension,increased) :- not -activity(sympathetic_nervous_system,refractory_hypertension,increased).
risk(refractory_hypertension,severe_cardiovascular_disease,high) :- not -risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high) :- not -risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
estimated_ratio(hypertension,world_population,1,3,2024).
estimated_prevalence(hypertension,world_population,33,percent,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(hypertension_patients,unaware_of_hypertension,almost_half).
percentage(hypertension_patients,unaware_of_hypertension,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,1990,650,million).
diagnosed_count(hypertension,2024,"1.4",billion).
increased(diagnosed_count_2024,diagnosed_count_1990).
mostly_due_to(increase_in_hypertension,rise_in_older_adults).
location(rise_in_older_adults,low_income_countries).
location(rise_in_older_adults,middle_income_countries).
% s207: Hypertension is slightly more frequent in men.
frequency(hypertension,men,slightly_higher).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men_under_50,women_under_50).
same_prevalence(hypertension,men_above_50,women_above_50).
% s209: In ages above 65 years, more women than men have hypertension.
more_frequent(hypertension,women_above_65,men_above_65).
% s210: Hypertension becomes more common with age.
becomes_more_common(hypertension,with_age).
% s211: Hypertension is common in high, medium, and low-income countries.
common_in(hypertension,high_income_countries).
common_in(hypertension,medium_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
more_common_in(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
ratio_vs_nondiabetics(hypertension,diabetics,2).
approximately(ratio_vs_nondiabetics,twice).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
diagnosed_rate(hypertension,africa,30,percent,2019).
highest_rate_region(hypertension,africa,2019).
diagnosed_rate(hypertension,americas,18,percent,2019).
lowest_rate_region(hypertension,americas,2019).
applies_to_sexes(diagnosed_rate,both).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_markedly(hypertension_rate,within_regions).
rate(hypertension,peru,men,"22.8",percent,lowest).
rate(hypertension,peru,women,"18.4",percent,lowest).
rate(hypertension,paraguay,men,"61.6",percent,highest).
rate(hypertension,paraguay,women,"50.9",percent,highest).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_medication,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
estimated_prevalence(hypertension_or_medication,united_states,29,percent,2004).
estimated_prevalence(hypertension_or_medication,united_states,32,percent,2017).
count(hypertension,united_states_adults,76,million,2017).
increased(prevalence_2004,prevalence_1995).
increased(prevalence_2017,prevalence_2004).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,46,percent,2017).
reason_for_change(american_guidelines,definition_of_hypertension,2017).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
rate(hypertension,african_american_adults_us,44,percent).
among_highest_in_world(hypertension_rate,african_american_adults_us).
proportion(data_sources,african_american_highest_rate,some).
rate_rank(african_american_adults,hypertension,highest).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_than(hypertension_rate_russians,hypertension_rate_black_americans).
higher_than(hypertension_rate_eastern_europeans,hypertension_rate_black_americans).
markedly(higher_than_rates).
argues(other_research,myopic_perspective).
subject(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
cause(hypertension_rate_differences,multifactorial).
under_study(hypertension_rate_differences).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(high_blood_pressure_rate,children_and_adolescents,united_states,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
secondary_to_underlying_disorder(childhood_hypertension) :- not -secondary_to_underlying_disorder(childhood_hypertension).
more_often_secondary(childhood_hypertension,adult_hypertension).
particularly(childhood_hypertension,pre_adolescents).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children_and_adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_cases_children,primary_essential_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
most_important_preventable_risk_factor(hypertension,premature_death).
scope(hypertension_risk_factor,worldwide).
% s227: Hypertension increases the risk of ischemic heart disease, stroke, peripheral vascular disease, and other cardiovascular diseases, including
increases_risk(hypertension,ischemic_heart_disease).
increases_risk(hypertension,stroke).
increases_risk(hypertension,peripheral_vascular_disease).
increases_risk(hypertension,heart_failure).
increases_risk(hypertension,aortic_aneurysm).
increases_risk(hypertension,diffuse_atherosclerosis).
increases_risk(hypertension,chronic_kidney_disease).
increases_risk(hypertension,atrial_fibrillation).
increases_risk(hypertension,cancer).
increases_risk(hypertension,leukemia).
increases_risk(hypertension,pulmonary_embolism).
type_of(heart_failure,cardiovascular_disease).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment).
risk_factor(hypertension,dementia).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_cardiovascular_understanding,william_harvey).
profession(william_harvey,physician).
lifespan(william_harvey,1578,1657).
described(william_harvey,blood_circulation).
described_in_book(william_harvey,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_published_measurement(blood_pressure,stephen_hales).
identified_in_year(stephen_hales_measurement,1733).
profession(stephen_hales,english_clergyman).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
identified_in_year(cuff_sphygmomanometer,1896).
came_into_own(hypertension,clinical_entity).
because_of(hypertension_clinical_entity,cuff_sphygmomanometer).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement).
measures(cuff_sphygmomanometer,systolic_pressure).
setting(easy_measurement,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,blood_pressure_measurement).
identified_in_year(korotkoff_sounds_description,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
heard_when(korotkoff_sounds,cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted_measurement(korotkoff_sounds_description,systolic_pressure).
permitted_measurement(korotkoff_sounds_description,diastolic_pressure).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(hypertensive_crisis_like_symptoms,medieval_persian_medical_texts).
chapter(medieval_persian_medical_texts,fullness_disease).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(heaviness_in_head,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_to_touch,fullness_disease).
symptom(prominent_distended_tense_vessels,fullness_disease).
symptom(fullness_of_pulse,fullness_disease).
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
described_hypertension_as_disease(thomas_young,1808).
described_hypertension_as_disease(richard_bright,1836).
especially(richard_bright).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
condition(elevated_blood_pressure,no_kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
valid_until_decade(systolic_hypertension_definition,1990).
defined_as(systolic_hypertension,systolic_pressure_min,160,mmhg).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
threshold(hypertension,who_ish_guidelines,140,mmhg,1993).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,reducing_blood_quantity).
method(reducing_blood_quantity,bloodletting).
method(reducing_blood_quantity,leeches).
% s244: Reducing the quantity of blood by bloodletting or the application of leeches was advocated by The Yellow Emperor of China, Cornelius Celsus,
advocated_by(reducing_blood_quantity,yellow_emperor).
advocated_by(reducing_blood_quantity,cornelius_celsus).
advocated_by(reducing_blood_quantity,galen).
advocated_by(reducing_blood_quantity,hippocrates).
% s245: The therapeutic approach for the treatment of hard pulse disease included lifestyle changes (staying away from anger and sexual intercourse)
treatment_includes(hard_pulse_disease,lifestyle_changes).
avoid(hard_pulse_disease_patients,anger).
avoid(hard_pulse_disease_patients,sexual_intercourse).
treatment_includes(hard_pulse_disease,dietary_program).
avoid(hard_pulse_disease_patients,wine).
avoid(hard_pulse_disease_patients,meat).
avoid(hard_pulse_disease_patients,pastries).
reduce(hard_pulse_disease_patients,food_volume_per_meal).
maintain(hard_pulse_disease_patients,low_energy_diet).
use(hard_pulse_disease_patients,spinach).
use(hard_pulse_disease_patients,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
side_effects(strict_sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example_of(rice_diet,strict_sodium_restriction).
mechanism(pyrogen_therapy,indirectly_reduces_blood_pressure).
-available(effective_pharmacological_treatment,hypertension_19th_20th_century).
treatment_modality(hypertension,strict_sodium_restriction,century_19_20).
treatment_modality(hypertension,sympathectomy,century_19_20).
treatment_modality(hypertension,pyrogen_therapy,century_19_20).
definition(sympathectomy,surgical_ablation).
target(sympathectomy,sympathetic_nervous_system).
definition(pyrogen_therapy,injection_of_substances).
causes(injection_of_substances,fever).
% s247: The first chemical for hypertension, sodium thiocyanate, was used in 1900 but had many side effects and was unpopular.
first_chemical_for(sodium_thiocyanate,hypertension).
used_in_year(sodium_thiocyanate,1900).
side_effects(sodium_thiocyanate,many).
popularity(sodium_thiocyanate,unpopular).
% s248: Several other agents were developed after the Second World War, the most popular and reasonably effective of which were tetramethylammonium 
developed_after(tetramethylammonium_chloride,second_world_war).
developed_after(hexamethonium,second_world_war).
developed_after(hydralazine,second_world_war).
developed_after(reserpine,second_world_war).
proportion(agents_after_ww2,developed,several).
most_popular_and_reasonably_effective(tetramethylammonium_chloride).
most_popular_and_reasonably_effective(hexamethonium).
most_popular_and_reasonably_effective(hydralazine).
most_popular_and_reasonably_effective(reserpine).
derived_from(reserpine,rauvolfia_serpentina).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
major_breakthrough(first_oral_agents).
well_tolerated(first_oral_agents).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
type_of(chlorothiazide,thiazide_diuretic).
first_of_type(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
type_of(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as_antihypertensive(beta_blocker).
developed_as_antihypertensive(calcium_channel_blocker).
developed_as_antihypertensive(ace_inhibitor).
developed_as_antihypertensive(angiotensin_receptor_blocker).
developed_as_antihypertensive(renin_inhibitor).
developed_after(beta_blocker,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_as_leading_cause(who,hypertension,cardiovascular_mortality).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
umbrella_organization(world_hypertension_league,national_hypertension_societies).
count(national_hypertension_societies,world_hypertension_league,85).
recognized(world_hypertension_league,unaware_hypertensive_population).
proportion_above(hypertensive_population,unaware_of_condition,50,percent).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(world_hypertension_league,global_awareness_campaign,2005).
purpose(global_awareness_campaign,address_unawareness).
dedicated_date(world_hypertension_league,world_hypertension_day,17,may).
frequency(world_hypertension_day,yearly).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_reason(hypertension,primary_care_visits,chronic_medical_problem).
prompts_visits(hypertension,primary_health_care_provider,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_cost(american_heart_association,hypertension,2010,"76.6",billion_usd).
cost_includes(hypertension,direct_costs).
cost_includes(hypertension,indirect_costs).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
aware_of_condition(hypertension_patients,80,percent,united_states).
takes_medication(hypertension_patients,antihypertensive,71,percent,united_states).
adequately_controls(aware_hypertension_patients,hypertension,48,percent,united_states).
only(adequately_controls(aware_hypertension_patients,hypertension)).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampers(inadequate_diagnosis,hypertension_management) }.
{ hampers(inadequate_treatment,hypertension_management) }.
{ hampers(inadequate_control,hypertension_management) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(health_care_providers,blood_pressure_control).
proportion(obstacles,faced_by_providers,many).
obstacle_includes(blood_pressure_control,resistance_to_multiple_medications).
purpose(multiple_medications,reach_blood_pressure_goals).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(hypertension_patients,adhering_to_medical_schedules).
challenge(hypertension_patients,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
possible(achieving_blood_pressure_goals).
reduces_risk(lowering_blood_pressure,death_from_heart_disease).
reduces_risk(lowering_blood_pressure,death_from_stroke).
reduces_risk(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
degree(reduces_risk,lowering_blood_pressure,significant).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,hypertension_patients,continuing_medication).
proportion(hypertension_patients,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicates_hypertension(cats,systolic_blood_pressure_above,150,mmhg).
first_line_treatment(amlodipine,hypertension,cats) :- not -first_line_treatment(amlodipine,hypertension,cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
hypertensive(C) :- species(C,cat); systolic_blood_pressure_above(C,170,mmhg).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ needs_monitoring(C,systolic_blood_pressure_below,160,mmhg) } :- species(C,cat); has_problem(C,kidney_disease).
{ needs_monitoring(C,systolic_blood_pressure_below,160,mmhg) } :- species(C,cat); has_problem(C,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between(normal_blood_pressure,dog_breeds,substantially).
diagnosed(D,hypertension) :- species(D,dog); systolic_blood_pressure_above(D,160,mmhg); not -diagnosed(D,hypertension).
diagnosed(D,hypertension) :- species(D,dog); systolic_blood_pressure_above(D,160,mmhg); target_organ_damage(D); not -diagnosed(D,hypertension).
diagnosed(hypertension,dogs) :- systolic_blood_pressure_above(dogs,160,mmhg); target_organ_damage(dogs); not -diagnosed(hypertension,dogs).
particular_case(diagnosed(hypertension,dogs),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs) :- not -treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs).
treats(calcium_channel_blocker,hypertension_in_dogs) :- not -treats(calcium_channel_blocker,hypertension_in_dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension) }.
