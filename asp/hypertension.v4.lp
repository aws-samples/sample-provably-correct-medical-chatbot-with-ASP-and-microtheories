% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
synonym(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has(hypertension).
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
risk_level(hypertension,major).
% s3: Hypertension is a major cause of premature death worldwide.
major_cause_of(hypertension,premature_death).
cause_of(hypertension,premature_death,major).
scope(cause_of_premature_death,worldwide).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,essential_hypertension).
classified_as(hypertension,secondary_hypertension).
synonym(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_range(hypertension,essential_hypertension,90,95,percent).
defined_as(essential_hypertension,hypertension).
due_to(essential_hypertension,non_specific_lifestyle_factors).
due_to(essential_hypertension,genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increases_risk(excess_salt_intake,essential_hypertension).
increases_risk(excess_body_weight,essential_hypertension).
increases_risk(smoking,essential_hypertension).
increases_risk(physical_inactivity,essential_hypertension).
increases_risk(alcohol_use,essential_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_range(hypertension,secondary_hypertension,5,10,percent).
defined_as(secondary_hypertension,hypertension).
due_to(secondary_hypertension,identifiable_cause).
causes(chronic_kidney_disease,secondary_hypertension).
causes(renal_artery_stenosis,secondary_hypertension).
causes(endocrine_disorder,secondary_hypertension).
causes(birth_control_pill_use,secondary_hypertension).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
order(systolic_pressure,first_number).
order(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
category_threshold(adults,normal_blood_pressure,systolic,below,120,mmhg).
category_threshold(adults,normal_blood_pressure,diastolic,below,80,mmhg).
category_threshold(adults,elevated_blood_pressure,systolic,between,120,129,mmhg).
category_threshold(adults,elevated_blood_pressure,diastolic,below,80,mmhg).
category_threshold(adults,high_blood_pressure_stage_1,systolic,at_least,130,mmhg).
category_threshold(adults,high_blood_pressure_stage_1,diastolic,at_least,80,mmhg).
category_threshold(adults,high_blood_pressure_stage_2,systolic,at_least,140,mmhg).
category_threshold(adults,high_blood_pressure_stage_2,diastolic,at_least,90,mmhg).
condition(blood_pressure_measurement,at_rest).
condition(hypertension,persistent).
% s10: Different blood pressure numbers apply to children.
differs_for(blood_pressure_numbers,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_blood_pressure_monitoring,office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
more_accurate(ambulatory_blood_pressure_monitoring,office_measurement) :- not -more_accurate(ambulatory_blood_pressure_monitoring,office_measurement).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
lowers(lifestyle_changes,blood_pressure).
lowers(medications,blood_pressure).
decreases_risk(lifestyle_changes,health_complications).
decreases_risk(medications,health_complications).
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise,blood_pressure).
lowers(reducing_salt_intake,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications,hypertension) :- insufficient(lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,"90",percent).
number_of_drugs(blood_pressure_medications,at_most,3).
{ controls(blood_pressure_medications,blood_pressure,"90",percent) }.
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
defined_as(moderately_high_blood_pressure,above,160,100,mmhg).
associated_with(blood_pressure_medications,improved_life_expectancy,moderately_high_blood_pressure).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure_range(between,130,160,mmhg),less_clear).
proportion(reviews,find_benefit,some).
finding(reviews,treatment_benefit,unclear).
proportion(reviews,finding_unclear_benefit,some).
finding(reviews,treatment_benefit,none).
proportion(reviews,finding_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,world_population,33,percent).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
believed_factor_in(hypertension,deaths,19,percent,year_2019).
deaths_count(hypertension,"10.4",million,year_2019).
% s21: Hypertension is rarely accompanied by symptoms.
-accompanied_by(hypertension,symptoms) :- not accompanied_by(hypertension,symptoms).
% s22: Half of all people with hypertension are unaware that they have hypertension.
proportion(hypertensive_people,unaware_of_hypertension,half).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,care_for_unrelated_problem) :- not -identified_during(hypertension,care_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(hypertensive_people,report_headache,some).
proportion(hypertensive_people,report_lightheadedness,some).
proportion(hypertensive_people,report_vertigo,some).
proportion(hypertensive_people,report_tinnitus,some).
proportion(hypertensive_people,report_altered_vision,some).
proportion(hypertensive_people,report_fainting,some).
description(tinnitus,buzzing_in_ears).
description(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headache,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting,anxiety) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(long_standing_untreated_hypertension,organ_damage) }.
sign(organ_damage,optic_fundus_changes).
seen_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_with(hypertensive_retinopathy_severity,hypertension_duration).
correlates_with(hypertensive_retinopathy_severity,hypertension_severity).
correlation_strength(hypertensive_retinopathy_severity,rough).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
is_a(chronic_kidney_disease,organ_damage).
is_a(heart_muscle_thickening,organ_damage).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,specific_additional_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushing_syndrome,hypertension).
causes(cushing_syndrome,truncal_obesity) :- not -causes(cushing_syndrome,truncal_obesity).
causes(cushing_syndrome,glucose_intolerance) :- not -causes(cushing_syndrome,glucose_intolerance).
causes(cushing_syndrome,moon_face) :- not -causes(cushing_syndrome,moon_face).
causes(cushing_syndrome,buffalo_hump) :- not -causes(cushing_syndrome,buffalo_hump).
causes(cushing_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushing_syndrome,purple_abdominal_stretch_marks).
description(buffalo_hump,fat_hump).
location(buffalo_hump,behind_neck).
location(buffalo_hump,behind_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
causes(hyperthyroidism,increased_appetite) :- not -causes(hyperthyroidism,increased_appetite).
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
{ associated_with(renal_artery_stenosis,abdominal_bruit) }.
location(abdominal_bruit,both_sides).
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,lower_extremity_blood_pressure,decreased) :- not -causes(coarctation_of_aorta,lower_extremity_blood_pressure,decreased).
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episodes) }.
accompanied_by(abrupt_hypertension_episodes,headache).
accompanied_by(abrupt_hypertension_episodes,palpitations).
accompanied_by(abrupt_hypertension_episodes,pale_appearance).
accompanied_by(abrupt_hypertension_episodes,sweating_excessive).
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
defined_as(hypertensive_crisis,systolic,at_least,180,mmhg).
defined_as(hypertensive_crisis,diastolic,at_least,120,mmhg).
blood_pressure(hypertensive_crisis,severely_elevated).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
category_of(hypertensive_urgency,hypertensive_crisis).
category_of(hypertensive_emergency,hypertensive_crisis).
end_organ_damage(hypertensive_urgency,absent).
end_organ_damage(hypertensive_emergency,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medications,lower_blood_pressure_gradually) :- case(hypertensive_urgency).
duration(blood_pressure_lowering,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
most_affected(hypertensive_emergency,brain).
most_affected(hypertensive_emergency,kidney).
most_affected(hypertensive_emergency,heart).
most_affected(hypertensive_emergency,lungs).
{ produces(hypertensive_emergency,confusion) }.
{ produces(hypertensive_emergency,drowsiness) }.
{ produces(hypertensive_emergency,chest_pain) }.
{ produces(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
used_to(rapid_reduction,stop_organ_damage).
-evidence(rapid_reduction,randomized_controlled_trials).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancies,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure_measurements,pregnancy_hypertension,above,140,90,mmhg).
number_of_measurements(pregnancy_hypertension,2).
interval(blood_pressure_measurements,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(women_with_chronic_hypertension,premature_birth).
increased_risk(women_with_chronic_hypertension,low_birth_weight).
increased_risk(women_with_chronic_hypertension,stillbirth).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
group(hypertensive_complicated).
group(normotensive_uncomplicated).
risk_ratio(hypertensive_complicated,cardiovascular_disease,3,normotensive_uncomplicated).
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
-symptom(pre_eclampsia) :- not symptom(pre_eclampsia).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
most_common_symptom(pre_eclampsia,headache).
most_common_symptom(pre_eclampsia,visual_disturbance).
most_common_symptom(pre_eclampsia,vomiting).
most_common_symptom(pre_eclampsia,stomach_pain).
most_common_symptom(pre_eclampsia,swelling).
description(visual_disturbance,flashing_lights) :- not -description(visual_disturbance,flashing_lights).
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
description(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
defined_as(gestational_hypertension,new_onset_hypertension).
occurs_in(gestational_hypertension,second_half_of_pregnancy).
-urine_protein(gestational_hypertension).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ improves(exercise,hypertension_outcomes_in_pregnancy) }.
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complications) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ associated_with(failure_to_thrive,hypertension_in_newborns) }.
{ associated_with(seizures,hypertension_in_newborns) }.
{ associated_with(irritability,hypertension_in_newborns) }.
{ associated_with(lack_of_energy,hypertension_in_newborns) }.
{ associated_with(breathing_difficulty,hypertension_in_newborns) }.
% s56: In older infants and children, hypertension can cause headache, unexplained irritability, fatigue, failure to thrive, blurred vision, nosebl
{ causes(hypertension_in_children,headache) }.
{ causes(hypertension_in_children,unexplained_irritability) }.
{ causes(hypertension_in_children,fatigue) }.
{ causes(hypertension_in_children,failure_to_thrive) }.
{ causes(hypertension_in_children,blurred_vision) }.
{ causes(hypertension_in_children,nosebleeds) }.
{ causes(hypertension_in_children,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
results_from(essential_hypertension,gene_environment_interaction).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
genetic_variants_identified(common,blood_pressure,above,2000,small_effect).
proportion(genetic_variants,rare_with_large_effect,some).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ mediated_by(dna_methylation_link,vascular_function) }.
{ mediated_by(dna_methylation_link,renal_function) }.
evidence(dna_methylation_cpg_sites,links_sequence_variation).
linked_to(sequence_variation,blood_pressure).
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_lifestyle_societies).
proportion(western_lifestyle_societies,substantial_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diet,blood_pressure).
lowers(increasing_dietary_potassium,blood_pressure).
lowers(calcium_supplementation_high,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
role_clarity(caffeine_consumption,blood_pressure,less_clear).
role_clarity(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(average_blood_pressure,average_blood_pressure,winter,summer).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,blood_pressure_high).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure_via_water,blood_pressure_elevated).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure_via_water,hypertension)).
unknown(causal(air_pollution,hypertension)).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_uric_acid,hypertension).
evidence_for(mendelian_randomization_studies,causal(gout,hypertension)).
evidence_for(clinical_trials,causal(gout,hypertension)).
evidence_for(mendelian_randomization_studies,causal(elevated_uric_acid,hypertension)).
evidence_for(clinical_trials,causal(elevated_uric_acid,hypertension)).
likely(causal(gout,hypertension)).
likely(causal(elevated_uric_acid,hypertension)).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity) :- not -common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,elevated_uric_acid) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,blood_pressure_elevated).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,essential_hypertension) }.
{ risk_factor(maternal_smoking,essential_hypertension) }.
{ risk_factor(lack_of_breastfeeding,essential_hypertension) }.
strength(relationship,early_life_events,essential_hypertension,weak).
unclear(mechanism,early_life_events,essential_hypertension).
% s74: Kidney disease is the most common secondary cause of hypertension.
most_common_cause(kidney_disease,secondary_hypertension).
% s75: Hypertension can also be caused by endocrine conditions, such as Cushing's syndrome, hyperthyroidism, hypothyroidism, acromegaly, Conn's syn
{ causes(cushing_syndrome,hypertension) }.
{ causes(hyperthyroidism,hypertension) }.
{ causes(hypothyroidism,hypertension) }.
{ causes(acromegaly,hypertension) }.
{ causes(conn_syndrome,hypertension) }.
{ causes(hyperaldosteronism,hypertension) }.
{ causes(renal_artery_stenosis,hypertension) }.
causes(atherosclerosis,renal_artery_stenosis).
causes(fibromuscular_dysplasia,renal_artery_stenosis).
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
type_of(cushing_syndrome,endocrine_condition).
type_of(hyperthyroidism,endocrine_condition).
type_of(hypothyroidism,endocrine_condition).
type_of(acromegaly,endocrine_condition).
type_of(conn_syndrome,endocrine_condition).
type_of(hyperaldosteronism,endocrine_condition).
type_of(hyperparathyroidism,endocrine_condition).
type_of(pheochromocytoma,endocrine_condition).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(liquorice_eating,secondary_hypertension).
causes(alcohol_drinking,secondary_hypertension).
causes(prescription_medicine,secondary_hypertension).
causes(herbal_remedy,secondary_hypertension).
causes(stimulant,secondary_hypertension).
excessive(liquorice_eating).
excessive(alcohol_drinking).
type_of(cocaine,stimulant).
type_of(methamphetamine,stimulant).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
finding(review_2018,increases(alcohol_intake,blood_pressure,males)).
finding(review_2018,increases(alcohol_intake,risk,females,drinks(above,2,daily))).
identified_in_year(review_2018,2018).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
accounts_for(total_peripheral_resistance,high_pressure,essential_hypertension).
cardiac_output(essential_hypertension,normal).
blood_flow_resistance(essential_hypertension,increased).
proportion(essential_hypertension_patient,pressure_cause_resistance,most).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence(hyperkinetic_borderline_hypertension,cardiac_output,high).
evidence(hyperkinetic_borderline_hypertension,heart_rate,elevated).
evidence(hyperkinetic_borderline_hypertension,peripheral_resistance,normal).
proportion(young_prehypertension_patient,hyperkinetic_borderline_hypertension,some).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops_in_later_life(hyperkinetic_borderline_hypertension,essential_hypertension) }.
decreases_with_age(cardiac_output,hyperkinetic_borderline_hypertension).
increases_with_age(peripheral_resistance,hyperkinetic_borderline_hypertension).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all_patients,hypertension_pattern).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable_to(peripheral_resistance_increase,small_artery_narrowing,established_hypertension).
{ contributes_to(capillary_reduction,peripheral_resistance_increase) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unclear(role_of(arteriolar_vasoconstriction,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,peripheral_venous_compliance_decreased).
{ increases(peripheral_venous_compliance_decreased,venous_return) }.
{ increases(peripheral_venous_compliance_decreased,cardiac_preload) }.
{ causes(peripheral_venous_compliance_decreased,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor(heart_rate_variability_high,atrial_fibrillation,hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
definition(pulse_pressure,difference_systolic_diastolic_pressure).
increased(pulse_pressure,older_people_with_hypertension) :- not -increased(pulse_pressure,older_people_with_hypertension).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(pulse_pressure_increased,systolic_pressure_high) }.
{ diastolic_pressure(older_people_with_hypertension,normal) }.
{ diastolic_pressure(older_people_with_hypertension,low) }.
term_for(isolated_systolic_hypertension,systolic_high_diastolic_variable).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(pulse_pressure_increased,arterial_stiffness_increased,elderly_hypertension).
accompanies(arterial_stiffness_increased,aging) :- not -accompanies(arterial_stiffness_increased,aging).
{ exacerbated_by(arterial_stiffness_increased,blood_pressure_high) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proposed_mechanisms(peripheral_resistance_rise,hypertension,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicates(intrarenal_renin_angiotensin_abnormality,peripheral_resistance_rise).
implicates(sympathetic_abnormality,peripheral_resistance_rise).
proportion(evidence,implicates_kidney_or_sympathetic,most).
implicates(kidney_salt_handling,hypertension).
implicates(kidney_water_handling,hypertension).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
-mutually_exclusive(kidney_salt_water_disturbance,sympathetic_abnormality).
contributes_to(kidney_salt_water_disturbance,essential_hypertension) :- not -contributes_to(kidney_salt_water_disturbance,essential_hypertension).
contributes_to(sympathetic_abnormality,essential_hypertension) :- not -contributes_to(sympathetic_abnormality,essential_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
suggested(contributes_to(endothelial_dysfunction,peripheral_resistance_increase)).
suggested(contributes_to(vascular_inflammation,peripheral_resistance_increase)).
suggested(contributes_to(endothelial_dysfunction,vascular_damage)).
suggested(contributes_to(vascular_inflammation,vascular_damage)).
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
leads_to(excess_salt_intake,intracellular_sodium_excessive).
leads_to(potassium_intake_insufficient,intracellular_sodium_excessive).
contracts(intracellular_sodium_excessive,vascular_smooth_muscle).
restricts(vascular_smooth_muscle_contraction,blood_flow).
increases(vascular_smooth_muscle_contraction,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
type_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response,angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
proportion_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_by(hypertension,persistently_high_pressure).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,blood_pressure_elevated_measurement,occasions(at_least,2)).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for(proper_bp_technique,accurate_diagnosis).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(blood_pressure_measurement_improper) :- not -common(blood_pressure_measurement_improper).
changes_reading(blood_pressure_measurement_improper,mmhg_change(at_most,10,mmhg)).
{ leads_to(blood_pressure_measurement_improper,misdiagnosis) }.
{ leads_to(blood_pressure_measurement_improper,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
proportion(measurement_technique_steps,correct_technique,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly,duration(at_least,5,minutes)).
requires(blood_pressure_measurement,cuff_properly_fitted,true).
followed_by(sitting_quietly,cuff_application).
applied_to(blood_pressure_cuff,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
should(seated_with_back_supported).
should(feet_flat_on_floor).
should(legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should(avoid_talking_during_measurement).
should(avoid_moving_during_measurement).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
should(arm_support_flat_surface).
position(measured_arm,heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should(measure_in_quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
used_to(stethoscope_on_brachial_artery,hear_korotkoff_sounds).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
should(cuff_deflation_rate(between,2,3,mmhg_per_second)).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should(empty_bladder_before_measurement).
recommended_because(empty_bladder_before_measurement,full_bladder_increases_pressure).
increases(full_bladder,blood_pressure,systolic(at_most,15,mmhg),diastolic(at_most,10,mmhg)).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should(multiple_readings(at_least,2)).
spaced_apart(readings,between,1,2,minutes).
used_to(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_hypertension_diagnosis).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
especially_when(exception_applies,poor_organ_function).
exception(most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_diagnosis),very_high_readings).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
led_to(avoiding_white_coat_misdiagnosis,protocol_change).
because_of(protocol_change,ambulatory_monitor_availability).
because_of(protocol_change,home_machine_availability).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_alternative(united_kingdom,home_blood_pressure_monitoring,duration(7,days)).
best_practice(united_kingdom,single_raised_reading,ambulatory_blood_pressure_monitoring).
less_ideal(united_kingdom,single_raised_reading,home_blood_pressure_monitoring).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,measurement_outside_clinic).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension,hypertension_diagnosis) }.
{ requires_consideration(noncompressibility_artery_syndrome,hypertension_diagnosis) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
causes(arterial_calcification,blood_pressure_cuff_reading,abnormally_high).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
definition(orthostatic_hypertension,pressure_rise_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
type_of(diabetes,comorbidity).
type_of(chronic_kidney_disease,hypertension_organ_damage).
type_of(heart_muscle_thickening,hypertension_organ_damage).
{ further_testing(after_diagnosis,find_secondary_hypertension) }.
{ further_testing(after_diagnosis,identify_diabetes) }.
{ further_testing(after_diagnosis,identify_kidney_disease) }.
{ further_testing(after_diagnosis,identify_heart_thickening) }.
{ further_testing(after_diagnosis,risk_stratification) }.
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(preadolescent_secondary_hypertension,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(essential_hypertension,adolescents).
more_common_in(essential_hypertension,adults).
risk_factor(obesity,essential_hypertension).
risk_factor(family_history_of_hypertension,essential_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment_after_diagnosis,complete_history).
should_include(initial_assessment_after_diagnosis,physical_examination).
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
provides(egfr,baseline_kidney_function).
used_to(egfr,monitor_kidney_drug_effects).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_to(urine_protein_test,indicate_kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_diabetes).
used_to(lipid_panel,identify_hyperlipidemia).
used_to(glucose_test,identify_diabetes).
used_to(glucose_test,identify_hyperlipidemia).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
used_to(electrocardiogram,detect_heart_muscle_thickening).
example_of(silent_heart_attack,prior_minor_heart_disturbance).
used_to(electrocardiogram,check_heart_strain).
used_to(electrocardiogram,detect_prior_disturbance).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstances_of_measurement,blood_pressure_measurement) }.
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
prevalence_range(hypertension,newborns,"0.2",3,percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
needed_to_assess(gestational_age,normal_blood_pressure,newborns).
needed_to_assess(postconceptional_age,normal_blood_pressure,newborns).
needed_to_assess(birth_weight,normal_blood_pressure,newborns).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
proportion(children_and_adolescents,hypertension,several).
prevalence_range(hypertension,children_and_adolescents,1,5,percent).
defined_as(hypertension,elevated_blood_pressure).
measured_over(hypertension,visits).
associated_with(hypertension,long_term_risk).
risk_type(long_term_risk,ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
rises_with(blood_pressure,age,childhood).
occasions(hypertension_diagnosis,children,at_least,3).
adjusted_for(blood_pressure_percentile,sex).
adjusted_for(blood_pressure_percentile,age).
adjusted_for(blood_pressure_percentile,height).
defined_as(hypertension,average_blood_pressure,children).
threshold_percentile(hypertension,children,average_blood_pressure,at_least,95,percentile).
appropriate_for(percentile_threshold,sex).
appropriate_for(percentile_threshold,age).
appropriate_for(percentile_threshold,height).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_be_confirmed(hypertension,repeated_visits,children).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(same_criteria_as_adults,adolescents).
applies_to(same_criteria_as_adults,hypertension_diagnosis).
applies_to(same_criteria_as_adults,hypertension_classification).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
burden_experienced_by(hypertension,unlabeled_people).
proportion(high_blood_pressure_burden,experienced_by_unlabeled,most).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_consequences).
consequences_of(reduce_consequences,hypertension).
required(population_strategies,reduce_medication_need).
need_for(reduce_medication_need,antihypertensive_medication).
consequence_of(population_strategies,burden_unlabeled).
burden_of(burden_unlabeled,hypertension).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_for(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ as_effective_as(lifestyle_changes,single_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_salt_intake,lowers_blood_pressure,considerable).
uncertain(reducing_salt_intake,reduces_mortality).
uncertain(reducing_salt_intake,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death).
associated_with(sodium_intake(at_least,6,g,daily),high_risk,major_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death).
associated_with(sodium_intake(above,3,g,daily),high_risk,major_cardiovascular_disease).
observed_only_in(high_sodium_association,people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake(below,3,g,daily)).
absent(randomized_controlled_trial_results,sodium_reduction).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,periodontitis).
associated_with(periodontitis,cardiovascular_health_status,poor).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
frequency(blood_pressure_measurement,at_least_once,every_health_care_visit).
recommended_in_year(nhbpep,2004).
recommends(nhbpep,blood_pressure_measurement,children,age(at_least,3,years)).
frequency(blood_pressure_measurement,at_least,1,per_health_care_visit).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_for_hypertension,children,balance_benefits_harms).
insufficient_evidence(screening_for_hypertension,adolescents,balance_benefits_harms).
symptom_status(children,no_symptoms).
symptom_status(adolescents,no_symptoms).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends(uspstf,screening_for_hypertension,adults,age(at_least,18,years)).
screening_method(screening_for_hypertension,office_blood_pressure).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
source_year(review,2003).
reduces_risk(diastolic_blood_pressure_reduction(at_least,5,mmhg),stroke,34,percent).
reduces_risk(diastolic_blood_pressure_reduction(at_least,5,mmhg),ischemic_heart_disease,21,percent).
{ reduces_risk(diastolic_blood_pressure_reduction(at_least,5,mmhg),dementia,unspecified,percent) }.
{ reduces_risk(diastolic_blood_pressure_reduction(at_least,5,mmhg),heart_failure,unspecified,percent) }.
{ reduces_risk(diastolic_blood_pressure_reduction(at_least,5,mmhg),cardiovascular_mortality,unspecified,percent) }.
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target,treated_hypertension).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,below,140,160,90,100,mmhg).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_prior_cvd).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
found(cochrane_reviews,benefits_outweighed_by_risk,older_individuals).
cardiovascular_risk(older_individuals,moderate_to_high).
target(lower_than_standard,at_most,140,90,mmhg).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_findings,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommends_150_90_target,many).
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
proportion(experts_in_groups,disagree_with_recommendation,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
applies_to(recommend_lower_target,diabetes).
applies_to(recommend_lower_target,chronic_kidney_disease).
proportion(expert_groups,recommend_same_target,some).
same_as(recommend_same_target,general_population).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(different_targets_high_risk).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends(aha_2025,medication,adults,blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends(aha_2025,medication,adults,blood_pressure(at_least,130,80,mmhg)).
recommends(aha_2025,medication,adults_low_risk,blood_pressure(at_least,130,80,mmhg)).
condition_risk(aha_2025_recommendation,cardiovascular_disease,10,years,at_least,"7.5",percent).
condition_risk(aha_2025_low_risk_recommendation,cardiovascular_disease,10,years,below,"7.5",percent).
condition(aha_2025_low_risk_recommendation,blood_pressure_remains_above).
blood_pressure_threshold(aha_2025_low_risk_recommendation,130,80,mmhg).
after_lifestyle_modification(aha_2025_low_risk_recommendation,between,3,6,months).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_changes,scientific_advisories).
-evidence(weight_loss_diets,effect_on_death,hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,hypertension).
reason(no_evidence,lack_of_data).
-evidence(weight_loss_diets,long_term_complications,hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found(cochrane_systematic_review,decrease_in_body_weight).
found(cochrane_systematic_review,decrease_in_blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication) :- not -similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication) :- justifies_immediate_medication(hypertension).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11).
source(best_among_dash,umbrella_review).
stands_for(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_in_year(clinical_guideline,2024).
recommends(clinical_guideline,fiber_intake(at_least,28,g,daily),women,hypertension).
recommends(clinical_guideline,fiber_intake(at_least,38,g,daily),men,hypertension).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ reduces_risk(increasing_dietary_potassium,hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_in_year(dgac,2015).
shortfall_nutrient(potassium,united_states).
under_consumed(potassium,united_states).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
recommended_because(avoid_potassium_supplements,risk_of_high_potassium).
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
certainty_of_evidence(cochrane_review_2020,walking,moderate_to_low).
depends_on(certainty_of_evidence,outcome).
depends_on(certainty_of_evidence,subgroup).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
safe(walking) :- not -safe(walking).
accessible(walking) :- not -accessible(walking).
{ effective_for(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ add_on_treatment(biofeedback,hypertension) }.
{ add_on_treatment(transcendental_meditation,hypertension) }.
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease_alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminders,blood_pressure_control) }.
needs_evaluation(self_monitoring).
needs_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
available_for(antihypertensive_medication,hypertension).
proportion(medication_classes,antihypertensive,several).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line(thiazide_diuretic,hypertension).
first_line(calcium_channel_blockers,hypertension).
first_line(ace_inhibitors,hypertension).
first_line(angiotensin_receptor_blockers,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_antihypertensives) }.
{ used_in_combination(first_line_antihypertensives) }.
-recommended_together(ace_inhibitors,angiotensin_receptor_blockers).
{ minimizes(combination_therapy,counter_regulatory_mechanisms) }.
insufficient_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended_when(stepped_care,target_levels_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
-evidence(medication_withdrawal,effect_on_mortality,elderly).
-evidence(medication_withdrawal,effect_on_myocardial_infarction,elderly).
-evidence(medication_withdrawal,effect_on_stroke,elderly).
recommended_because(consider_withdrawal,weak_evidence).
evidence_on(weak_evidence,mortality).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_benefit_first_line).
example(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
trials_included(cochrane_review_beta_blockers,13).
found(cochrane_review_beta_blockers,inferior_to_other_antihypertensives,prevention_of_cardiovascular_disease).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication,hypertension_in_children).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(antihypertensive_medication_vs_placebo,hypertension_in_children).
effect_on_blood_pressure(antihypertensive_medication,children,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces(higher_dose_antihypertensive,blood_pressure_further,hypertension_in_children).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,blood_pressure_above_target).
blood_pressure(resistant_hypertension,high).
remains_above(blood_pressure,target_level,resistant_hypertension).
despite_drugs(resistant_hypertension,antihypertensive_drug,3,at_least).
prescribed_simultaneously(antihypertensive_drug,resistant_hypertension).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
cause(medication_nonadherence,resistant_hypertension).
importance(medication_nonadherence,resistant_hypertension,important).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
should(confirm_resistant_hypertension,regimen_optimal_doses).
dose(drug_regimen,optimal_or_best_tolerated).
required_for(drug_regimen,confirm_true_resistant_hypertension).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_verify(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_confirm(resistant_hypertension,adherence_to_therapy).
should_exclude(resistant_hypertension,secondary_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(pseudoresistant_hypertension).
proposed_if(pseudoresistant_hypertension,factors_not_addressed).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
{ secondary_cause(obstructive_sleep_apnea,resistant_hypertension) }.
{ secondary_cause(primary_aldosteronism,resistant_hypertension) }.
{ secondary_cause(renal_artery_stenosis,resistant_hypertension) }.
commonness(obstructive_sleep_apnea,resistant_hypertension,common).
commonness(primary_aldosteronism,resistant_hypertension,common).
commonness(renal_artery_stenosis,resistant_hypertension,common).
{ secondary_cause(pheochromocytoma,resistant_hypertension) }.
{ secondary_cause(coarctation_of_aorta,resistant_hypertension) }.
commonness(pheochromocytoma,resistant_hypertension,rare).
commonness(coarctation_of_aorta,resistant_hypertension,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,high_autonomic_activity) }.
activity(autonomic_nervous_system,chronically_high).
known_as(high_autonomic_activity_effect,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
being_studied(baroreflex_stimulation,lowering_blood_pressure,resistant_hypertension).
type_of(baroreflex_stimulation,electrical_therapy).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure,one_source).
unmitigated_by(refractory_hypertension,antihypertensive_drug,5,at_least).
drug_classes(antihypertensive_drug,different).
concurrent(antihypertensive_drug,refractory_hypertension).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(sympathetic_nervous_system,refractory_hypertension,increased) :- not -activity(sympathetic_nervous_system,refractory_hypertension,increased).
risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
prevalence(hypertension,world_population,33,percent,2024).
ratio(hypertension,world_population,1,3).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(hypertensive_people,unaware_of_hypertension,half).
prevalence(unaware_of_hypertension,hypertensive_people,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
count(hypertension_diagnosis,650,million,1990).
count(hypertension_diagnosis,"1.4",billion,2024).
increased(hypertension_diagnosis,1990,2024).
due_to(increase_in_hypertension,rise_in_older_adults).
cause_of_increase(older_adults_in_lmic,hypertension_increase,most).
increase_driver(hypertension,older_adults,number,increased).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,slightly).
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
ratio_higher(hypertension,diabetics,2,times).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
highest_rate(hypertension,africa,30,percent,2019).
lowest_rate(hypertension,americas,18,percent,2019).
applies_to(rate_2019,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension_rates,markedly).
rate(hypertension,peru,men,"22.8",percent,lowest).
rate(hypertension,peru,women,"18.4",percent,lowest).
rate(hypertension,paraguay,men,"61.6",percent,highest).
rate(hypertension,paraguay,women,"50.9",percent,highest).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_medication,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
estimated_prevalence(hypertension_or_medication,united_states,29,percent,2004).
estimated_prevalence(hypertension_or_medication,united_states,32,percent,2017).
count(hypertension,us_adults,76,million,2017).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,46,percent,2017).
due_to(prevalence_2017_increase,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
proportion(data_sources,african_american_highest_rate,some).
prevalence(hypertension,african_american_adults,44,percent).
rate_rank(hypertension,african_american_adults,among_highest).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_rate(hypertension,russians,black_americans,markedly).
higher_rate(hypertension,eastern_europeans,black_americans,markedly).
argues(other_research,myopic_perspective).
perspective_on(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
cause(hypertension_rate_differences,multifactorial).
status(hypertension_rate_differences,under_study).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(hypertension,children,united_states,20,years).
increased(hypertension,adolescents,united_states,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
secondary_to_disorder(childhood_hypertension) :- not -secondary_to_disorder(childhood_hypertension).
more_often_secondary(hypertension,children,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children).
most_common_secondary_cause(kidney_disease,hypertension,adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_in_children,essential_hypertension,most).
proportion(hypertension_in_adolescents,essential_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
most_important_preventable_risk_factor(hypertension,premature_death).
scope(hypertension,worldwide).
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
lifespan(william_harvey,1578,1657).
described(william_harvey,blood_circulation).
described_in(blood_circulation,de_motu_cordis).
occupation(william_harvey,physician).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_measurement(blood_pressure,stephen_hales).
identified_in_year(first_measurement_blood_pressure,1733).
occupation(stephen_hales,clergyman).
nationality(stephen_hales,english).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
invented(scipione_riva_rocci,cuff_sphygmomanometer).
identified_in_year(cuff_sphygmomanometer,1896).
became_clinical_entity_with(hypertension,cuff_sphygmomanometer).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement_systolic_pressure,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_when(korotkoff_sounds,artery_auscultated_cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
similar_symptoms_discussed(hypertensive_crisis,fullness_disease,medieval_persian_texts).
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
symptom(impaired_thinking,fullness_disease).
symptom(yawning,fullness_disease).
symptom(drowsiness,fullness_disease).
symptom(vascular_rupture,fullness_disease).
symptom(hemorrhagic_stroke,fullness_disease).
% s238: Fullness disease was presumed to be due to an excessive amount of blood within the blood vessels.
presumed_cause(fullness_disease,excess_blood_in_vessels).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_disease(hypertension,thomas_young,1808).
described_disease(hypertension,richard_bright,1836).
emphasis(richard_bright,especially).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
absent(kidney_disease,first_report_patient).
reported_in_person(elevated_blood_pressure,first_report_patient).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg),until_1990s).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_threshold(who_ish,hypertension,systolic_blood_pressure(at_least,140,mmhg),1993).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,bloodletting).
historical_treatment(hard_pulse_disease,leeches).
purpose(bloodletting,reduce_blood_quantity).
purpose(leeches,reduce_blood_quantity).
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
treatment(hard_pulse_disease,lifestyle_changes).
avoid(hard_pulse_disease,anger).
avoid(hard_pulse_disease,sexual_intercourse).
treatment(hard_pulse_disease,dietary_program).
avoid(hard_pulse_disease,wine).
avoid(hard_pulse_disease,meat).
avoid(hard_pulse_disease,pastries).
recommended(hard_pulse_disease,reduced_meal_volume).
recommended(hard_pulse_disease,low_energy_diet).
recommended(hard_pulse_disease,spinach).
recommended(hard_pulse_disease,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
side_effects(strict_sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example_of(rice_diet,strict_sodium_restriction).
definition(pyrogen_therapy,injection_causing_fever).
indirectly_reduces(pyrogen_therapy,blood_pressure).
context(before_effective_pharmacological_treatment).
used_in_period(strict_sodium_restriction,nineteenth_century).
used_in_period(strict_sodium_restriction,twentieth_century).
used_in_period(sympathectomy,nineteenth_century).
used_in_period(sympathectomy,twentieth_century).
used_in_period(pyrogen_therapy,nineteenth_century).
used_in_period(pyrogen_therapy,twentieth_century).
definition(sympathectomy,surgical_ablation,sympathetic_nervous_system).
% s247: The first chemical for hypertension, sodium thiocyanate, was used in 1900 but had many side effects and was unpopular.
first_chemical_for(sodium_thiocyanate,hypertension).
identified_in_year(sodium_thiocyanate_use,1900).
side_effects(sodium_thiocyanate,many).
popularity(sodium_thiocyanate,unpopular).
% s248: Several other agents were developed after the Second World War, the most popular and reasonably effective of which were tetramethylammonium 
developed_after(tetramethylammonium_chloride,second_world_war).
developed_after(hexamethonium,second_world_war).
developed_after(hydralazine,second_world_war).
developed_after(reserpine,second_world_war).
popular_effective(tetramethylammonium_chloride,reasonably).
popular_effective(hexamethonium,reasonably).
popular_effective(hydralazine,reasonably).
popular_effective(reserpine,reasonably).
derived_from(reserpine,rauvolfia_serpentina).
type_of(rauvolfia_serpentina,medicinal_plant).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
breakthrough(first_oral_agents).
property(first_oral_agents,well_tolerated).
property(first_oral_agents,orally_available).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
type_of(chlorothiazide,thiazide_diuretic).
first_of_type(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
type_of(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as_antihypertensive(beta_blockers).
developed_as_antihypertensive(calcium_channel_blockers).
developed_as_antihypertensive(ace_inhibitors).
developed_as_antihypertensive(angiotensin_receptor_blockers).
developed_as_antihypertensive(renin_inhibitor).
developed_after(beta_blockers,chlorothiazide).
developed_after(calcium_channel_blockers,chlorothiazide).
developed_after(ace_inhibitors,chlorothiazide).
developed_after(angiotensin_receptor_blockers,chlorothiazide).
developed_after(renin_inhibitor,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_as(who,hypertension,leading_cause_cardiovascular_mortality).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
member_count(whl,85,national_societies).
type_of(whl,umbrella_organization).
recognized(whl,unaware_of_hypertension,above,50,percent).
scope(unaware_of_hypertension,worldwide).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(whl,global_awareness_campaign,2005).
purpose(global_awareness_campaign,address_unawareness).
dedicated(whl,world_hypertension_day,17,may).
frequency(world_hypertension_day,yearly).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common(hypertension,chronic_medical_problem,prompting_visits,primary_health_care_providers).
location(hypertension,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
includes_cost(hypertension,direct).
includes_cost(hypertension,indirect).
cost(hypertension,2010,"76.6",billion_usd).
estimated_cost(american_heart_association,hypertension,direct_and_indirect,2010,"76.6",billion_usd).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
location(hypertension_statistics,united_states).
aware_of_condition(people_with_hypertension,80,percent).
takes_medication(people_with_hypertension,antihypertensive_medication,71,percent).
adequately_controls(people_aware_of_hypertension,hypertension,48,percent).
only(adequately_controls(people_aware_of_hypertension,hypertension)).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(management_of_hypertension,inadequate_diagnosis) }.
{ hampered_by(management_of_hypertension,inadequate_treatment) }.
{ hampered_by(management_of_hypertension,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(blood_pressure_control,resistance_to_multiple_medications).
purpose(multiple_medications,reach_blood_pressure_goals).
obstacle(health_care_providers,achieving_bp_control).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
{ achievable(blood_pressure_goals) }.
reduces(lowering_blood_pressure,development_of_debilitating_conditions).
reduces_risk(lowering_blood_pressure,death,heart_disease).
reduces_risk(lowering_blood_pressure,death,stroke).
reduces_cost(lowering_blood_pressure,advanced_medical_care).
most_important(reduces_risk(lowering_blood_pressure,death,heart_disease)).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(cost_of_hypertension_medication,continuing_medication).
proportion(patients,discouraged_from_continuing_medication,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicates(systolic_blood_pressure(above,150,mmhg),hypertension,cats).
first_line_treatment(amlodipine,hypertension,cats) :- not -first_line_treatment(amlodipine,hypertension,cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
hypertensive(C) :- species(C,cats); systolic_blood_pressure_of(C,above,170,mmhg).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ needs_monitoring(C,systolic_blood_pressure(below,160,mmhg)) } :- species(C,cats); has_condition(C,kidney_disease).
{ needs_monitoring(C,systolic_blood_pressure(below,160,mmhg)) } :- species(C,cats); has_condition(C,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between_breeds(normal_blood_pressure,dogs,substantially).
diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed_if(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitors,hypertension,dogs) :- not -treats(renin_angiotensin_system_inhibitors,hypertension,dogs).
treats(calcium_channel_blockers,hypertension,dogs) :- not -treats(calcium_channel_blockers,hypertension,dogs).
{ indicated_for(other_drugs,hypertension,dogs) }.
causes(specific_conditions,hypertension).
indicated_condition(other_drugs,specific_conditions).
