% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
synonym(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,elevated,persistently) :- has_condition(P,hypertension); in_arteries(P).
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
cause_of(hypertension,premature_death,worldwide).
risk_level(hypertension,major_cause_of_death).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,primary_hypertension).
classified_as(hypertension,secondary_hypertension).
synonym(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_percent(primary_hypertension,hypertension,between,90,95,percent).
due_to(primary_hypertension,non_specific_lifestyle_factors).
due_to(primary_hypertension,genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
associated_with(excess_dietary_salt,primary_hypertension).
associated_with(excess_body_weight,primary_hypertension).
associated_with(smoking,primary_hypertension).
associated_with(physical_inactivity,primary_hypertension).
associated_with(alcohol_drinking,primary_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_percent(secondary_hypertension,hypertension,between,5,10,percent).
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
normal_blood_pressure(most_adults,systolic_pressure(below,120,mmhg),diastolic_pressure(below,80,mmhg),at_rest).
elevated_blood_pressure(most_adults,systolic_pressure(between,120,129,mmhg),diastolic_pressure(below,80,mmhg)).
high_blood_pressure_stage(most_adults,stage_1,blood_pressure(at_least,130,80,mmhg),persistently).
high_blood_pressure_stage(most_adults,stage_2,blood_pressure(at_least,140,90,mmhg),persistently).
% s10: Different blood pressure numbers apply to children.
different_values_apply(blood_pressure,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_bp_monitoring,office_bp_measurement).
duration(ambulatory_bp_monitoring,24,hours).
more_accurate(ambulatory_bp_monitoring,office_bp_measurement) :- not -more_accurate(ambulatory_bp_monitoring,office_bp_measurement).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
{ lowers(lifestyle_changes,health_complications) }.
{ lowers(medications,health_complications) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise_training,blood_pressure).
lowers(reduced_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications,hypertension) :- not sufficient(lifestyle_changes,hypertension).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls_in_people(blood_pressure_medications,blood_pressure,90,percent,at_most,3,medications).
controls(blood_pressure_medications,blood_pressure,at_most,3,medications).
proportion_controlled(blood_pressure_medications,people,90,percent).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
associated_with(bp_medication_treatment,improved_life_expectancy).
defined_as(moderately_high_blood_pressure,blood_pressure(above,160,100,mmhg)).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(reviews,finding_benefit,some).
proportion(reviews,finding_unclear_benefit,some).
proportion(reviews,finding_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
rate(hypertension,population,33,percent,globally).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(people_with_hypertension,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
believed_factor_in_deaths(hypertension,19,percent,2019).
deaths(hypertension,104,tenth_million,2019,globally).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_by(hypertension,health_screening) :- not -identified_by(hypertension,health_screening).
identified_by(hypertension,seeking_care_unrelated_problem) :- not -identified_by(hypertension,seeking_care_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(people_with_hypertension,reports_headache,some).
proportion(people_with_hypertension,reports_lightheadedness,some).
proportion(people_with_hypertension,reports_vertigo,some).
proportion(people_with_hypertension,reports_tinnitus,some).
proportion(people_with_hypertension,reports_altered_vision,some).
proportion(people_with_hypertension,reports_fainting,some).
description(tinnitus,buzzing_in_ears).
description(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headache,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting,anxiety) }.
{ -caused_by(headache,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(untreated_hypertension,organ_damage) }.
sign(optic_fundus_changes,organ_damage).
detected_by(optic_fundus_changes,ophthalmoscopy).
duration(untreated_hypertension,long_standing).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates(hypertensive_retinopathy_severity,hypertension_duration,roughly).
correlates(hypertensive_retinopathy_severity,hypertension_severity,roughly).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,specific_additional_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushings_syndrome,hypertension).
causes(cushings_syndrome,truncal_obesity) :- not -causes(cushings_syndrome,truncal_obesity).
causes(cushings_syndrome,glucose_intolerance) :- not -causes(cushings_syndrome,glucose_intolerance).
causes(cushings_syndrome,moon_face) :- not -causes(cushings_syndrome,moon_face).
causes(cushings_syndrome,buffalo_hump) :- not -causes(cushings_syndrome,buffalo_hump).
causes(cushings_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushings_syndrome,purple_abdominal_stretch_marks).
description(buffalo_hump,fat_hump).
location(buffalo_hump,behind_neck_and_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
causes(hyperthyroidism,increased_appetite) :- not -causes(hyperthyroidism,increased_appetite).
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
{ associated_with(renal_artery_stenosis,abdominal_bruit) }.
location(abdominal_bruit,both_sides_of_midline).
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
causes(coarctation_of_aorta,decreased_leg_pressure) :- not -causes(coarctation_of_aorta,decreased_leg_pressure).
blood_pressure(lower_extremities,decreased,relative_to_arms) :- not -blood_pressure(lower_extremities,decreased,relative_to_arms).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,hypertensive_episodes) }.
accompanied_by(hypertensive_episodes,headache).
accompanied_by(hypertensive_episodes,palpitations).
accompanied_by(hypertensive_episodes,pale_appearance).
accompanied_by(hypertensive_episodes,excessive_sweating).
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
hypertensive_crisis(blood_pressure(at_least,180,120,mmhg)).
defined_as(hypertensive_crisis,systolic_pressure(at_least,180,mmhg)).
defined_as(hypertensive_crisis,diastolic_pressure(at_least,120,mmhg)).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
classified_as(hypertensive_crisis,hypertensive_urgency).
classified_as(hypertensive_crisis,hypertensive_emergency).
end_organ_damage(hypertensive_urgency,absent).
end_organ_damage(hypertensive_emergency,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medications,lower_blood_pressure_gradually) :- hypertensive_urgency_case.
duration(lowering_blood_pressure,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
organs_damaged(hypertensive_emergency,one_or_more).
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
used_to(rapid_reduction,stop_ongoing_organ_damage).
-evidence(rapid_reduction,randomized_controlled_trial).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancies,between,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure_measurements(above,140,90,mmhg),hypertension_in_pregnancy).
measurements(hypertension_in_pregnancy,2,apart,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(hypertension_in_pregnancy,pre_existing_hypertension).
classified_as(hypertension_in_pregnancy,gestational_hypertension).
classified_as(hypertension_in_pregnancy,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birthweight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
relative_risk(hypertensive_women_with_complications,cardiovascular_disease,3,times,normotensive_women_without_complications).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,blood_pressure_increased).
characterised_by(pre_eclampsia,urine_protein_present).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
relative_risk(pre_eclampsia,perinatal_infant_death,2,times).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptoms(pre_eclampsia) :- not symptoms(pre_eclampsia).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
common_symptom(pre_eclampsia,headache).
common_symptom(pre_eclampsia,visual_disturbance).
common_symptom(pre_eclampsia,vomiting).
common_symptom(pre_eclampsia,stomach_pain).
common_symptom(pre_eclampsia,swelling).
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
defined_as(gestational_hypertension,new_onset_hypertension).
occurs_in(gestational_hypertension,second_half_of_pregnancy).
-present(urine_protein,gestational_hypertension).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ improves(exercise,hypertension_in_pregnancy) }.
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
results_from(primary_hypertension,gene_environment_interaction).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
identified_variants(common_genetic_variants,blood_pressure,above,2000).
effect_size(common_genetic_variants,small).
proportion(genetic_variants,rare_with_large_effect,some).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ acts_via(dna_methylation,vascular_function) }.
{ acts_via(dna_methylation,renal_function) }.
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_societies).
risk(later_life_hypertension,western_societies,substantial).
proportion(western_societies,substantial_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
influences(environmental_factors,blood_pressure).
proportion(environmental_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diet,blood_pressure).
lowers(increased_potassium_intake,blood_pressure).
lowers(high_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
clarity_of_role(caffeine_consumption,blood_pressure,less_clear).
clarity_of_role(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(average_blood_pressure,winter,summer).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,hypertension).
blood_pressure(periodontal_disease,high).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure,hypertension).
exposure_route(arsenic_exposure,drinking_water).
blood_pressure(arsenic_exposure,elevated).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
causal_status(periodontal_disease,hypertension,unknown).
causal_status(air_pollution,hypertension,unknown).
causal_status(arsenic_exposure,hypertension,unknown).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_blood_uric_acid,hypertension).
evidence_source(mendelian_randomization_studies,causal_relationship,gout,hypertension).
evidence_source(mendelian_randomization_studies,causal_relationship,elevated_blood_uric_acid,hypertension).
evidence_source(clinical_trials,causal_relationship,gout,hypertension).
evidence_source(clinical_trials,causal_relationship,elevated_blood_uric_acid,hypertension).
causes(gout,hypertension) :- not -causes(gout,hypertension).
causes(elevated_blood_uric_acid,hypertension) :- not -causes(elevated_blood_uric_acid,hypertension).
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
mechanism_status(early_life_events,adult_essential_hypertension,unclear).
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
causes(atherosclerosis,renal_artery_stenosis).
causes(fibromuscular_dysplasia,renal_artery_stenosis).
{ causes(hyperparathyroidism,hypertension) }.
{ causes(pheochromocytoma,hypertension) }.
type_of(endocrine_condition,cushings_syndrome).
type_of(endocrine_condition,hyperthyroidism).
type_of(endocrine_condition,hypothyroidism).
type_of(endocrine_condition,acromegaly).
type_of(endocrine_condition,conns_syndrome).
type_of(endocrine_condition,hyperaldosteronism).
type_of(endocrine_condition,hyperparathyroidism).
type_of(endocrine_condition,pheochromocytoma).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(liquorice_eating,secondary_hypertension).
intake_level(liquorice_eating,excessive).
causes(alcohol_drinking,secondary_hypertension).
intake_level(alcohol_drinking,excessive).
causes(certain_prescription_medicines,secondary_hypertension).
causes(herbal_remedies,secondary_hypertension).
causes(stimulants,secondary_hypertension).
example_of(cocaine,stimulants).
example_of(methamphetamine,stimulants).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
review_found(review,2018,increases(alcohol_any_amount,blood_pressure,males)).
review_found(review,2018,increases(alcohol_drinks(above,1,drinks,daily),risk_of_hypertension,females)).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
cardiac_output(established_essential_hypertension,normal).
proportion(essential_hypertension_patient,high_pressure_from_resistance,most).
accounts_for(total_peripheral_resistance,high_pressure).
cardiac_output(essential_hypertension_patient,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence_for(hyperkinetic_borderline_hypertension,some_younger_people).
proportion(younger_people_with_prehypertension,hyperkinetic_borderline_hypertension,some).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
synonym(prehypertension,borderline_hypertension).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output_change(hyperkinetic_borderline_hypertension,falls_with_age).
peripheral_resistance_change(hyperkinetic_borderline_hypertension,rises_with_age).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_hypertension,hyperkinetic_pattern).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
{ contributes_to(capillary_reduction,increased_peripheral_resistance) }.
mainly_attributable_to(peripheral_resistance,arteriolar_narrowing).
structural_change(small_arteries,narrowing).
structural_change(arterioles,narrowing).
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
role_status(arteriolar_vasoconstriction,hypertension,unclear).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,peripheral_venous_compliance_decreased).
{ increases(decreased_peripheral_venous_compliance,venous_return) }.
{ increases(decreased_peripheral_venous_compliance,cardiac_preload) }.
{ causes(decreased_peripheral_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor(heart_rate_variability_high,atrial_fibrillation_in_hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
increased(pulse_pressure,older_people_with_hypertension) :- not -increased(pulse_pressure,older_people_with_hypertension).
defined_as(pulse_pressure,systolic_minus_diastolic).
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
proportion(mechanisms,proposed_for_resistance_rise,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(intrarenal_renin_angiotensin_abnormality,peripheral_resistance_rise).
implicated_in(sympathetic_nervous_system_abnormality,peripheral_resistance_rise).
proportion(evidence,implicates_renal_or_sympathetic,most).
implicated_in(renal_salt_water_handling,peripheral_resistance_rise).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension) :- not -contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension).
-mutually_exclusive(renal_salt_water_handling,sympathetic_nervous_system_abnormality).
contributes_to(renal_salt_water_handling,primary_hypertension) :- not -contributes_to(renal_salt_water_handling,primary_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
{ contributes_to(endothelial_dysfunction,increased_peripheral_resistance) }.
{ contributes_to(endothelial_dysfunction,vascular_damage) }.
{ contributes_to(vascular_inflammation,increased_peripheral_resistance) }.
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
restricts(excessive_intracellular_sodium,blood_flow).
increases(excessive_intracellular_sodium,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
form_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response_angiotensin_ii).
-modulates(sodium_intake,renal_vascular_angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
proportion_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure).
blood_pressure(resting_patient,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(elevated_blood_pressure_measurement,hypertension,at_least,2,separate_occasions).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for_diagnosis(proper_measurement_technique,hypertension,accurate).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement).
changes_reading(improper_blood_pressure_measurement,at_most,10,mmhg).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis_of_hypertension) }.
{ leads_to(improper_blood_pressure_measurement,misclassification_of_hypertension) }.
% s101: The correct blood pressure measurement technique involves several steps.
proportion(proper_measurement_technique,involves_steps,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly(at_least,5,minutes)).
followed_by(sitting_quietly,cuff_application).
cuff_placed_on(cuff,bare_upper_arm).
cuff_fit(cuff,proper).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
should_be(person_measured,seated_with_back_supported).
should_be(person_measured,feet_flat_on_floor).
should_be(person_measured,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(person_measured,talking).
should_avoid(person_measured,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
position(measured_arm,flat_surface).
position_level(measured_arm,heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should_be(blood_pressure_measurement,done_in_quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
used_to(stethoscope_on_brachial_artery,hear_korotkoff_sounds).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
should_be(cuff,deflated_slowly).
deflation_rate(cuff,between,2,3,mmhg_per_second).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should_be(bladder,emptied_before_measurement).
increases_blood_pressure(full_bladder,at_most,15,10,mmhg).
recommended_because(bladder_emptying,full_bladder_raises_pressure).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should_obtain(blood_pressure_readings,at_least,2,readings).
spacing(blood_pressure_readings,between,1,2,minutes).
used_to(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_diagnosis,hypertension).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
especially(exception_to_ambulatory_monitoring,poor_organ_function).
exception_to(very_high_readings,ambulatory_monitoring_most_accurate).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
duration(ambulatory_blood_pressure_monitors,24,hours).
availability(home_blood_pressure_machines,available).
led_to(white_coat_avoidance,diagnostic_protocol_change).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_practice(united_kingdom,home_blood_pressure_monitoring,7,days).
best_practice(united_kingdom,ambulatory_after_raised_reading).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,measurement_outside_clinic).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension,diagnosing_hypertension) }.
{ requires_consideration(noncompressibility_artery_syndrome,diagnosing_hypertension) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
blood_pressure_cuff_reading(pseudohypertension,abnormally_high).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
defined_as(orthostatic_hypertension,pressure_rise_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing_after_diagnosis(find,secondary_hypertension) }.
{ further_testing_after_diagnosis(identify,diabetes) }.
{ further_testing_after_diagnosis(identify,chronic_kidney_disease) }.
{ further_testing_after_diagnosis(identify,heart_muscle_thickening) }.
{ further_testing_after_diagnosis(perform,cardiovascular_risk_stratification) }.
comorbidity(diabetes,hypertension).
organ_damage_from(chronic_kidney_disease,hypertension).
organ_damage_from(heart_muscle_thickening,hypertension).
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common(secondary_hypertension,preadolescent_children).
proportion(preadolescent_secondary_cases,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common(primary_hypertension,adolescents).
more_common(primary_hypertension,adults).
risk_factor(obesity,primary_hypertension).
risk_factor(family_history_of_hypertension,primary_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment,complete_history).
should_include(initial_assessment,physical_examination).
% s122: The World Health Organization suggests the following initial tests for hypertension: serum electrolytes, serum creatinine, lipid panel, HbA1
suggests_initial_test(who,serum_electrolytes,hypertension).
suggests_initial_test(who,serum_creatinine,hypertension).
suggests_initial_test(who,lipid_panel,hypertension).
suggests_initial_test(who,hba1c,hypertension).
suggests_initial_test(who,fasting_glucose,hypertension).
suggests_initial_test(who,urine_dipstick,hypertension).
suggests_initial_test(who,electrocardiogram,hypertension).
% s123: Serum creatinine is measured to assess for the presence of kidney disease, which can be either the cause or the result of hypertension.
used_to(serum_creatinine,assess_kidney_disease).
{ causes(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
provides(egfr,baseline_kidney_function).
used_to(egfr,monitor_kidney_side_effects).
side_effect_of(kidney_effect,antihypertensive_agent).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_to(urine_protein_test,secondary_kidney_indicator).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_diabetes).
used_to(lipid_panel,identify_hyperlipidemia).
used_to(glucose_test,identify_diabetes).
used_to(glucose_test,identify_hyperlipidemia).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
used_to(electrocardiogram,detect_heart_muscle_thickening).
used_to(electrocardiogram,check_heart_strain).
used_to(electrocardiogram,detect_silent_heart_attack).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstances_of_measurement,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure,different).
uses_thresholds(hypertension_guidelines,home_blood_pressure,different).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure,different).
synonym(office_blood_pressure,clinic_blood_pressure).
measured_at(home_blood_pressure,home,patient).
measured_with(ambulatory_blood_pressure,automated_device,24,hours).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence(hypertension,newborns,between,2,30,tenth_percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
required_factor(blood_pressure_normality,newborns,gestational_age).
required_factor(blood_pressure_normality,newborns,postconceptional_age).
required_factor(blood_pressure_normality,newborns,birth_weight).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
defined_as(hypertension,elevated_blood_pressure,several_visits).
prevalence(hypertension,children_and_adolescents,between,1,5,percent).
associated_with(hypertension,long_term_ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
rises_with(blood_pressure,age,childhood).
occasions(hypertension,children,at_least,3).
blood_pressure_threshold(children,percentile,at_least,95).
percentile_appropriate_for(children,sex).
percentile_appropriate_for(children,age).
percentile_appropriate_for(children,height).
defined_as(hypertension,systolic_blood_pressure,children).
defined_as(hypertension,diastolic_blood_pressure,children).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
required_confirmation(hypertension,repeated_visits,child_hypertension).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(hypertension_criteria,adolescents,same_as_adults).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
burden_experienced_by(hypertension,people_not_labeled_hypertensive,much).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
because(population_strategies,burden_in_unlabeled_people).
required(population_strategies,reduce_consequences,hypertension).
required(population_strategies,reduce_need,antihypertensive_medication).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_for(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ as_effective_as(lifestyle_changes,individual_antihypertensive_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,two_or_more) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_dietary_salt,lowers_blood_pressure,considerable).
uncertain(reducing_dietary_salt,reduces_mortality).
uncertain(reducing_dietary_salt,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(association(high_sodium_intake,adverse_outcomes),people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake(below,3,g,daily)).
lacks(reducing_sodium_intake,randomized_controlled_trials).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,associated_with(periodontitis,poor_cardiovascular_health)).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
recommended_by(nhbpep,2004,blood_pressure_measurement,children,age(at_least,3,years),every_visit).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_hypertension,asymptomatic_children,benefit_harm_balance).
insufficient_evidence(screening_hypertension,asymptomatic_adolescents,benefit_harm_balance).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends(uspstf,screening_hypertension,adults,age(at_least,18,years),office_blood_pressure).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
source_year(review,2003).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),stroke,34,percent).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),dementia,unspecified).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),heart_failure,unspecified).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),cardiovascular_mortality,unspecified).
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,below,140,160,90,100,mmhg).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,cardiovascular_disease_patients).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
lower_target(blood_pressure(at_most,140,90,mmhg)).
outweighed_by_risk(cochrane_reviews,lower_target_benefit,older_individuals,cardiovascular_risk_moderate_high).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_finding,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommends_150_90_target,many).
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
disagree(some_experts,jnc_8).
disagree(some_experts,american_college_of_physicians).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommends_lower_target,some).
proportion(expert_groups,recommends_same_target,others).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,proposes_more_intensive_lowering,some).
unresolved(targets_for_high_risk).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,adults,average_blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,at_least,75,tenth_percent)).
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,below,75,tenth_percent),blood_pressure_above(130,80,mmhg),after(3,6,months),lifestyle_changes).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_changes,scientific_advisories).
-evidence(weight_loss_diets,effect_on_death,hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,hypertension).
because(no_evidence,lack_of_data).
-evidence(weight_loss_diets,effect_on_complications,hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found(cochrane_systematic_review,decrease,body_weight).
found(cochrane_systematic_review,decrease,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication) :- hypertension_severity(immediate_medication_justified).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,11,other_diets,umbrella_review).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_by(guideline_2024,dietary_fiber,increase).
minimum_intake(dietary_fiber,women_with_hypertension,28,g,daily).
minimum_intake(dietary_fiber,men_with_hypertension,38,g,daily).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ benefit(increasing_dietary_potassium,lower_risk_of_hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_by(dgac_2015,under_consumed(potassium,united_states)).
shortfall_nutrient(potassium).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
because(avoid_potassium,risk_of_high_potassium).
proportion(antihypertensive_medications,restrict_potassium,certain).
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
evidence_level(walking_effect_diastolic_pressure,some).
evidence_level(walking_effect_heart_rate,some).
% s177: Overall, the certainty of evidence in the 2020 Cochrane review on walking ranged from moderate to low, depending on the outcome and subgroup
certainty_of_evidence(cochrane_review_2020,between,moderate,low).
depends_on(certainty_of_evidence,outcome).
depends_on(certainty_of_evidence,subgroup).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
appears(walking,safe).
appears(walking,accessible).
{ effective(walking,supporting_cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ add_on(stress_reduction_techniques,hypertension_treatment) }.
includes(stress_reduction_techniques,biofeedback).
includes(stress_reduction_techniques,transcendental_meditation).
-evidence(stress_reduction_techniques,preventing_cardiovascular_disease,alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control_strategies) }.
{ supports(appointment_reminders,blood_pressure_control_strategies) }.
needs_evaluation(self_monitoring).
needs_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
proportion(medication_classes,antihypertensive_medications,several).
available_for(antihypertensive_medications,hypertension).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line(thiazide_diuretics,hypertension).
first_line(calcium_channel_blocker,hypertension).
first_line(ace_inhibitors,hypertension).
first_line(arbs,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_antihypertensives) }.
{ used_in_combination(first_line_antihypertensives) }.
-recommended_together(ace_inhibitors,arbs).
{ minimizes(combination_therapy,counter_regulatory_mechanisms) }.
-strong_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_drugs,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,blood_pressure_medications) :- target_not_reached.
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
because(withdrawal_of_medication,no_strong_evidence_mortality).
because(withdrawal_of_medication,no_strong_evidence_stroke).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_benefit_first_line).
example(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
inferior(beta_blockers,other_antihypertensive_medications,preventing_cardiovascular_disease).
trials_included(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
evidence_level(antihypertensive_medication_in_children,limited).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
effect(antihypertensive_medication,blood_pressure,modest,short_term).
evidence_level(placebo_comparison_children,limited).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces_further(higher_dose_antihypertensive,blood_pressure,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,hypertension).
remains(hypertension,target_level,above).
despite(resistant_hypertension,antihypertensive_agent).
prescribed_drugs(resistant_hypertension,antihypertensive_agent,at_least,3).
prescribed(antihypertensive_agent,simultaneously).
mechanism_of_action(antihypertensive_agent,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
causes(nonadherence,resistant_hypertension).
importance(nonadherence,cause_of_resistant_hypertension,important).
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
should_be_confirmed(resistant_hypertension,adherence_to_therapy).
should_be_excluded(resistant_hypertension,secondary_causes).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(apparent_resistant_hypertension) :- not addressed(adherence_to_therapy); not addressed(secondary_causes).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension).
secondary_cause(primary_aldosteronism,resistant_hypertension).
secondary_cause(renal_artery_stenosis,resistant_hypertension).
secondary_cause(pheochromocytoma,resistant_hypertension).
secondary_cause(coarctation_of_aorta,resistant_hypertension).
frequency(obstructive_sleep_apnea,secondary_cause,common).
frequency(primary_aldosteronism,secondary_cause,common).
frequency(renal_artery_stenosis,secondary_cause,common).
frequency(pheochromocytoma,secondary_cause,rare).
frequency(coarctation_of_aorta,secondary_cause,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,at_most,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,autonomic_nervous_system_activity) }.
activity(autonomic_nervous_system,high).
duration(autonomic_nervous_system_activity,chronic).
known_as(autonomic_hyperactivity,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
under_study(baroreflex_electrical_therapy,lowering_blood_pressure).
target_group(baroreflex_electrical_therapy,resistant_hypertension).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure).
unmitigated_by(refractory_hypertension,antihypertensive_agent,at_least,5).
agents_classes(antihypertensive_agent,different).
source_count(refractory_hypertension_description,one).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
sympathetic_nervous_system_activity(refractory_hypertension,increased) :- not -sympathetic_nervous_system_activity(refractory_hypertension,increased).
risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
prevalence(hypertension,world_population,33,percent).
ratio(hypertension,world_population,1,3).
identified_in_year(hypertension_estimate,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(people_with_hypertension,unaware_of_hypertension,almost_half).
prevalence(unaware_of_hypertension,people_with_hypertension,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,650,million,1990).
diagnosed_count(hypertension,14,tenth_billion,2024).
increased(diagnosed_count,1990,2024).
due_to(increase_in_hypertension,rise_in_older_adults).
increase_driver(hypertension,older_adults,rise_in_number).
located_in(older_adults,low_income_countries).
located_in(older_adults,middle_income_countries).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,slightly).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men,age(below,50,years),women,age(below,50,years)).
same_prevalence(hypertension,men,women,age(above,50,years)).
% s209: In ages above 65 years, more women than men have hypertension.
more_frequent(hypertension,women,age(above,65,years),men,age(above,65,years)).
% s210: Hypertension becomes more common with age.
more_common(hypertension,age).
% s211: Hypertension is common in high, medium, and low-income countries.
common_in(hypertension,high_income_countries).
common_in(hypertension,medium_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
more_common(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
frequency_ratio(hypertension,diabetics,2,times).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
rate(hypertension,africa,30,percent,2019).
rate(hypertension,americas,18,percent,2019).
highest_rate(hypertension,africa,2019).
lowest_rate(hypertension,americas,2019).
applies_to(rate_2019,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies(hypertension_rates,within_regions,markedly).
rate(hypertension,peru_men,228,tenth_percent,lowest).
rate(hypertension,peru_women,184,tenth_percent,lowest).
rate(hypertension,paraguay_men,616,tenth_percent,highest).
rate(hypertension,paraguay_women,509,tenth_percent,highest).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
rate(hypertension_or_treatment,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
rate(hypertension_or_treatment,united_states,29,percent,2004).
rate(hypertension_or_treatment,united_states,32,percent,2017).
count(hypertension,us_adults,76,million,2017).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
rate(hypertension,united_states,46,percent,2017).
due_to(prevalence_2017,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
rate(hypertension,african_american_adults,44,percent).
shows_rate(african_american_adults,hypertension,highest).
located_in(african_american_adults,united_states).
proportion(data,african_american_high_rates,some).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_rate(hypertension,russians,black_americans,markedly).
higher_rate(hypertension,eastern_europeans,black_americans,markedly).
argues(other_research,myopic_perspective).
subject_of(myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
multifactorial(differences_in_hypertension_rates).
under_study(differences_in_hypertension_rates).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(high_blood_pressure_rate,children,20,years).
increased(high_blood_pressure_rate,adolescents,20,years).
located_in(children,united_states).
increased(blood_pressure_rate,children,high).
increased(blood_pressure_rate,adolescents,high).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(childhood_hypertension,adults).
secondary_to(childhood_hypertension,underlying_disorder) :- not -secondary_to(childhood_hypertension,underlying_disorder).
more_often_secondary(pre_adolescent_hypertension,adults,particularly).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children).
most_common_secondary_cause(kidney_disease,hypertension,adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_in_children,primary_hypertension,most).
proportion(hypertension_in_adolescents,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
risk_factor(hypertension,premature_death,most_important_preventable).
location(risk_factor,worldwide).
% s227: Hypertension increases the risk of ischemic heart disease, stroke, peripheral vascular disease, and other cardiovascular diseases, including
associated_with(hypertension,ischemic_heart_disease).
associated_with(hypertension,stroke).
associated_with(hypertension,peripheral_vascular_disease).
associated_with(hypertension,heart_failure).
associated_with(hypertension,aortic_aneurysm).
associated_with(hypertension,diffuse_atherosclerosis).
associated_with(hypertension,chronic_kidney_disease).
associated_with(hypertension,atrial_fibrillation).
associated_with(hypertension,cancer).
associated_with(hypertension,leukemia).
associated_with(hypertension,pulmonary_embolism).
associated_with(hypertension,cardiovascular_disease).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment,present).
risk_factor(hypertension,dementia,present).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
occupation(william_harvey,physician).
lived(william_harvey,1578,1657).
described(william_harvey,blood_circulation).
described_in(blood_circulation,de_motu_cordis).
began_with(modern_cardiovascular_understanding,william_harvey).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_measurement(blood_pressure,stephen_hales,1733).
occupation(stephen_hales,clergyman).
nationality(stephen_hales,english).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
invented_in_year(cuff_based_sphygmomanometer,1896).
invented_by(cuff_based_sphygmomanometer,scipione_riva_rocci).
became_clinical_entity_with(hypertension,cuff_based_sphygmomanometer).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_based_sphygmomanometer,easy_measurement).
measures(cuff_based_sphygmomanometer,systolic_pressure).
used_in(cuff_based_sphygmomanometer,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_while(korotkoff_sounds,artery_auscultated).
heard_with(korotkoff_sounds,stethoscope).
heard_while(korotkoff_sounds,cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(hypertensive_crisis_like_symptoms,medieval_persian_medical_texts).
chapter(hypertensive_crisis_like_symptoms,fullness_disease).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(heaviness_in_head,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_feel,fullness_disease).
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
presumed_cause(excessive_blood_in_vessels,fullness_disease).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_hypertension(thomas_young,1808).
described_hypertension(richard_bright,1836).
importance(richard_bright_description,especially).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lived(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
without(elevated_blood_pressure,kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
valid_until(systolic_hypertension_definition,1990,decade_start).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_threshold(hypertension,140,mmhg,who_ish,1993).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,bloodletting).
historical_treatment(hard_pulse_disease,leeches).
used_to(bloodletting,reduce_blood_quantity).
used_to(leeches,reduce_blood_quantity).
% s244: Reducing the quantity of blood by bloodletting or the application of leeches was advocated by The Yellow Emperor of China, Cornelius Celsus,
advocated_by(blood_reduction,yellow_emperor).
advocated_by(blood_reduction,cornelius_celsus).
advocated_by(blood_reduction,galen).
advocated_by(blood_reduction,hippocrates).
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
treatment_modality_count(hypertension,3).
side_effects(sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example(rice_diet,sodium_restriction).
defined_as(pyrogen_therapy,injection_causing_fever).
effect(pyrogen_therapy,reduces_blood_pressure,indirect).
condition(era,no_effective_pharmacological_treatment).
used_in_era(sodium_restriction,nineteenth_century).
used_in_era(sodium_restriction,twentieth_century).
used_in_era(sympathectomy,nineteenth_century).
used_in_era(sympathectomy,twentieth_century).
used_in_era(pyrogen_therapy,nineteenth_century).
used_in_era(pyrogen_therapy,twentieth_century).
defined_as(sympathectomy,surgical_ablation).
ablates(sympathectomy,sympathetic_nervous_system).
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
popularity(tetramethylammonium_chloride,most_popular).
popularity(hexamethonium,most_popular).
popularity(hydralazine,most_popular).
popularity(reserpine,most_popular).
effectiveness(tetramethylammonium_chloride,reasonably_effective).
effectiveness(hexamethonium,reasonably_effective).
effectiveness(hydralazine,reasonably_effective).
effectiveness(reserpine,reasonably_effective).
derived_from(reserpine,rauvolfia_serpentina).
developed_after(agent,second_world_war).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
breakthrough(oral_agents,major).
tolerability(oral_agents,well_tolerated).
order(oral_agents,first).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
is_a(chlorothiazide,thiazide_diuretic).
first_of_class(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
is_a(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as(beta_blockers,antihypertensive_agent).
developed_as(calcium_channel_blocker,antihypertensive_agent).
developed_as(ace_inhibitors,antihypertensive_agent).
developed_as(arbs,antihypertensive_agent).
developed_as(renin_inhibitor,antihypertensive_agent).
developed_after(beta_blockers,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_by(who,hypertension,leading_cause).
causes(hypertension,cardiovascular_mortality).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
member_count(world_hypertension_league,85,national_societies).
type(world_hypertension_league,umbrella_organization).
recognized(whl,unaware_of_condition,hypertensive_population,above,50,percent).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(whl,global_awareness_campaign,2005).
initiated_to(global_awareness_campaign,address_unawareness).
dedicated(whl,world_hypertension_day,17,may).
frequency(world_hypertension_day,yearly).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_chronic_problem(hypertension,primary_care_visits,us).
prompts_visits(hypertension,primary_health_care_providers,us).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost_of_hypertension,american_heart_association).
direct_and_indirect_cost(hypertension,2010,76600,million_usd).
cost_year(hypertension,2010).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
awareness(people_with_hypertension,us,80,percent).
takes_medication(people_with_hypertension,antihypertensive,us,71,percent).
adequately_controlled(people_aware_of_hypertension,us,48,percent).
proportion(people_aware_of_hypertension,adequately_controlled,minority).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,inadequate_diagnosis) }.
{ hampered_by(hypertension_management,inadequate_treatment) }.
{ hampered_by(hypertension_management,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(blood_pressure_control,resistance_to_multiple_medications).
reason_for_resistance(multiple_medications,reach_blood_pressure_goals).
proportion(health_care_provider,faces_obstacle,many).
obstacle_to(health_care_provider,blood_pressure_control).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
{ achievable(blood_pressure_goals) }.
reduces_risk(lowering_blood_pressure,death_from_heart_disease).
reduces_risk(lowering_blood_pressure,death_from_stroke).
reduces_risk(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,continuing_medication).
proportion(people_with_hypertension,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicates(systolic_blood_pressure(above,150,mmhg),hypertension,cats).
first_line_treatment(amlodipine,hypertension,cats) :- not -first_line_treatment(amlodipine,hypertension,cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
hypertensive(cats,systolic_blood_pressure(above,170,mmhg)).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ needs_monitoring(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_condition(cats,kidney_disease).
{ needs_monitoring(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_condition(cats,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs(normal_blood_pressure,dogs,breeds,substantially).
diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage) :- not -particularly_diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
used_to_treat(renin_angiotensin_system_inhibitor,hypertension,dogs) :- not -used_to_treat(renin_angiotensin_system_inhibitor,hypertension,dogs).
used_to_treat(calcium_channel_blocker,hypertension,dogs) :- not -used_to_treat(calcium_channel_blocker,hypertension,dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension,dogs) }.
