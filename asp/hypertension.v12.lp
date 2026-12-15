% s0: Hypertension, also known as high blood pressure, is a long-term medical condition in which the blood pressure in the arteries is persistentl
synonym(hypertension,high_blood_pressure).
is_a(hypertension,long_term_condition).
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
scope(hypertension,premature_death,worldwide).
% s4: High blood pressure is classified as primary (essential) hypertension or secondary hypertension.
classified_as(hypertension,primary_hypertension).
classified_as(hypertension,secondary_hypertension).
synonym(primary_hypertension,essential_hypertension).
% s5: About 90–95% of hypertension cases are primary, defined as high blood pressure due to non-specific lifestyle and genetic factors.
proportion_of_cases(hypertension,primary_hypertension,between,90,95,percent).
defined_as(primary_hypertension,hypertension).
due_to(primary_hypertension,non_specific_lifestyle_factor).
due_to(primary_hypertension,genetic_factor).
% s6: Lifestyle factors that increase the risk of primary hypertension include excess salt in the diet, excess body weight, smoking, physical inac
increases_risk(excess_dietary_salt,primary_hypertension).
increases_risk(excess_body_weight,primary_hypertension).
increases_risk(smoking,primary_hypertension).
increases_risk(physical_inactivity,primary_hypertension).
increases_risk(alcohol_use,primary_hypertension).
% s7: The remaining 5–10% of hypertension cases are categorized as secondary hypertension, defined as high blood pressure due to a clearly identif
proportion_of_cases(hypertension,secondary_hypertension,between,5,10,percent).
defined_as(secondary_hypertension,hypertension).
due_to(secondary_hypertension,identifiable_cause).
example_cause(secondary_hypertension,chronic_kidney_disease).
example_cause(secondary_hypertension,renal_artery_stenosis).
example_cause(secondary_hypertension,endocrine_disorder).
example_cause(secondary_hypertension,birth_control_pill_use).
% s8: Blood pressure is classified by two measurements, the systolic (first number) and diastolic (second number) pressures.
classified_by(blood_pressure,systolic_pressure).
classified_by(blood_pressure,diastolic_pressure).
order_of_number(systolic_pressure,first).
order_of_number(diastolic_pressure,second).
% s9: For most adults, normal blood pressure at rest is under 120 millimeters mercury (mmHg) systolic and 80 mmHg diastolic, elevated blood pressu
defined_as(normal_blood_pressure,blood_pressure(below,120,80,mmhg)) :- not -defined_as(normal_blood_pressure,blood_pressure(below,120,80,mmhg)).
defined_as(elevated_blood_pressure,blood_pressure(between,120,0,129,80,mmhg)) :- not -defined_as(elevated_blood_pressure,blood_pressure(between,120,0,129,80,mmhg)).
defined_as(high_blood_pressure_stage_1,blood_pressure(at_least,130,80,mmhg)).
defined_as(high_blood_pressure_stage_2,blood_pressure(at_least,140,90,mmhg)).
condition_of_measurement(normal_blood_pressure,rest).
condition_of_measurement(hypertension,persistent).
applies_to(blood_pressure_definition,most_adults).
% s10: Different blood pressure numbers apply to children.
different_values_apply(blood_pressure_numbers,children).
% s11: Ambulatory blood pressure monitoring over a 24-hour period appears more accurate than office-based blood pressure measurement.
more_accurate(ambulatory_monitoring,office_measurement).
more_accurate(ambulatory_monitoring,office_measurement) :- not -more_accurate(ambulatory_monitoring,office_measurement).
duration(ambulatory_monitoring,24,hours).
% s12: Lifestyle changes and medications can lower blood pressure and decrease the risk of health complications.
{ lowers(lifestyle_changes,blood_pressure) }.
{ lowers(medication,blood_pressure) }.
{ decreases_risk(lifestyle_changes,health_complication) }.
{ decreases_risk(medication,health_complication) }.
% s13: Lifestyle changes for lowering blood pressure include weight loss, physical exercise, decreased salt intake, reducing alcohol intake, and a 
lowers(weight_loss,blood_pressure).
lowers(exercise_training,blood_pressure).
lowers(reducing_dietary_salt,blood_pressure).
lowers(reduced_alcohol_intake,blood_pressure).
lowers(healthy_diet,blood_pressure).
% s14: If lifestyle changes are not sufficient, blood pressure medications are used.
used_when(blood_pressure_medications,insufficient_lifestyle_change).
% s15: Up to three blood pressure medications taken concurrently can control blood pressure in 90% of people.
controls(blood_pressure_medications,blood_pressure,90,percent).
number_of_drugs(blood_pressure_medications,at_most,3).
taken_concurrently(blood_pressure_medications).
% s16: The treatment of moderately high arterial blood pressure (defined as >160/100 mmHg) with blood pressure medications is associated with an im
defined_as(moderately_high_blood_pressure,blood_pressure(above,160,100,mmhg)).
associated_with(blood_pressure_medications,improved_life_expectancy).
treats(blood_pressure_medications,moderately_high_blood_pressure).
% s17: The effect of treatment of blood pressure between 130/80 mmHg and 160/100 mmHg is less clear, with some reviews finding benefit and others f
effect_clarity(treatment,blood_pressure(between,130,80,160,100,mmhg),less_clear).
proportion(review,finding_benefit,some).
proportion(review,finding_unclear_benefit,some).
proportion(review,finding_no_benefit,some).
% s18: High blood pressure affects 33% of the population globally.
prevalence(hypertension,global_population,33,percent).
% s19: About half of all people with high blood pressure do not know that they have high blood pressure.
proportion(hypertensive_people,unaware_of_condition,half).
% s20: In 2019, high blood pressure was believed to have been a factor in 19% of all deaths (10.4 million globally).
factor_in_deaths(hypertension,2019,19,percent).
deaths(hypertension,2019,104,tenth_million).
scope(deaths,globally).
% s21: Hypertension is rarely accompanied by symptoms.
{ accompanied_by(hypertension,symptom) }.
-accompanied_by(hypertension,symptom) :- hypertension_case(hypertension); not accompanied_by(hypertension,symptom).
% s23: Hypertension is usually identified as part of health screening or when seeking healthcare for an unrelated problem.
identified_by(hypertension,health_screening) :- not -identified_by(hypertension,health_screening).
identified_when(hypertension,seeking_healthcare,unrelated_problem) :- not -identified_when(hypertension,seeking_healthcare,unrelated_problem).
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
{ related(headache,anxiety) }.
{ related(lightheadedness,anxiety) }.
{ related(vertigo,anxiety) }.
{ related(tinnitus,anxiety) }.
{ related(altered_vision,anxiety) }.
{ related(fainting,anxiety) }.
{ -related(headache,hypertension) }.
% s26: Long-standing untreated hypertension can cause organ damage with signs such as changes in the optic fundus seen by ophthalmoscopy.
causes(untreated_hypertension,organ_damage) :- long_standing(untreated_hypertension).
sign(organ_damage,optic_fundus_change).
detected_by(optic_fundus_change,ophthalmoscopy).
% s27: The severity of hypertensive retinopathy correlates roughly with the duration or the severity of the hypertension.
correlates_with(hypertensive_retinopathy_severity,hypertension_duration).
correlates_with(hypertensive_retinopathy_severity,hypertension_severity).
degree_of_correlation(hypertensive_retinopathy_severity,roughly).
% s28: Other hypertension-caused organ damage include chronic kidney disease and thickening of the heart muscle.
causes(hypertension,chronic_kidney_disease).
causes(hypertension,heart_muscle_thickening).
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
cause_of(renal_artery_stenosis,secondary_hypertension,any).
{ associated_with(renal_artery_stenosis,abdominal_bruit) }.
location(abdominal_bruit,both_sides_of_midline).
location(abdominal_bruit,left_of_midline).
location(abdominal_bruit,right_of_midline).
% s33: Coarctation of the aorta frequently causes a decreased blood pressure in the lower extremities relative to the arms, or delayed or absent fe
causes(coarctation_of_aorta,delayed_femoral_pulse) :- not -causes(coarctation_of_aorta,delayed_femoral_pulse).
causes(coarctation_of_aorta,absent_femoral_pulse) :- not -causes(coarctation_of_aorta,absent_femoral_pulse).
causes(coarctation_of_aorta,decreased_blood_pressure) :- not -causes(coarctation_of_aorta,decreased_blood_pressure).
location(decreased_blood_pressure,lower_extremities).
relative_to(decreased_blood_pressure,arms).
% s34: Pheochromocytoma may cause abrupt episodes of hypertension accompanied by headache, palpitations, pale appearance, and excessive sweating.
{ causes(pheochromocytoma,abrupt_hypertension_episode) }.
{ accompanied_by(abrupt_hypertension_episode,headache) }.
{ accompanied_by(abrupt_hypertension_episode,palpitations) }.
{ accompanied_by(abrupt_hypertension_episode,pale_appearance) }.
{ accompanied_by(abrupt_hypertension_episode,excessive_sweating) }.
% s35: Severely elevated blood pressure (equal to or greater than a systolic pressure of 180 mmHg or a diastolic pressure of 120 mmHg) is referred 
defined_as(hypertensive_crisis,systolic_blood_pressure(at_least,180,mmhg)).
defined_as(hypertensive_crisis,diastolic_blood_pressure(at_least,120,mmhg)).
severity(hypertensive_crisis,severely_elevated).
% s36: Hypertensive crisis is categorized as either hypertensive urgency or hypertensive emergency, according to the absence or presence of end-org
categorized_as(hypertensive_crisis,hypertensive_urgency).
categorized_as(hypertensive_crisis,hypertensive_emergency).
absent(end_organ_damage,hypertensive_urgency).
present(end_organ_damage,hypertensive_emergency).
% s37: In hypertensive urgency, there is no evidence of end-organ damage resulting from the elevated blood pressure.
-evidence_of(hypertensive_urgency,end_organ_damage).
% s38: In cases of hypertensive urgency, oral medications are used to lower blood pressure over 24 to 48 hours gradually.
used_to(oral_medication,lower_blood_pressure_gradually).
treats(oral_medication,hypertensive_urgency).
duration(blood_pressure_reduction,between,24,48,hours).
% s39: In a hypertensive emergency, there is evidence of direct damage to one or more organs.
evidence_of(hypertensive_emergency,end_organ_damage).
number_of_organs_damaged(hypertensive_emergency,at_least,1).
% s40: The organs most affected in a hypertensive emergency include the brain, kidney, heart, and lungs, producing symptoms that may include confus
affects(hypertensive_emergency,brain) :- not -affects(hypertensive_emergency,brain).
affects(hypertensive_emergency,kidney) :- not -affects(hypertensive_emergency,kidney).
affects(hypertensive_emergency,heart) :- not -affects(hypertensive_emergency,heart).
affects(hypertensive_emergency,lung) :- not -affects(hypertensive_emergency,lung).
{ causes(hypertensive_emergency,confusion) }.
{ causes(hypertensive_emergency,drowsiness) }.
{ causes(hypertensive_emergency,chest_pain) }.
{ causes(hypertensive_emergency,breathlessness) }.
% s41: In a hypertensive emergency, the blood pressure must be reduced more rapidly to stop ongoing organ damage; however, there is a lack of rando
required(rapid_blood_pressure_reduction,hypertensive_emergency).
used_to(rapid_blood_pressure_reduction,stop_organ_damage).
lack_of_evidence(rapid_blood_pressure_reduction,randomized_controlled_trials).
% s42: Hypertension occurs in approximately 8–10% of pregnancies.
prevalence(hypertension,pregnancy,between,8,10,percent).
% s43: Two blood pressure measurements, taken six hours apart, of greater than 140/90 mmHg are diagnostic of hypertension in pregnancy.
diagnostic_of(blood_pressure(above,140,90,mmhg),hypertension_in_pregnancy).
number_of_measurements(hypertension_in_pregnancy,2).
interval(measurements,6,hours).
% s44: High blood pressure in pregnancy can be classified as pre-existing hypertension, gestational hypertension, or pre-eclampsia.
classified_as(pregnancy_hypertension,pre_existing_hypertension).
classified_as(pregnancy_hypertension,gestational_hypertension).
classified_as(pregnancy_hypertension,pre_eclampsia).
% s45: Women who have chronic hypertension before their pregnancy are at increased risk of complications such as premature birth, low birthweight o
increased_risk(W,premature_birth) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,low_birth_weight) :- chronic_hypertension_before_pregnancy(W).
increased_risk(W,stillbirth) :- chronic_hypertension_before_pregnancy(W).
% s46: Women who have high blood pressure and had complications in their pregnancy have three times the risk of developing cardiovascular disease c
relative_risk(women_hypertensive_complicated,cardiovascular_disease,3,times,women_normotensive_uncomplicated).
% s47: Pre-eclampsia is a serious condition in the second half of pregnancy characterised by increased blood pressure and the presence of protein i
is_a(pre_eclampsia,serious_condition).
occurs_in(pre_eclampsia,second_half_of_pregnancy).
characterised_by(pre_eclampsia,higher_blood_pressure).
characterised_by(pre_eclampsia,urine_protein).
% s48: Pre-eclampsia occurs in about 5% of pregnancies and is responsible for approximately 16% of all maternal deaths globally.
prevalence(pre_eclampsia,pregnancy,5,percent).
responsible_for(pre_eclampsia,maternal_death,16,percent).
scope(maternal_death,globally).
% s49: Pre-eclampsia also doubles the risk of death of the baby around the time of birth.
increases_risk_factor(pre_eclampsia,perinatal_death,2,times).
% s50: Usually, there are no symptoms in pre-eclampsia, and pre-eclampsia is detected by routine screening.
-has_symptom(pre_eclampsia,any_symptom) :- not has_symptom(pre_eclampsia,any_symptom).
detected_by(pre_eclampsia,routine_screening).
% s51: When symptoms of pre-eclampsia occur, the most common are headache, visual disturbance (often "flashing lights"), vomiting, pain over the st
has_symptom(pre_eclampsia,headache) :- not -has_symptom(pre_eclampsia,headache).
has_symptom(pre_eclampsia,visual_disturbance) :- not -has_symptom(pre_eclampsia,visual_disturbance).
has_symptom(pre_eclampsia,vomiting) :- not -has_symptom(pre_eclampsia,vomiting).
has_symptom(pre_eclampsia,epigastric_pain) :- not -has_symptom(pre_eclampsia,epigastric_pain).
has_symptom(pre_eclampsia,swelling) :- not -has_symptom(pre_eclampsia,swelling).
often_description(visual_disturbance,flashing_lights).
% s52: Pre-eclampsia can occasionally progress to a life-threatening condition called eclampsia, which is a hypertensive emergency and has several 
{ progresses_to(pre_eclampsia,eclampsia) }.
is_a(eclampsia,life_threatening_condition).
is_a(eclampsia,hypertensive_emergency).
complication(eclampsia,vision_loss).
complication(eclampsia,brain_swelling).
complication(eclampsia,seizure).
complication(eclampsia,kidney_failure).
complication(eclampsia,pulmonary_edema).
complication(eclampsia,disseminated_intravascular_coagulation).
has_many(eclampsia,complication,several).
description(disseminated_intravascular_coagulation,blood_clotting_disorder).
% s53: In contrast to pre-eclampsia, gestational hypertension is defined as new-onset hypertension in the second half of pregnancy without protein 
defined_as(gestational_hypertension,new_onset_hypertension).
occurs_in(gestational_hypertension,second_half_of_pregnancy).
-has(gestational_hypertension,urine_protein).
% s54: Exercise during pregnancy is generally safe and may improve outcomes in hypertension during pregnancy, and may prevent gestational hypertens
safe(exercise,pregnancy) :- not -safe(exercise,pregnancy).
{ improves(exercise,hypertension_outcome_in_pregnancy) }.
{ prevents(exercise,gestational_hypertension) }.
{ prevents(exercise,gestational_hypertension_complication) }.
% s55: Failure to thrive, seizures, irritability, lack of energy, and difficulty in breathing can be associated with hypertension in newborns and y
{ associated_with(failure_to_thrive,hypertension_in_newborns) }.
{ associated_with(seizure,hypertension_in_newborns) }.
{ associated_with(irritability,hypertension_in_newborns) }.
{ associated_with(lack_of_energy,hypertension_in_newborns) }.
{ associated_with(breathing_difficulty,hypertension_in_newborns) }.
% s56: In older infants and children, hypertension can cause headache, unexplained irritability, fatigue, failure to thrive, blurred vision, nosebl
{ causes(hypertension_in_children,headache) }.
{ causes(hypertension_in_children,unexplained_irritability) }.
{ causes(hypertension_in_children,fatigue) }.
{ causes(hypertension_in_children,failure_to_thrive) }.
{ causes(hypertension_in_children,blurred_vision) }.
{ causes(hypertension_in_children,nosebleed) }.
{ causes(hypertension_in_children,facial_paralysis) }.
% s57: Primary (also termed essential) hypertension results from a complex interaction of genes and environmental factors.
results_from(primary_hypertension,gene_environment_interaction).
complexity(gene_environment_interaction,complex).
% s58: More than 2000 common genetic variants with small effects on blood pressure have been identified in association with high blood pressure, as
identified_variants(common_genetic_variant,blood_pressure,above,2000).
effect_size(common_genetic_variant,blood_pressure,small).
effect_size(rare_genetic_variant,blood_pressure,large).
proportion(rare_genetic_variant,large_effect_on_bp,some).
identified_in_association(rare_genetic_variant,hypertension).
% s59: There is also evidence that DNA methylation at multiple nearby CpG sites may link some sequence variation to blood pressure, possibly via ef
{ links(dna_methylation_cpg_sites,sequence_variation,blood_pressure) }.
{ via(dna_methylation_cpg_sites,vascular_function) }.
{ via(dna_methylation_cpg_sites,renal_function) }.
proportion(sequence_variation,linked_by_methylation,some).
evidence_for(dna_methylation_cpg_sites,link_to_blood_pressure).
links(dna_methylation_cpg_sites,sequence_variation,blood_pressure).
% s60: Blood pressure rises with aging in societies with a western diet and lifestyle, and the risk of becoming hypertensive in later life is subst
rises_with(blood_pressure,aging,western_lifestyle_societies).
proportion(western_lifestyle_societies,hypertension_risk_substantial,most).
risk_level(hypertension,later_life,substantial).
% s61: Several environmental or lifestyle factors influence blood pressure.
has_many(blood_pressure,environmental_factor,several).
influences(environmental_factor,blood_pressure).
influences(lifestyle_factor,blood_pressure).
% s62: Reducing dietary salt intake lowers blood pressure; as does weight loss, exercise training, vegetarian diets, increased dietary potassium in
lowers(vegetarian_diet,blood_pressure).
lowers(increased_dietary_potassium,blood_pressure).
lowers(dietary_calcium_supplementation,blood_pressure).
% s63: Increasing alcohol intake is associated with higher blood pressure, but the possible roles of other factors such as caffeine consumption, an
associated_with(increasing_alcohol_intake,higher_blood_pressure).
role_clarity(caffeine_consumption,blood_pressure,less_clear).
role_clarity(vitamin_d_deficiency,blood_pressure,less_clear).
% s64: Average blood pressure is higher in the winter than in the summer.
higher_than(blood_pressure_winter,blood_pressure_summer).
average_blood_pressure(people,higher,winter).
% s65: Depression is associated with hypertension and loneliness is also a risk factor for hypertension.
associated_with(depression,hypertension).
risk_factor(loneliness,hypertension).
% s66: Periodontal disease is also associated with high blood pressure.
associated_with(periodontal_disease,blood_pressure_high).
% s67: Arsenic exposure through drinking water is associated with elevated blood pressure.
associated_with(arsenic_exposure_drinking_water,blood_pressure_high).
% s68: Air pollution is associated with hypertension.
associated_with(air_pollution,hypertension).
% s69: Whether the associations of periodontal disease, arsenic exposure through drinking water, and air pollution with hypertension are causal is 
unknown(causal(periodontal_disease,hypertension)).
unknown(causal(arsenic_exposure_drinking_water,hypertension)).
unknown(causal(air_pollution,hypertension)).
% s70: Gout and elevated blood uric acid are associated with hypertension and evidence from genetic (Mendelian Randomization) studies and clinical 
associated_with(gout,hypertension).
associated_with(elevated_uric_acid,hypertension).
evidence_from(mendelian_randomization,causal_relationship_gout_hypertension).
evidence_from(clinical_trial,causal_relationship_gout_hypertension).
causal(gout,hypertension) :- not -causal(gout,hypertension).
causal(elevated_uric_acid,hypertension) :- not -causal(elevated_uric_acid,hypertension).
evidence_from(mendelian_randomization,causal_relationship,uric_acid,hypertension).
evidence_from(clinical_trial,causal_relationship,uric_acid,hypertension).
% s71: Insulin resistance, which is common in obesity and is a component of syndrome X (or metabolic syndrome), can cause hyperuricemia and gout an
common_in(insulin_resistance,obesity) :- not -common_in(insulin_resistance,obesity).
component_of(insulin_resistance,metabolic_syndrome).
synonym(syndrome_x,metabolic_syndrome).
{ causes(insulin_resistance,elevated_uric_acid) }.
{ causes(insulin_resistance,gout) }.
associated_with(insulin_resistance,blood_pressure_high).
% s72: Events in early life, such as low birth weight, maternal smoking, and lack of breastfeeding may be risk factors for adult essential hyperten
{ risk_factor(low_birth_weight,primary_hypertension) }.
{ risk_factor(maternal_smoking,primary_hypertension) }.
{ risk_factor(lack_of_breastfeeding,primary_hypertension) }.
strength_of_relationship(early_life_events,primary_hypertension,weak).
unclear(mechanism(early_life_events,primary_hypertension)).
% s73: Secondary hypertension results from an identifiable cause.
results_from(secondary_hypertension,identifiable_cause).
% s74: Kidney disease is the most common secondary cause of hypertension.
cause(kidney_disease,secondary_hypertension) :- not -cause(kidney_disease,secondary_hypertension).
most_common_cause(kidney_disease,secondary_hypertension).
% s75: Hypertension can also be caused by endocrine conditions, such as Cushing's syndrome, hyperthyroidism, hypothyroidism, acromegaly, Conn's syn
{ causes(cushing_syndrome,hypertension) }.
{ causes(hyperthyroidism,hypertension) }.
{ causes(hypothyroidism,hypertension) }.
{ causes(acromegaly,hypertension) }.
{ causes(conn_syndrome,hypertension) }.
{ causes(hyperaldosteronism,hypertension) }.
{ causes(renal_artery_stenosis,hypertension) }.
cause_of(atherosclerosis,renal_artery_stenosis).
cause_of(fibromuscular_dysplasia,renal_artery_stenosis).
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
% s76: Other causes of secondary hypertension include obesity, sleep apnea, pregnancy, coarctation of the aorta, excessive eating of liquorice, exc
cause(obesity,secondary_hypertension).
cause(sleep_apnea,secondary_hypertension).
cause(pregnancy,secondary_hypertension).
cause(coarctation_of_aorta,secondary_hypertension).
cause(liquorice_eating,secondary_hypertension).
cause(alcohol_drinking,secondary_hypertension).
cause(prescription_medicine,secondary_hypertension).
cause(herbal_remedy,secondary_hypertension).
cause(stimulant,secondary_hypertension).
example_of(cocaine,stimulant).
example_of(methamphetamine,stimulant).
amount(liquorice_eating,excessive).
amount(alcohol_drinking,excessive).
qualifier(prescription_medicine,certain).
% s77: A 2018 review found that any alcohol increased blood pressure in males, while over one or two drinks increased the risk in females.
review_year(alcohol_blood_pressure,2018).
increases(alcohol_any_amount,blood_pressure,males).
increases_risk(alcohol,hypertension,females,drinks,above,2,daily).
% s78: In most people with established essential hypertension, increased resistance to blood flow (total peripheral resistance) accounts for the hi
proportion(essential_hypertension_patients,increased_resistance_explains_pressure,most).
accounts_for(total_peripheral_resistance,hypertension).
cardiac_output(established_essential_hypertension,normal).
% s79: There is evidence that some younger people with prehypertension or 'borderline hypertension' have high cardiac output, an elevated heart rat
evidence_for(hyperkinetic_borderline_hypertension).
proportion(younger_prehypertension_people,hyperkinetic_borderline_hypertension,some).
cardiac_output(hyperkinetic_borderline_hypertension,high).
heart_rate(hyperkinetic_borderline_hypertension,elevated).
peripheral_resistance(hyperkinetic_borderline_hypertension,normal).
synonym(prehypertension,borderline_hypertension).
% s80: These individuals may develop the typical features of established essential hypertension in later life as their cardiac output falls and per
{ develops(hyperkinetic_borderline_hypertension,established_essential_hypertension) }.
cardiac_output_trend(hyperkinetic_borderline_hypertension,falls).
peripheral_resistance_trend(hyperkinetic_borderline_hypertension,rises).
% s81: Whether this pattern is typical of all people who ultimately develop hypertension is disputed.
disputed(typical_of_all(hyperkinetic_pattern,hypertension)).
% s82: The increased peripheral resistance in established hypertension is mainly attributable to structural narrowing of small arteries and arterio
mainly_attributable_to(peripheral_resistance_increase,structural_narrowing_small_arteries).
mainly_attributable_to(peripheral_resistance_increase,structural_narrowing_arterioles).
{ contributes_to(capillary_reduction,peripheral_resistance_increase) }.
% s83: It is unclear whether or not vasoconstriction of arteriolar blood vessels plays a role in hypertension.
unclear(role_in(arteriolar_vasoconstriction,hypertension)).
% s84: Hypertension is also associated with decreased peripheral venous compliance, which may increase venous return, increase cardiac preload and,
associated_with(hypertension,peripheral_venous_compliance_decreased).
{ increases(peripheral_venous_compliance_decreased,venous_return) }.
{ increases(peripheral_venous_compliance_decreased,cardiac_preload) }.
{ causes(peripheral_venous_compliance_decreased,diastolic_dysfunction) }.
% s85: For patients having hypertension, higher heart rate variability (HRV) is a risk factor for atrial fibrillation.
risk_factor_in(heart_rate_variability_high,atrial_fibrillation,hypertension_patients).
% s86: Pulse pressure (the difference between systolic and diastolic blood pressure) is frequently increased in older people with hypertension.
definition(pulse_pressure,difference_systolic_diastolic).
increased(pulse_pressure,older_people_with_hypertension) :- not -increased(pulse_pressure,older_people_with_hypertension).
% s87: An increased pulse pressure in older people with hypertension can mean that systolic pressure is abnormally high, but diastolic pressure may
{ means(pulse_pressure_increased,isolated_systolic_hypertension) }.
systolic_pressure(isolated_systolic_hypertension,abnormally_high).
{ diastolic_pressure(isolated_systolic_hypertension,normal) }.
{ diastolic_pressure(isolated_systolic_hypertension,low) }.
% s88: The high pulse pressure in elderly people with hypertension or isolated systolic hypertension is explained by increased arterial stiffness, 
explained_by(pulse_pressure_increased,arterial_stiffness_increased).
accompanies(arterial_stiffness_increased,aging) :- not -accompanies(arterial_stiffness_increased,aging).
{ exacerbated_by(arterial_stiffness_increased,blood_pressure_high) }.
% s89: Many mechanisms have been proposed to account for the rise in peripheral resistance in hypertension.
has_many(peripheral_resistance_rise,proposed_mechanism,many).
% s90: Most evidence implicates either disturbances in the kidneys' salt and water handling (particularly abnormalities in the intrarenal renin–ang
implicated_in(sympathetic_nervous_system_abnormality,peripheral_resistance_rise).
proportion(evidence,implicates_kidney_disturbance,most).
proportion(evidence,implicates_sympathetic_abnormality,most).
implicated_in(kidney_salt_handling_disturbance,peripheral_resistance_rise).
implicated_in(kidney_water_handling_disturbance,peripheral_resistance_rise).
implicated_in(intrarenal_renin_angiotensin_abnormality,kidney_salt_handling_disturbance).
implicated_in(intrarenal_renin_angiotensin_abnormality,kidney_water_handling_disturbance).
% s91: The mechanisms of kidney salt and water handling disturbances and sympathetic nervous system abnormalities are not mutually exclusive, and b
contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension) :- not -contributes_to(sympathetic_nervous_system_abnormality,primary_hypertension).
-mutually_exclusive(kidney_salt_handling_disturbance,sympathetic_nervous_system_abnormality).
-mutually_exclusive(kidney_water_handling_disturbance,sympathetic_nervous_system_abnormality).
contributes_to(kidney_salt_handling_disturbance,primary_hypertension) :- not -contributes_to(kidney_salt_handling_disturbance,primary_hypertension).
contributes_to(kidney_water_handling_disturbance,primary_hypertension) :- not -contributes_to(kidney_water_handling_disturbance,primary_hypertension).
% s92: It has also been suggested that endothelial dysfunction and vascular inflammation may also contribute to increased peripheral resistance and
{ contributes_to(endothelial_dysfunction,peripheral_resistance_increase) }.
{ contributes_to(vascular_inflammation,peripheral_resistance_increase) }.
{ contributes_to(endothelial_dysfunction,vascular_damage) }.
{ contributes_to(vascular_inflammation,vascular_damage) }.
% s93: Interleukin 17 has garnered interest for its role in increasing the production of several other immune system chemical signals thought to be
interest_in_role(interleukin_17,hypertension).
increases_production(interleukin_17,tumor_necrosis_factor_alpha).
increases_production(interleukin_17,interleukin_1).
increases_production(interleukin_17,interleukin_6).
increases_production(interleukin_17,interleukin_8).
{ involved_in(tumor_necrosis_factor_alpha,hypertension) }.
{ involved_in(interleukin_1,hypertension) }.
{ involved_in(interleukin_6,hypertension) }.
{ involved_in(interleukin_8,hypertension) }.
% s94: Excessive sodium or insufficient potassium in the diet leads to excessive intracellular sodium, which contracts vascular smooth muscle, rest
leads_to(sodium_intake_excessive,intracellular_sodium_excessive).
leads_to(potassium_intake_insufficient,intracellular_sodium_excessive).
causes(intracellular_sodium_excessive,vascular_smooth_muscle_contraction).
causes(vascular_smooth_muscle_contraction,blood_flow_restriction).
causes(blood_flow_restriction,blood_pressure_increase).
% s95: Non-modulating essential hypertension is a form of salt-sensitive hypertension, where sodium intake does not modulate either adrenal or rena
form_of(non_modulating_essential_hypertension,salt_sensitive_hypertension).
-modulates(sodium_intake,adrenal_response,angiotensin_ii).
-modulates(sodium_intake,renal_vascular_response,angiotensin_ii).
% s96: They make up 25% of the hypertensive population.
proportion_of(non_modulating_essential_hypertension,hypertensive_population,25,percent).
% s97: Hypertension is diagnosed based on persistently high resting blood pressure.
diagnosed_based_on(hypertension,resting_blood_pressure).
blood_pressure(resting,persistently_high).
% s98: Elevated blood pressure measurements on at least two separate occasions are required for a diagnosis of hypertension.
required_for_diagnosis(hypertension,blood_pressure_elevated_measurements,at_least,2,occasions).
% s99: For an accurate diagnosis of hypertension to be made, proper blood pressure measurement technique must be used.
required_for_diagnosis(hypertension,proper_measurement_technique).
% s100: Improper measurement of blood pressure is common and can change the blood pressure reading by up to 10 mmHg, which can lead to misdiagnosis 
common(improper_blood_pressure_measurement) :- not -common(improper_blood_pressure_measurement).
changes_reading(improper_blood_pressure_measurement,up_to,10,mmhg).
{ leads_to(improper_blood_pressure_measurement,misdiagnosis) }.
{ leads_to(improper_blood_pressure_measurement,misclassification) }.
% s101: The correct blood pressure measurement technique involves several steps.
has_many(correct_measurement_technique,step,several).
% s102: Proper blood pressure measurement requires the person whose blood pressure is being measured to sit quietly for at least five minutes, which
requires(blood_pressure_measurement,sitting_quietly,at_least,5,minutes).
cuff(properly_fitted).
followed_by(sitting_quietly,cuff_application).
applied_to(cuff,bare_upper_arm).
% s103: The person whose blood pressure is being measured should be seated with their back supported, feet flat on the floor, and with their legs un
posture(blood_pressure_measurement,seated_back_supported).
posture(blood_pressure_measurement,feet_flat_on_floor).
posture(blood_pressure_measurement,legs_uncrossed).
% s104: The person whose blood pressure is being measured should avoid talking or moving during the blood pressure measurement process.
should_avoid(blood_pressure_measurement,talking).
should_avoid(blood_pressure_measurement,moving).
% s105: The arm being measured should be supported on a flat surface at the level of the heart.
arm_position(blood_pressure_measurement,supported).
supported_on(arm,flat_surface).
arm_level(blood_pressure_measurement,heart_level).
% s106: Blood pressure measurement should be done in a quiet room so the medical professional checking the blood pressure can hear the Korotkoff sou
should_be_done_in(blood_pressure_measurement,quiet_room).
used_to(quiet_room,hear_korotkoff_sounds).
listening_with(stethoscope,brachial_artery).
% s107: The blood pressure cuff should be deflated slowly (2–3 mmHg per second) while listening for the Korotkoff sounds.
deflation_rate(blood_pressure_cuff,between,2,3,mmhg_per_second).
deflate(blood_pressure_cuff,slowly).
% s108: The bladder should be emptied before a person's blood pressure is measured since this can increase blood pressure by up to 15/10 mmHg.
should_before(bladder_emptying,blood_pressure_measurement).
increases_by(full_bladder,blood_pressure,up_to,15,10,mmhg).
% s109: Multiple blood pressure readings (at least two) spaced 1–2 minutes apart should be obtained to ensure accuracy.
required_for_accuracy(blood_pressure_readings,at_least,2,readings).
spacing(blood_pressure_readings,between,1,2,minutes).
% s110: Ambulatory blood pressure monitoring over 12 to 24 hours is the most accurate method to confirm the diagnosis of hypertension.
most_accurate_method(ambulatory_blood_pressure_monitoring,confirm_hypertension_diagnosis).
duration(ambulatory_blood_pressure_monitoring,between,12,24,hours).
% s111: An exception to ambulatory blood pressure monitoring being the most accurate method to confirm the diagnosis is those with very high blood p
exception_to(very_high_blood_pressure,ambulatory_monitoring_most_accurate).
exception_to(poor_organ_function,ambulatory_monitoring_most_accurate) :- not -exception_to(poor_organ_function,ambulatory_monitoring_most_accurate).
% s112: With the availability of 24-hour ambulatory blood pressure monitors and home blood pressure machines, the importance of not wrongly diagnosi
available(ambulatory_blood_pressure_monitor,24,hours).
available(home_blood_pressure_machine,none,none).
led_to(importance_avoiding_misdiagnosis,protocol_change).
about(importance_avoiding_misdiagnosis,white_coat_hypertension).
protocol_change_for(protocol_change,hypertension_diagnosis).
% s113: In the United Kingdom, the current best practice is to follow up a single raised clinic blood pressure reading with ambulatory blood pressur
duration(home_blood_pressure_monitoring,7,days).
best_practice(united_kingdom,follow_up_raised_reading,ambulatory_blood_pressure_monitoring).
less_ideal_practice(united_kingdom,follow_up_raised_reading,home_blood_pressure_monitoring).
% s114: The United States Preventive Services Task Force also recommends getting blood pressure measurements outside of the healthcare environment.
recommends(uspstf,measurement_of,blood_pressure).
measurement_location(blood_pressure,outside,healthcare_environment).
recommended_measurement_location(uspstf,blood_pressure,outside,healthcare_environment).
% s115: Pseudohypertension in the elderly or noncompressibility artery syndrome may also require consideration when diagnosing hypertension.
{ requires_consideration(pseudohypertension_elderly,hypertension_diagnosis) }.
{ requires_consideration(noncompressibility_artery_syndrome,hypertension_diagnosis) }.
% s116: Pseudohypertension is believed to be due to calcification of the arteries, resulting in abnormally high blood pressure readings with a blood
believed_due_to(pseudohypertension,arterial_calcification).
intra_arterial_blood_pressure(pseudohypertension,normal).
causes(arterial_calcification,high_cuff_reading).
% s117: Orthostatic hypertension is when blood pressure increases upon standing.
definition(orthostatic_hypertension,blood_pressure_rise_standing).
% s118: Once the diagnosis of hypertension has been made, further testing may be performed to find secondary hypertension, identify comorbidities su
{ further_testing_after(hypertension_diagnosis,find_secondary_hypertension) }.
{ further_testing_after(hypertension_diagnosis,identify_comorbidity) }.
example_of(diabetes_mellitus,comorbidity).
{ further_testing_after(hypertension_diagnosis,identify_organ_damage) }.
example_of(chronic_kidney_disease,hypertension_organ_damage).
example_of(heart_muscle_thickening,hypertension_organ_damage).
{ further_testing_after(hypertension_diagnosis,cardiovascular_risk_stratification) }.
% s119: Secondary hypertension is more common in preadolescent children, with most cases caused by kidney disease.
more_common_in(secondary_hypertension,preadolescent_children).
proportion(secondary_hypertension_in_children,caused_by_kidney_disease,most).
% s120: Primary or essential hypertension is more common in adolescents and adults and has multiple risk factors, including obesity and a family his
more_common_in(primary_hypertension,adolescents).
more_common_in(primary_hypertension,adults).
has_many(primary_hypertension,risk_factor,many).
risk_factor(obesity,primary_hypertension).
risk_factor(family_history_of_hypertension,primary_hypertension).
% s121: Initial assessment upon diagnosis of hypertension should include a complete history and physical examination.
should_include(initial_assessment_hypertension,complete_history).
should_include(initial_assessment_hypertension,physical_examination).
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
{ cause(kidney_disease,hypertension) }.
{ result_of(kidney_disease,hypertension) }.
% s124: eGFR can also provide a baseline measurement of kidney function that can be used to monitor for side effects of certain anti-hypertensive dr
provides_baseline(egfr,kidney_function).
used_to(egfr,monitor_drug_side_effects).
{ used_to(egfr,monitor_drug_side_effects) }.
side_effects_on(antihypertensive_drug,kidney_function).
% s125: Testing of urine samples for protein is used as a secondary indicator of kidney disease.
used_as_secondary_indicator(urine_protein_test,kidney_disease).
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
used_to(electrocardiogram,check_prior_heart_disturbance).
used_to(electrocardiogram,check_heart_strain).
caused_by(heart_strain,hypertension).
% s128: The circumstances of measurement can influence blood pressure measurements.
{ influences(circumstances_of_measurement,blood_pressure_measurement) }.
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
must_consider(gestational_age,normal_blood_pressure_assessment,newborns).
must_consider(postconceptional_age,normal_blood_pressure_assessment,newborns).
must_consider(birth_weight,normal_blood_pressure_assessment,newborns).
has_many(normal_blood_pressure_assessment,factor,many).
% s133: Hypertension, defined as elevated blood pressure over several visits, affects 1% to 5% of children and adolescents and is associated with lo
has_many(hypertension_definition,visit,several).
prevalence(hypertension,children_and_adolescents,between,1,5,percent).
defined_as(hypertension,blood_pressure,elevated).
measured_over(hypertension,visit).
associated_with(hypertension,long_term_risk,ill_health).
% s134: Blood pressure rises with age in childhood, and, in children, hypertension is defined as an average systolic or diastolic blood pressure on 
increases_with(blood_pressure,age,childhood).
defined_as(hypertension,average_systolic_blood_pressure(at_least,95,percentile,occasions,3),children).
% s135: High blood pressure must be confirmed on repeated visits, however, before characterizing a child as having hypertension.
must_confirm(hypertension,repeated_visits,children).
required_before(repeated_visits,diagnosis(hypertension,children)).
% s136: In adolescents, it has been proposed that hypertension is diagnosed and classified using the same criteria as in adults.
{ proposed_same_criteria_as_adults(hypertension_diagnosis,adolescents) }.
{ proposed_same_criteria_as_adults(hypertension_classification,adolescents) }.
% s137: Much of the disease burden of high blood pressure is experienced by people who are not labeled as hypertensive.
burden(hypertension,disease,experienced_by,people_not_labeled_hypertensive).
-labeled(people_not_labeled_hypertensive,hypertensive).
proportion(disease_burden,borne_by_unlabeled_people,much).
has_many(hypertension,disease_burden,much).
% s138: Consequently, population strategies are required to reduce the consequences of high blood pressure and reduce the need for antihypertensive 
required(population_strategies,reduce_consequence,hypertension).
required(population_strategies,reduce_need,antihypertensive_medication).
consequence_of(population_strategies,burden_in_unlabeled).
% s139: Lifestyle changes are recommended to lower blood pressure.
recommended_to(lifestyle_changes,lowering_blood_pressure).
% s140: Recommended lifestyle changes for the prevention of hypertension include:
recommended_for(lifestyle_changes,prevention_of_hypertension).
% s141: Effective lifestyle modification may lower blood pressure as much as an individual antihypertensive medication.
{ lowers_as_much_as(lifestyle_modification,blood_pressure,individual_antihypertensive_medication) }.
% s142: Combinations of two or more lifestyle modifications can achieve even better results.
{ better_results(combined_lifestyle_modifications,single_lifestyle_modification) }.
% s143: There is considerable evidence that reducing dietary salt intake lowers blood pressure, but whether reducing dietary salt intake translates 
evidence(reducing_dietary_salt,lowers_blood_pressure,considerable).
uncertain(reducing_dietary_salt,reduces_mortality).
uncertain(reducing_dietary_salt,reduces_cardiovascular_disease).
% s144: Estimated sodium intake ≥6 g/day and >3 g/day are both associated with high risk of death or major cardiovascular disease, but the associati
associated_with(sodium_intake(at_least,6,g,daily),high_risk,death).
associated_with(sodium_intake(at_least,6,g,daily),high_risk,major_cardiovascular_disease).
associated_with(sodium_intake(above,3,g,daily),high_risk,death).
associated_with(sodium_intake(above,3,g,daily),high_risk,major_cardiovascular_disease).
observed_only_in(sodium_adverse_association,people_with_hypertension).
% s145: Consequently, in the absence of results from randomized controlled trials, the wisdom of reducing levels of dietary sodium intake below 3 g/
questioned(reducing_sodium_intake_below(below,3,g,daily)).
because(questioned_sodium_reduction,no_randomized_trials).
% s146: ESC guidelines mention periodontitis is associated with poor cardiovascular health status.
mentions(esc_guidelines,associated_with(periodontal_disease,poor_cardiovascular_health_status)).
% s147: The value of routine screening for hypertension is debated.
debated(value_of_routine_screening,hypertension).
% s148: In 2004, the National High Blood Pressure Education Program recommended that children aged 3 years and older have blood pressure measurement
recommends(nhbpep,blood_pressure_measurement,children,age(at_least,3,years),at_least,1,every_visit).
identified_in_year(nhbpep_recommendation,2004).
similar_recommendation(nhlbi,nhbpep).
similar_recommendation(aap,nhbpep).
% s149: However, the American Academy of Family Physicians supports the view of the U.S. Preventive Services Task Force that the available evidence 
supports_view(aafp,uspstf).
insufficient_evidence(screening_for_hypertension,benefit_harm_balance,asymptomatic_children_and_adolescents).
% s150: The US Preventive Services Task Force recommends screening adults 18 years or older for hypertension with office blood pressure measurement.
recommends(uspstf,screening_for_hypertension,adults,age(at_least,18,years)).
screening_method(hypertension,office_blood_pressure_measurement).
% s151: According to one review published in 2003, reduction of diastolic blood pressure by 5 mmHg can decrease the risk of stroke by 34%, of ischem
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),stroke,34,percent).
reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),ischemic_heart_disease,21,percent).
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),dementia) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),heart_failure) }.
{ reduces_risk(diastolic_blood_pressure_reduction(5,mmhg),cardiovascular_mortality) }.
published_in_year(review,2003).
% s152: Various expert groups have produced guidelines regarding how low the blood pressure target should be when a person is treated for hypertensi
produced_guidelines(expert_groups,blood_pressure_target).
% s153: The various expert groups that have produced guidelines on blood pressure targets recommend a target below the range of 140–160 / 90–100 mmH
recommends_target(expert_groups,general_population,blood_pressure(below,140,90,160,100,mmhg)).
% s154: Cochrane reviews recommend similar blood pressure targets for subgroups such as people with diabetes and people with prior cardiovascular di
recommends_similar_target(cochrane_reviews,people_with_diabetes).
recommends_similar_target(cochrane_reviews,people_with_cvd_history).
% s155: Additionally, Cochrane reviews have found that for older individuals with moderate to high cardiovascular risk, the benefits of trying to ac
found(cochrane_reviews,outweighed_by_risk(lower_target_benefit,older_individuals)).
cardiovascular_risk(older_individuals,moderate_to_high).
lower_target(blood_pressure(at_most,140,90,mmhg)).
% s156: The Cochrane review findings that, for older individuals with moderate to high cardiovascular risk, the benefits of trying to achieve a lowe
{ -applicable(cochrane_finding,other_populations) }.
% s157: Many expert groups recommend a slightly higher blood pressure target of 150/90 mmHg for those somewhere between 60 and 80 years of age.
proportion(expert_groups,recommend_target_150_90,many).
recommends_target(expert_groups,people,age(between,60,80,years),150,90,mmhg).
% s158: The JNC 8 and American College of Physicians recommend the target of 150/90 mmHg for those over 60 years of age, but some experts within the
recommends_target(jnc_8,people,age(above,60,years),150,90,mmhg).
recommends_target(american_college_of_physicians,people,age(above,60,years),150,90,mmhg).
disagree(some_experts,recommendation_150_90).
% s159: Some expert groups have also recommended slightly lower targets in those with diabetes or chronic kidney disease, but others recommend the s
proportion(expert_groups,recommend_lower_target,some).
recommend_lower_target_for(expert_groups,diabetes).
recommend_lower_target_for(expert_groups,chronic_kidney_disease).
proportion(expert_groups,recommend_same_target,some).
% s160: The issue of what is the best blood pressure target and whether targets should differ for high-risk individuals is unresolved, although some
unresolved(best_blood_pressure_target).
proportion(experts,propose_more_intensive_lowering,some).
unresolved(target_difference_high_risk).
% s161: The 2025 American Heart Association guidelines recommend medication for all adults with average blood pressure 140/90 mmHg or higher.
recommends_medication(aha_2025,adults,blood_pressure(at_least,140,90,mmhg)).
% s162: The 2025 American Heart Association guidelines also recommend medication for adults with blood pressure 130/80 mmHg or higher with a 10-year
recommends_medication_when(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,at_least,75,tenth_percent)).
recommends_medication_when(aha_2025,adults,blood_pressure(at_least,130,80,mmhg),risk(cardiovascular_disease,10,years,below,75,tenth_percent),blood_pressure(above,130,80,mmhg),after_lifestyle_modification(between,3,6,months)).
% s163: The first line of treatment for hypertension is lifestyle changes, including dietary changes, physical activity, and weight loss.
first_line_treatment(hypertension,lifestyle_changes).
includes(lifestyle_changes,dietary_changes).
includes(lifestyle_changes,physical_activity).
includes(lifestyle_changes,weight_loss).
% s164: Though lifestyle changes (dietary changes, physical activity, and weight loss) have all been recommended in scientific advisories, a Cochran
recommended_in(lifestyle_changes,scientific_advisories).
-evidence(weight_loss_diets,effect_on_death,people_with_hypertension).
-evidence(weight_loss_diets,effect_on_adverse_events,people_with_hypertension).
because(no_evidence,lack_of_data).
-evidence(weight_loss_diets,long_term_complication,people_with_hypertension).
% s165: The Cochrane systematic review did find a decrease in body weight and blood pressure.
found(cochrane_systematic_review,decrease_in_body_weight).
found(cochrane_systematic_review,decrease_in_blood_pressure).
% s166: The potential effectiveness of lifestyle changes is similar to and at times exceeds a single medication.
similar_effectiveness(lifestyle_changes,single_medication).
{ exceeds_effectiveness(lifestyle_changes,single_medication) }.
% s167: If hypertension is high enough to justify immediate use of medications, lifestyle changes are still recommended in conjunction with medicati
recommended_with(lifestyle_changes,medication,hypertension_needing_immediate_medication).
% s168: Dietary changes shown to reduce blood pressure include diets with low sodium, the DASH diet (Dietary Approaches to Stop Hypertension), which
reduces(low_sodium_diet,blood_pressure).
reduces(dash_diet,blood_pressure).
reduces(plant_based_diet,blood_pressure).
best_against(dash_diet,other_diets,11,umbrella_review).
expands(dash_diet,dietary_approaches_hypertension).
% s169: A 2024 clinical guideline recommended an increased dietary fiber intake, with a minimum of 28g/day for women and 38g/day for men diagnosed w
recommends(clinical_guideline_2024,dietary_fiber_intake(at_least,28,g,daily),women_with_hypertension).
recommends(clinical_guideline_2024,dietary_fiber_intake(at_least,38,g,daily),men_with_hypertension).
% s170: Increasing dietary potassium has a potential benefit for lowering the risk of hypertension.
{ reduces_risk(increased_dietary_potassium,hypertension) }.
% s171: The 2015 Dietary Guidelines Advisory Committee (DGAC) stated that potassium is one of the shortfall nutrients which is under-consumed in the
stated_by(dgac_2015,under_consumed(potassium,united_states)).
shortfall_nutrient(potassium).
% s172: However, people who take certain antihypertensive medications (such as ACE-inhibitors or ARBs) should not take potassium supplements or pota
because(no_potassium_supplements,risk_of_high_potassium).
-should_take(ace_inhibitor_users,potassium_supplements).
-should_take(arb_users,potassium_supplements).
-should_take(ace_inhibitor_users,potassium_enriched_salts).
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
% s178: Walking appears to be a safe, accessible, and potentially effective strategy for supporting cardiovascular health.
{ safe(walking) }.
{ accessible(walking) }.
{ effective_for(walking,cardiovascular_health) }.
% s179: Stress reduction techniques such as biofeedback or transcendental meditation may be considered as an add-on to other treatments to reduce hy
{ considered_add_on(stress_reduction_techniques,hypertension_treatment) }.
includes(stress_reduction_techniques,biofeedback).
includes(stress_reduction_techniques,transcendental_meditation).
-evidence(stress_reduction_techniques,prevents_cardiovascular_disease_alone).
% s180: Self-monitoring and appointment reminders might support the use of other strategies to improve blood pressure control, but need further eval
{ supports(self_monitoring,blood_pressure_control) }.
{ supports(appointment_reminders,blood_pressure_control) }.
needs_evaluation(self_monitoring).
needs_evaluation(appointment_reminders).
% s181: Several classes of medications, collectively referred to as antihypertensive medications, are available for treating hypertension.
has_many(antihypertensive_medication,class,several).
available_for(antihypertensive_medication,hypertension).
% s182: First-line medications for hypertension include thiazide-diuretics, calcium channel blockers, angiotensin converting enzyme inhibitors (ACE 
first_line(thiazide_diuretic,hypertension).
first_line(calcium_channel_blockers,hypertension).
first_line(ace_inhibitor,hypertension).
first_line(angiotensin_receptor_blocker,hypertension).
% s183: The first-line antihypertensive medications (thiazide-diuretics, calcium channel blockers, ACE inhibitors, and ARBs) may be used alone or in
{ used_alone(first_line_antihypertensive_medication) }.
{ used_in_combination(first_line_antihypertensive_medication) }.
-recommended_together(ace_inhibitor,angiotensin_receptor_blocker).
{ minimizes(combination_therapy,counter_regulatory_mechanisms) }.
-strong_evidence(first_line_combination_therapy).
% s184: Most people require more than one medication to control their hypertension.
proportion(people_with_hypertension,need_multiple_medications,most).
% s185: Medications for blood pressure control should be implemented by a stepped care approach when target levels are not reached.
recommended(stepped_care,blood_pressure_medications,target_not_reached).
% s186: Withdrawal of such medications in the elderly can be considered by healthcare professionals, because there is no strong evidence of an effec
{ considered(withdrawal_of_medication,elderly) }.
because(withdrawal_considered,no_strong_evidence).
-evidence(withdrawal_of_medication,effect_on_mortality,elderly).
-evidence(withdrawal_of_medication,effect_on_myocardial_infarction,elderly).
-evidence(withdrawal_of_medication,effect_on_stroke,elderly).
% s187: Previously, beta-blockers such as atenolol were thought to have similar beneficial effects when used as first-line therapy for hypertension.
previously_thought(beta_blocker,similar_benefit_first_line).
example_of(atenolol,beta_blocker).
% s188: However, a Cochrane review that included 13 trials found that the effects of beta-blockers are inferior to those of other antihypertensive m
found(cochrane_review,inferior(beta_blocker,other_antihypertensive_medication,preventing_cardiovascular_disease)).
trials_included(cochrane_review,13).
% s189: The prescription of antihypertensive medication for children with hypertension has limited evidence.
limited_evidence(antihypertensive_medication,children_with_hypertension).
% s190: There is limited evidence that compares antihypertensive medication in children with hypertension with a placebo and shows a modest effect o
limited_evidence(antihypertensive_medication_vs_placebo,children_with_hypertension).
effect(antihypertensive_medication,blood_pressure,modest,short_term).
% s191: Administration of a higher dose of antihypertensive medication in children with hypertension did not reduce blood pressure further.
-reduces(higher_dose_antihypertensive_medication,blood_pressure_further).
% s192: Resistant hypertension is defined as high blood pressure that remains above a target level, despite being prescribed three or more antihyper
defined_as(resistant_hypertension,blood_pressure_state(remains_above_target)).
despite(resistant_hypertension,antihypertensive_drug,prescribed_simultaneously).
prescribed_drugs(resistant_hypertension,antihypertensive_drug,at_least,3).
mechanism_of_action(antihypertensive_drug,different).
% s193: Failing to take prescribed medications as directed is an important cause of resistant hypertension.
cause(medication_nonadherence,resistant_hypertension).
importance(medication_nonadherence,resistant_hypertension,important).
% s194: To confirm true resistant hypertension, the drug treatment regimen should consist of optimal or best tolerated doses.
should_consist_of(drug_regimen,optimal_doses) :- confirm(true_resistant_hypertension).
should_consist_of(drug_regimen,best_tolerated_doses) :- confirm(true_resistant_hypertension).
% s195: Inadequate blood pressure control should be verified by out-of-office measurement methods, such as home blood pressure monitoring or 24-hour
should_be_verified_by(inadequate_blood_pressure_control,out_of_office_measurement).
example_of(home_blood_pressure_monitoring,out_of_office_measurement).
example_of(ambulatory_blood_pressure_monitoring,out_of_office_measurement).
duration(ambulatory_blood_pressure_monitoring,24,hours).
used_to(out_of_office_measurement,exclude_white_coat_effect).
% s196: In resistant hypertension, adherence to therapy should be confirmed and secondary causes of hypertension excluded.
should_be_confirmed(resistant_hypertension,adherence_to_therapy).
should_be_excluded(resistant_hypertension,secondary_hypertension).
% s197: If these factors are not addressed, the terms pseudoresistant or apparent resistant hypertension are proposed.
proposed_term(apparent_resistant_hypertension) :- not addressed(adherence_to_therapy); not addressed(secondary_hypertension).
% s198: Some common secondary causes of resistant hypertension include obstructive sleep apnea, primary aldosteronism and renal artery stenosis, and
secondary_cause(obstructive_sleep_apnea,resistant_hypertension).
secondary_cause(primary_aldosteronism,resistant_hypertension).
secondary_cause(renal_artery_stenosis,resistant_hypertension).
frequency(obstructive_sleep_apnea,secondary_cause,common).
frequency(primary_aldosteronism,secondary_cause,common).
frequency(renal_artery_stenosis,secondary_cause,common).
secondary_cause(pheochromocytoma,resistant_hypertension).
secondary_cause(coarctation_of_aorta,resistant_hypertension).
frequency(pheochromocytoma,secondary_cause,rare).
frequency(coarctation_of_aorta,secondary_cause,rare).
% s199: As many as one in five people with resistant hypertension have primary aldosteronism, which is a treatable and sometimes curable condition.
ratio_at_most(resistant_hypertension_patient,primary_aldosteronism,1,5).
treatable(primary_aldosteronism).
{ curable(primary_aldosteronism) }.
% s200: Resistant hypertension may also result from chronically high activity of the autonomic nervous system, an effect known as neurogenic hyperte
{ result_of(resistant_hypertension,high_autonomic_activity) }.
activity(autonomic_nervous_system,high).
duration(autonomic_nervous_system_activity,chronic).
known_as(neurogenic_hypertension,high_autonomic_activity_effect).
% s201: Electrical therapies that stimulate the baroreflex are being studied as an option for lowering blood pressure in people in this situation.
under_study(baroreflex_electrical_therapy,lowering_blood_pressure,resistant_hypertension).
stimulates(baroreflex_electrical_therapy,baroreflex).
% s202: Refractory hypertension is described by one source as elevated blood pressure unmitigated by five or more concurrent antihypertensive agents
described_as(refractory_hypertension,elevated_blood_pressure,one_source).
unmitigated_by(refractory_hypertension,antihypertensive_agent,at_least,5).
agent_classes(antihypertensive_agent,different).
% s203: People with refractory hypertension typically have increased sympathetic nervous system activity, and are at high risk for more severe cardi
activity(refractory_hypertension_patient,sympathetic_nervous_system,increased) :- not -activity(refractory_hypertension_patient,sympathetic_nervous_system,increased).
risk(refractory_hypertension_patient,severe_cardiovascular_disease,high) :- not -risk(refractory_hypertension_patient,severe_cardiovascular_disease,high).
risk(refractory_hypertension_patient,all_cause_mortality,high) :- not -risk(refractory_hypertension_patient,all_cause_mortality,high).
% s204: In 2024, one in three or 33% of the world population were estimated to have hypertension.
estimated_prevalence(hypertension,world_population,2024,33,percent).
ratio(hypertension,world_population,1,3).
% s205: Of all people with hypertension, almost half (about 44%) do not know that they have hypertension.
unaware(hypertension_patients,hypertension,44,percent).
unaware(hypertension_patients,hypertension,almost_half).
% s206: In 1990, about 650 million people had a diagnosis of hypertension, which increased to 1.4 billion by 2024 mostly due a rise of the number of
diagnosed_count(hypertension,1990,650,million).
diagnosed_count(hypertension,2024,14,tenth_billion).
increased_from_to(hypertension,1990,2024).
caused_by(hypertension_increase,rise_in_older_adults).
proportion(hypertension_increase,due_to_older_adults,most).
located_in(rise_in_older_adults,low_income_countries).
located_in(rise_in_older_adults,middle_income_countries).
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
common_in(hypertension,middle_income_countries).
common_in(hypertension,low_income_countries).
% s212: Hypertension is more common in people of low socioeconomic status.
more_common_in(hypertension,low_socioeconomic_status).
% s213: Hypertension is around twice as common in diabetics.
ratio_higher(hypertension,diabetics,2).
% s214: In 2019, rates of diagnosed hypertension were highest in Africa (30% for both sexes), and lowest in the Americas (18% for both sexes).
diagnosed_rate(hypertension,africa,2019,30,percent).
diagnosed_rate(hypertension,americas,2019,18,percent).
applies_to(diagnosed_rate,both_sexes).
highest_rate(hypertension,africa,2019).
lowest_rate(hypertension,americas,2019).
% s215: Hypertension rates also vary markedly within regions with country-level rates as low as 22.8% (men) and 18.4% (women) in Peru and as high as
varies_within_regions(hypertension_rate,markedly).
rate(hypertension,peru,men,low,228,tenth_percent).
rate(hypertension,peru,women,low,184,tenth_percent).
rate(hypertension,paraguay,men,high,616,tenth_percent).
rate(hypertension,paraguay,women,high,509,tenth_percent).
% s216: In 1995, it was estimated that 24% of the United States population had hypertension or were taking antihypertensive medication.
estimated_prevalence(hypertension_or_antihypertensive_use,united_states,1995,24,percent).
% s217: By 2004 this had increased to 29% and further to 32% (76 million US adults) by 2017.
estimated_prevalence(hypertension_or_antihypertensive_use,united_states,2004,29,percent).
estimated_prevalence(hypertension_or_antihypertensive_use,united_states,2017,32,percent).
count(hypertension,us_adults,2017,76,million).
% s218: In 2017, with the American guidelines' change in definition for hypertension, 46% of people in the United States are affected.
affected_rate(hypertension,united_states,2017,46,percent).
caused_by(affected_rate_change,american_guidelines_definition_change).
% s219: Some data shows African-American adults in the United States have among the highest rates of hypertension in the world at 44%.
rate(hypertension,african_american_adults,44,percent).
among_highest_rates(hypertension,african_american_adults,world).
source(data,some).
shows(data,hypertension_rate,african_american_adults).
% s220: However, other research argues there has been a "myopic perspective" on American data and notes that other groups, particularly Russians and
argues(other_research,myopic_perspective,american_data).
higher_rate(hypertension,russians,black_americans).
higher_rate(hypertension,eastern_europeans,black_americans).
degree(higher_rate,markedly).
% s221: Differences in hypertension rates are multifactorial and under study.
cause_type(hypertension_rate_differences,multifactorial).
under_study(hypertension_rate_differences).
% s222: Rates of high blood pressure in children and adolescents have increased in the last 20 years in the United States.
increased(high_blood_pressure_rate,children_and_adolescents,united_states,20,years).
% s223: Childhood hypertension, particularly in pre-adolescents, is more often secondary to an underlying disorder than in adults.
more_often_secondary(hypertension,children,adults).
more_often_secondary(hypertension,pre_adolescents,adults).
% s224: Kidney disease is the most common secondary cause of hypertension in children and adolescents.
most_common_secondary_cause(kidney_disease,hypertension,children_and_adolescents).
% s225: Nevertheless, primary or essential hypertension accounts for most cases of hypertension in children and adolescents.
proportion(hypertension_children_and_adolescents,primary_hypertension,most).
% s226: Hypertension is the most important preventable risk factor for premature death worldwide.
most_important_preventable_risk_factor(hypertension,premature_death,worldwide).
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
is_a(heart_failure,cardiovascular_disease).
is_a(aortic_aneurysm,cardiovascular_disease).
is_a(diffuse_atherosclerosis,cardiovascular_disease).
is_a(chronic_kidney_disease,cardiovascular_disease).
is_a(atrial_fibrillation,cardiovascular_disease).
is_a(cancer,cardiovascular_disease).
is_a(leukemia,cardiovascular_disease).
is_a(pulmonary_embolism,cardiovascular_disease).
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
profession(william_harvey,physician).
% s231: The English clergyman Stephen Hales made the first published measurement of blood pressure in 1733.
first_published_measurement(blood_pressure,stephen_hales,1733).
profession(stephen_hales,clergyman).
nationality(stephen_hales,english).
% s232: However, hypertension as a clinical entity came into its own with the invention of the cuff-based sphygmomanometer by Scipione Riva-Rocci in
invented_in_year(cuff_sphygmomanometer,1896).
invented_by(cuff_sphygmomanometer,scipione_riva_rocci).
came_into_own(hypertension,clinical_entity,cuff_sphygmomanometer).
% s233: The cuff-based sphygmomanometer invented by Scipione Riva-Rocci allowed easy measurement of systolic pressure in the clinic.
allowed(cuff_sphygmomanometer,easy_measurement,systolic_pressure,clinic).
% s234: In 1905, Nikolai Korotkoff improved the technique by describing the Korotkoff sounds that are heard when the artery is auscultated with a st
improved_technique(nikolai_korotkoff,blood_pressure_measurement,1905).
described(nikolai_korotkoff,korotkoff_sounds).
heard_when(korotkoff_sounds,artery_auscultated_with_stethoscope).
occurs_during(korotkoff_sounds,cuff_deflation).
% s235: Nikolai Korotkoff's description of the Korotkoff sounds permitted systolic and diastolic pressure to be measured.
permitted(korotkoff_sounds_description,systolic_pressure_measurement).
permitted(korotkoff_sounds_description,diastolic_pressure_measurement).
% s236: Symptoms similar to those of patients with a hypertensive crisis are discussed in medieval Persian medical texts in the chapter of "fullness
discussed_in(fullness_disease,medieval_persian_medical_texts).
similar_symptoms(fullness_disease,hypertensive_crisis).
% s237: The symptoms of fullness disease include headache, heaviness in the head, sluggish movements, general redness and warm to touch feel of the 
symptom(headache,fullness_disease).
symptom(heaviness_in_head,fullness_disease).
symptom(sluggish_movements,fullness_disease).
symptom(general_redness,fullness_disease).
symptom(warm_body_feel,fullness_disease).
symptom(prominent_tense_vessels,fullness_disease).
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
described_as_disease(hypertension,thomas_young,1808).
described_as_disease(hypertension,richard_bright,1836).
especially(richard_bright).
% s240: The first report of elevated blood pressure in a person without evidence of kidney disease was made by Frederick Akbar Mahomed (1849–1884).
lifespan(frederick_akbar_mahomed,1849,1884).
first_report(elevated_blood_pressure,frederick_akbar_mahomed).
condition(elevated_blood_pressure,person_without_kidney_disease).
% s241: Until the 1990s, systolic hypertension was defined as systolic blood pressure of 160 mmHg or greater.
defined_as(systolic_hypertension,systolic_blood_pressure(at_least,160,mmhg)).
valid_until_decade(systolic_hypertension_definition,1990).
% s242: In 1993, the WHO/ISH guidelines defined 140 mmHg as the threshold for hypertension.
defined_as(hypertension_threshold,systolic_blood_pressure(at_least,140,mmhg)).
defined_by(hypertension_threshold,who_ish_guidelines,1993).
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
treatment_includes(hard_pulse_disease,lifestyle_changes).
avoid(hard_pulse_disease_patient,anger).
avoid(hard_pulse_disease_patient,sexual_intercourse).
treatment_includes(hard_pulse_disease,dietary_program).
avoid(hard_pulse_disease_patient,wine).
avoid(hard_pulse_disease_patient,meat).
avoid(hard_pulse_disease_patient,pastries).
diet_advice(hard_pulse_disease_patient,reduce_meal_volume).
diet_advice(hard_pulse_disease_patient,low_energy_diet).
diet_advice(hard_pulse_disease_patient,spinach).
diet_advice(hard_pulse_disease_patient,vinegar).
% s246: In the 19th and 20th centuries, before effective pharmacological treatment for hypertension became possible, three treatment modalities were
used_in_period(sodium_restriction,nineteenth_and_twentieth_centuries).
used_in_period(sympathectomy,nineteenth_and_twentieth_centuries).
used_in_period(pyrogen_therapy,nineteenth_and_twentieth_centuries).
treatment_for(sodium_restriction,hypertension).
treatment_for(sympathectomy,hypertension).
treatment_for(pyrogen_therapy,hypertension).
has_many(sodium_restriction,side_effect,many).
has_many(sympathectomy,side_effect,many).
has_many(pyrogen_therapy,side_effect,many).
example(rice_diet,sodium_restriction).
definition(pyrogen_therapy,injection_causing_fever).
indirectly_reduces(pyrogen_therapy,blood_pressure).
-available(effective_pharmacological_treatment,hypertension,nineteenth_and_twentieth_centuries).
definition(sympathectomy,surgical_ablation).
ablation_of(sympathectomy,sympathetic_nervous_system).
% s247: The first chemical for hypertension, sodium thiocyanate, was used in 1900 but had many side effects and was unpopular.
first_chemical_for(sodium_thiocyanate,hypertension).
used_in_year(sodium_thiocyanate,1900).
has_many(sodium_thiocyanate,side_effect,many).
unpopular(sodium_thiocyanate).
% s248: Several other agents were developed after the Second World War, the most popular and reasonably effective of which were tetramethylammonium 
developed_after(tetramethylammonium_chloride,second_world_war).
developed_after(hexamethonium,second_world_war).
developed_after(hydralazine,second_world_war).
developed_after(reserpine,second_world_war).
popular(tetramethylammonium_chloride,most).
popular(hexamethonium,most).
popular(hydralazine,most).
popular(reserpine,most).
effective(reserpine,reasonably).
derived_from(reserpine,rauvolfia_serpentina).
effective(tetramethylammonium_chloride,reasonably).
effective(hexamethonium,reasonably).
effective(hydralazine,reasonably).
has_many(antihypertensive_agent,agent_developed_after_war,several).
has_many(post_war_period,other_agent,several).
developed_after(other_agent,second_world_war).
% s249: None of tetramethylammonium chloride, hexamethonium, hydralazine, and reserpine, the other agents developed after the Second World War, were
-well_tolerated(tetramethylammonium_chloride).
-well_tolerated(hexamethonium).
-well_tolerated(hydralazine).
-well_tolerated(reserpine).
% s250: A major breakthrough was achieved with the discovery of the first well-tolerated orally available agents.
major_breakthrough(oral_agent).
well_tolerated(oral_agent,first).
available_orally(oral_agent,first).
discovery_of(major_breakthrough,oral_agent).
% s251: The first well-tolerated orally available agent was chlorothiazide, the first thiazide diuretic and developed from the antibiotic sulfanilam
first_well_tolerated_oral_agent(chlorothiazide).
is_a(chlorothiazide,thiazide_diuretic).
first_of_class(chlorothiazide,thiazide_diuretic).
developed_from(chlorothiazide,sulfanilamide).
is_a(sulfanilamide,antibiotic).
available_in_year(chlorothiazide,1958).
% s252: Subsequently, beta blockers, calcium channel blockers, angiotensin converting enzyme (ACE) inhibitors, angiotensin receptor blockers, and re
developed_as_antihypertensive(beta_blocker).
developed_as_antihypertensive(calcium_channel_blockers).
developed_as_antihypertensive(ace_inhibitor).
developed_as_antihypertensive(angiotensin_receptor_blocker).
developed_as_antihypertensive(renin_inhibitor).
developed_after(beta_blocker,chlorothiazide).
developed_after(calcium_channel_blockers,chlorothiazide).
developed_after(ace_inhibitor,chlorothiazide).
developed_after(angiotensin_receptor_blocker,chlorothiazide).
developed_after(renin_inhibitor,chlorothiazide).
% s253: The World Health Organization has identified hypertension (high blood pressure) as the leading cause of cardiovascular mortality.
identified_as_leading_cause(who,hypertension,cardiovascular_mortality).
% s254: The World Hypertension League (WHL), an umbrella organization of 85 national hypertension societies and leagues, recognized that more than 5
umbrella_organization(world_hypertension_league,national_hypertension_society).
member_count(world_hypertension_league,85).
recognized(world_hypertension_league,unaware_hypertensive_population,above,50,percent).
% s255: To address the problem that more than 50% of the hypertensive population worldwide are unaware of their condition, the WHL initiated a globa
initiated(world_hypertension_league,global_awareness_campaign,2005).
campaign_topic(global_awareness_campaign,hypertension).
initiated_to_address(global_awareness_campaign,unaware_hypertensive_population,above,50,percent).
dedicated(world_hypertension_league,world_hypertension_day,17,may,yearly).
% s256: High blood pressure is the most common chronic medical problem prompting visits to primary health care providers in the US.
most_common(hypertension,chronic_medical_problem,prompting_visits,primary_care_providers).
location(hypertension,united_states).
% s257: The American Heart Association estimated the direct and indirect costs of high blood pressure in 2010 as $76.6 billion.
estimated_by(cost_of_hypertension,american_heart_association).
cost(hypertension,direct_and_indirect,united_states,2010,766,tenth_billion_usd).
% s258: In the US, 80% of people with hypertension are aware of their condition, 71% take some antihypertensive medication, but only 48% of people a
awareness(hypertension,united_states,80,percent).
takes_medication(hypertension,united_states,71,percent).
adequately_controlled(hypertension,aware_patients,united_states,48,percent).
% s259: Adequate management of hypertension can be hampered by inadequacies in the diagnosis, treatment, or control of high blood pressure.
hampered_by(hypertension_management,inadequate_diagnosis).
hampered_by(hypertension_management,inadequate_treatment).
hampered_by(hypertension_management,inadequate_control).
% s260: Health care providers face many obstacles to achieving blood pressure control, including resistance to taking multiple medications to reach 
has_many(health_care_providers,obstacle,many).
obstacle(blood_pressure_control,health_care_providers).
obstacle_includes(blood_pressure_control,resistance_to_multiple_medications).
% s261: People with hypertension also face the challenges of adhering to medical schedules and making lifestyle changes.
challenge(people_with_hypertension,adhering_to_medical_schedules).
challenge(people_with_hypertension,making_lifestyle_changes).
% s262: Nonetheless, the achievement of blood pressure goals is possible, and most importantly, lowering blood pressure significantly reduces the ri
possible(achieving_blood_pressure_goals).
reduces_risk(lowering_blood_pressure,death_from_heart_disease).
reduces_risk(lowering_blood_pressure,death_from_stroke).
reduces_risk(lowering_blood_pressure,development_of_debilitating_conditions).
reduces(lowering_blood_pressure,cost_of_advanced_care).
degree(lowering_blood_pressure,reduces_risk,significantly).
% s263: The cost of hypertension medications discourages many patients from continuing medication.
discourages(medication_cost,hypertension_patients,continuing_medication).
proportion(hypertension_patients,discouraged_by_medication_cost,many).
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
diagnosed_when(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)) :- not -diagnosed_when(hypertension,dogs,systolic_blood_pressure(above,160,mmhg)).
associated_with(systolic_blood_pressure_elevation,dogs,target_organ_damage) :- not -associated_with(systolic_blood_pressure_elevation,dogs,target_organ_damage).
% s268: Inhibitors of the renin-angiotensin system and calcium channel blockers are often used to treat hypertension in dogs, although other drugs m
treats(renin_angiotensin_inhibitor,hypertension_in_dogs) :- not -treats(renin_angiotensin_inhibitor,hypertension_in_dogs).
treats(calcium_channel_blockers,hypertension_in_dogs) :- not -treats(calcium_channel_blockers,hypertension_in_dogs).
{ indicated_for(other_drugs,specific_conditions_causing_hypertension) }.
