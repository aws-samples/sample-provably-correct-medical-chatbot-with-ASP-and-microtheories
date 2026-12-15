% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
alias(hypertension,high_blood_pressure).
long_term_condition(hypertension).
blood_pressure(arteries,elevated,persistent) :- has_condition(P,hypertension).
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
major_cause(hypertension,premature_death,globally).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(high_blood_pressure,essential_hypertension).
classified_as(high_blood_pressure,secondary_hypertension).
alias(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_range(hypertension,essential_hypertension,90,95,percent).
due_to(essential_hypertension,non_specific_lifestyle_factors).
due_to(essential_hypertension,genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increased_risk(excess_dietary_salt,essential_hypertension).
increased_risk(excess_body_weight,essential_hypertension).
increased_risk(smoking,essential_hypertension).
increased_risk(physical_inactivity,essential_hypertension).
increased_risk(alcohol_use,essential_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_range(hypertension,secondary_hypertension,5,10,percent).
due_to(secondary_hypertension,identifiable_cause).
example_cause(secondary_hypertension,chronic_kidney_disease).
example_cause(secondary_hypertension,kidney_artery_narrowing).
example_cause(secondary_hypertension,endocrine_disorder).
example_cause(secondary_hypertension,birth_control_pills).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
position(systolic_pressure,first_number).
position(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
normal_blood_pressure(adults,systolic_blood_pressure(below,120,mmhg),diastolic_blood_pressure(below,80,mmhg)).
elevated_blood_pressure(adults,systolic_blood_pressure(between,120,129,mmhg),diastolic_blood_pressure(below,80,mmhg)).
high_blood_pressure_stage(stage_1,blood_pressure(at_least,130,80,mmhg),persistent).
high_blood_pressure_stage(stage_2,blood_pressure(at_least,140,90,mmhg),persistent).
% s10: Different blood pressure numbers apply to children.
different_blood_pressure_numbers(children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
{ more_accurate(ambulatory_blood_pressure_monitoring,office_measurement) }.
duration(ambulatory_blood_pressure_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
{ decreases_risk(lifestyle_changes,health_complications) }.
{ decreases_risk(medications,health_complications) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise,blood_pressure).
lowers(reducing_salt_intake,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications) :- -sufficient(lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,3,medications,90,percent).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
defined_as(moderately_high_blood_pressure,blood_pressure(above,160,100,mmhg)).
associated_with(blood_pressure_medications,improved_life_expectancy,moderately_high_blood_pressure).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(reviews,finding_benefit,some).
proportion(reviews,unclear_benefit,some).
proportion(reviews,no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(high_blood_pressure,population,33,percent).
scope(prevalence,globally).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(hypertensive_people,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
factor_in_deaths(high_blood_pressure,19,percent,2019).
deaths(high_blood_pressure,10400000,2019).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,care_for_unrelated_problem) :- not -identified_during(hypertension,care_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
proportion(hypertensive_people,headaches,some).
proportion(hypertensive_people,lightheadedness,some).
proportion(hypertensive_people,vertigo,some).
proportion(hypertensive_people,tinnitus,some).
proportion(hypertensive_people,altered_vision,some).
proportion(hypertensive_people,fainting,some).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headaches,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting,anxiety) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
{ causes(hypertension,organ_damage) } :- untreated(hypertension); long_standing(hypertension).
sign(organ_damage,optic_fundus_changes).
detected_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_roughly(hypertensive_retinopathy_severity,hypertension_duration).
correlates_roughly(hypertensive_retinopathy_severity,hypertension_severity).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,specific_additional_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushings_syndrome,truncal_obesity) :- not -causes(cushings_syndrome,truncal_obesity).
causes(cushings_syndrome,glucose_intolerance) :- not -causes(cushings_syndrome,glucose_intolerance).
causes(cushings_syndrome,moon_face) :- not -causes(cushings_syndrome,moon_face).
causes(cushings_syndrome,buffalo_hump) :- not -causes(cushings_syndrome,buffalo_hump).
causes(cushings_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushings_syndrome,purple_abdominal_stretch_marks).
causes(cushings_syndrome,high_blood_pressure).
alias(buffalo_hump,fat_hump_behind_neck).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
accompanies(increased_appetite,weight_loss,hyperthyroidism) :- not -accompanies(increased_appetite,weight_loss,hyperthyroidism).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
cause_of(renal_artery_stenosis,secondary_hypertension).
{ association(renal_artery_stenosis,abdominal_bruit) }.
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
causes(coarctation_of_aorta,decreased_blood_pressure) :- not -causes(coarctation_of_aorta,decreased_blood_pressure).
location(decreased_blood_pressure,lower_extremities,coarctation_of_aorta) :- not -location(decreased_blood_pressure,lower_extremities,coarctation_of_aorta).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episodes) }.
accompanied_by(abrupt_hypertension_episodes,headache).
accompanied_by(abrupt_hypertension_episodes,palpitations).
accompanied_by(abrupt_hypertension_episodes,pale_appearance).
accompanied_by(abrupt_hypertension_episodes,excessive_sweating).
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
hypertensive_crisis(systolic_blood_pressure(at_least,180,mmhg)).
hypertensive_crisis(diastolic_blood_pressure(at_least,120,mmhg)).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
categorized_as(hypertensive_crisis,hypertensive_urgency).
categorized_as(hypertensive_crisis,hypertensive_emergency).
criterion(hypertensive_urgency,end_organ_damage,absent).
criterion(hypertensive_emergency,end_organ_damage,present).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_in(oral_medications,hypertensive_urgency).
used_to(oral_medications,lower_blood_pressure_gradually).
duration_range(lowering_blood_pressure,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
affects(hypertensive_emergency,brain) :- not -affects(hypertensive_emergency,brain).
affects(hypertensive_emergency,kidney) :- not -affects(hypertensive_emergency,kidney).
affects(hypertensive_emergency,heart) :- not -affects(hypertensive_emergency,heart).
affects(hypertensive_emergency,lungs) :- not -affects(hypertensive_emergency,lungs).
{ produces(hypertensive_emergency,confusion) }.
{ produces(hypertensive_emergency,drowsiness) }.
{ produces(hypertensive_emergency,chest_pain) }.
{ produces(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_reduce_rapidly(blood_pressure,hypertensive_emergency).
reduced_to(blood_pressure,stop_ongoing_organ_damage).
lacks_evidence(rapid_reduction,randomized_controlled_trials).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence_range(hypertension,pregnancies,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(pregnancy_hypertension,blood_pressure(above,140,90,mmhg),2,measurements,6,hours_apart).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birth_weight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
risk_multiple(W,cardiovascular_disease,3,normal_bp_uncomplicated_women) :- high_blood_pressure(W); complications_in_pregnancy(W).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
serious_condition(pre_eclampsia).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,increased_blood_pressure).
characterised_by(pre_eclampsia,urine_protein).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
risk_multiple(pre_eclampsia,perinatal_death,2,baseline).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptom(pre_eclampsia) :- not symptom(pre_eclampsia).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
symptom(headache,pre_eclampsia) :- not -symptom(headache,pre_eclampsia).
symptom(visual_disturbance,pre_eclampsia) :- not -symptom(visual_disturbance,pre_eclampsia).
symptom(vomiting,pre_eclampsia) :- not -symptom(vomiting,pre_eclampsia).
symptom(stomach_pain,pre_eclampsia) :- not -symptom(stomach_pain,pre_eclampsia).
symptom(swelling,pre_eclampsia) :- not -symptom(swelling,pre_eclampsia).
often_described_as(visual_disturbance,flashing_lights).
% s52: Pre-eclampsia can occasionally progress to a life-threatening condition called eclampsia, which is a hypertensive emergency and has several 
{ progresses_to(pre_eclampsia,eclampsia) }.
life_threatening(eclampsia).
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
safe_during_pregnancy(exercise) :- not -safe_during_pregnancy(exercise).
{ improves(exercise,hypertension_outcomes_in_pregnancy) }.
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complications) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ association(failure_to_thrive,hypertension_in_newborns) }.
{ association(seizures,hypertension_in_newborns) }.
{ association(irritability,hypertension_in_newborns) }.
{ association(lack_of_energy,hypertension_in_newborns) }.
{ association(breathing_difficulty,hypertension_in_newborns) }.
% s56: In older infants and children, hypertension can cause headache, unexplained irritability, fatigue, failure to thrive, blurred vision, nosebl
{ causes(hypertension_in_older_infants,headache) }.
{ causes(hypertension_in_older_infants,unexplained_irritability) }.
{ causes(hypertension_in_older_infants,fatigue) }.
{ causes(hypertension_in_older_infants,failure_to_thrive) }.
{ causes(hypertension_in_older_infants,blurred_vision) }.
{ causes(hypertension_in_older_infants,nosebleeds) }.
{ causes(hypertension_in_older_infants,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
results_from(essential_hypertension,genes).
results_from(essential_hypertension,environmental_factors).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
identified_variants(common_genetic_variants,blood_pressure,2000,above).
effect_size(common_genetic_variants,small).
proportion(genetic_variants,rare_with_large_effect,some).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ via(dna_methylation,vascular_function) }.
{ via(dna_methylation,renal_function) }.
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_societies).
proportion(western_societies,substantial_hypertension_risk,most).
timing(substantial_hypertension_risk,later_life).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(exercise_training,blood_pressure).
lowers(vegetarian_diet,blood_pressure).
lowers(increased_potassium_intake,blood_pressure).
lowers(high_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
association(increasing_alcohol_intake,higher_blood_pressure).
role_clarity(caffeine_consumption,blood_pressure,less_clear).
role_clarity(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(blood_pressure_average,winter,summer).
blood_pressure(people,higher,winter).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
association(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
association(periodontal_disease,blood_pressure_high).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
association(arsenic_exposure_drinking_water,blood_pressure_high).
% s68: Air pollution is associated with hypertension.
association(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure_drinking_water,hypertension)).
unknown(causal(air_pollution,hypertension)).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
association(gout,hypertension).
association(elevated_blood_uric_acid,hypertension).
indicates_causal(mendelian_randomization,gout,hypertension).
indicates_causal(mendelian_randomization,elevated_blood_uric_acid,hypertension).
indicates_causal(clinical_trials,gout,hypertension).
indicates_causal(clinical_trials,elevated_blood_uric_acid,hypertension).
causal(gout,hypertension) :- not -causal(gout,hypertension).
causal(elevated_blood_uric_acid,hypertension) :- not -causal(elevated_blood_uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity) :- not -common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
association(insulin_resistance,blood_pressure_high).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,essential_hypertension_adult) }.
{ risk_factor(maternal_smoking,essential_hypertension_adult) }.
{ risk_factor(lack_of_breastfeeding,essential_hypertension_adult) }.
strength_of_relationship(early_life_events,essential_hypertension_adult,weak).
unclear(mechanisms(early_life_events,essential_hypertension_adult)).
% s73: Secondary hypertension results from an identifiable cause.
results_from(secondary_hypertension,identifiable_cause).
% s74: Kidney disease is the most common secondary cause of hypertension.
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
category(endocrine_condition,cushings_syndrome).
category(endocrine_condition,hyperthyroidism).
category(endocrine_condition,hypothyroidism).
category(endocrine_condition,acromegaly).
category(endocrine_condition,conn_syndrome).
category(endocrine_condition,hyperaldosteronism).
category(endocrine_condition,renal_artery_stenosis).
category(endocrine_condition,hyperparathyroidism).
category(endocrine_condition,pheochromocytoma).
due_to(renal_artery_stenosis,atherosclerosis).
due_to(renal_artery_stenosis,fibromuscular_dysplasia).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(excessive_liquorice_eating,secondary_hypertension).
causes(excessive_alcohol_drinking,secondary_hypertension).
causes(prescription_medicine,secondary_hypertension).
causes(herbal_remedy,secondary_hypertension).
causes(stimulant,secondary_hypertension).
category(stimulant,cocaine).
category(stimulant,methamphetamine).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
found_by_review(review_2018,alcohol,increases,blood_pressure,males).
identified_in_year(review_2018,2018).
found_by_review(review_2018,alcohol,increases_risk,hypertension,females).
alcohol_intake(above,2,drinks).
review_year(review_2018,2018).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
accounts_for(peripheral_resistance_increased,blood_pressure_high) :- not -accounts_for(peripheral_resistance_increased,blood_pressure_high).
cardiac_output(established_essential_hypertension,normal) :- not -cardiac_output(established_essential_hypertension,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence(cardiac_output(younger_prehypertension,high)).
evidence(heart_rate(younger_prehypertension,elevated)).
evidence(peripheral_resistance(younger_prehypertension,normal)).
proportion(younger_prehypertension,hyperkinetic_borderline_hypertension,some).
synonym(prehypertension,borderline_hypertension).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops(hyperkinetic_borderline_hypertension,essential_hypertension) }.
cardiac_output_trend(hyperkinetic_borderline_hypertension,falls,age).
peripheral_resistance_trend(hyperkinetic_borderline_hypertension,rises,age).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all(hyperkinetic_pattern,hypertension)).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable(peripheral_resistance_increased,structural_narrowing_small_arteries).
mainly_attributable(peripheral_resistance_increased,structural_narrowing_arterioles).
{ contributes(capillary_reduction,peripheral_resistance_increased) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unclear(role(vasoconstriction_arteriolar,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
association(hypertension,peripheral_venous_compliance_decreased).
{ increases(peripheral_venous_compliance_decreased,venous_return) }.
{ increases(peripheral_venous_compliance_decreased,cardiac_preload) }.
{ causes(peripheral_venous_compliance_decreased,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor_in(heart_rate_variability_higher,atrial_fibrillation,hypertension).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
pulse_pressure(older_people_hypertension,increased) :- not -pulse_pressure(older_people_hypertension,increased).
defined_as(pulse_pressure,difference,systolic_blood_pressure,diastolic_blood_pressure).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(pulse_pressure_high,isolated_systolic_hypertension) }.
systolic_pressure(isolated_systolic_hypertension,abnormally_high).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(pulse_pressure_high,arterial_stiffness_increased).
accompanies(arterial_stiffness_increased,aging) :- not -accompanies(arterial_stiffness_increased,aging).
{ exacerbated_by(arterial_stiffness_increased,blood_pressure_high) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proposed_mechanisms(peripheral_resistance_rise,hypertension,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicates(sympathetic_abnormality,peripheral_resistance_rise).
proportion(evidence,implicates_kidney_or_sympathetic,most).
implicates(kidney_salt_handling,essential_hypertension).
implicates(kidney_water_handling,essential_hypertension).
particularly(intrarenal_raas_abnormality,kidney_salt_handling).
particularly(intrarenal_raas_abnormality,kidney_water_handling).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes(sympathetic_abnormality,essential_hypertension) :- not -contributes(sympathetic_abnormality,essential_hypertension).
-mutually_exclusive(kidney_salt_handling,sympathetic_abnormality).
-mutually_exclusive(kidney_water_handling,sympathetic_abnormality).
contributes(kidney_salt_handling,essential_hypertension) :- not -contributes(kidney_salt_handling,essential_hypertension).
contributes(kidney_water_handling,essential_hypertension) :- not -contributes(kidney_water_handling,essential_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
suggested(contributes(endothelial_dysfunction,peripheral_resistance_increased)).
suggested(contributes(vascular_inflammation,peripheral_resistance_increased)).
suggested(contributes(endothelial_dysfunction,vascular_damage)).
suggested(contributes(vascular_inflammation,vascular_damage)).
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
leads_to(sodium_excessive,intracellular_sodium_excessive).
leads_to(potassium_insufficient,intracellular_sodium_excessive).
contracts(intracellular_sodium_excessive,vascular_smooth_muscle).
restricts(vascular_smooth_muscle_contraction,blood_flow).
increases(vascular_smooth_muscle_contraction,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
form_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response_angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response).
response_to(renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
proportion_percent(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_by(hypertension,resting_blood_pressure,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,blood_pressure_high,2,occasions,at_least).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for_diagnosis(hypertension,proper_measurement_technique).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement).
changes_reading(improper_blood_pressure_measurement,10,mmhg,at_most).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis) }.
{ leads_to(improper_blood_pressure_measurement,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
steps(blood_pressure_measurement,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sit_quietly(at_least,5,minutes)).
followed_by(sit_quietly,cuff_application).
cuff(properly_fitted,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
should(person_measured,seated_back_supported).
should(person_measured,feet_flat_on_floor).
should(person_measured,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(person_measured,talking).
should_avoid(person_measured,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
should(arm_measured,supported_on_flat_surface).
should(arm_measured,at_heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should(blood_pressure_measurement,quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
used_to(stethoscope,listen_brachial_artery).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
should(cuff,deflated_slowly).
deflation_rate(cuff,between,2,3,mmhg_per_second).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should(bladder,emptied_before_measurement).
increases_blood_pressure(full_bladder,up_to,15,10,mmhg).
recommended_because(bladder_emptying,full_bladder_raises_bp).
raises(full_bladder,blood_pressure).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
should(blood_pressure_readings,multiple).
readings_count(blood_pressure,at_least,2).
spacing(blood_pressure_readings,between,1,2,minutes).
used_to(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_diagnosis,hypertension).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
exception(most_accurate_method(ambulatory_blood_pressure_monitoring),very_high_blood_pressure).
especially(exception_ambulatory_monitoring,poor_organ_function).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_blood_pressure_monitor,24,hours).
available(home_blood_pressure_machine).
led_to(risk_of_misdiagnosis,protocol_change).
about(risk_of_misdiagnosis,white_coat_hypertension).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
less_ideal_alternative(united_kingdom,home_blood_pressure_monitoring,7,days).
best_practice(united_kingdom,follow_up_raised_reading,ambulatory_blood_pressure_monitoring).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,out_of_clinic_measurement).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension,diagnosis_hypertension) }.
{ requires_consideration(noncompressibility_artery_syndrome,diagnosis_hypertension) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
causes(arterial_calcification,blood_pressure_cuff_reading,abnormally_high).
intra_arterial_blood_pressure(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
increases_on(blood_pressure,orthostatic_hypertension,standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing(after_diagnosis,find_secondary_hypertension) }.
{ further_testing(after_diagnosis,identify_comorbidities) }.
{ further_testing(after_diagnosis,identify_organ_damage) }.
{ further_testing(after_diagnosis,cardiovascular_risk_stratification) }.
example(comorbidity,diabetes).
example(hypertension_organ_damage,chronic_kidney_disease).
example(hypertension_organ_damage,heart_muscle_thickening).
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common(secondary_hypertension,preadolescent_children).
proportion(secondary_hypertension_children,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common(essential_hypertension,adolescents).
more_common(essential_hypertension,adults).
risk_factor(obesity,essential_hypertension).
risk_factor(family_history_hypertension,essential_hypertension).
synonym(primary_hypertension,essential_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment,complete_history).
should_include(initial_assessment,physical_examination).
% s122: The World Health Organization suggests the following initial tests for hypertension: serum electrolytes, serum creatinine, lipid panel, HbA1
suggests_test(who,hypertension,serum_electrolytes).
suggests_test(who,hypertension,serum_creatinine).
suggests_test(who,hypertension,lipid_panel).
suggests_test(who,hypertension,hba1c).
suggests_test(who,hypertension,fasting_glucose).
suggests_test(who,hypertension,urine_dipstick).
suggests_test(who,hypertension,electrocardiogram).
% s123: Serum creatinine is measured to assess for the presence of kidney disease, which can be either the cause or the result of hypertension.
used_to(serum_creatinine,assess_kidney_disease).
{ causes(kidney_disease,hypertension) }.
{ result(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
{ provides_baseline(egfr,kidney_function) }.
used_to(egfr,monitor_kidney_side_effects).
side_effects_of(kidney_side_effects,antihypertensive_drug).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_to(urine_protein_test,secondary_indicator_kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_comorbidities).
used_to(glucose_test,identify_comorbidities).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
example(comorbidity,hyperlipidemia).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
example(heart_strain_evidence,heart_muscle_thickening).
example(heart_strain_evidence,prior_minor_disturbance).
example(prior_minor_disturbance,silent_heart_attack).
used_to(electrocardiogram,check_heart_strain).
due_to(heart_strain,blood_pressure_high).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(measurement_circumstances,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_thresholds(hypertension_guidelines,office_blood_pressure,different).
uses_thresholds(hypertension_guidelines,home_blood_pressure,different).
uses_thresholds(hypertension_guidelines,ambulatory_blood_pressure,different).
alias(office_blood_pressure,clinic_blood_pressure).
measured_at(home_blood_pressure,home).
measured_by(home_blood_pressure,patient).
measured_with(ambulatory_blood_pressure,automated_device).
duration(ambulatory_blood_pressure,24,hours).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence_range(hypertension,newborns,"0.2",3,percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
must_consider(gestational_age,normal_blood_pressure_decision,newborns).
must_consider(postconceptional_age,normal_blood_pressure_decision,newborns).
must_consider(birth_weight,normal_blood_pressure_decision,newborns).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
defined_as(hypertension,elevated_blood_pressure,several_visits).
prevalence_range(hypertension,children_and_adolescents,1,5,percent).
association(hypertension,long_term_ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,children).
occasions(hypertension_definition,3,at_least).
threshold(blood_pressure,children,percentile(at_least,95)).
adjusted_for(percentile_threshold,sex).
adjusted_for(percentile_threshold,age).
adjusted_for(percentile_threshold,height).
defined_as(hypertension,children,blood_pressure_measure).
measure_type(blood_pressure_measure,systolic_or_diastolic).
statistic(blood_pressure_measure,average).
occasions(blood_pressure_measure,at_least,3).
threshold_percentile(blood_pressure_measure,at_least,95).
percentile_reference(blood_pressure_measure,sex).
percentile_reference(blood_pressure_measure,age).
percentile_reference(blood_pressure_measure,height).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm(high_blood_pressure,repeated_visits).
required_before(confirmation,characterizing_child_hypertensive).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(diagnosis_criteria,adolescents).
same_criteria(hypertension,adolescents,adults).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
proportion(high_blood_pressure_burden,people_not_labeled_hypertensive,most).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_antihypertensive_medication_need).
required(population_strategies,reduce_consequences).
consequence_of(high_blood_pressure,reduce_consequences).
required(population_strategies,reduce_medication_need).
need_for(antihypertensive_medications,reduce_medication_need).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_for(lifestyle_changes,lower_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ as_effective_as(effective_lifestyle_modification,single_antihypertensive_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(lifestyle_modification_combination,single_lifestyle_modification) }.
combination_size(lifestyle_modification_combination,2,at_least).
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
uncertain(reducing_salt_intake,reduces_mortality).
uncertain(reducing_salt_intake,reduces_cardiovascular_disease).
evidence_level(salt_reduction,lowers_blood_pressure,considerable).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(sodium_association,people_with_hypertension).
association(sodium_intake_high,adverse_outcomes).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
absent(randomized_controlled_trial_results,sodium_reduction).
questioned(sodium_reduction,sodium_intake(below,3,g,daily)).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,periodontitis_association).
association(periodontitis,poor_cardiovascular_health).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
made_similar_recommendation(aap,blood_pressure_measurement_recommendation).
identified_in_year(nhbpep_recommendation,2004).
made_similar_recommendation(nhlbi,nhbpep_recommendation).
made_similar_recommendation(aap,nhbpep_recommendation).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(hypertension_screening,children_without_symptoms).
insufficient_evidence(hypertension_screening,adolescents_without_symptoms).
unknown(benefit_harm_balance,hypertension_screening).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
screening_method(hypertension,office_blood_pressure_measurement).
recommends_screening(uspstf,hypertension,adults,age(at_least,18,years)).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
source(review,year,2003).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),stroke,34,percent).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent).
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),dementia) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),heart_failure) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),cardiovascular_mortality) }.
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,blood_pressure(below,140,90,160,100,mmhg)).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_cvd).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
found(cochrane_reviews,benefits_outweighed_by_risk,older_individuals).
cardiovascular_risk(older_individuals,moderate_to_high).
target_considered(lower_than_standard,blood_pressure(at_most,140,90,mmhg)).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_findings,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommends_target_150_90,many).
recommends_target(expert_groups,people,age(between,60,80,years),blood_pressure(at_most,150,90,mmhg)).
target_level(slightly_higher).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
proportion(jnc_8_experts,disagree_with_recommendation,some).
proportion(acp_experts,disagree_with_recommendation,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_targets,some).
applies_to(recommend_lower_targets,diabetes).
applies_to(recommend_lower_targets,chronic_kidney_disease).
proportion(expert_groups,recommend_same_target,some).
applies_to(recommend_same_target,general_population).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(high_risk_targets).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(american_heart_association_2025,adults,blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(american_heart_association_2025,adults,blood_pressure(at_least,130,80,mmhg)).
risk(cardiovascular_disease,10,years,at_least,"7.5",percent).
recommends_medication(american_heart_association_2025,adults_low_risk,blood_pressure(at_least,130,80,mmhg)).
risk(cardiovascular_disease,10,years,below,"7.5",percent).
condition_persists(blood_pressure(above,130,80,mmhg),after,3,6,months,lifestyle_modification).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(dietary_changes,scientific_advisories).
recommended_in(physical_activity,scientific_advisories).
recommended_in(weight_loss,scientific_advisories).
-evidence(weight_loss_diets,death,persons_with_hypertension).
-evidence(weight_loss_diets,long_term_complications,persons_with_hypertension).
-evidence(weight_loss_diets,adverse_events,persons_with_hypertension).
reason_no_evidence(lack_of_data).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
lowers(weight_loss_diets,body_weight).
lowers(weight_loss_diets,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication) :- not -similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication).
condition(immediate_medication_justified,high_hypertension).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11).
source(best_diet_finding,umbrella_review).
stands_for(dash_diet,dash_expansion).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommends(clinical_guideline_2024,dietary_fiber_intake,increased).
recommends_intake(clinical_guideline_2024,women_with_hypertension,dietary_fiber(at_least,28,g,daily)).
recommends_intake(clinical_guideline_2024,men_with_hypertension,dietary_fiber(at_least,38,g,daily)).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ benefit(increased_dietary_potassium,lower_hypertension_risk) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated(dgac_2015,potassium_shortfall_nutrient).
under_consumed_in(potassium,united_states).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
recommended_because(avoid_potassium,risk_of_high_potassium).
-should_take(ace_inhibitor_users,potassium_supplements).
-should_take(ace_inhibitor_users,potassium_enriched_salts).
-should_take(arb_users,potassium_supplements).
-should_take(arb_users,potassium_enriched_salts).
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
safe(walking).
accessible(walking).
{ effective_for(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ considered_as_add_on(stress_reduction_techniques,hypertension_treatment) }.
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
first_line(thiazide_diuretic,hypertension).
first_line(calcium_channel_blocker,hypertension).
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
recommended(stepped_care,blood_pressure_medication).
condition(stepped_care,target_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(medication_withdrawal,elderly) }.
-strong_evidence(medication_withdrawal,mortality).
-strong_evidence(medication_withdrawal,myocardial_infarction).
-strong_evidence(medication_withdrawal,stroke).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
thought_previously(beta_blockers,similar_benefit_first_line).
example_of(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
inferior_to(beta_blockers,other_antihypertensives,preventing_cardiovascular_disease).
trials_included(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication,children_with_hypertension).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(antihypertensive_medication_versus_placebo,children_with_hypertension).
effect_on_blood_pressure(antihypertensive_medication,children_with_hypertension,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces_further(higher_dose_antihypertensive_medication,blood_pressure,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,hypertension).
blood_pressure(resistant_hypertension,high).
remains_above_target(resistant_hypertension,blood_pressure).
prescribed_drugs(resistant_hypertension,antihypertensive_drug,at_least,3).
prescribed(resistant_hypertension,antihypertensive_drug,simultaneously).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
causes(medication_nonadherence,resistant_hypertension).
importance(medication_nonadherence,resistant_hypertension,important).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
should_consist_of(drug_regimen,optimal_doses).
should_consist_of(drug_regimen,best_tolerated_doses).
required_to_confirm(drug_regimen,true_resistant_hypertension).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_verify(inadequate_bp_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_confirm(resistant_hypertension,treatment_adherence).
should_exclude(resistant_hypertension,secondary_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(apparent_resistant_hypertension) :- not addressed(adherence_and_secondary_causes).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
{ secondary_cause(obstructive_sleep_apnea,resistant_hypertension) }.
{ secondary_cause(primary_aldosteronism,resistant_hypertension) }.
{ secondary_cause(renal_artery_stenosis,resistant_hypertension) }.
frequency(obstructive_sleep_apnea,secondary_cause,common).
frequency(primary_aldosteronism,secondary_cause,common).
frequency(renal_artery_stenosis,secondary_cause,common).
{ secondary_cause(pheochromocytoma,resistant_hypertension) }.
{ secondary_cause(coarctation_of_aorta,resistant_hypertension) }.
frequency(pheochromocytoma,secondary_cause,rare).
frequency(coarctation_of_aorta,secondary_cause,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ causes(autonomic_nervous_system_activity,resistant_hypertension) }.
activity(autonomic_nervous_system,chronically_high).
known_as(autonomic_nervous_system_activity,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
under_study(baroreflex_stimulation,reduce_blood_pressure).
type_of(baroreflex_stimulation,electrical_therapy).
studied_in(baroreflex_stimulation,resistant_hypertension).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure).
unmitigated_by(refractory_hypertension,antihypertensive_agent,at_least,5).
agent_classes(antihypertensive_agent,different).
source_count(refractory_hypertension_definition,one).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(refractory_hypertension_patient,sympathetic_nervous_system,increased) :- not -activity(refractory_hypertension_patient,sympathetic_nervous_system,increased).
risk(refractory_hypertension_patient,severe_cardiovascular_disease,high).
risk(refractory_hypertension_patient,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
ratio(world_population,hypertension,1,3).
prevalence(world_population,hypertension,33,percent).
estimated_in_year(prevalence,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(hypertensive_people,unaware_of_hypertension,almost_half).
prevalence(hypertensive_people,unaware_of_hypertension,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
patients_count(hypertension,650,million,1990).
patients_count(hypertension,"1.4",billion,2024).
increased(patients_count,1990,2024).
due_to(increase_in_hypertension,rise_in_older_adults).
rise_location(older_adults,low_income_countries).
rise_location(older_adults,middle_income_countries).
proportion(increase_in_hypertension,rise_in_older_adults,most).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,women).
degree(more_frequent,slightly).
% s208: In people aged under 50 years, more men than women have hypertension, and in ages above 50 years the prevalence of hypertension is the same 
more_frequent(hypertension,men,age(below,50,years),women,age(below,50,years)).
same_prevalence(hypertension,men,age(above,50,years),women,age(above,50,years)).
% s209: In ages above 65 years, more women than men have hypertension.
more_frequent(hypertension,women,age(above,65,years),men,age(above,65,years)).
% s210: Hypertension becomes more common with age.
more_common_with(hypertension,age).
% s211: Hypertension is common in high, medium, and low-income countries.
common_in(hypertension,high_income_countries).
common_in(hypertension,medium_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
common_in(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
ratio_of_frequency(hypertension,diabetics,2).
degree(frequency_ratio,around).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
rate(hypertension,africa,30,percent,2019).
rate(hypertension,americas,18,percent,2019).
highest_rate(hypertension,africa,2019).
lowest_rate(hypertension,americas,2019).
applies_to(rate,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies(hypertension_rate,within_regions,markedly).
rate(hypertension,peru_men,"22.8",percent).
rate(hypertension,peru_women,"18.4",percent).
rate(hypertension,paraguay_men,"61.6",percent).
rate(hypertension,paraguay_women,"50.9",percent).
lowest_country_rate(hypertension,peru).
highest_country_rate(hypertension,paraguay).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_treated,united_states,24,percent,1995).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
estimated_prevalence(hypertension_or_treated,united_states,29,percent,2004).
estimated_prevalence(hypertension_or_treated,united_states,32,percent,2017).
patients_count(hypertension,united_states_adults,76,million,2017).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,46,percent,2017).
due_to(prevalence_increase,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
prevalence(hypertension,african_american_adults,44,percent).
ranked(african_american_adults,among_highest_rates).
source_count(data,some).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
higher_rate(hypertension,russians,black_americans).
higher_rate(hypertension,eastern_europeans,black_americans).
degree(higher_rate,markedly).
argues(other_research,myopic_perspective,american_data).
% s221: Differences in hypertension rates are multifactorial and under study.
multifactorial(differences_in_hypertension_rates).
under_study(differences_in_hypertension_rates).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(blood_pressure_rate,children,high).
increased(blood_pressure_rate,adolescents,high).
period(increase,20,years).
location(increase,united_states).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(hypertension,children,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children).
most_common_secondary_cause(kidney_disease,hypertension,adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_cases_in_children,essential_hypertension,most).
proportion(hypertension_cases_in_adolescents,essential_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
most_important_preventable_risk_factor(hypertension,premature_death).
scope(risk_factor,worldwide).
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
type_of(heart_failure,cardiovascular_disease).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment).
risk_factor(hypertension,dementia).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_cardiovascular_understanding,william_harvey).
occupation(william_harvey,physician).
lifespan(william_harvey,1578,1657).
described(william_harvey,blood_circulation).
described_in(blood_circulation,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_measurement(blood_pressure,stephen_hales).
occupation(stephen_hales,clergyman).
nationality(stephen_hales,english).
identified_in_year(first_measurement,1733).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
came_into_its_own(hypertension_clinical_entity,sphygmomanometer_invention).
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
identified_in_year(cuff_sphygmomanometer,1896).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement_systolic_pressure).
location(easy_measurement_systolic_pressure,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved(nikolai_korotkoff,measurement_technique).
described(nikolai_korotkoff,korotkoff_sounds).
identified_in_year(korotkoff_sounds_description,1905).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
heard_when(korotkoff_sounds,cuff_deflated).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
similar_symptoms(hypertensive_crisis,fullness_disease).
discussed_in(fullness_disease,medieval_persian_medical_texts).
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
presumed_cause(excess_blood_in_vessels,fullness_disease).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_hypertension(thomas_young,1808).
described_hypertension(richard_bright,1836).
importance(richard_bright_description,especially).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
report_condition(elevated_blood_pressure,kidney_disease,absent).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
until_year(systolic_hypertension_definition,1990).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_threshold(who_ish_guidelines,hypertension,systolic_blood_pressure(at_least,140,mmhg)).
identified_in_year(who_ish_guidelines_definition,1993).
% s243: Historically, the treatment for what was called the "hard pulse disease" consisted of reducing the quantity of blood by bloodletting or the 
historical_treatment(hard_pulse_disease,bloodletting).
historical_treatment(hard_pulse_disease,leeches).
purpose(bloodletting,reduce_blood_quantity).
purpose(leeches,reduce_blood_quantity).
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
used_in_period(sodium_restriction,nineteenth_twentieth_centuries).
used_in_period(sympathectomy,nineteenth_twentieth_centuries).
used_in_period(pyrogen_therapy,nineteenth_twentieth_centuries).
side_effects(sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example_of(rice_diet,sodium_restriction).
definition(pyrogen_therapy,fever_inducing_injection).
effect(pyrogen_therapy,reduce_blood_pressure,indirect).
before(pharmacological_treatment,effective_treatment_possible).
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
proportion(agents_developed_after_war,several,several).
most_popular_and_effective(tetramethylammonium_chloride).
most_popular_and_effective(hexamethonium).
most_popular_and_effective(hydralazine).
most_popular_and_effective(reserpine).
derived_from(reserpine,rauvolfia_serpentina).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
major_breakthrough(discovery,first_oral_agents).
tolerability(first_oral_agents,well_tolerated).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
type_of(chlorothiazide,thiazide_diuretic).
first_of_type(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
type_of(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as(beta_blockers,antihypertensive_agent).
developed_as(calcium_channel_blocker,antihypertensive_agent).
developed_as(ace_inhibitors,antihypertensive_agent).
developed_as(angiotensin_receptor_blockers,antihypertensive_agent).
developed_as(renin_inhibitor,antihypertensive_agent).
developed_after(beta_blockers,chlorothiazide).
developed_after(calcium_channel_blocker,chlorothiazide).
developed_after(ace_inhibitors,chlorothiazide).
developed_after(angiotensin_receptor_blockers,chlorothiazide).
developed_after(renin_inhibitor,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_as(who,hypertension,leading_cause_cardiovascular_mortality).
synonym(hypertension,high_blood_pressure).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
member_count(world_hypertension_league,85,national_societies).
type_of(world_hypertension_league,umbrella_organization).
recognized(world_hypertension_league,hypertensive_population_unaware).
proportion_unaware(hypertensive_population,worldwide,at_least,50,percent).
unaware_of(hypertensive_population,own_condition).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(world_hypertension_league,awareness_campaign,2005).
scope(awareness_campaign,global).
purpose(awareness_campaign,address_unawareness_of_hypertension).
dedicated_date(world_hypertension_day,17,may,annual).
dedicated_by(world_hypertension_day,world_hypertension_league).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_reason(hypertension,primary_care_visits,chronic_medical_problem).
prompts_visits(hypertension,primary_health_care_providers,us).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost_of_hypertension,american_heart_association).
cost(hypertension,direct_and_indirect,2010,"76.6",billion_usd).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
proportion_percent(hypertensive_people,aware_of_condition,80,percent,us).
proportion_percent(hypertensive_people,take_antihypertensive_medication,71,percent,us).
proportion_percent(aware_hypertension_patient,adequately_control_hypertension,48,percent,us).
-proportion(aware_hypertension_patient,adequately_control_hypertension,most).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,diagnosis_inadequacy) }.
{ hampered_by(hypertension_management,treatment_inadequacy) }.
{ hampered_by(hypertension_management,control_inadequacy) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
faces_obstacle(health_care_providers,blood_pressure_control).
obstacle_to(resistance_to_multiple_medications,blood_pressure_control).
used_to(multiple_medications,reach_blood_pressure_goals).
obstacle_to(obstacle,blood_pressure_control).
faces(health_care_providers,obstacle).
proportion(obstacle,faced_by_providers,many).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
faces_challenge(hypertensive_people,medical_schedule_adherence).
faces_challenge(hypertensive_people,lifestyle_change).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
{ achievable(blood_pressure_goals) }.
reduces_risk(lowering_blood_pressure,death,heart_disease,significant).
reduces_risk(lowering_blood_pressure,death,stroke,significant).
reduces_risk(lowering_blood_pressure,development_of_debilitating_conditions,hypertension,significant).
most_important(lowering_blood_pressure,reduces_risk_of_death).
reduces(lowering_blood_pressure,advanced_care_cost,significant).
cost_of(advanced_care_cost,advanced_medical_care).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(cost_of_hypertension_medication,continuing_medication).
proportion(patients,discouraged_from_continuing_medication,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicated_by(hypertension,cats,systolic_blood_pressure(above,150,mmhg)).
first_line_treatment(amlodipine,hypertension,cats) :- not -first_line_treatment(amlodipine,hypertension,cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
considered_hypertensive(cats,systolic_blood_pressure(above,170,mmhg)).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ needs_monitoring(cats,blood_pressure(below,160,mmhg)) } :- has_problem(cats,kidney_disease).
{ needs_monitoring(cats,blood_pressure(below,160,mmhg)) } :- has_problem(cats,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between(normal_blood_pressure,dogs,breeds,substantially).
diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitor,hypertension,dogs) :- not -treats(renin_angiotensin_system_inhibitor,hypertension,dogs).
treats(calcium_channel_blocker,hypertension,dogs) :- not -treats(calcium_channel_blocker,hypertension,dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension,dogs) }.
