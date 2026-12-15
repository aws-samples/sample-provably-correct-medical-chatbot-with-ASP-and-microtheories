% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
alias(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has_condition(arteries,hypertension).
% s1: High blood pressure usually does not cause symptoms itself.
-causes(hypertension,symptoms) :- not causes(hypertension,symptoms).
% s2: High blood pressure is, however, a major risk factor for stroke, coronary artery disease, heart failure, atrial fibrillation, peripheral art
risk_factor(hypertension,stroke,major).
risk_factor(hypertension,coronary_artery_disease,major).
risk_factor(hypertension,heart_failure,major).
risk_factor(hypertension,atrial_fibrillation,major).
risk_factor(hypertension,peripheral_arterial_disease,major).
risk_factor(hypertension,vision_loss,major).
risk_factor(hypertension,chronic_kidney_disease,major).
risk_factor(hypertension,dementia,major).
% s3: Hypertension is a major cause of premature death worldwide.
cause_of(hypertension,premature_death,major).
location(hypertension,premature_death,worldwide).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
is_a(hypertension,primary_hypertension).
is_a(hypertension,secondary_hypertension).
alias(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_range(hypertension,primary_hypertension,90,95,percent).
defined_as(primary_hypertension,hypertension).
due_to(primary_hypertension,lifestyle_factors,non_specific).
due_to(primary_hypertension,genetic_factors,non_specific).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increases_risk(excess_dietary_salt,primary_hypertension).
increases_risk(excess_body_weight,primary_hypertension).
increases_risk(smoking,primary_hypertension).
increases_risk(physical_inactivity,primary_hypertension).
increases_risk(alcohol_use,primary_hypertension).
lifestyle_factor(excess_dietary_salt).
lifestyle_factor(excess_body_weight).
lifestyle_factor(smoking).
lifestyle_factor(physical_inactivity).
lifestyle_factor(alcohol_use).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_range(hypertension,secondary_hypertension,5,10,percent).
defined_as(secondary_hypertension,hypertension).
due_to(secondary_hypertension,identifiable_cause,clear).
example_cause(secondary_hypertension,chronic_kidney_disease).
example_cause(secondary_hypertension,renal_artery_stenosis).
example_cause(secondary_hypertension,endocrine_disorder).
example_cause(secondary_hypertension,birth_control_pill_use).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
order(systolic_pressure,first_number).
order(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
proportion(adults,blood_pressure_categories_apply,most).
normal_blood_pressure(adults,resting,systolic,below,120,mmhg).
normal_blood_pressure(adults,resting,diastolic,below,80,mmhg).
elevated_blood_pressure(adults,systolic,between,120,129,mmhg).
elevated_blood_pressure(adults,diastolic,below,80,mmhg).
high_blood_pressure_threshold(stage_1,resting,persistent,at_least,130,80,mmhg).
high_blood_pressure_threshold(stage_2,resting,persistent,at_least,140,90,mmhg).
% s10: Different blood pressure numbers apply to children.
different_blood_pressure_numbers(children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_blood_pressure_monitoring,office_measurement) :- not -more_accurate(ambulatory_blood_pressure_monitoring,office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
{ decreases_risk(lifestyle_changes,health_complications) }.
{ decreases_risk(medications,health_complications) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(physical_exercise,blood_pressure).
lowers(reducing_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications) :- insufficient(lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
{ controls(blood_pressure_medications(at_most,3,medications,concurrent),blood_pressure) }.
proportion_percent(people,blood_pressure_controlled,90,percent).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
associated_with(blood_pressure_medications,improved_life_expectancy).
applies_to(moderately_high_blood_pressure,above,160,100,mmhg).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure_between(130,80,160,100,mmhg),less_clear).
finding(reviews,benefit,some).
finding(reviews,unclear_or_no_benefit,others).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,global_population,33,percent).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(hypertension_patient,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
believed_factor_in_deaths(hypertension,2019,19,percent).
deaths(hypertension,2019,"10.4",million,globally).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s22: Half of all people with hypertension are unaware that they have hypertension.
proportion(hypertension_patient,unaware_of_condition,half).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,healthcare_for_unrelated_problem) :- not -identified_during(hypertension,healthcare_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(hypertension_patient,reports_symptoms,some).
symptom(headache,hypertension).
symptom(lightheadedness,hypertension).
symptom(vertigo,hypertension).
symptom(tinnitus,hypertension).
symptom(altered_vision,hypertension).
symptom(fainting_episodes,hypertension).
description(tinnitus,buzzing,ears).
description(tinnitus,hissing,ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related(headache,associated_anxiety) }.
{ related(lightheadedness,associated_anxiety) }.
{ related(vertigo,associated_anxiety) }.
{ related(tinnitus,associated_anxiety) }.
{ related(altered_vision,associated_anxiety) }.
{ related(fainting_episodes,associated_anxiety) }.
{ -related(these_symptoms,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(long_standing_untreated_hypertension,organ_damage) }.
sign(optic_fundus_changes,organ_damage).
seen_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_roughly(hypertensive_retinopathy_severity,hypertension_duration).
correlates_roughly(hypertensive_retinopathy_severity,hypertension_severity).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
organ_damage_from(hypertension,chronic_kidney_disease).
organ_damage_from(hypertension,heart_muscle_thickening).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
due_to(secondary_hypertension,identifiable_cause,any).
{ results_in(secondary_hypertension,specific_additional_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushing_syndrome,hypertension).
causes(cushing_syndrome,truncal_obesity) :- not -causes(cushing_syndrome,truncal_obesity).
causes(cushing_syndrome,glucose_intolerance) :- not -causes(cushing_syndrome,glucose_intolerance).
causes(cushing_syndrome,moon_face) :- not -causes(cushing_syndrome,moon_face).
causes(cushing_syndrome,buffalo_hump) :- not -causes(cushing_syndrome,buffalo_hump).
causes(cushing_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushing_syndrome,purple_abdominal_stretch_marks).
description(buffalo_hump,fat_hump,neck_and_shoulders).
location(fat_hump,behind,neck).
location(fat_hump,behind,shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
accompanied_by(weight_loss,increased_appetite) :- not -accompanied_by(weight_loss,increased_appetite).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
cause_of(renal_artery_stenosis,secondary_hypertension,any).
{ associated_with(renal_artery_stenosis,localized_abdominal_bruit) }.
location(localized_abdominal_bruit,both_sides_of_midline).
location(localized_abdominal_bruit,left_of_midline).
location(localized_abdominal_bruit,right_of_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
causes(coarctation_of_aorta,decreased_blood_pressure) :- not -causes(coarctation_of_aorta,decreased_blood_pressure).
location(decreased_blood_pressure,lower_extremities).
relative_to(decreased_blood_pressure,arms).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episodes) }.
{ accompanied_by(abrupt_hypertension_episodes,headache) }.
{ accompanied_by(abrupt_hypertension_episodes,palpitations) }.
{ accompanied_by(abrupt_hypertension_episodes,pale_appearance) }.
{ accompanied_by(abrupt_hypertension_episodes,excessive_sweating) }.
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
referred_to_as(blood_pressure_systolic(at_least,180,mmhg),hypertensive_crisis).
referred_to_as(blood_pressure_diastolic(at_least,120,mmhg),hypertensive_crisis).
blood_pressure(severely_elevated,hypertensive_crisis).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
categorized_as(hypertensive_crisis,hypertensive_urgency).
categorized_as(hypertensive_crisis,hypertensive_emergency).
end_organ_damage(hypertensive_urgency,absent).
end_organ_damage(hypertensive_emergency,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medications,lower_blood_pressure_gradually).
applies_in(oral_medications,hypertensive_urgency).
duration(blood_pressure_lowering,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
organs_damaged(hypertensive_emergency,at_least,1).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
most_affected_organ(hypertensive_emergency,brain).
most_affected_organ(hypertensive_emergency,kidney).
most_affected_organ(hypertensive_emergency,heart).
most_affected_organ(hypertensive_emergency,lungs).
{ symptom(confusion,hypertensive_emergency) }.
{ symptom(drowsiness,hypertensive_emergency) }.
{ symptom(chest_pain,hypertensive_emergency) }.
{ symptom(breathlessness,hypertensive_emergency) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
used_to(rapid_reduction,stop_ongoing_organ_damage).
lacks_evidence(rapid_reduction,randomized_controlled_trial).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence_range(hypertension,pregnancies,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure_measurements(above,140,90,mmhg),hypertension_in_pregnancy).
measurement_count(hypertension_in_pregnancy,2).
interval(blood_pressure_measurements,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
is_a(pregnancy_hypertension,pre_existing_hypertension).
is_a(pregnancy_hypertension,gestational_hypertension).
is_a(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birth_weight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
relative_risk(W,cardiovascular_disease,3) :- high_blood_pressure_with_pregnancy_complications(W).
comparison_group(normal_bp_no_complications).
blood_pressure(normal_bp_no_complications,normal).
-complications_in_pregnancy(normal_bp_no_complications).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,increased_blood_pressure).
characterised_by(pre_eclampsia,protein_in_urine).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
risk_multiplier(pre_eclampsia,perinatal_baby_death,2).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptom(any_symptom,pre_eclampsia) :- not symptom(any_symptom,pre_eclampsia).
detected_by(pre_eclampsia,routine_screening) :- not -detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
symptom(headache,pre_eclampsia) :- not -symptom(headache,pre_eclampsia).
symptom(visual_disturbance,pre_eclampsia) :- not -symptom(visual_disturbance,pre_eclampsia).
symptom(vomiting,pre_eclampsia) :- not -symptom(vomiting,pre_eclampsia).
symptom(stomach_pain,pre_eclampsia) :- not -symptom(stomach_pain,pre_eclampsia).
symptom(swelling,pre_eclampsia) :- not -symptom(swelling,pre_eclampsia).
often(example(flashing_lights,visual_disturbance)).
% s52: Pre-eclampsia can occasionally progress to a life-threatening condition called eclampsia, which is a hypertensive emergency and has several 
{ progresses_to(pre_eclampsia,eclampsia) }.
is_a(eclampsia,life_threatening_condition).
is_a(eclampsia,hypertensive_emergency).
complication(vision_loss,eclampsia).
complication(brain_swelling,eclampsia).
complication(seizures,eclampsia).
complication(kidney_failure,eclampsia).
complication(pulmonary_edema,eclampsia).
complication(disseminated_intravascular_coagulation,eclampsia).
is_a(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
defined_as(gestational_hypertension,new_onset_hypertension).
occurs_in(gestational_hypertension,second_half_of_pregnancy).
-present(protein_in_urine,gestational_hypertension).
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
{ associated_with(difficulty_breathing,hypertension_in_newborns) }.
% s56: In older infants and children, hypertension can cause headache, unexplained irritability, fatigue, failure to thrive, blurred vision, nosebl
{ causes(hypertension_in_older_children,headache) }.
{ causes(hypertension_in_older_children,unexplained_irritability) }.
{ causes(hypertension_in_older_children,fatigue) }.
{ causes(hypertension_in_older_children,failure_to_thrive) }.
{ causes(hypertension_in_older_children,blurred_vision) }.
{ causes(hypertension_in_older_children,nosebleeds) }.
{ causes(hypertension_in_older_children,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
result_of(primary_hypertension,gene_environment_interaction).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
identified_variants(common_genetic_variants,above,2000,count).
effect_size(common_genetic_variants,blood_pressure,small).
associated_with(common_genetic_variants,hypertension).
effect_size(rare_genetic_variants,blood_pressure,large).
proportion(genetic_variants,rare_variant_identified,some).
effect_size(rare_variant_identified,blood_pressure,large).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ mediated_by(dna_methylation_link,vascular_function) }.
{ mediated_by(dna_methylation_link,renal_function) }.
evidence(dna_methylation,links_variation).
links(dna_methylation,sequence_variation,blood_pressure).
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with_aging(blood_pressure,western_lifestyle_societies).
risk_level(hypertension_in_later_life,substantial).
proportion(western_lifestyle_societies,substantial_later_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_lifestyle_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(physical_exercise,blood_pressure).
lowers(vegetarian_diet,blood_pressure).
lowers(increased_dietary_potassium,blood_pressure).
lowers(high_dietary_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
clarity(caffeine_consumption,blood_pressure_role,less_clear).
clarity(vitamin_d_deficiency,blood_pressure_role,less_clear).
{ influences(caffeine_consumption,blood_pressure) }.
{ influences(vitamin_d_deficiency,blood_pressure) }.
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(blood_pressure_winter,blood_pressure_summer).
average_blood_pressure(winter,higher).
average_blood_pressure(summer,lower).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,hypertension).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure_drinking_water,elevated_blood_pressure).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure_drinking_water,hypertension)).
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
proportion(obesity,insulin_resistance,common).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,elevated_blood_pressure).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,primary_hypertension) }.
{ risk_factor(maternal_smoking,primary_hypertension) }.
{ risk_factor(lack_of_breastfeeding,primary_hypertension) }.
early_life_event(low_birth_weight).
early_life_event(maternal_smoking).
early_life_event(lack_of_breastfeeding).
strength_of_relationship(early_life_events,primary_hypertension,weak).
unclear(mechanisms(early_life_events,primary_hypertension)).
% s73: Secondary hypertension results from an identifiable cause.
result_of(secondary_hypertension,identifiable_cause).
% s74: Kidney disease is the most common secondary cause of hypertension.
most_common_cause(kidney_disease,secondary_hypertension).
% s75: Hypertension can also be caused by endocrine conditions, such as Cushing's syndrome, hyperthyroidism, hypothyroidism, acromegaly, Conn's syn
{ causes(cushing_syndrome,hypertension) }.
{ causes(hyperthyroidism,hypertension) }.
{ causes(hypothyroidism,hypertension) }.
{ causes(acromegaly,hypertension) }.
{ causes(conns_syndrome,hypertension) }.
{ causes(hyperaldosteronism,hypertension) }.
{ causes(renal_artery_stenosis,hypertension) }.
causes(atherosclerosis,renal_artery_stenosis).
causes(fibromuscular_dysplasia,renal_artery_stenosis).
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
endocrine_condition(cushing_syndrome).
endocrine_condition(hyperthyroidism).
endocrine_condition(hypothyroidism).
endocrine_condition(acromegaly).
endocrine_condition(conns_syndrome).
endocrine_condition(hyperaldosteronism).
endocrine_condition(hyperparathyroidism).
endocrine_condition(pheochromocytoma).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(liquorice_eating(excessive),secondary_hypertension).
causes(alcohol_drinking(excessive),secondary_hypertension).
causes(prescription_medicine(certain),secondary_hypertension).
causes(herbal_remedies,secondary_hypertension).
causes(stimulants,secondary_hypertension).
example_of(cocaine,stimulants).
example_of(methamphetamine,stimulants).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
review_found_in_year(alcohol,2018).
increases(any_alcohol,blood_pressure,males).
increases_risk(alcohol_intake(above,2,drinks,daily),blood_pressure,females).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
proportion(established_essential_hypertension_patient,increased_peripheral_resistance,most).
accounts_for(increased_peripheral_resistance,high_pressure).
cardiac_output(established_essential_hypertension_patient,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
proportion(younger_prehypertension_patient,hyperkinetic_borderline_hypertension,some).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
synonym(prehypertension,borderline_hypertension).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output_trend(hyperkinetic_borderline_hypertension,falls_with_age).
peripheral_resistance_trend(hyperkinetic_borderline_hypertension,rises_with_age).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of(hyperkinetic_pattern,all_people_developing_hypertension)).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable_to(increased_peripheral_resistance,structural_narrowing_small_arteries).
mainly_attributable_to(increased_peripheral_resistance,structural_narrowing_arterioles).
{ contributes_to(reduced_capillary_number,increased_peripheral_resistance) }.
{ contributes_to(reduced_capillary_density,increased_peripheral_resistance) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unclear(role_of(arteriolar_vasoconstriction,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,peripheral_venous_compliance(decreased)).
{ increases(decreased_venous_compliance,venous_return) }.
{ increases(decreased_venous_compliance,cardiac_preload) }.
{ causes(decreased_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor(heart_rate_variability_high,atrial_fibrillation).
risk_factor(heart_rate_variability,atrial_fibrillation).
heart_rate_variability_level(patients_with_hypertension,high).
condition_of(patients_with_hypertension,hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
pulse_pressure(older_people_with_hypertension,increased) :- not -pulse_pressure(older_people_with_hypertension,increased).
defined_as(pulse_pressure,difference,systolic_pressure,diastolic_pressure).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(increased_pulse_pressure,isolated_systolic_hypertension) }.
systolic_pressure(isolated_systolic_hypertension,abnormally_high).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(increased_pulse_pressure,increased_arterial_stiffness).
accompanies(increased_arterial_stiffness,aging) :- not -accompanies(increased_arterial_stiffness,aging).
{ exacerbated_by(increased_arterial_stiffness,hypertension) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proposed_to_explain(mechanism,peripheral_resistance_rise).
proportion(mechanism,proposed_to_explain_resistance,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(intrarenal_ras,peripheral_resistance_rise).
implicated_in(sympathetic_abnormality,peripheral_resistance_rise).
proportion(evidence,implicates_kidney_or_sympathetic,most).
implicated_in(kidney_salt_handling,peripheral_resistance_rise).
implicated_in(kidney_water_handling,peripheral_resistance_rise).
disturbance(kidney_salt_handling).
disturbance(kidney_water_handling).
particularly(abnormality(intrarenal_ras)).
part_of(intrarenal_ras,renin_angiotensin_system).
proportion(evidence,implicates_these_mechanisms,most).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes_to(sympathetic_abnormality,primary_hypertension) :- not -contributes_to(sympathetic_abnormality,primary_hypertension).
-mutually_exclusive(kidney_handling_disturbance,sympathetic_abnormality).
contributes_to(kidney_handling_disturbance,primary_hypertension) :- not -contributes_to(kidney_handling_disturbance,primary_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
suggested_contributor(endothelial_dysfunction,increased_peripheral_resistance).
suggested_contributor(vascular_inflammation,increased_peripheral_resistance).
suggested_contributor(endothelial_dysfunction,vascular_damage).
suggested_contributor(vascular_inflammation,vascular_damage).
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
leads_to(dietary_sodium(excessive),intracellular_sodium(excessive)).
leads_to(dietary_potassium(insufficient),intracellular_sodium(excessive)).
contracts(excessive_intracellular_sodium,vascular_smooth_muscle).
restricts(vascular_smooth_muscle_contraction,blood_flow).
increases(vascular_smooth_muscle_contraction,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
form_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response,angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
proportion_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure).
blood_pressure(resting,high).
persistent(resting_blood_pressure).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,elevated_blood_pressure_measurements,at_least,2,separate_occasions).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for_accurate_diagnosis(hypertension,proper_measurement_technique).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement).
changes_reading(improper_blood_pressure_measurement,at_most,10,mmhg).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis) }.
{ leads_to(improper_blood_pressure_measurement,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
proportion(measurement_technique,steps,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly(at_least,5,minutes)).
requires(blood_pressure_measurement,properly_fitted_cuff).
followed_by(sitting_quietly,cuff_application).
cuff_fit(blood_pressure_cuff,proper).
applied_to(blood_pressure_cuff,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
should(seated_with_back_supported).
should(feet_flat_on_floor).
should(legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(talking_during_measurement).
should_avoid(moving_during_measurement).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
should_be_supported_on(measured_arm,flat_surface).
should_be_at_level_of(measured_arm,heart).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should(measure_in_quiet_room).
reason(quiet_room,professional_hears_korotkoff_sounds).
used_to(stethoscope,listen_to_brachial_artery).
ensures(quiet_room,accurate_measurement).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
should(cuff_deflation_rate(between,2,3,mmhg_per_second)).
listen_for(korotkoff_sounds,during_deflation).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should(bladder_emptied_before_measurement).
increases_blood_pressure(full_bladder,at_most,15,10,mmhg).
reason(bladder_emptied,full_bladder_raises_pressure).
increases(full_bladder,blood_pressure,up_to,15,10,mmhg).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should(multiple_readings(at_least,2,spaced_between,1,2,minutes)).
reason(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_hypertension_diagnosis,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
exception(very_high_readings,abpm_most_accurate_confirmation).
especially(poor_organ_function,abpm_exception).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_monitor,hours,24).
available(home_blood_pressure_machine).
led_to(importance_avoiding_misdiagnosis,protocol_change).
misdiagnosis_avoided(white_coat_hypertension).
available(ambulatory_monitor,24,hours).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_practice(united_kingdom,home_blood_pressure_monitoring(between,7,7,days)).
best_practice(united_kingdom,ambulatory_followup,raised_clinic_reading).
less_ideal(united_kingdom,home_monitoring_followup,raised_clinic_reading).
duration(home_monitoring_followup,7,days).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,out_of_office_measurement).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension_in_elderly,diagnosing_hypertension) }.
{ requires_consideration(noncompressibility_artery_syndrome,diagnosing_hypertension) }.
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
causes(arterial_calcification,blood_pressure_cuff_reading,abnormally_high).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
defined_as(orthostatic_hypertension,pressure_rise_on_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing_after_diagnosis(find_secondary_hypertension) }.
{ further_testing_after_diagnosis(identify_diabetes) }.
{ further_testing_after_diagnosis(identify_chronic_kidney_disease) }.
{ further_testing_after_diagnosis(identify_heart_muscle_thickening) }.
{ further_testing_after_diagnosis(cardiovascular_risk_stratification) }.
comorbidity(diabetes,hypertension).
organ_damage_from(chronic_kidney_disease,hypertension).
organ_damage_from(heart_muscle_thickening,hypertension).
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(preadolescent_secondary_hypertension,kidney_disease_cause,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(primary_hypertension,adolescents).
more_common_in(primary_hypertension,adults).
synonym(primary_hypertension,essential_hypertension).
risk_factor(obesity,primary_hypertension).
risk_factor(family_history_of_hypertension,primary_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment,complete_history).
should_include(initial_assessment,physical_examination).
% s122: The World Health Organization suggests the following initial tests for hypertension: serum electrolytes, serum creatinine, lipid panel, HbA1
suggests(who,initial_test(hypertension,serum_electrolytes)).
suggests(who,initial_test(hypertension,serum_creatinine)).
suggests(who,initial_test(hypertension,lipid_panel)).
suggests(who,initial_test(hypertension,hba1c)).
suggests(who,initial_test(hypertension,fasting_glucose)).
suggests(who,initial_test(hypertension,urine_dipstick)).
suggests(who,initial_test(hypertension,electrocardiogram)).
% s123: Serum creatinine is measured to assess for the presence of kidney disease, which can be either the cause or the result of hypertension.
used_to(serum_creatinine,assess_kidney_disease).
{ causes(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
provides(egfr,baseline_kidney_function).
used_to(egfr,monitor_drug_kidney_effects).
baseline_for(egfr,kidney_function).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_to(urine_protein_test,indicate_kidney_disease).
indicator_level(urine_protein_test,secondary).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_diabetes).
used_to(lipid_panel,identify_hyperlipidemia).
used_to(glucose_test,identify_diabetes).
used_to(glucose_test,identify_hyperlipidemia).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
evidence_of(heart_strain,heart_muscle_thickening).
evidence_of(heart_strain,prior_minor_disturbance).
example_of(silent_heart_attack,prior_minor_disturbance).
used_to(electrocardiogram,check_heart_strain).
causes(hypertension,heart_strain).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstances_of_measurement,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure).
uses_thresholds(hypertension_guidelines,home_blood_pressure).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure).
different_thresholds(hypertension_guidelines,office_blood_pressure,home_blood_pressure,ambulatory_blood_pressure).
alias(office_blood_pressure,clinic_blood_pressure).
measured_by(home_blood_pressure,patient).
measured_at(home_blood_pressure,home).
measured_with(ambulatory_blood_pressure,automated_device).
duration(ambulatory_blood_pressure,24,hours).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence_range(hypertension,newborns,"0.2",3,percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common_in(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
must_consider(gestational_age,normal_blood_pressure_assessment,newborns).
must_consider(postconceptional_age,normal_blood_pressure_assessment,newborns).
must_consider(birth_weight,normal_blood_pressure_assessment,newborns).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
prevalence_range(hypertension,children_and_adolescents,1,5,percent).
defined_as(hypertension,elevated_blood_pressure).
measured_over(hypertension,visits,several).
associated_with(hypertension,long_term_risk).
risk_type(long_term_risk,ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,childhood).
percentile_adjusted_for(sex).
percentile_adjusted_for(age).
percentile_adjusted_for(height).
occasions(children_hypertension,3,at_least).
defined_as(hypertension,children_hypertension).
blood_pressure_type(children_hypertension,average_systolic_or_diastolic).
percentile_threshold(children_hypertension,95,at_least).
adjusted_for(children_hypertension,sex).
adjusted_for(children_hypertension,age).
adjusted_for(children_hypertension,height).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm_on_repeated_visits(hypertension,child_hypertension_diagnosis).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
{ same_criteria(adolescents,adults,hypertension_diagnosis) }.
proposed(same_criteria(adolescents,adults,hypertension_diagnosis)).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
proportion(high_blood_pressure_burden,non_hypertensive_people,most).
experienced_by(high_blood_pressure_burden,non_hypertensive_people).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_bp_consequences).
required(population_strategies,reduce_medication_need).
medication_class(reduce_medication_need,antihypertensive).
consequence_of(population_strategies_required,burden_in_non_hypertensive).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_to(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,hypertension_prevention).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ equal_effect(effective_lifestyle_modification,individual_antihypertensive_medication,blood_pressure) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_dietary_salt,lowers_blood_pressure,considerable).
uncertain(reducing_dietary_salt,reduces_mortality).
uncertain(reducing_dietary_salt,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(association_sodium_adverse_outcomes,people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake(below,3,g,daily)).
because(questioned_sodium_reduction,missing_rct_results).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,periodontitis_association).
associated_with(periodontitis,cardiovascular_health_status).
status_level(cardiovascular_health_status,poor).
% s147: The value of routine screening for hypertension is debated.
debated(routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
frequency(bp_measurement,at_least_once,every_health_care_visit).
recommended_by(nhbpep,bp_measurement_each_visit,children(at_least,3,years)).
year_of_recommendation(nhbpep,2004).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient(evidence,screening_benefit_harm_balance,asymptomatic_children).
insufficient(evidence,screening_benefit_harm_balance,asymptomatic_adolescents).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends_screening(uspstf,adults(at_least,18,years),hypertension).
screening_method(hypertension,office_blood_pressure_measurement).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
source_year(review,2003).
reduces_risk(diastolic_bp_reduction(at_least,5,mmhg),stroke,34,percent).
reduces_risk(diastolic_bp_reduction(at_least,5,mmhg),ischemic_heart_disease,21,percent).
reduces_likelihood(diastolic_bp_reduction(at_least,5,mmhg),dementia).
reduces_likelihood(diastolic_bp_reduction(at_least,5,mmhg),heart_failure).
reduces_likelihood(diastolic_bp_reduction(at_least,5,mmhg),cardiovascular_mortality).
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommend_target(expert_groups,general_population,below,140,160,90,100,mmhg).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
similar_targets(cochrane_reviews,people_with_diabetes).
similar_targets(cochrane_reviews,prior_cardiovascular_disease).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
lower_target(at_most,140,90,mmhg).
outweighed_by(lower_target_benefits,intervention_risk,older_moderate_high_risk).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_finding_older_individuals,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommend_target_150_90,many).
recommend_target_for_age(expert_groups,150,90,mmhg,between,60,80,years).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommend_target_for_age(jnc_8,150,90,mmhg,above,60,years).
recommend_target_for_age(american_college_of_physicians,150,90,mmhg,above,60,years).
proportion(experts_in_these_groups,disagree,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,lower_target_diabetes,some).
proportion(expert_groups,lower_target_kidney_disease,some).
proportion(expert_groups,same_target_as_general,some).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(differing_high_risk_targets).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,adults,average_bp,at_least,140,90,mmhg).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(aha_2025,adults,bp,at_least,130,80,mmhg,risk(cardiovascular_disease,10,years,at_least,"7.5",percent)).
recommends_medication(aha_2025,adults,bp,at_least,130,80,mmhg,risk(cardiovascular_disease,10,years,below,"7.5",percent)).
condition_after_lifestyle(aha_2025,bp,above,130,80,mmhg,3,6,months).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_changes,scientific_advisories).
because(no_evidence,lack_of_data).
found_by(no_evidence,cochrane_systematic_review).
-evidence(weight_loss_diets,effect_on_death,hypertension).
-evidence(weight_loss_diets,effect_on_complications,hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found(cochrane_systematic_review,decrease_in_body_weight).
found(cochrane_systematic_review,decrease_in_blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication,hypertension_requiring_immediate_medication).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11,umbrella_review).
alias(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_fiber_intake(guideline_2024,women_with_hypertension,at_least,28,g,daily).
recommended_fiber_intake(guideline_2024,men_with_hypertension,at_least,38,g,daily).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ benefit(increased_dietary_potassium,lowers_hypertension_risk) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_by(dgac_2015,potassium_shortfall_nutrient).
under_consumed_in(potassium,united_states).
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
examined(cochrane_review_2020,walking,blood_pressure,adults).
examined(cochrane_review_2020,walking,heart_rate,adults).
% s175: The 2020 Cochrane review found that walking likely reduces systolic blood pressure, with consistent effects across different age groups and 
reduces(walking,systolic_blood_pressure) :- not -reduces(walking,systolic_blood_pressure).
consistent_effect(walking,across_age_groups).
consistent_effect(walking,both_sexes).
% s176: There was also some evidence that walking may lower diastolic blood pressure and heart rate.
{ lowers(walking,diastolic_blood_pressure) }.
{ lowers(walking,heart_rate) }.
% s177: Overall, the certainty of evidence in the 2020 Cochrane review on walking ranged from moderate to low, depending on the outcome and subgroup
certainty_of_evidence(cochrane_review_2020,walking,moderate_to_low).
depends_on(certainty_of_evidence,outcome_and_subgroup).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
safe(walking) :- not -safe(walking).
accessible(walking) :- not -accessible(walking).
{ effective(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ add_on_to_treatment(stress_reduction_techniques,hypertension) }.
example_of(biofeedback,stress_reduction_techniques).
example_of(transcendental_meditation,stress_reduction_techniques).
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease_alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminders,blood_pressure_control) }.
needs_further_evaluation(self_monitoring).
needs_further_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
proportion(medication_classes,available_for_hypertension,several).
collective_name(antihypertensive_medications,medication_classes).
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
-strong_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended_approach(stepped_care,medication,target_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
because(withdrawal_considered,no_strong_mortality_evidence).
because(withdrawal_considered,no_strong_mi_evidence).
because(withdrawal_considered,no_strong_stroke_evidence).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_benefit_first_line).
example_of(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
inferior(beta_blockers,other_antihypertensives,preventing_cardiovascular_disease).
found_by(beta_blocker_inferiority,cochrane_review).
trials_included(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication,children_with_hypertension).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(comparison_with_placebo,children_with_hypertension).
effect_on_blood_pressure(antihypertensive_medication,children_with_hypertension,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces_further(higher_dose_antihypertensive,blood_pressure,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,hypertension).
blood_pressure(resistant_hypertension,high).
remains_above_target(resistant_hypertension).
despite_drugs(resistant_hypertension,antihypertensive_drug,3,at_least).
administered_simultaneously(antihypertensive_drug,resistant_hypertension).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
causes(nonadherence_to_medication,resistant_hypertension).
importance(nonadherence_to_medication,resistant_hypertension,important).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
should_consist_of(drug_regimen,optimal_doses,confirm_resistant_hypertension).
should_consist_of(drug_regimen,best_tolerated_doses,confirm_resistant_hypertension).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_be_verified_by(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_be_confirmed(adherence_to_therapy,resistant_hypertension).
should_be_excluded(secondary_causes,resistant_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(pseudoresistant_hypertension,resistant_hypertension) :- not addressed(adherence_to_therapy,resistant_hypertension).
proposed_term(apparent_resistant_hypertension,resistant_hypertension) :- not addressed(secondary_causes,resistant_hypertension).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension).
secondary_cause(primary_aldosteronism,resistant_hypertension).
secondary_cause(renal_artery_stenosis,resistant_hypertension).
secondary_cause(pheochromocytoma,resistant_hypertension).
secondary_cause(coarctation_of_aorta,resistant_hypertension).
frequency(obstructive_sleep_apnea,common).
frequency(primary_aldosteronism,common).
frequency(renal_artery_stenosis,common).
frequency(pheochromocytoma,rare).
frequency(coarctation_of_aorta,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension_patient,primary_aldosteronism,1,5).
at_most(ratio_claim,primary_aldosteronism).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,chronic_high_autonomic_activity) }.
known_as(neurogenic_hypertension,resistant_hypertension_cause).
activity(autonomic_nervous_system,high).
{ result_of(resistant_hypertension,neurogenic_hypertension) }.
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
being_studied_for(baroreflex_electrical_therapy,lowering_blood_pressure,resistant_hypertension).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure,one_source).
unmitigated_by(refractory_hypertension,antihypertensive_agent,5,at_least).
agent_classes(antihypertensive_agent,different).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(refractory_hypertension,sympathetic_nervous_system,increased) :- not -activity(refractory_hypertension,sympathetic_nervous_system,increased).
risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
ratio(hypertension,world_population,1,3).
prevalence(hypertension,world_population,33,percent).
in_year(prevalence_estimate,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(hypertension_patient,unaware_of_hypertension,almost_half).
prevalence(unaware_of_hypertension,hypertension_patient,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,1990,650000000).
diagnosed_count(hypertension,2024,1400000000).
increased(diagnosed_count,1990,2024).
caused_by(increase_in_hypertension,older_adults_rise).
mostly_due_to(increase_in_hypertension,older_adults_rise).
location(older_adults_rise,low_income_countries).
location(older_adults_rise,middle_income_countries).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,women).
degree(more_frequent_men,slight).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men(below,50,years),women(below,50,years)).
same_prevalence(hypertension,men(above,50,years),women(above,50,years)).
% s209: In ages above 65 years, more women than men have hypertension.
more_frequent(hypertension,women(above,65,years),men(above,65,years)).
% s210: Hypertension becomes more common with age.
more_common_with(hypertension,age).
% s211: Hypertension is common in high, medium, and low-income countries.
common_in(hypertension,high_income_countries).
common_in(hypertension,medium_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
more_common_in(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
more_common_in(hypertension,diabetic).
ratio_of_frequency(hypertension,diabetic,2).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
highest_rate(hypertension,africa,2019).
rate(hypertension,africa,30,percent,both_sexes).
lowest_rate(hypertension,americas,2019).
rate(hypertension,americas,18,percent,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension_rate,markedly).
rate(hypertension,peru,men,"22.8",percent,lowest).
rate(hypertension,peru,women,"18.4",percent,lowest).
rate(hypertension,paraguay,men,"61.6",percent,highest).
rate(hypertension,paraguay,women,"50.9",percent,highest).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
prevalence_estimate(hypertension_or_treatment,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
prevalence_estimate(hypertension_or_treatment,united_states,29,percent,2004).
prevalence_estimate(hypertension_or_treatment,united_states,32,percent,2017).
count(hypertension,us_adults,76000000,2017).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,46,percent).
in_year(prevalence_46,2017).
caused_by(prevalence_46,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
rate(hypertension,african_american_adults,44,percent).
rank(rate_african_american_adults,highest_in_world).
proportion(data,shows_african_american_highest,some).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_than(rate_hypertension_russians,rate_hypertension_black_americans).
higher_than(rate_hypertension_eastern_europeans,rate_hypertension_black_americans).
degree(higher_than_rate,marked).
argues(other_research,myopic_perspective).
subject_of(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
cause(differences_in_hypertension_rates,multifactorial).
under_study(differences_in_hypertension_rates).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(high_blood_pressure_rate,children,20,years,united_states).
increased(high_blood_pressure_rate,adolescents,20,years,united_states).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
secondary_to(childhood_hypertension,underlying_disorder) :- not -secondary_to(childhood_hypertension,underlying_disorder).
more_often_than(secondary_hypertension,children,adults).
particularly(secondary_hypertension,pre_adolescents).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children).
most_common_secondary_cause(kidney_disease,hypertension,adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_in_children,primary_hypertension,most).
proportion(hypertension_in_adolescents,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
risk_factor(hypertension,premature_death,most_important_preventable).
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
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment,yes).
risk_factor(hypertension,dementia,yes).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_cardiovascular_understanding,william_harvey).
described(william_harvey,blood_circulation).
lifespan(william_harvey,1578,1657).
described_in(blood_circulation,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_published_blood_pressure_measurement(stephen_hales,1733).
occupation(stephen_hales,clergyman).
nationality(stephen_hales,english).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
invented_in_year(cuff_sphygmomanometer,1896).
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
enabled(cuff_sphygmomanometer,hypertension_as_clinical_entity).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_systolic_pressure_measurement).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
described_in_year(korotkoff_sounds,1905).
described_by(korotkoff_sounds,nikolai_korotkoff).
improved(nikolai_korotkoff,sphygmomanometer_technique).
heard_when(korotkoff_sounds,artery_auscultated).
heard_when(korotkoff_sounds,cuff_deflated).
heard_with(korotkoff_sounds,stethoscope).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds,systolic_pressure_measurement).
permitted(korotkoff_sounds,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(hypertensive_crisis_like_symptoms,medieval_persian_texts).
chapter(hypertensive_crisis_like_symptoms,fullness_disease).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(head_heaviness,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(body_redness,fullness_disease).
symptom(body_warmth,fullness_disease).
symptom(prominent_tense_vessels,fullness_disease).
symptom(full_pulse,fullness_disease).
symptom(skin_distension,fullness_disease).
symptom(dense_coloured_urine,fullness_disease).
symptom(loss_of_appetite,fullness_disease).
symptom(weak_eyesight,fullness_disease).
symptom(impaired_thinking,fullness_disease).
symptom(yawning,fullness_disease).
symptom(drowsiness,fullness_disease).
symptom(vascular_rupture,fullness_disease).
symptom(hemorrhagic_stroke,fullness_disease).
% s238: Fullness disease was presumed to be due to an excessive amount of blood within the blood vessels.
presumed_cause(fullness_disease,excessive_blood_in_vessels).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_by_in_year(hypertension,thomas_young,1808).
described_by_in_year(hypertension,richard_bright,1836).
especially(richard_bright,hypertension_description).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
evidence_absent(elevated_blood_pressure_report,kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
definition(systolic_hypertension,systolic_blood_pressure,at_least,160,mmhg).
valid_until(definition_160,1990,s).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
threshold(hypertension,who_ish_guidelines,140,mmhg,1993).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,bloodletting).
historical_treatment(hard_pulse_disease,leeches).
used_to(bloodletting,reduce_blood_quantity).
used_to(leeches,reduce_blood_quantity).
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
treatment_approach(hard_pulse_disease,lifestyle_changes).
treatment_approach(hard_pulse_disease,dietary_program).
avoid(hard_pulse_disease_patient,anger).
avoid(hard_pulse_disease_patient,sexual_intercourse).
avoid(hard_pulse_disease_patient,wine).
avoid(hard_pulse_disease_patient,meat).
avoid(hard_pulse_disease_patient,pastries).
reduce(hard_pulse_disease_patient,meal_volume).
maintain(hard_pulse_disease_patient,low_energy_diet).
use_in_diet(hard_pulse_disease_patient,spinach).
use_in_diet(hard_pulse_disease_patient,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
used_in_period(sodium_restriction,nineteenth_twentieth_centuries).
used_in_period(sympathectomy,nineteenth_twentieth_centuries).
used_in_period(pyrogen_therapy,nineteenth_twentieth_centuries).
proportion(pre_pharmacological_treatment,numerous_side_effects,many).
example_of(rice_diet,sodium_restriction).
defined_as(pyrogen_therapy,injection_causing_fever).
indirectly_reduces(pyrogen_therapy,blood_pressure).
defined_as(sympathectomy,surgical_ablation).
ablation_target(sympathectomy,sympathetic_nervous_system).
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
popular_and_reasonably_effective(tetramethylammonium_chloride).
popular_and_reasonably_effective(hexamethonium).
popular_and_reasonably_effective(hydralazine).
popular_and_reasonably_effective(reserpine).
derived_from(reserpine,rauvolfia_serpentina).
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
is_a(chlorothiazide,thiazide_diuretic).
first(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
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
member_count(world_hypertension_league,85,national_societies).
recognized(world_hypertension_league,unawareness_of_hypertension,hypertensive_population).
proportion_unaware(hypertensive_population,above,50,percent).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(world_hypertension_league,global_awareness_campaign,2005).
reason(global_awareness_campaign,unawareness_of_hypertension).
dedicated_day(world_hypertension_league,world_hypertension_day,17,may).
frequency(world_hypertension_day,yearly).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_reason(hypertension,primary_care_visits,chronic_medical_problem).
location(primary_care_visits,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost_of_hypertension,american_heart_association).
cost(hypertension,direct_and_indirect,"76.6",billion_usd).
cost_year(hypertension,2010).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
location(hypertension_statistics,united_states).
proportion_aware(hypertension_patient,"80",percent).
proportion_taking_medication(hypertension_patient,antihypertensive_medication,"71",percent).
proportion_controlled(aware_hypertension_patient,hypertension,adequately,"48",percent).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,inadequate_diagnosis) }.
{ hampered_by(hypertension_management,inadequate_treatment) }.
{ hampered_by(hypertension_management,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
faces_obstacle(health_care_provider,blood_pressure_control).
obstacle(blood_pressure_control,resistance_to_multiple_medications).
reason_for_resistance(multiple_medications,reach_blood_pressure_goals).
obstacle(blood_pressure_control,health_care_provider).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
faces_challenge(hypertension_patient,adhering_to_medical_schedule).
faces_challenge(hypertension_patient,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
possible(reach_blood_pressure_goals).
reduces_risk(lowering_blood_pressure,death_from_heart_disease,significantly).
reduces_risk(lowering_blood_pressure,death_from_stroke,significantly).
reduces(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
most_important(lowering_blood_pressure_benefits).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,continuing_medication,hypertension_patient).
proportion(hypertension_patient,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicates(systolic_blood_pressure(above,150,mmhg),hypertension,cat).
first_line_treatment(amlodipine,hypertension,cat) :- not -first_line_treatment(amlodipine,hypertension,cat).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
hypertensive(C) :- species(C,cat); systolic_blood_pressure(C,above,170,mmhg).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ monitor_blood_pressure(C,below,160,mmhg) } :- species(C,cat); has_problem(C,kidney_disease).
{ monitor_blood_pressure(C,below,160,mmhg) } :- species(C,cat); has_problem(C,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between_breeds(normal_blood_pressure,dogs,substantially).
diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs) :- not -treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs).
treats(calcium_channel_blocker,hypertension_in_dogs) :- not -treats(calcium_channel_blocker,hypertension_in_dogs).
{ indicated(other_drugs,specific_conditions_causing_hypertension) }.
