% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
alias(hypertension,high_blood_pressure).
is_a(hypertension,long_term_medical_condition).
blood_pressure(arteries,persistently_elevated) :- has(hypertension).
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
occurs_in(premature_death,worldwide).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,primary_hypertension).
classified_as(hypertension,secondary_hypertension).
alias(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_of_cases(hypertension,primary_hypertension,between,90,95,percent).
defined_as(primary_hypertension,hypertension).
due_to(primary_hypertension,non_specific_lifestyle_factors).
due_to(primary_hypertension,non_specific_genetic_factors).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increased_risk(excess_dietary_salt,primary_hypertension).
increased_risk(excess_body_weight,primary_hypertension).
increased_risk(smoking,primary_hypertension).
increased_risk(physical_inactivity,primary_hypertension).
increased_risk(alcohol_use,primary_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_of_cases(hypertension,secondary_hypertension,between,5,10,percent).
defined_as(secondary_hypertension,hypertension).
due_to(secondary_hypertension,identifiable_cause).
example_cause(secondary_hypertension,chronic_kidney_disease).
example_cause(secondary_hypertension,renal_artery_narrowing).
example_cause(secondary_hypertension,endocrine_disorder).
example_cause(secondary_hypertension,birth_control_pill_use).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
position(systolic_pressure,first_number).
position(diastolic_pressure,second_number).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
proportion(adults,has_these_categories,most).
defined_as(normal_blood_pressure,systolic_blood_pressure(below,120,mmhg),diastolic_blood_pressure(below,80,mmhg)).
condition(normal_blood_pressure,at_rest).
defined_as(elevated_blood_pressure,systolic_blood_pressure(between,120,129,mmhg),diastolic_blood_pressure(below,80,mmhg)).
defined_as(high_blood_pressure_stage_1,blood_pressure(at_least,130,80,mmhg)).
defined_as(high_blood_pressure_stage_2,blood_pressure(at_least,140,90,mmhg)).
condition(hypertension,persistent_resting_measurement).
% s10: Different blood pressure numbers apply to children.
different_values_apply(blood_pressure_numbers,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_monitoring,office_measurement).
more_accurate(ambulatory_monitoring,office_measurement) :- not -more_accurate(ambulatory_monitoring,office_measurement).
duration(ambulatory_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medications,blood_pressure) }.
{ decreases(lifestyle_changes,health_complication_risk) }.
{ decreases(medications,health_complication_risk) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise_training,blood_pressure).
lowers(reducing_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used(blood_pressure_medications) :- insufficient(lifestyle_changes).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,90,percent).
number_of_medications(blood_pressure_control,at_most,3).
condition(blood_pressure_medications,taken_concurrently).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
associated_with(treatment_with_medications,improved_life_expectancy).
defined_as(moderately_high_blood_pressure,blood_pressure(above,160,100,mmhg)).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(reviews,finding_benefit,some).
finding(some_reviews,treatment_benefit,unclear).
proportion(reviews,finds_unclear_benefit,some).
proportion(reviews,finds_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,global_population,33,percent).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(hypertensive_people,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
believed_factor_in(hypertension,deaths,19,percent).
deaths(hypertension,global,104,tenth_million).
in_year(deaths,2019).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptoms) }.
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_during(hypertension,health_screening) :- not -identified_during(hypertension,health_screening).
identified_during(hypertension,care_for_unrelated_problem) :- not -identified_during(hypertension,care_for_unrelated_problem).
% s24: Some people with high blood pressure report headaches, as well as lightheadedness, vertigo, tinnitus (buzzing or hissing in the ears), alter
symptom(hypertension,headache).
symptom(hypertension,lightheadedness).
symptom(hypertension,vertigo).
symptom(hypertension,tinnitus).
symptom(hypertension,altered_vision).
symptom(hypertension,fainting_episodes).
proportion(hypertensive_people,reports_headache,some).
symptom_of(tinnitus,buzzing_in_ears).
symptom_of(tinnitus,hissing_in_ears).
% s25: The symptoms of headaches, lightheadedness, vertigo, tinnitus, altered vision or fainting episodes, however, might be related to associated 
{ related_to(headache,anxiety) }.
{ related_to(lightheadedness,anxiety) }.
{ related_to(vertigo,anxiety) }.
{ related_to(tinnitus,anxiety) }.
{ related_to(altered_vision,anxiety) }.
{ related_to(fainting_episodes,anxiety) }.
{ -related(headache,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
causes(hypertension,organ_damage) :- long_standing(hypertension); untreated(hypertension).
sign(organ_damage,optic_fundus_changes).
detected_by(optic_fundus_changes,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_with(hypertensive_retinopathy_severity,hypertension_duration,roughly).
correlates_with(hypertensive_retinopathy_severity,hypertension_severity,roughly).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
organ_damage_from(hypertension,chronic_kidney_disease).
organ_damage_from(hypertension,heart_muscle_thickening).
% s29: Secondary hypertension is hypertension due to an identifiable cause and may result in certain specific additional signs and symptoms.
{ causes(secondary_hypertension,additional_specific_signs) }.
% s30: For example, as well as causing high blood pressure, Cushing's syndrome frequently causes truncal obesity, glucose intolerance, moon face, a
causes(cushing_syndrome,truncal_obesity) :- not -causes(cushing_syndrome,truncal_obesity).
causes(cushing_syndrome,glucose_intolerance) :- not -causes(cushing_syndrome,glucose_intolerance).
causes(cushing_syndrome,moon_face) :- not -causes(cushing_syndrome,moon_face).
causes(cushing_syndrome,buffalo_hump) :- not -causes(cushing_syndrome,buffalo_hump).
causes(cushing_syndrome,purple_abdominal_stretch_marks) :- not -causes(cushing_syndrome,purple_abdominal_stretch_marks).
causes(cushing_syndrome,hypertension).
location(buffalo_hump,behind_neck_and_shoulders).
% s31: Hyperthyroidism frequently causes weight loss with increased appetite, fast heart rate, bulging eyes, and tremor.
causes(hyperthyroidism,fast_heart_rate) :- not -causes(hyperthyroidism,fast_heart_rate).
causes(hyperthyroidism,bulging_eyes) :- not -causes(hyperthyroidism,bulging_eyes).
causes(hyperthyroidism,tremor) :- not -causes(hyperthyroidism,tremor).
causes(hyperthyroidism,weight_loss) :- not -causes(hyperthyroidism,weight_loss).
accompanied_by(weight_loss,increased_appetite).
% s32: Renal artery stenosis, a cause of secondary hypertension, may be associated with a localized abdominal bruit to the left or right of the mid
causes(renal_artery_stenosis,secondary_hypertension).
{ associated_with(renal_artery_stenosis,localized_abdominal_bruit) }.
{ associated_with(renal_artery_stenosis,abdominal_bruit) }.
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
location(abdominal_bruit,both_sides).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulses) :- not -causes(coarctation_of_aorta,delayed_femoral_pulses).
causes(coarctation_of_aorta,absent_femoral_pulses) :- not -causes(coarctation_of_aorta,absent_femoral_pulses).
causes(coarctation_of_aorta,blood_pressure_difference) :- not -causes(coarctation_of_aorta,blood_pressure_difference).
blood_pressure(lower_extremities,decreased).
comparison_site(lower_extremities,arms).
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
distinguished_by(hypertensive_urgency,absent_end_organ_damage).
distinguished_by(hypertensive_emergency,present_end_organ_damage).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_for(oral_medications,hypertensive_urgency).
used_to(oral_medications,lower_blood_pressure_gradually).
duration(blood_pressure_lowering,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence(hypertensive_emergency,direct_organ_damage).
number_of_organs(direct_organ_damage,at_least,1).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
affected_in(brain,hypertensive_emergency) :- not -affected_in(brain,hypertensive_emergency).
affected_in(kidney,hypertensive_emergency) :- not -affected_in(kidney,hypertensive_emergency).
affected_in(heart,hypertensive_emergency) :- not -affected_in(heart,hypertensive_emergency).
affected_in(lungs,hypertensive_emergency) :- not -affected_in(lungs,hypertensive_emergency).
{ symptom(hypertensive_emergency,confusion) }.
{ symptom(hypertensive_emergency,drowsiness) }.
{ symptom(hypertensive_emergency,chest_pain) }.
{ symptom(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
must_do(hypertensive_emergency,reduce_blood_pressure_rapidly).
used_to(rapid_reduction,stop_ongoing_organ_damage).
-evidence(rapid_reduction,randomized_controlled_trials).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancies,between,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(repeated_measurements,hypertension_in_pregnancy,blood_pressure(above,140,90,mmhg)).
measurement_count(repeated_measurements,2).
interval(repeated_measurements,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birth_weight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
relative_risk(complicated_hypertensive_women,cardiovascular_disease,30,tenths,compared_to,normotensive_women).
risk_multiple(complicated_hypertensive_women,cardiovascular_disease,3).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,increased_blood_pressure).
characterised_by(pre_eclampsia,proteinuria).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancies,5,percent).
responsible_for(pre_eclampsia,maternal_deaths,16,percent).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
risk_multiple(pre_eclampsia,perinatal_infant_death,2).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-symptom(pre_eclampsia,any) :- not symptom(pre_eclampsia,any).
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
is_a(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
defined_as(gestational_hypertension,new_onset_hypertension).
occurs_in(gestational_hypertension,second_half_of_pregnancy).
-present(proteinuria,gestational_hypertension).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ improves(exercise,hypertension_outcomes_in_pregnancy) }.
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complications) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ associated_with(failure_to_thrive,newborn_hypertension) }.
{ associated_with(seizures,newborn_hypertension) }.
{ associated_with(irritability,newborn_hypertension) }.
{ associated_with(lack_of_energy,newborn_hypertension) }.
{ associated_with(difficulty_breathing,newborn_hypertension) }.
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
identified_variants(rare_genetic_variants,blood_pressure,some).
effect_size(rare_genetic_variants,large).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation_cpg_sites,sequence_variation,blood_pressure) }.
{ via(dna_methylation_cpg_sites,vascular_function) }.
{ via(dna_methylation_cpg_sites,renal_function) }.
{ links(dna_methylation,sequence_variation,blood_pressure) }.
{ acts_via(dna_methylation,vascular_function) }.
{ acts_via(dna_methylation,renal_function) }.
evidence_for(dna_methylation,links_variation_to_bp).
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_lifestyle_societies).
proportion(western_societies,substantial_hypertension_risk,most).
% s61: Several environmental or lifestyle factors influence blood pressure.
proportion(environmental_factors,influence_blood_pressure,several).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diet,blood_pressure).
lowers(increased_potassium_intake,blood_pressure).
lowers(high_calcium_supplementation,blood_pressure).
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
associated_with(arsenic_exposure,elevated_blood_pressure).
exposure_route(arsenic_exposure,drinking_water).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
causal_status(periodontal_disease,hypertension,unknown).
causal_status(arsenic_exposure,hypertension,unknown).
causal_status(air_pollution,hypertension,unknown).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_uric_acid,hypertension).
evidence_of_causal_link(mendelian_randomization_studies,gout,hypertension).
evidence_of_causal_link(mendelian_randomization_studies,elevated_uric_acid,hypertension).
evidence_of_causal_link(clinical_trials,gout,hypertension).
evidence_of_causal_link(clinical_trials,elevated_uric_acid,hypertension).
causes(gout,hypertension) :- not -causes(gout,hypertension).
causes(elevated_uric_acid,hypertension) :- not -causes(elevated_uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
alias(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,hyperuricemia) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,elevated_blood_pressure).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
example_of(low_birth_weight,early_life_event).
example_of(maternal_smoking,early_life_event).
example_of(lack_of_breastfeeding,early_life_event).
{ risk_factor_for(low_birth_weight,primary_hypertension) }.
{ risk_factor_for(maternal_smoking,primary_hypertension) }.
{ risk_factor_for(lack_of_breastfeeding,primary_hypertension) }.
relationship_strength(early_life_event,primary_hypertension,weak).
mechanism_status(early_life_event,primary_hypertension,unclear).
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
example_of(cushing_syndrome,endocrine_condition).
example_of(hyperthyroidism,endocrine_condition).
example_of(hypothyroidism,endocrine_condition).
example_of(acromegaly,endocrine_condition).
example_of(conn_syndrome,endocrine_condition).
example_of(hyperaldosteronism,endocrine_condition).
example_of(renal_artery_stenosis,endocrine_condition).
example_of(hyperparathyroidism,endocrine_condition).
example_of(pheochromocytoma,endocrine_condition).
causes(atherosclerosis,renal_artery_stenosis).
causes(fibromuscular_dysplasia,renal_artery_stenosis).
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
causes(obesity,secondary_hypertension).
causes(sleep_apnea,secondary_hypertension).
causes(pregnancy,secondary_hypertension).
causes(coarctation_of_aorta,secondary_hypertension).
causes(liquorice_eating,secondary_hypertension).
amount(liquorice_eating,excessive).
causes(alcohol_drinking,secondary_hypertension).
amount(alcohol_drinking,excessive).
causes(prescription_medicine,secondary_hypertension).
proportion(prescription_medicine,causes_secondary_hypertension,some).
causes(herbal_remedy,secondary_hypertension).
causes(stimulant,secondary_hypertension).
example_of(cocaine,stimulant).
example_of(methamphetamine,stimulant).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
published_in_year(alcohol_blood_pressure_review,2018).
increases(alcohol,blood_pressure,males,any_amount).
increases_risk(alcohol_intake(above,1,drinks),hypertension,females).
increases_risk(alcohol_intake(above,2,drinks),hypertension,females).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
proportion(established_essential_hypertension,peripheral_resistance_explains_pressure,most).
accounts_for(increased_peripheral_resistance,hypertension,established_essential_hypertension).
cardiac_output(established_essential_hypertension,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
proportion(younger_borderline_patients,hyperkinetic_borderline_hypertension,some).
alias(prehypertension,borderline_hypertension).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops_into(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
trend_with_age(cardiac_output,hyperkinetic_borderline_hypertension,falls).
trend_with_age(peripheral_resistance,hyperkinetic_borderline_hypertension,rises).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all_hypertension,hyperkinetic_pattern).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable_to(increased_peripheral_resistance,narrowing_of_small_arteries).
mainly_attributable_to(increased_peripheral_resistance,narrowing_of_arterioles).
{ contributes_to(capillary_reduction,increased_peripheral_resistance) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
causal_status(arteriolar_vasoconstriction,hypertension,unclear).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,decreased_venous_compliance).
{ increases(decreased_venous_compliance,venous_return) }.
{ increases(decreased_venous_compliance,cardiac_preload) }.
{ causes(decreased_venous_compliance,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor_in(higher_heart_rate_variability,atrial_fibrillation,hypertension_patients).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
difference_between(pulse_pressure,systolic_blood_pressure,diastolic_blood_pressure).
pulse_pressure(older_hypertensive_people,increased) :- not -pulse_pressure(older_hypertensive_people,increased).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ indicates(increased_pulse_pressure,isolated_systolic_hypertension) }.
systolic_pressure(isolated_systolic_hypertension,abnormally_high).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(increased_pulse_pressure,increased_arterial_stiffness,older_hypertensive_people).
accompanied_by(arterial_stiffness,aging) :- not -accompanied_by(arterial_stiffness,aging).
{ exacerbated_by(arterial_stiffness,hypertension) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
proposed_mechanism(peripheral_resistance_rise,hypertension).
proportion(mechanism,proposed_for_resistance_rise,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(kidney_salt_water_disturbance,peripheral_resistance_rise).
part_of(intrarenal_renin_angiotensin_abnormality,kidney_salt_water_disturbance).
implicated_in(sympathetic_nervous_abnormality,peripheral_resistance_rise).
implicates(evidence,kidney_salt_water_handling).
implicates(evidence,sympathetic_nervous_system).
proportion(evidence,implicates_kidney_or_sympathetic,most).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
-mutually_exclusive(kidney_salt_water_disturbance,sympathetic_nervous_abnormality).
{ contributes_to(kidney_salt_water_disturbance,primary_hypertension) }.
{ contributes_to(sympathetic_nervous_abnormality,primary_hypertension) }.
proportion(essential_hypertension_cases,both_mechanisms_contribute,most).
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
proportion(interleukin_17_targets,immune_chemical_signal,several).
{ involved_in(tumor_necrosis_factor_alpha,hypertension) }.
{ involved_in(interleukin_1,hypertension) }.
{ involved_in(interleukin_6,hypertension) }.
{ involved_in(interleukin_8,hypertension) }.
% s94: Excessive sodium or insufficient potassium in the diet leads to excessive intracellular sodium, which contracts vascular smooth muscle, rest
causes(excessive_dietary_sodium,excessive_intracellular_sodium).
causes(insufficient_dietary_potassium,excessive_intracellular_sodium).
causes(excessive_intracellular_sodium,smooth_muscle_contraction).
causes(smooth_muscle_contraction,restricted_blood_flow).
increases(excessive_intracellular_sodium,blood_pressure).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
is_a(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response,angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
share_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure).
blood_pressure(resting,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,elevated_blood_pressure_measurement).
required_for_diagnosis(hypertension,measurements(at_least,2,separate_occasions)).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for(proper_measurement_technique,accurate_diagnosis_of_hypertension).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement).
reading_change(improper_blood_pressure_measurement,at_most,10,mmhg).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis_of_hypertension) }.
{ leads_to(improper_blood_pressure_measurement,misclassification_of_hypertension) }.
% s101: The correct blood pressure measurement technique involves several steps.
step_count(blood_pressure_measurement,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(proper_blood_pressure_measurement,sitting_duration(at_least,5,minutes)).
followed_by(sitting_quietly,cuff_application).
cuff_property(blood_pressure_cuff,properly_fitted).
applied_to(blood_pressure_cuff,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
recommended_for(blood_pressure_measurement,back_supported).
recommended_for(blood_pressure_measurement,feet_flat_on_floor).
recommended_for(blood_pressure_measurement,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
recommended_avoid(blood_pressure_measurement,talking).
recommended_avoid(blood_pressure_measurement,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
recommended_for(blood_pressure_measurement,arm_on_flat_surface).
recommended_for(blood_pressure_measurement,arm_at_heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
recommended_for(blood_pressure_measurement,quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
used_for(stethoscope,listening_to_brachial_artery).
recommended_because(quiet_room,accurate_blood_pressure_measurement).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
recommended_for(blood_pressure_measurement,cuff_deflation_rate(between,2,3,mmhg_per_second)).
done_while(cuff_deflation,listening_for_korotkoff_sounds).
recommended_for(blood_pressure_measurement,slow_cuff_deflation).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
recommended_before(blood_pressure_measurement,emptying_bladder).
recommended_because(emptying_bladder,full_bladder_increases_pressure).
increases(full_bladder,blood_pressure,at_most,15,10,mmhg).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
recommended_for(blood_pressure_measurement,readings(at_least,2)).
reading_interval(between,1,2,minutes).
recommended_because(multiple_readings,ensure_accuracy).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method_for(ambulatory_blood_pressure_monitoring,confirm_diagnosis_of_hypertension).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
exception_to(most_accurate_ambulatory_monitoring,very_high_blood_pressure).
especially_when(exception_to_ambulatory_monitoring,poor_organ_function).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_blood_pressure_monitor).
duration(ambulatory_blood_pressure_monitor,24,hours).
available(home_blood_pressure_machine).
importance_of(avoiding_white_coat_misdiagnosis).
led_to(avoiding_white_coat_misdiagnosis,change_in_diagnostic_protocols).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
best_practice_follow_up(united_kingdom,single_raised_clinic_reading,ambulatory_blood_pressure_monitoring).
less_ideal_follow_up(united_kingdom,single_raised_clinic_reading,home_blood_pressure_monitoring,7,days).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,measure_blood_pressure).
setting(measure_blood_pressure,outside_healthcare).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ considered_in(pseudohypertension,hypertension_diagnosis) }.
{ considered_in(noncompressibility_artery_syndrome,hypertension_diagnosis) }.
occurs_in(pseudohypertension,elderly).
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
{ caused_by(pseudohypertension,artery_calcification) }.
cuff_reading(pseudohypertension,abnormally_high).
intra_arterial_reading(pseudohypertension,normal).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
blood_pressure_change(orthostatic_hypertension,increase,standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ purpose_of(further_testing_after_diagnosis,find_secondary_hypertension) }.
{ purpose_of(further_testing_after_diagnosis,identify_comorbidities) }.
example_of(diabetes,comorbidity).
{ purpose_of(further_testing_after_diagnosis,identify_organ_damage) }.
example_of(chronic_kidney_disease,hypertension_organ_damage).
example_of(heart_muscle_thickening,hypertension_organ_damage).
{ purpose_of(further_testing_after_diagnosis,cardiovascular_risk_stratification) }.
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_with(secondary_hypertension,preadolescent_children).
proportion(preadolescent_secondary_hypertension,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_with(primary_hypertension,adolescents).
more_common_with(primary_hypertension,adults).
risk_factor_for(obesity,primary_hypertension).
risk_factor_for(family_history_of_hypertension,primary_hypertension).
proportion(essential_hypertension_risk_factor,primary_hypertension,multiple).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment_of_hypertension,complete_history).
should_include(initial_assessment_of_hypertension,physical_examination).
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
{ causes(hypertension,kidney_disease) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
{ provides(egfr,baseline_kidney_function) }.
proportion(antihypertensive_drugs,affects_kidney_function,some).
used_to(egfr,monitor_kidney_function).
monitors_side_effect(egfr,antihypertensive_drugs,kidney_function).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_as(urine_protein_test,secondary_indicator,kidney_disease).
% s126: Lipid panel and glucose tests are done to identify comorbidities such as diabetes and hyperlipidemia and for cardiovascular risk stratificat
used_to(lipid_panel,identify_comorbidities).
used_to(glucose_test,identify_comorbidities).
example_of(hyperlipidemia,comorbidity).
used_to(lipid_panel,cardiovascular_risk_stratification).
used_to(glucose_test,cardiovascular_risk_stratification).
% s127: Electrocardiogram testing is done to check for evidence that the heart is under strain from high blood pressure, such as thickening of the h
used_to(electrocardiogram,check_heart_strain).
causes(hypertension,heart_strain).
example_of(heart_muscle_thickening,heart_strain_evidence).
example_of(prior_minor_disturbance,heart_strain_evidence).
example_of(silent_heart_attack,prior_minor_disturbance).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(measurement_circumstances,blood_pressure_measurement) }.
% s129: Hypertension guidelines use different thresholds for office (also known as clinic), home (when the patient measures their blood pressure at 
uses_different_thresholds(hypertension_guidelines,office_blood_pressure).
uses_different_thresholds(hypertension_guidelines,home_blood_pressure).
uses_different_thresholds(hypertension_guidelines,ambulatory_blood_pressure).
synonym(office_blood_pressure,clinic_blood_pressure).
defined_as(home_blood_pressure,measured_by(patient,blood_pressure,home)).
defined_as(ambulatory_blood_pressure,measured_by(automated_device,blood_pressure,duration(24,hours))).
% s130: Hypertension occurs in around 0.2 to 3% of newborns; however, blood pressure is not measured routinely in healthy newborns.
prevalence(hypertension,newborns,between,2,30,tenth_percent).
-measured_routinely(blood_pressure,healthy_newborns).
% s131: Hypertension is more common in high risk newborns.
more_common(hypertension,high_risk_newborns).
% s132: A variety of factors, such as gestational age, postconceptional age, and birth weight need to be taken into account when deciding if blood p
needs_consideration(gestational_age,normal_blood_pressure_decision,newborns).
needs_consideration(postconceptional_age,normal_blood_pressure_decision,newborns).
needs_consideration(birth_weight,normal_blood_pressure_decision,newborns).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
prevalence(hypertension,children_and_adolescents,between,1,5,percent).
defined_as(hypertension,blood_pressure(elevated,several_visits)).
associated_with(hypertension,ill_health_risk,long_term).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
rises_with(blood_pressure,age,childhood).
defined_as(hypertension_in_children,average_blood_pressure(at_least,95,percentile,three_or_more_occasions)).
appropriate_for(percentile,sex).
appropriate_for(percentile,age).
appropriate_for(percentile,height).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
requires_confirmation(hypertension,repeated_visits,child_hypertension_diagnosis).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
proposed(same_criteria_as_adults,hypertension_diagnosis,adolescents).
proposed(same_criteria_as_adults,hypertension_classification,adolescents).
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
proportion(disease_burden,experienced_by_unlabeled_people,many).
burden_of(disease_burden,hypertension).
experienced_by(disease_burden,people_not_labeled_hypertensive).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_consequences,hypertension).
required(population_strategies,reduce_need,antihypertensive_medication).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_to(lifestyle_changes,lowering_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ comparable_effect(effective_lifestyle_modification,individual_antihypertensive_medication,blood_pressure) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_dietary_salt,lowers_blood_pressure,considerable).
uncertain(reducing_dietary_salt,reduces_mortality).
uncertain(reducing_dietary_salt,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death_or_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death_or_cardiovascular_disease).
observed_only_in(association_sodium_outcomes,people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake_below,sodium_intake(below,3,g,daily)).
lacks(randomized_controlled_trials,results).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,associated_with(periodontal_disease,poor_cardiovascular_health)).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
recommended_in_year(nhbpep,2004).
made_similar_recommendation(nhlbi,nhbpep).
made_similar_recommendation(american_academy_of_pediatrics,nhbpep).
recommends(nhbpep,children,age(at_least,3,years),blood_pressure_measurement,every_visit,at_least_once).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_for_hypertension,benefit_harm_balance,asymptomatic_children_adolescents).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends_screening(uspstf,adults,age(at_least,18,years),hypertension,office_blood_pressure_measurement).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
published_in_year(review,2003).
decreases_risk(diastolic_pressure_reduction(5,mmhg),stroke,34,percent).
decreases_risk(diastolic_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent).
{ reduces_likelihood(diastolic_pressure_reduction(5,mmhg),dementia) }.
{ reduces_likelihood(diastolic_pressure_reduction(5,mmhg),heart_failure) }.
{ reduces_likelihood(diastolic_pressure_reduction(5,mmhg),cardiovascular_mortality) }.
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,blood_pressure(below,140,90,160,100,mmhg)).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_cvd).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
found(cochrane_reviews,outweighed_by_risk,lower_target_benefits).
applies_to(cochrane_lower_target_finding,older_individuals,cardiovascular_risk(moderate_to_high)).
lower_target(blood_pressure(at_most,140,90,mmhg)).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_lower_target_finding,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommend_higher_target,many).
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
proportion(experts_within_groups,disagree_with_recommendation,some).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
applies_to_target(lower_target,diabetes).
applies_to_target(lower_target,chronic_kidney_disease).
proportion(expert_groups,recommend_same_target,others).
same_target_as(general_population).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(targets_for_high_risk).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,adults,average_blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,at_least,75,tenth_percent)).
recommends_medication(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,below,75,tenth_percent),remains_above(blood_pressure,130,80,mmhg),after(between,3,6,months),lifestyle_modification).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_changes,scientific_advisories).
-evidence(weight_loss_diets,effect_on_death,people_with_hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,people_with_hypertension).
reason(no_evidence,lack_of_data).
-evidence(weight_loss_diets,long_term_complications,people_with_hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
decreases(weight_loss_diets,body_weight).
decreases(weight_loss_diets,blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
{ similar_effectiveness(lifestyle_changes,single_medication) }.
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication) :- justifies_immediate_medication(hypertension).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_among(dash_diet,other_diets,11,umbrella_review).
stands_for(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommended_in_year(clinical_guideline,2024).
recommends(clinical_guideline,dietary_fiber_intake(at_least,28,g,daily),women_with_hypertension).
recommends(clinical_guideline,dietary_fiber_intake(at_least,38,g,daily),men_with_hypertension).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ benefit(increasing_dietary_potassium,lower_hypertension_risk) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_in_year(dgac,2015).
states(dgac,shortfall_nutrient,potassium).
under_consumed_in(potassium,united_states).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
-recommended(potassium_supplements,people_on_ace_inhibitors).
-recommended(potassium_supplements,people_on_arbs).
-recommended(potassium_enriched_salts,people_on_ace_inhibitors).
-recommended(potassium_enriched_salts,people_on_arbs).
reason(avoid_potassium,risk_of_high_potassium).
% s173: Physical exercise regimens which are shown to reduce blood pressure include isometric resistance exercise, aerobic exercise, resistance exer
reduces(isometric_resistance_exercise,blood_pressure).
reduces(aerobic_exercise,blood_pressure).
reduces(resistance_exercise,blood_pressure).
reduces(device_guided_breathing,blood_pressure).
% s174: A 2020 Cochrane review examined the impact of walking on blood pressure and heart rate in adults.
examined_in_year(cochrane_review_walking,2020).
examined(cochrane_review_walking,walking,blood_pressure,adults).
examined(cochrane_review_walking,walking,heart_rate,adults).
% s175: The 2020 Cochrane review found that walking likely reduces systolic blood pressure, with consistent effects across different age groups and 
reduces(walking,systolic_blood_pressure) :- not -reduces(walking,systolic_blood_pressure).
consistent_effect(walking,age_groups).
consistent_effect(walking,both_sexes).
% s176: There was also some evidence that walking may lower diastolic blood pressure and heart rate.
{ lowers(walking,diastolic_blood_pressure) }.
{ lowers(walking,heart_rate) }.
% s177: Overall, the certainty of evidence in the 2020 Cochrane review on walking ranged from moderate to low, depending on the outcome and subgroup
certainty_of_evidence(cochrane_review_walking,between,moderate,low).
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
safe(walking) :- not -safe(walking).
accessible(walking) :- not -accessible(walking).
{ effective(walking,supporting_cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ add_on(stress_reduction_techniques,other_treatments,reduce_hypertension) }.
includes(stress_reduction_techniques,biofeedback).
includes(stress_reduction_techniques,transcendental_meditation).
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease_alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,other_strategies) }.
{ supports(appointment_reminders,other_strategies) }.
needs_further_evaluation(self_monitoring).
needs_further_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
available_for(antihypertensive_medication,hypertension).
proportion(medication_classes,antihypertensive,several).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line(thiazide_diuretics,hypertension).
first_line(calcium_channel_blockers,hypertension).
first_line(ace_inhibitors,hypertension).
first_line(arbs,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_medications) }.
{ used_in_combination(first_line_medications) }.
-recommended_together(ace_inhibitors,arbs).
{ minimizes(combination_therapy,counter_regulatory_mechanisms) }.
-sufficient_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,require_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,blood_pressure_medications) :- target_not_reached(blood_pressure).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
-evidence(withdrawal_effect,mortality,strong).
-evidence(withdrawal_effect,myocardial_infarction,strong).
-evidence(withdrawal_effect,stroke,strong).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blockers,similar_benefit_first_line).
example_of(atenolol,beta_blockers).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
inferior_to(beta_blockers,other_antihypertensives,preventing_cardiovascular_disease).
found_by(cochrane_review,13,trials).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
evidence(antihypertensive_medication,children_with_hypertension,limited).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
evidence(antihypertensive_vs_placebo,children_with_hypertension,limited).
effect(antihypertensive_medication,blood_pressure,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces_further(higher_dose_antihypertensive,blood_pressure,children_with_hypertension).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,blood_pressure_state(above_target)).
remains_above_target(resistant_hypertension,blood_pressure).
defined_as(resistant_hypertension,antihypertensive_drugs(at_least,3)).
prescribed_simultaneously(resistant_hypertension,antihypertensive_drugs).
mechanisms_of_action(antihypertensive_drugs,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
important_cause(non_adherence_to_medication,resistant_hypertension).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
required_to_confirm(true_resistant_hypertension,drug_regimen).
should_consist_of(drug_regimen,doses,optimal).
should_consist_of(drug_regimen,doses,best_tolerated).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_be_verified_by(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
used_to_exclude(out_of_office_measurement,white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_be_confirmed(resistant_hypertension,adherence_to_therapy).
should_be_excluded(resistant_hypertension,secondary_causes).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(pseudoresistant_hypertension) :- not addressed(adherence_to_therapy); not addressed(secondary_causes).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension) :- not -secondary_cause(obstructive_sleep_apnea,resistant_hypertension).
secondary_cause(primary_aldosteronism,resistant_hypertension) :- not -secondary_cause(primary_aldosteronism,resistant_hypertension).
secondary_cause(renal_artery_stenosis,resistant_hypertension) :- not -secondary_cause(renal_artery_stenosis,resistant_hypertension).
{ secondary_cause(pheochromocytoma,resistant_hypertension) }.
rare_cause(pheochromocytoma,resistant_hypertension).
{ secondary_cause(coarctation_of_aorta,resistant_hypertension) }.
rare_cause(coarctation_of_aorta,resistant_hypertension).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio(resistant_hypertension,primary_aldosteronism,at_most,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,autonomic_nervous_system_activity) }.
activity(autonomic_nervous_system,high,chronic).
known_as(neurogenic_hypertension,resistant_hypertension).
cause(autonomic_nervous_system,neurogenic_hypertension).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
being_studied(baroreflex_stimulation_therapy,lowering_blood_pressure).
type_of(baroreflex_stimulation_therapy,electrical_therapy).
studied_for(baroreflex_stimulation_therapy,resistant_hypertension).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure,one_source).
unmitigated_by(refractory_hypertension,antihypertensive_agents,at_least,5).
agents_classes(antihypertensive_agents,different).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(sympathetic_nervous_system,refractory_hypertension,increased) :- not -activity(sympathetic_nervous_system,refractory_hypertension,increased).
risk(refractory_hypertension,severe_cardiovascular_disease,high) :- not -risk(refractory_hypertension,severe_cardiovascular_disease,high).
risk(refractory_hypertension,all_cause_mortality,high) :- not -risk(refractory_hypertension,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
ratio(hypertension,world_population,1,3).
prevalence(hypertension,world_population,33,percent).
estimated_in_year(hypertension,2024).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
proportion(people_with_hypertension,unaware_of_hypertension,half).
prevalence(unaware_of_hypertension,people_with_hypertension,44,percent).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,1990,650,million).
diagnosed_count(hypertension,2024,14,tenth_billion).
increased(diagnosed_count(hypertension),from_year,1990,to_year,2024).
increase_due_to(hypertension,rise_in_older_adults).
increase_due_to(hypertension_diagnosis,older_adults).
setting(rise_in_older_adults,low_income_countries).
setting(rise_in_older_adults,middle_income_countries).
cause_extent(hypertension_increase,rise_in_older_adults,mostly).
causes(rise_in_older_adults,hypertension_increase).
% s207: Hypertension is slightly more frequent in men.
more_frequent(hypertension,men,slightly).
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
more_common_with(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
ratio_common(hypertension,diabetics,twice).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
prevalence(hypertension,africa,2019,30,percent).
highest_prevalence_region(hypertension,africa,2019).
prevalence(hypertension,americas,2019,18,percent).
lowest_prevalence_region(hypertension,americas,2019).
applies_to(prevalence_figures,both_sexes).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension,markedly).
prevalence(hypertension,peru_men,228,tenth_percent).
prevalence(hypertension,peru_women,184,tenth_percent).
lowest_country_rate(hypertension,peru).
prevalence(hypertension,paraguay_men,616,tenth_percent).
prevalence(hypertension,paraguay_women,509,tenth_percent).
highest_country_rate(hypertension,paraguay).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_medication,united_states,1995,24,percent).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
prevalence(hypertension,united_states,2004,29,percent).
prevalence(hypertension,united_states,2017,32,percent).
count(hypertension,us_adults,2017,76,million).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
prevalence(hypertension,united_states,2017,46,percent).
cause_of_change(american_guidelines,definition_of_hypertension).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
prevalence(hypertension,african_american_adults,44,percent).
among_highest(hypertension,african_american_adults,world).
source(some_data,prevalence_claim).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
argues(other_research,myopic_perspective,american_data).
higher_rate(hypertension,russians,black_americans,markedly).
higher_rate(hypertension,eastern_europeans,black_americans,markedly).
% s221: Differences in hypertension rates are multifactorial and under study.
multifactorial(differences_in_hypertension_rates).
under_study(differences_in_hypertension_rates).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(hypertension,children_and_adolescents,united_states,last,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(hypertension,children,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children_and_adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_cases_in_children,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
most_important_preventable_risk_factor(hypertension,premature_death).
scope(hypertension,worldwide).
% s227: Hypertension increases the risk of ischemic heart disease, stroke, peripheral vascular disease, and other cardiovascular diseases, including
increased_risk(hypertension,ischemic_heart_disease).
increased_risk(hypertension,stroke).
increased_risk(hypertension,peripheral_vascular_disease).
increased_risk(hypertension,cardiovascular_disease).
increased_risk(hypertension,heart_failure).
increased_risk(hypertension,aortic_aneurysm).
increased_risk(hypertension,diffuse_atherosclerosis).
increased_risk(hypertension,chronic_kidney_disease).
increased_risk(hypertension,atrial_fibrillation).
increased_risk(hypertension,cancer).
increased_risk(hypertension,leukemia).
increased_risk(hypertension,pulmonary_embolism).
% s228: Hypertension is also a risk factor for cognitive impairment and dementia.
risk_factor(hypertension,cognitive_impairment).
risk_factor(hypertension,dementia).
% s229: Other complications of hypertension include hypertensive retinopathy and hypertensive nephropathy.
complication(hypertensive_retinopathy,hypertension).
complication(hypertensive_nephropathy,hypertension).
% s230: Modern understanding of the cardiovascular system began with the work of physician William Harvey (1578–1657), who described the circulation
began_with(modern_cardiovascular_understanding,william_harvey).
lived(william_harvey,1578,1657).
profession(william_harvey,physician).
described(william_harvey,blood_circulation).
described_in_book(william_harvey,de_motu_cordis).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
profession(stephen_hales,clergyman).
nationality(stephen_hales,english).
first_published_measurement(blood_pressure,stephen_hales).
examined_in_year(first_blood_pressure_measurement,1733).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
came_into_own(hypertension,clinical_entity).
invented(scipione_riva_rocci,cuff_sphygmomanometer).
examined_in_year(cuff_sphygmomanometer_invention,1896).
enabled(cuff_sphygmomanometer,hypertension_as_clinical_entity).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement_systolic_pressure).
setting(easy_measurement_systolic_pressure,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,blood_pressure_measurement).
examined_in_year(korotkoff_sounds_description,1905).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
occurs_during(korotkoff_sounds,cuff_deflation).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(hypertensive_crisis_like_symptoms,medieval_persian_texts).
chapter(hypertensive_crisis_like_symptoms,fullness_disease).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(head_heaviness,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_feel,fullness_disease).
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
presumed_cause(fullness_disease,excessive_blood_in_vessels).
% s239: Descriptions of hypertension as a disease came, among others, from Thomas Young in 1808 and especially Richard Bright in 1836.
described_by(hypertension,thomas_young).
examined_in_year(young_description,1808).
described_by(hypertension,richard_bright).
examined_in_year(bright_description,1836).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lived(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
condition(elevated_blood_pressure,no_kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
valid_until(systolic_hypertension_definition,1990,decade).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_as(hypertension_threshold,systolic_blood_pressure(at_least,140,mmhg)).
defined_by(hypertension_threshold,who_ish_guidelines).
examined_in_year(who_ish_guidelines_definition,1993).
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
recommended(hard_pulse_disease,smaller_meal_volume).
recommended(hard_pulse_disease,low_energy_diet).
recommended(hard_pulse_disease,spinach).
recommended(hard_pulse_disease,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
side_effects(strict_sodium_restriction,numerous).
side_effects(sympathectomy,numerous).
side_effects(pyrogen_therapy,numerous).
example_of(rice_diet,strict_sodium_restriction).
definition(pyrogen_therapy,injection_causing_fever).
effect(pyrogen_therapy,fever,indirectly_reduces_blood_pressure).
before(effective_pharmacological_treatment,these_modalities).
used_in_period(strict_sodium_restriction,nineteenth_century).
used_in_period(strict_sodium_restriction,twentieth_century).
used_in_period(sympathectomy,nineteenth_century).
used_in_period(sympathectomy,twentieth_century).
used_in_period(pyrogen_therapy,nineteenth_century).
used_in_period(pyrogen_therapy,twentieth_century).
definition(sympathectomy,surgical_ablation,sympathetic_nervous_system).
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
most_popular_and_reasonably_effective(tetramethylammonium_chloride).
most_popular_and_reasonably_effective(hexamethonium).
most_popular_and_reasonably_effective(hydralazine).
most_popular_and_reasonably_effective(reserpine).
derived_from(reserpine,rauvolfia_serpentina).
type_of(rauvolfia_serpentina,medicinal_plant).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
breakthrough(first_oral_agents,major).
property(first_oral_agents,well_tolerated).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
type_of(chlorothiazide,thiazide_diuretic).
first_of_type(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
type_of(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_after(beta_blockers,chlorothiazide).
developed_after(calcium_channel_blockers,chlorothiazide).
developed_after(ace_inhibitors,chlorothiazide).
developed_after(angiotensin_receptor_blockers,chlorothiazide).
developed_after(renin_inhibitors,chlorothiazide).
type_of(beta_blockers,antihypertensive_agent).
type_of(calcium_channel_blockers,antihypertensive_agent).
type_of(ace_inhibitors,antihypertensive_agent).
type_of(angiotensin_receptor_blockers,antihypertensive_agent).
type_of(renin_inhibitors,antihypertensive_agent).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_as_leading_cause(who,hypertension,cardiovascular_mortality).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
type_of(world_hypertension_league,umbrella_organization).
member_count(world_hypertension_league,85,national_societies).
recognized(world_hypertension_league,unaware_of_condition,above,50,percent).
scope(unaware_of_condition,hypertensive_population_worldwide).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
reason(global_awareness_campaign,unaware_of_condition).
initiated_in_year(global_awareness_campaign,2005).
initiated_by(global_awareness_campaign,world_hypertension_league).
dedicated_day(world_hypertension_day,17,may,annually).
dedicated_by(world_hypertension_day,world_hypertension_league).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common_cause(hypertension,primary_care_visits,chronic_medical_problem).
location(primary_care_visits,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost(hypertension,direct_and_indirect),american_heart_association).
cost(hypertension,total,766,tenth_billion_usd).
cost_year(hypertension,2010).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
location(awareness_statistics,united_states).
aware_of_condition(people_with_hypertension,80,percent).
takes_medication(people_with_hypertension,antihypertensive,71,percent).
controls_adequately(aware_people_with_hypertension,hypertension,48,percent).
contrast(takes_medication_rate,control_rate).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
{ hampered_by(hypertension_management,inadequate_diagnosis) }.
{ hampered_by(hypertension_management,inadequate_treatment) }.
{ hampered_by(hypertension_management,inadequate_control) }.
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
obstacle(blood_pressure_control,resistance_to_multiple_medications).
used_to(multiple_medications,reach_blood_pressure_goals).
obstacle(health_care_providers,blood_pressure_control).
faced_by(health_care_providers,obstacle).
proportion(obstacle,faced_by_providers,many).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
reduces(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
most_important(reduces(lowering_blood_pressure,risk_of_death)).
{ achievable(blood_pressure_goals) }.
reduces_risk(lowering_blood_pressure,death,heart_disease).
reduces_risk(lowering_blood_pressure,death,stroke).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,continuing_medication).
proportion(people_with_hypertension,discouraged_by_medication_cost,many).
% s264: Hypertension in cats is indicated by a systolic blood pressure greater than 150 mmHg, with amlodipine the usual first-line treatment.
indicated_by(hypertension,cats,systolic_blood_pressure(above,150,mmhg)).
first_line_treatment(amlodipine,hypertension,cats) :- not -first_line_treatment(amlodipine,hypertension,cats).
% s265: A cat with a systolic blood pressure above 170 mmHg is considered hypertensive.
defined_as(hypertensive_cat,systolic_blood_pressure(above,170,mmhg)).
% s266: If a cat has other problems, such as kidney disease or retina detachment, then a blood pressure below 160 mmHg may also need to be monitored
{ monitor_blood_pressure(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_condition(cats,kidney_disease).
{ monitor_blood_pressure(cats,systolic_blood_pressure(below,160,mmhg)) } :- has_condition(cats,retina_detachment).
% s267: Normal blood pressure in dogs can differ substantially between breeds, but hypertension is often diagnosed if systolic blood pressure is abo
differs_between(normal_blood_pressure,dogs,breeds,substantially).
diagnosed_by(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed_by(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
particularly_diagnosed_if(hypertension,dogs,systolic_blood_pressure(above,160,mmhg),target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_system_inhibitor,hypertension,dogs) :- not -treats(renin_angiotensin_system_inhibitor,hypertension,dogs).
treats(calcium_channel_blockers,hypertension,dogs) :- not -treats(calcium_channel_blockers,hypertension,dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension,dogs) }.
