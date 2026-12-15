% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
also_known_as(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has_condition(arteries,hypertension).
% s1: High blood pressure usually does not cause symptoms itself.
-causes(hypertension,symptom) :- not causes(hypertension,symptom).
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
occurs_in(premature_death,globally).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,primary_hypertension).
classified_as(hypertension,secondary_hypertension).
also_known_as(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_between(primary_hypertension,hypertension,between,90,95,percent).
defined_as(primary_hypertension,hypertension).
due_to(primary_hypertension,non_specific_lifestyle_factor).
due_to(primary_hypertension,genetic_factor).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increases_risk(excess_salt_intake,primary_hypertension).
increases_risk(excess_body_weight,primary_hypertension).
increases_risk(smoking,primary_hypertension).
increases_risk(physical_inactivity,primary_hypertension).
increases_risk(alcohol_use,primary_hypertension).
lifestyle_factor(excess_salt_intake).
lifestyle_factor(excess_body_weight).
lifestyle_factor(smoking).
lifestyle_factor(physical_inactivity).
lifestyle_factor(alcohol_use).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_between(secondary_hypertension,hypertension,between,5,10,percent).
defined_as(secondary_hypertension,hypertension).
due_to(secondary_hypertension,identifiable_cause).
{ cause_of(chronic_kidney_disease,secondary_hypertension,identifiable_cause) }.
{ cause_of(kidney_artery_narrowing,secondary_hypertension,identifiable_cause) }.
{ cause_of(endocrine_disorder,secondary_hypertension,identifiable_cause) }.
{ cause_of(birth_control_pill_use,secondary_hypertension,identifiable_cause) }.
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
position(systolic_pressure,first_number).
position(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
normal_blood_pressure(adults,systolic_blood_pressure(below,120,mmhg),diastolic_blood_pressure(below,80,mmhg),rest) :- not -normal_blood_pressure(adults,systolic_blood_pressure(below,120,mmhg),diastolic_blood_pressure(below,80,mmhg),rest).
elevated_blood_pressure(adults,systolic_blood_pressure(between,120,129,mmhg),diastolic_blood_pressure(below,80,mmhg),rest) :- not -elevated_blood_pressure(adults,systolic_blood_pressure(between,120,129,mmhg),diastolic_blood_pressure(below,80,mmhg),rest).
defined_as(high_blood_pressure_stage_1,blood_pressure(at_least,130,80,mmhg)) :- not -defined_as(high_blood_pressure_stage_1,blood_pressure(at_least,130,80,mmhg)).
defined_as(high_blood_pressure_stage_2,blood_pressure(at_least,140,90,mmhg)) :- not -defined_as(high_blood_pressure_stage_2,blood_pressure(at_least,140,90,mmhg)).
requires(hypertension,persistent_resting_measurement).
% s10: Different blood pressure numbers apply to children.
differs_for(blood_pressure_numbers,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_blood_pressure_monitoring,office_blood_pressure_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_change,blood_pressure) }.
{ lowers(medication,blood_pressure) }.
{ decreases_risk(lifestyle_change,health_complication) }.
{ decreases_risk(medication,health_complication) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise,blood_pressure).
lowers(reducing_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used_when(blood_pressure_medication,insufficient_lifestyle_change).
used(blood_pressure_medication) :- insufficient(lifestyle_change).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medication,blood_pressure,90,percent).
number_of_drugs(blood_pressure_medication,up_to,3).
taken(blood_pressure_medication,concurrently).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
associated_with(blood_pressure_medication,improved_life_expectancy).
treatment_of(moderately_high_blood_pressure,blood_pressure_medication).
defined_as(moderately_high_blood_pressure,blood_pressure(above,160,100,mmhg)).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(reviews,finding_benefit,some).
finding(reviews,blood_pressure_treatment,unclear_benefit).
finding(reviews,blood_pressure_treatment,no_benefit).
proportion(reviews,finding_unclear_benefit,some).
proportion(reviews,finding_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,population,33,percent).
occurs_in(hypertension,globally).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(hypertensive_people,unaware_of_hypertension,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
believed_factor_in(hypertension,deaths,19,percent).
deaths(hypertension,104,tenth_million).
year(high_blood_pressure_deaths,2019).
occurs_in(high_blood_pressure_deaths,globally).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptom) }.
rarely(accompanied_by(hypertension,symptom)).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,healthcare_for_unrelated_problem) :- not -identified_during(hypertension,healthcare_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(hypertensive_people,reports_headache,some).
proportion(hypertensive_people,reports_lightheadedness,some).
proportion(hypertensive_people,reports_vertigo,some).
proportion(hypertensive_people,reports_tinnitus,some).
proportion(hypertensive_people,reports_altered_vision,some).
proportion(hypertensive_people,reports_fainting,some).
description(tinnitus,buzzing_in_ears).
description(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headache,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting,anxiety) }.
{ -related_to(these_symptoms,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
causes(hypertension,organ_damage) :- long_standing(hypertension); untreated(hypertension).
sign(organ_damage,optic_fundus_change).
detected_by(optic_fundus_change,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_with(hypertensive_retinopathy_severity,hypertension_duration).
correlates_with(hypertensive_retinopathy_severity,hypertension_severity).
degree(correlation,rough).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
is_a(chronic_kidney_disease,organ_damage).
is_a(heart_muscle_thickening,organ_damage).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,specific_additional_sign) }.
{ causes(secondary_hypertension,specific_additional_symptom) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushing_syndrome,hypertension).
causes(cushing_syndrome,truncal_obesity) :- not -causes(cushing_syndrome,truncal_obesity).
causes(cushing_syndrome,glucose_intolerance) :- not -causes(cushing_syndrome,glucose_intolerance).
causes(cushing_syndrome,moon_face) :- not -causes(cushing_syndrome,moon_face).
causes(cushing_syndrome,buffalo_hump) :- not -causes(cushing_syndrome,buffalo_hump).
causes(cushing_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushing_syndrome,purple_abdominal_stretch_marks).
description(buffalo_hump,fat_hump,behind_neck).
description(buffalo_hump,fat_hump,behind_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
causes(hyperthyroidism,increased_appetite) :- not -causes(hyperthyroidism,increased_appetite).
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
causes(renal_artery_stenosis,secondary_hypertension).
{ associated_with(renal_artery_stenosis,abdominal_bruit) }.
location(abdominal_bruit,both_sides_of_midline).
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulse) :- not -causes(coarctation_of_aorta,delayed_femoral_pulse).
causes(coarctation_of_aorta,absent_femoral_pulse) :- not -causes(coarctation_of_aorta,absent_femoral_pulse).
causes(coarctation_of_aorta,decreased_blood_pressure) :- not -causes(coarctation_of_aorta,decreased_blood_pressure).
location(decreased_blood_pressure,lower_extremities).
relative_to(decreased_blood_pressure,lower_extremities,arms).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episode) }.
accompanied_by(abrupt_hypertension_episode,headache).
accompanied_by(abrupt_hypertension_episode,palpitations).
accompanied_by(abrupt_hypertension_episode,pale_appearance).
accompanied_by(abrupt_hypertension_episode,excessive_sweating).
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
used_to(oral_medication,lower_blood_pressure_gradually) :- case_of(hypertensive_urgency).
duration(blood_pressure_lowering,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence_of(hypertensive_emergency,direct_organ_damage).
organ_damage_count(hypertensive_emergency,at_least,1).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
most_affected(hypertensive_emergency,brain).
most_affected(hypertensive_emergency,kidney).
most_affected(hypertensive_emergency,heart).
most_affected(hypertensive_emergency,lung).
{ produces(hypertensive_emergency,confusion) }.
{ produces(hypertensive_emergency,drowsiness) }.
{ produces(hypertensive_emergency,chest_pain) }.
{ produces(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
reduced_to(blood_pressure,stop_ongoing_organ_damage).
-evidence(randomized_controlled_trial,rapid_reduction).
applies_to(rapid_reduction,hypertensive_emergency).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancies,between,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure(above,140,90,mmhg),hypertension_in_pregnancy).
measurements_required(hypertension_in_pregnancy,2).
interval(blood_pressure_measurements,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
group(pregnancy_hypertension).
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birth_weight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
group(complicated_hypertensive_women).
group(uncomplicated_normotensive_women).
relative_risk(complicated_hypertensive_women,cardiovascular_disease,3,times).
compared_with(complicated_hypertensive_women,uncomplicated_normotensive_women).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,increased_blood_pressure).
characterised_by(pre_eclampsia,protein_in_urine).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent).
occurs_in(maternal_deaths,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
relative_risk(pre_eclampsia,perinatal_death,2,times).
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
has_many(eclampsia,serious_complication,several).
complication(eclampsia,vision_loss).
complication(eclampsia,brain_swelling).
complication(eclampsia,seizures).
complication(eclampsia,kidney_failure).
complication(eclampsia,pulmonary_edema).
complication(eclampsia,disseminated_intravascular_coagulation).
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
{ causes(hypertension_in_older_infants,headache) }.
{ causes(hypertension_in_older_infants,unexplained_irritability) }.
{ causes(hypertension_in_older_infants,fatigue) }.
{ causes(hypertension_in_older_infants,failure_to_thrive) }.
{ causes(hypertension_in_older_infants,blurred_vision) }.
{ causes(hypertension_in_older_infants,nosebleeds) }.
{ causes(hypertension_in_older_infants,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
results_from(primary_hypertension,gene_environment_interaction).
complexity(gene_environment_interaction,complex).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
genetic_variants(blood_pressure,common,above,2000).
effect_size(common_genetic_variant,blood_pressure,small).
associated_with(common_genetic_variant,hypertension).
genetic_variants(blood_pressure,rare,some).
effect_size(rare_genetic_variant,blood_pressure,large).
associated_with(rare_genetic_variant,hypertension).
proportion(genetic_variants,rare,some).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ via(dna_methylation,vascular_or_renal_function) }.
evidence(dna_methylation,links_variation_to_pressure).
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_lifestyle_societies).
risk_of_hypertension_in_later_life(western_lifestyle_societies,substantial).
proportion(western_lifestyle_societies,substantial_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_factor,influences_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diet,blood_pressure).
lowers(increasing_dietary_potassium,blood_pressure).
lowers(high_dietary_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
role_clarity(caffeine_consumption,blood_pressure,less_clear).
role_clarity(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(average_blood_pressure_winter,average_blood_pressure_summer).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor_for(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,hypertension).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
exposure(arsenic,drinking_water).
associated_with(arsenic,elevated_blood_pressure).
associated_with(arsenic,hypertension).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown_if_causal(periodontal_disease,hypertension).
unknown_if_causal(air_pollution,hypertension).
unknown_if_causal(arsenic,hypertension).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_blood_uric_acid,hypertension).
evidence_for(mendelian_randomization_studies,causal_relationship(gout,hypertension)).
evidence_for(clinical_trials,causal_relationship(gout,hypertension)).
evidence_for(mendelian_randomization_studies,causal_relationship(elevated_blood_uric_acid,hypertension)).
evidence_for(clinical_trials,causal_relationship(elevated_blood_uric_acid,hypertension)).
causal_relationship(gout,hypertension) :- not -causal_relationship(gout,hypertension).
causal_relationship(elevated_blood_uric_acid,hypertension) :- not -causal_relationship(elevated_blood_uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,elevated_blood_pressure).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor_for(low_birth_weight,adult_essential_hypertension) }.
{ risk_factor_for(maternal_smoking,adult_essential_hypertension) }.
{ risk_factor_for(lack_of_breastfeeding,adult_essential_hypertension) }.
early_life_event(low_birth_weight).
early_life_event(maternal_smoking).
early_life_event(lack_of_breastfeeding).
strength_of_relationship(early_life_event,adult_essential_hypertension,weak).
mechanism_status(early_life_event,adult_essential_hypertension,unclear).
% s73: Secondary hypertension results from an identifiable cause.
causes(identifiable_cause,secondary_hypertension).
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
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
endocrine_condition(cushing_syndrome).
endocrine_condition(hyperthyroidism).
endocrine_condition(hypothyroidism).
endocrine_condition(acromegaly).
endocrine_condition(conn_syndrome).
endocrine_condition(hyperaldosteronism).
endocrine_condition(hyperparathyroidism).
endocrine_condition(pheochromocytoma).
caused_by(renal_artery_stenosis,atherosclerosis).
caused_by(renal_artery_stenosis,fibromuscular_dysplasia).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
cause_of(obesity,secondary_hypertension).
cause_of(sleep_apnea,secondary_hypertension).
cause_of(pregnancy,secondary_hypertension).
cause_of(coarctation_of_aorta,secondary_hypertension).
cause_of(liquorice_eating,secondary_hypertension).
intake(liquorice_eating,excessive).
cause_of(alcohol_drinking,secondary_hypertension).
intake(alcohol_drinking,excessive).
cause_of(prescription_medicine,secondary_hypertension).
cause_of(herbal_remedy,secondary_hypertension).
cause_of(stimulant,secondary_hypertension).
qualifier(prescription_medicine,certain).
example_of(cocaine,stimulant).
example_of(methamphetamine,stimulant).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
review_year(alcohol_blood_pressure_review,2018).
increases(alcohol,blood_pressure,males,any_amount).
increases_risk(alcohol,blood_pressure,females,drinks(above,2,daily)).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
accounts_for(total_peripheral_resistance,high_pressure,established_essential_hypertension).
cardiac_output(established_essential_hypertension,normal).
proportion(essential_hypertension_patient,established,most).
resistance(essential_hypertension_patient,blood_flow,increased).
proportion(essential_hypertension_patient,normal_cardiac_output,most).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence_for(hyperkinetic_borderline_hypertension,some_younger_people).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
synonym(borderline_hypertension,prehypertension).
proportion(younger_people_with_prehypertension,hyperkinetic_borderline_hypertension,some).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops_into(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output_change(hyperkinetic_borderline_hypertension,falls_with_age).
peripheral_resistance_change(hyperkinetic_borderline_hypertension,rises_with_age).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of,hemodynamic_pattern,people_developing_hypertension).
pattern(hemodynamic_pattern,high_resistance,normal_cardiac_output).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
{ contributes_to(capillary_reduction,increased_peripheral_resistance) }.
mainly_attributable_to(increased_peripheral_resistance,small_artery_narrowing).
mainly_attributable_to(increased_peripheral_resistance,arteriole_narrowing).
narrowing_type(small_artery_narrowing,structural).
narrowing_type(arteriole_narrowing,structural).
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unknown_if_role(arteriolar_vasoconstriction,hypertension).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,decreased_peripheral_venous_compliance).
{ increases(decreased_peripheral_venous_compliance,venous_return) }.
{ increases(decreased_peripheral_venous_compliance,cardiac_preload) }.
{ causes(decreased_peripheral_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor_for(higher_heart_rate_variability,atrial_fibrillation_in_hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
increased(pulse_pressure,older_people_with_hypertension) :- not -increased(pulse_pressure,older_people_with_hypertension).
defined_as(pulse_pressure,difference,systolic_blood_pressure,diastolic_blood_pressure).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(high_pulse_pressure,abnormally_high_systolic_pressure) }.
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
synonym(isolated_systolic_hypertension,increased_pulse_pressure_condition).
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(high_pulse_pressure,increased_arterial_stiffness).
accompanies(increased_arterial_stiffness,aging) :- not -accompanies(increased_arterial_stiffness,aging).
{ exacerbated_by(increased_arterial_stiffness,hypertension) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
has_many(peripheral_resistance_rise_explanation,proposed_mechanism,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicates(sympathetic_nervous_system_abnormality,peripheral_resistance_rise).
implicates(kidney_salt_handling,peripheral_resistance_rise).
implicates(kidney_water_handling,peripheral_resistance_rise).
proportion(evidence,implicates_kidney_disturbance,most).
proportion(evidence,implicates_sympathetic_abnormality,most).
particularly(renin_angiotensin_abnormality,kidney_salt_handling).
particularly(renin_angiotensin_abnormality,kidney_water_handling).
location(renin_angiotensin_abnormality,intrarenal).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension) :- not -contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension).
-mutually_exclusive(kidney_salt_handling,sympathetic_nervous_system_abnormality).
-mutually_exclusive(kidney_water_handling,sympathetic_nervous_system_abnormality).
contributes_to(kidney_salt_handling,primary_hypertension) :- not -contributes_to(kidney_salt_handling,primary_hypertension).
contributes_to(kidney_water_handling,primary_hypertension) :- not -contributes_to(kidney_water_handling,primary_hypertension).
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
has_many(interleukin_17,immune_signal,several).
% s94: Excessive sodium or insufficient potassium in the diet leads to excessive intracellular sodium, which contracts vascular smooth muscle, rest
causes(diet_sodium,excessive_intracellular_sodium,excessive).
causes(diet_potassium,excessive_intracellular_sodium,insufficient).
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
diagnosed_based_on(hypertension,resting_blood_pressure,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,elevated_blood_pressure_measurement,occasions(at_least,2)).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for(proper_measurement_technique,accurate_diagnosis_of_hypertension).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement).
changes_reading(improper_blood_pressure_measurement,blood_pressure,up_to,10,mmhg).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis) }.
{ leads_to(improper_blood_pressure_measurement,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
has_many(measurement_technique,step,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly,duration(at_least,5,minutes)).
cuff(blood_pressure_measurement,properly_fitted).
followed_by(sitting_quietly,cuff_application).
applied_to(cuff_application,upper_arm).
condition(upper_arm,bare).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
position(person_measured,seated_back_supported).
position(person_measured,feet_flat_on_floor).
position(person_measured,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
avoid(person_measured,talking).
avoid(person_measured,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
arm_position(measured_arm,supported).
supported_on(measured_arm,flat_surface).
level(measured_arm,heart).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should_be_done_in(blood_pressure_measurement,quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
used_to(stethoscope,listen_to_brachial_artery).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
deflation_rate(blood_pressure_cuff,slow,2,3,mmhg_per_second).
listen_for(cuff_deflation,korotkoff_sounds).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should_do_before(bladder_emptying,blood_pressure_measurement).
increases_by(full_bladder,blood_pressure,up_to,15,10,mmhg).
recommended_because(bladder_emptying,full_bladder_raises_pressure).
increases(full_bladder,blood_pressure).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should_obtain(blood_pressure_readings,count(at_least,2),spacing(between,1,2,minutes)).
recommended_because(multiple_readings,accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_hypertension_diagnosis).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
especially(exception_to_most_accurate,poor_organ_function).
exception_to_most_accurate(ambulatory_blood_pressure_monitoring,high_blood_pressure_readings).
degree(high_blood_pressure_readings,very_high).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_blood_pressure_monitor,24,hours).
available(home_blood_pressure_machine,any,any).
led_to(avoiding_misdiagnosis,protocol_change).
about(avoiding_misdiagnosis,white_coat_hypertension).
importance(avoiding_misdiagnosis,high).
about(protocol_change,hypertension_diagnosis).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_alternative(united_kingdom,home_blood_pressure_monitoring,7,days).
best_practice(united_kingdom,clinic_reading_follow_up,ambulatory_blood_pressure_measurement).
condition(clinic_reading_follow_up,single_raised_reading).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,blood_pressure_measurement,outside_healthcare).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration_in_diagnosis(pseudohypertension,hypertension) }.
{ requires_consideration_in_diagnosis(noncompressibility_artery_syndrome,hypertension) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
due_to(pseudohypertension,arterial_calcification) :- not -due_to(pseudohypertension,arterial_calcification).
causes(arterial_calcification,abnormally_high_cuff_readings).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
defined_as(orthostatic_hypertension,blood_pressure,increase,standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing_after_diagnosis(find_secondary_hypertension) }.
{ further_testing_after_diagnosis(identify_comorbidity) }.
{ further_testing_after_diagnosis(identify_organ_damage) }.
{ further_testing_after_diagnosis(cardiovascular_risk_stratification) }.
example_of(diabetes,comorbidity).
example_of(chronic_kidney_disease,hypertension_caused_organ_damage).
example_of(heart_muscle_thickening,hypertension_caused_organ_damage).
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(secondary_hypertension,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(primary_hypertension,adolescents).
more_common_in(primary_hypertension,adults).
synonym(primary_hypertension,essential_hypertension).
has_many(primary_hypertension,risk_factor,many).
risk_factor_for(obesity,primary_hypertension).
risk_factor_for(family_history_of_hypertension,primary_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment,complete_history).
should_include(initial_assessment,physical_examination).
timing(initial_assessment,upon_hypertension_diagnosis).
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
{ cause_of(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
provides(egfr,baseline_kidney_function).
qualifier(antihypertensive_drug,certain).
{ used_to(egfr,monitor_drug_side_effects) }.
{ affects(antihypertensive_drug,kidney_function) }.
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_as(urine_protein_test,secondary_indicator,kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_comorbidity).
used_to(glucose_test,identify_comorbidity).
example_of(hyperlipidemia,comorbidity).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
example_of(heart_muscle_thickening,heart_strain_evidence).
example_of(silent_heart_attack,prior_minor_heart_disturbance).
used_to(electrocardiogram,check_prior_heart_disturbance).
used_to(electrocardiogram,check_heart_strain).
caused_by(heart_strain,hypertension).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstance_of_measurement,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure,different).
uses_thresholds(hypertension_guidelines,home_blood_pressure,different).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure,different).
also_known_as(office_blood_pressure,clinic_blood_pressure).
defined_as(ambulatory_blood_pressure,automated_device_measurement).
duration(ambulatory_blood_pressure,24,hours).
measured_by(home_blood_pressure,patient).
measured_at(home_blood_pressure,home).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence(hypertension,newborns,between,2,30,tenth_percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
must_consider(blood_pressure_normality,newborns,gestational_age).
must_consider(blood_pressure_normality,newborns,postconceptional_age).
must_consider(blood_pressure_normality,newborns,birth_weight).
has_many(blood_pressure_normality,factor,many).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
has_many(hypertension_definition,visit,several).
prevalence(hypertension,children_and_adolescents,between,1,5,percent).
defined_as(hypertension,high_blood_pressure).
measured_over(hypertension,visits).
associated_with(hypertension,long_term_risk,ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,childhood).
defined_as(hypertension_in_children,systolic_or_diastolic_blood_pressure(at_least,95,percentile)).
occasions(hypertension_in_children,at_least,3).
appropriate_for(percentile_reference,sex).
appropriate_for(percentile_reference,age).
appropriate_for(percentile_reference,height).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm(hypertension,repeated_visits,child_hypertension_diagnosis).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(adolescents_hypertension_criteria,same_as_adults).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
burden_experienced_by(hypertension,people_not_labeled_hypertensive,much).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
consequence_of(population_strategies_required,burden_in_unlabeled_people).
required(population_strategies,reduce,consequence_of_hypertension).
required(population_strategies,reduce,need_for_antihypertensives).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_to(lifestyle_change,lowering_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_change,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ lowers_as_much_as(effective_lifestyle_modification,blood_pressure,individual_antihypertensive_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modification,single_lifestyle_modification) }.
combination_size(lifestyle_modification,at_least,2).
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
considerable_evidence(reducing_dietary_salt,lowers,blood_pressure).
uncertain(reducing_dietary_salt,reduces,mortality).
uncertain(reducing_dietary_salt,reduces,cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(association_sodium_outcomes,people_with_hypertension).
association(high_sodium_intake,adverse_outcomes).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake,sodium_intake(below,3,g,daily)).
missing(randomized_controlled_trial_results,sodium_reduction).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,associated_with(periodontitis,poor_cardiovascular_health_status)).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
identified_in_year(nhbpep_recommendation,2004).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
recommends(nhbpep,blood_pressure_measurement,children,age(at_least,3,years)).
measurement_frequency(blood_pressure_measurement,children,at_least,1,per_visit).
measurement_setting(blood_pressure_measurement,every_health_visit).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_for_hypertension,benefit_harm_balance,children_without_symptoms).
insufficient_evidence(screening_for_hypertension,benefit_harm_balance,adolescents_without_symptoms).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends(uspstf,screening_for_hypertension,adults,age(at_least,18,years),office_blood_pressure_measurement).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
published_in_year(review_on_diastolic_reduction,2003).
{ decreases_risk(diastolic_blood_pressure_reduction(5,mmhg),stroke,34,percent) }.
{ decreases_risk(diastolic_blood_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent) }.
{ reduces_likelihood(diastolic_blood_pressure_reduction(5,mmhg),dementia) }.
{ reduces_likelihood(diastolic_blood_pressure_reduction(5,mmhg),heart_failure) }.
{ reduces_likelihood(diastolic_blood_pressure_reduction(5,mmhg),cardiovascular_mortality) }.
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target,treated_hypertension).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,blood_pressure(below,140,90,160,100,mmhg)).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_cvd).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
target_studied(lower_than_standard_target,blood_pressure(at_most,140,90,mmhg)).
found(cochrane_reviews,benefits_outweighed_by_risk,older_individuals,moderate_cv_risk).
found(cochrane_reviews,benefits_outweighed_by_risk,older_individuals,high_cv_risk).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_older_finding,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg) :- not -recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
proportion(expert_groups,recommends_150_90_target,many).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
disagree(some_experts,jnc_8_recommendation).
proportion(experts_in_groups,disagree_with_recommendation,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
applies_to(recommend_lower_target,people_with_diabetes).
applies_to(recommend_lower_target,people_with_ckd).
proportion(expert_groups,recommend_same_target,others).
same_as(recommend_same_target,general_population).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(different_targets,high_risk_individuals).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,adults,average_blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),cardiovascular_risk(at_least,75,tenth_percent,10,years)).
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),cardiovascular_risk(below,75,tenth_percent,10,years),blood_pressure_remaining(above,130,80,mmhg),after(between,3,6,months),lifestyle_modification).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_change).
includes(lifestyle_change,dietary_change).
includes(lifestyle_change,physical_activity).
includes(lifestyle_change,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_change,scientific_advisories).
-evidence(weight_loss_diet,effect_on_death,people_with_hypertension).
-evidence(weight_loss_diet,effect_on_adverse_events,people_with_hypertension).
reason_no_evidence(cochrane_systematic_review,lack_of_data).
-evidence(weight_loss_diet,effect_on_complications,people_with_hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found_decrease(cochrane_systematic_review,body_weight).
found_decrease(cochrane_systematic_review,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_change,single_medication).
{ exceeds_effectiveness(lifestyle_change,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_change,medication,hypertension_requiring_immediate_medication).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11,umbrella_review).
expands(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_in_year(fiber_guideline,2024).
recommends_intake(fiber_guideline,women_with_hypertension,dietary_fiber_intake(at_least,28,g,daily)).
recommends_intake(fiber_guideline,men_with_hypertension,dietary_fiber_intake(at_least,38,g,daily)).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ benefit(increasing_dietary_potassium,lowering_risk_of_hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_by(dgac_2015,potassium_shortfall_nutrient).
under_consumed_in(potassium,united_states).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
recommended_because(avoid_potassium_supplements,risk_of_high_potassium).
-should_take(people_on_ace_inhibitors,potassium_supplement).
-should_take(people_on_arbs,potassium_supplement).
-should_take(people_on_ace_inhibitors,potassium_enriched_salt).
-should_take(people_on_arbs,potassium_enriched_salt).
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
{ considered_as_add_on(biofeedback,hypertension_treatment) }.
{ considered_as_add_on(transcendental_meditation,hypertension_treatment) }.
-evidence(stress_reduction_technique,prevents,cardiovascular_disease).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminder,blood_pressure_control) }.
needs_further_evaluation(self_monitoring).
needs_further_evaluation(appointment_reminder).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
has_many(antihypertensive_medication,class,several).
available_for(antihypertensive_medication,hypertension).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line_for(thiazide_diuretic,hypertension).
first_line_for(calcium_channel_blocker,hypertension).
first_line_for(ace_inhibitor,hypertension).
first_line_for(angiotensin_receptor_blocker,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_antihypertensive_medication) }.
{ used_in_combination(first_line_antihypertensive_medication) }.
-recommended_together(ace_inhibitor,angiotensin_receptor_blocker).
{ minimizes(combination_therapy,counter_regulatory_mechanism) }.
insufficient_evidence(first_line_combination_therapy,strength).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,medication,target_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
recommended_because(withdrawal_consideration,no_strong_evidence,mortality).
recommended_because(withdrawal_consideration,no_strong_evidence,myocardial_infarction).
recommended_because(withdrawal_consideration,no_strong_evidence,stroke).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
example_of(atenolol,beta_blocker).
previously_thought(beta_blocker,similar_benefit,first_line_therapy).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
found(cochrane_review,beta_blocker_inferior,other_antihypertensive_medication,preventing_cardiovascular_disease).
trials_included(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication_prescription,children_with_hypertension).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(antihypertensive_medication_vs_placebo,children_with_hypertension).
effect_on_blood_pressure(antihypertensive_medication,children_with_hypertension,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces_further(higher_dose_antihypertensive_medication,blood_pressure,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,blood_pressure_status(above_target)).
remains_above_target(resistant_hypertension,blood_pressure).
despite(resistant_hypertension,antihypertensive_drug,prescribed_count(at_least,3)).
prescribed_simultaneously(antihypertensive_drug,resistant_hypertension).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
cause(medication_nonadherence,resistant_hypertension,important).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
should_consist_of(drug_regimen,confirmation_of_resistant_hypertension,optimal_doses).
should_consist_of(drug_regimen,confirmation_of_resistant_hypertension,best_tolerated_doses).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_be_verified_by(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_be_confirmed(adherence_to_therapy,resistant_hypertension).
should_be_excluded(secondary_cause,resistant_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(pseudoresistant_hypertension) :- not addressed(adherence_to_therapy); not addressed(secondary_cause).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension) :- not -secondary_cause(obstructive_sleep_apnea,resistant_hypertension).
secondary_cause(primary_aldosteronism,resistant_hypertension) :- not -secondary_cause(primary_aldosteronism,resistant_hypertension).
secondary_cause(renal_artery_stenosis,resistant_hypertension) :- not -secondary_cause(renal_artery_stenosis,resistant_hypertension).
{ secondary_cause(pheochromocytoma,resistant_hypertension) }.
{ secondary_cause(coarctation_of_aorta,resistant_hypertension) }.
frequency(obstructive_sleep_apnea,common).
frequency(primary_aldosteronism,common).
frequency(renal_artery_stenosis,common).
frequency(pheochromocytoma,rare).
frequency(coarctation_of_aorta,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,1,5).
at_most_share(resistant_hypertension,primary_aldosteronism,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,autonomic_nervous_system_activity) }.
activity(autonomic_nervous_system,high).
duration_of_activity(autonomic_nervous_system,chronic).
known_as(resistant_hypertension,neurogenic_hypertension).
cause_of(autonomic_nervous_system,resistant_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
being_studied_for(baroreflex_electrical_therapy,lowering_blood_pressure).
mechanism(baroreflex_electrical_therapy,stimulate_baroreflex).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_by_source(refractory_hypertension,blood_pressure_unmitigated).
despite(refractory_hypertension,antihypertensive_agent,concurrent_count(at_least,5)).
agent_classes(antihypertensive_agent,different).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(sympathetic_nervous_system,increased,refractory_hypertension) :- not -activity(sympathetic_nervous_system,increased,refractory_hypertension).
risk(refractory_hypertension,severe_cardiovascular_disease,high) :- not -risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high) :- not -risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
ratio(hypertension,world_population,1,3).
prevalence(hypertension,world_population,33,percent).
estimated_in_year(prevalence_hypertension,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(hypertension_patient,unaware_of_hypertension,half).
prevalence(unaware_of_hypertension,hypertension_patient,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,650,million,1990).
diagnosed_count(hypertension,14,tenth_billion,2024).
increased(diagnosed_count_hypertension,from_1990,to_2024).
due_to(increase_of_hypertension,rise_in_older_adults).
location(rise_in_older_adults,low_income_countries).
location(rise_in_older_adults,middle_income_countries).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,slightly).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men,age(below,50,years),women,age(below,50,years)).
equal_prevalence(hypertension,men,age(above,50,years),women,age(above,50,years)).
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
ratio_of_frequency(hypertension,diabetics,2,times).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
rate(hypertension,africa,30,percent,2019).
rate(hypertension,americas,18,percent,2019).
highest_rate_region(hypertension,africa,2019).
lowest_rate_region(hypertension,americas,2019).
applies_to(rate_hypertension,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension_rate,markedly).
rate(hypertension,peru_men,228,tenth_percent,lowest).
rate(hypertension,peru_women,184,tenth_percent,lowest).
rate(hypertension,paraguay_men,616,tenth_percent,highest).
rate(hypertension,paraguay_women,509,tenth_percent,highest).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
prevalence(hypertension_or_medication,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
prevalence(hypertension_or_medication,united_states,29,percent,2004).
prevalence(hypertension_or_medication,united_states,32,percent,2017).
count(hypertension,us_adults,76,million,2017).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,46,percent,2017).
cause_of_change(prevalence_2017,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
rate(hypertension,african_american_adults,44,percent).
source(data,hypertension_rate,some).
proportion(data,african_american_highest_rate,some).
rate_rank(hypertension,african_american_adults,highest_group).
location(african_american_adults,united_states).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_rate(hypertension,russians,black_americans,markedly).
higher_rate(hypertension,eastern_europeans,black_americans,markedly).
argues(other_research,myopic_perspective).
subject_of(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
cause(hypertension_rate_difference,multifactorial).
under_study(hypertension_rate_difference).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(high_blood_pressure_rate,children,united_states,20,years).
increased(high_blood_pressure_rate,adolescents,united_states,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(hypertension,children,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children).
most_common_secondary_cause(kidney_disease,hypertension,adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_cases_children,primary_hypertension,most).
proportion(hypertension_cases_adolescents,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
risk_factor(hypertension,premature_death,most_important_preventable).
scope(risk_factor_hypertension,worldwide).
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
increases_risk(hypertension,cardiovascular_disease).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment).
risk_factor(hypertension,dementia).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_understanding_cardiovascular_system,william_harvey_work).
profession(william_harvey,physician).
life_years(william_harvey,1578,1657).
described(william_harvey,blood_circulation).
described_in(blood_circulation,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_measurement(blood_pressure,stephen_hales,1733).
profession(stephen_hales,clergyman).
nationality(stephen_hales,english).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
came_into_own(hypertension_as_clinical_entity,sphygmomanometer_invention).
invented_in_year(cuff_sphygmomanometer,1896).
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_systolic_pressure_measurement).
location(systolic_pressure_measurement,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,blood_pressure_measurement,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
heard_when(korotkoff_sounds,cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
chapter(fullness_disease,medieval_persian_texts).
discussed_in(hypertensive_crisis_symptoms,medieval_persian_texts).
similar_to(hypertensive_crisis_symptoms,hypertensive_crisis).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(heaviness_in_head,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_feel,fullness_disease).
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
described_as_disease(hypertension,thomas_young,1808).
described_as_disease(hypertension,richard_bright,1836).
especially(richard_bright).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
life_years(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
-evidence_of(elevated_blood_pressure,kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
valid_until(definition_systolic_hypertension,year_1990s).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_as(hypertension,blood_pressure_threshold(at_least,140,mmhg)).
defined_by(hypertension_threshold,who_ish_guidelines,1993).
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
treatment_approach(hard_pulse_disease,lifestyle_change).
treatment_approach(hard_pulse_disease,dietary_program).
avoid(hard_pulse_disease,anger).
avoid(hard_pulse_disease,sexual_intercourse).
avoid(hard_pulse_disease,wine).
avoid(hard_pulse_disease,meat).
avoid(hard_pulse_disease,pastries).
recommended(hard_pulse_disease,reduced_meal_volume).
recommended(hard_pulse_disease,low_energy_diet).
recommended(hard_pulse_disease,spinach).
recommended(hard_pulse_disease,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
used_in_period(sodium_restriction,hypertension,nineteenth_twentieth_centuries).
used_in_period(sympathectomy,hypertension,nineteenth_twentieth_centuries).
used_in_period(pyrogen_therapy,hypertension,nineteenth_twentieth_centuries).
has_many(treatment_modality,side_effect,many).
example_of(rice_diet,sodium_restriction).
definition(pyrogen_therapy,injection_causing_fever).
indirectly_reduces(pyrogen_therapy,blood_pressure).
before(effective_pharmacological_treatment,these_modalities).
definition(sympathectomy,surgical_ablation).
ablation_target(sympathectomy,sympathetic_nervous_system).
% s247: The first chemical for hypertension, sodium thiocyanate, was used in 1900 but had many side effects and was unpopular.
first_chemical_for(sodium_thiocyanate,hypertension).
used_in_year(sodium_thiocyanate,1900).
has_many(sodium_thiocyanate,side_effect,many).
popularity(sodium_thiocyanate,unpopular).
% s248: Several other agents were developed after the Second World War, the most popular and reasonably effective of which were tetramethylammonium 
developed_after(tetramethylammonium_chloride,second_world_war).
developed_after(hexamethonium,second_world_war).
developed_after(hydralazine,second_world_war).
developed_after(reserpine,second_world_war).
popularity(tetramethylammonium_chloride,most_popular).
popularity(hexamethonium,most_popular).
popularity(hydralazine,most_popular).
popularity(reserpine,most_popular).
effectiveness(tetramethylammonium_chloride,reasonably_effective).
effectiveness(hexamethonium,reasonably_effective).
effectiveness(hydralazine,reasonably_effective).
effectiveness(reserpine,reasonably_effective).
derived_from(reserpine,rauvolfia_serpentina).
medicinal_plant(rauvolfia_serpentina).
developed_after(other_agents,second_world_war).
proportion(other_agents,developed,several).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
major_breakthrough(oral_agent_discovery).
tolerability(oral_agent,well_tolerated).
discovery_of(oral_agent,first).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
is_a(chlorothiazide,thiazide_diuretic).
first_of_class(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
is_a(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as_antihypertensive(beta_blocker).
developed_as_antihypertensive(calcium_channel_blocker).
developed_as_antihypertensive(ace_inhibitor).
developed_as_antihypertensive(angiotensin_receptor_blocker).
developed_as_antihypertensive(renin_inhibitor).
after(beta_blocker,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
leading_cause(hypertension,cardiovascular_mortality,who).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
member_count(world_hypertension_league,85,national_societies).
type(world_hypertension_league,umbrella_organization).
recognized_by(world_hypertension_league,unaware_of_hypertension).
proportion_unaware(hypertension_patient,above,50,percent).
scope(proportion_unaware,worldwide).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(world_hypertension_league,global_awareness_campaign,2005).
initiated_to_address(global_awareness_campaign,unaware_of_hypertension).
dedicated(world_hypertension_league,world_hypertension_day).
date(world_hypertension_day,17,may,annually).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_cause_of_visits(hypertension,chronic_medical_problem,primary_health_care_providers,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_cost(american_heart_association,hypertension,2010,-709411328,dollars).
cost_includes(hypertension,direct_costs).
cost_includes(hypertension,indirect_costs).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
aware_of_condition(people_with_hypertension,80,percent,united_states).
takes_medication(people_with_hypertension,antihypertensive_medication,71,percent,united_states).
adequately_control(people_aware_of_hypertension,hypertension,48,percent,united_states).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,inadequate_diagnosis) }.
{ hampered_by(hypertension_management,inadequate_treatment) }.
{ hampered_by(hypertension_management,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(health_care_provider,blood_pressure_control,resistance_to_multiple_medications).
has_many(health_care_provider,obstacle,many).
obstacle_to(obstacle,blood_pressure_control).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
possible(achieving_blood_pressure_goals).
reduces_risk(lowering_blood_pressure,death_from_heart_disease).
reduces_risk(lowering_blood_pressure,death_from_stroke).
reduces_risk(lowering_blood_pressure,development_of_debilitating_conditions).
most_important(lowering_blood_pressure,reduces_risk_of_death).
reduces_cost(lowering_blood_pressure,advanced_medical_care).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,continuing_medication,patients).
proportion(patients,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicated_by(hypertension,cat,systolic_blood_pressure(above,150,mmhg)).
first_line_treatment(amlodipine,hypertension,cat) :- not -first_line_treatment(amlodipine,hypertension,cat).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
defined_as(hypertensive_cat,systolic_blood_pressure(above,170,mmhg)).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ needs_monitoring(cat,blood_pressure(below,160,mmhg)) } :- has_problem(cat,kidney_disease).
{ needs_monitoring(cat,blood_pressure(below,160,mmhg)) } :- has_problem(cat,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between_breeds(normal_blood_pressure,dogs,substantially).
diagnosed_when(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed_when(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed_when(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs) :- not -treats(renin_angiotensin_system_inhibitor,hypertension_in_dogs).
treats(calcium_channel_blocker,hypertension_in_dogs) :- not -treats(calcium_channel_blocker,hypertension_in_dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension) }.
