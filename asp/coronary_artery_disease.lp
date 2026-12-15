% s0: Coronary artery disease (CAD), also called coronary heart disease (CHD), or ischemic heart disease (IHD), is a type of heart disease involvi
is_a(coronary_artery_disease,heart_disease).
also_called(coronary_artery_disease,coronary_heart_disease).
also_called(coronary_artery_disease,ischemic_heart_disease).
abbreviation(cad,coronary_artery_disease).
abbreviation(chd,coronary_heart_disease).
abbreviation(ihd,ischemic_heart_disease).
located_in(atheromatous_plaque,heart_arteries).
reduces(atheromatous_plaque,blood_flow,cardiac_muscle).
involves(coronary_artery_disease,blood_flow_reduction,cardiac_muscle).
caused_by(blood_flow_reduction,atheromatous_plaque,cardiac_muscle).
% s1: Coronary artery disease is the most common of the cardiovascular diseases.
most_common(coronary_artery_disease,cardiovascular_disease).
% s2: CAD can cause stable angina, unstable angina, myocardial ischemia, and myocardial infarction.
{ causes(coronary_artery_disease,stable_angina) }.
{ causes(coronary_artery_disease,unstable_angina) }.
{ causes(coronary_artery_disease,myocardial_ischemia) }.
{ causes(coronary_artery_disease,myocardial_infarction) }.
% s3: A common symptom of CAD is angina, which is chest pain or discomfort that may travel into the shoulder, arm, back, neck, or jaw.
common(symptom_of(angina,coronary_artery_disease)).
is_a(angina,chest_pain).
is_a(angina,chest_discomfort).
{ travels_to(angina,shoulder) }.
{ travels_to(angina,arm) }.
{ travels_to(angina,back) }.
{ travels_to(angina,neck) }.
{ travels_to(angina,jaw) }.
% s4: Occasionally, angina may feel like heartburn.
{ feels_like(angina,heartburn) }.
% s5: In stable angina, symptoms occur with exercise or emotional stress, last less than a few minutes, and improve with rest.
occurs_with(stable_angina_symptoms,exercise).
occurs_with(stable_angina_symptoms,emotional_stress).
duration(stable_angina_symptoms,below,few,minutes).
improves_with(stable_angina_symptoms,rest).
% s6: Shortness of breath may also occur, and sometimes no symptoms are present.
{ symptom_of(shortness_of_breath,coronary_artery_disease) }.
{ asymptomatic(coronary_artery_disease) }.
% s7: In many cases, the first sign is a heart attack.
proportion(coronary_artery_disease_cases,first_sign_heart_attack,many).
% s8: Other complications include heart failure or an abnormal heart rhythm.
complication(heart_failure,coronary_artery_disease).
complication(abnormal_heart_rhythm,coronary_artery_disease).
% s9: Risk factors include high blood pressure, smoking, diabetes mellitus, lack of exercise, obesity, high blood cholesterol, poor diet, depressi
risk_factor(high_blood_pressure,coronary_artery_disease).
risk_factor(smoking,coronary_artery_disease).
risk_factor(diabetes_mellitus,coronary_artery_disease).
risk_factor(lack_of_exercise,coronary_artery_disease).
risk_factor(obesity,coronary_artery_disease).
risk_factor(high_blood_cholesterol,coronary_artery_disease).
risk_factor(poor_diet,coronary_artery_disease).
risk_factor(depression,coronary_artery_disease).
risk_factor(excessive_alcohol_consumption,coronary_artery_disease).
risk_factor(family_history,coronary_artery_disease).
history_of_condition(family_history,premature_cardiovascular_disease).
% s10: A number of tests may help with diagnosis including electrocardiogram, cardiac stress testing, coronary computed tomographic angiography and
{ helps_diagnose(ecg,coronary_artery_disease) }.
{ helps_diagnose(cardiac_stress_test,coronary_artery_disease) }.
{ helps_diagnose(computed_tomography_angiography,coronary_artery_disease) }.
{ helps_diagnose(coronary_angiography,coronary_artery_disease) }.
{ helps_diagnose(other_tests,coronary_artery_disease) }.
% s11: Ways to reduce CAD risk include eating a healthy diet, regularly exercising, maintaining a healthy weight, and not smoking.
reduces_risk(healthy_diet,coronary_artery_disease).
reduces_risk(physical_activity,coronary_artery_disease).
reduces_risk(healthy_weight,coronary_artery_disease).
reduces_risk(not_smoking,coronary_artery_disease).
% s12: Medications for diabetes, high cholesterol, or high blood pressure are sometimes used to reduce CAD risk.
{ reduces_risk(diabetes_medication,coronary_artery_disease) }.
{ reduces_risk(high_cholesterol_medication,coronary_artery_disease) }.
{ reduces_risk(high_blood_pressure_medication,coronary_artery_disease) }.
% s13: Although primary prevention strategies involving statin medications reduce the incidence of the sequelae of CAD, there is limited evidence f
reduces_incidence(statin,coronary_artery_disease_sequelae).
part_of(statin,primary_prevention).
evidence_for_efficacy(screening,early_detection,limited).
target_of(early_detection,coronary_artery_disease).
applies_to(screening,low_risk_individuals).
symptom_status(low_risk_individuals,asymptomatic).
% s14: Treatment of CAD involves the same measures as prevention.
same_measures(treatment,prevention,coronary_artery_disease).
% s15: Additional medications such as antiplatelets (including aspirin), beta blockers, or nitroglycerin may be recommended for treatment of CAD.
is_a(aspirin,antiplatelet).
additional_treatment(antiplatelet,coronary_artery_disease).
additional_treatment(beta_blocker,coronary_artery_disease).
additional_treatment(nitroglycerine,coronary_artery_disease).
{ recommended_for(antiplatelet,treatment,coronary_artery_disease) }.
{ recommended_for(beta_blocker,treatment,coronary_artery_disease) }.
{ recommended_for(nitroglycerine,treatment,coronary_artery_disease) }.
% s16: Procedures such as percutaneous coronary intervention (PCI) or coronary artery bypass surgery (CABG) may be used in severe coronary artery d
{ used_in(percutaneous_coronary_intervention,severe_coronary_artery_disease) }.
{ used_in(coronary_artery_bypass_surgery,severe_coronary_artery_disease) }.
% s17: In those with stable CAD it is unclear if PCI or CABG in addition to the other treatments for CAD improves life expectancy or decreases hear
unclear(improves(percutaneous_coronary_intervention,life_expectancy,stable_coronary_artery_disease)).
unclear(improves(coronary_artery_bypass_surgery,life_expectancy,stable_coronary_artery_disease)).
unclear(decreases(percutaneous_coronary_intervention,heart_attack_risk,stable_coronary_artery_disease)).
unclear(decreases(coronary_artery_bypass_surgery,heart_attack_risk,stable_coronary_artery_disease)).
% s18: In 2015, CAD affected 110 million people and resulted in 8.9 million deaths.
affected_people(coronary_artery_disease,110,million,2015).
deaths(coronary_artery_disease,89,tenth_million,2015).
% s19: CAD makes up 15.6% of all deaths, making CAD the most common cause of death globally.
share_of_deaths(coronary_artery_disease,156,tenth_percent).
most_common_cause_of_death(coronary_artery_disease,globally).
% s20: The risk of death from CAD for a given age decreased between 1980 and 2010, especially in developed countries.
decreased(death_risk(coronary_artery_disease),given_age,between,1980,2010).
especially(decreased(death_risk(coronary_artery_disease)),developed_countries).
% s21: The number of cases of CAD for a given age also decreased between 1990 and 2010.
decreased(case_number(coronary_artery_disease),given_age,between,1990,2010).
% s22: In the United States in 2010, about 20% of those over 65 had CAD, while CAD was present in 7% of those 45 to 64, and 1.3% of those 18 to 45;
prevalence(coronary_artery_disease,united_states,age(above,65,years),20,percent,2010).
prevalence(coronary_artery_disease,united_states,age(between,45,64,years),7,percent,2010).
prevalence(coronary_artery_disease,united_states,age(between,18,45,years),13,tenth_percent,2010).
higher_than(rate(coronary_artery_disease,males),rate(coronary_artery_disease,females)).
% s23: The most common symptom is chest pain or discomfort that occurs regularly with activity, after eating, or at other predictable times; this p
most_common(chest_pain_with_activity,symptom).
occurs_at(chest_pain_with_activity,activity).
occurs_at(chest_pain_with_activity,after_eating).
occurs_at(chest_pain_with_activity,predictable_times).
termed(chest_pain_with_activity,stable_angina).
associated_with(stable_angina,arterial_narrowing).
% s24: Angina also includes chest tightness, heaviness, pressure, numbness, fullness, or squeezing.
includes(angina,chest_tightness).
includes(angina,heaviness).
includes(angina,pressure).
includes(angina,numbness).
includes(angina,fullness).
includes(angina,squeezing).
% s25: Angina that changes in intensity, character, or frequency is termed unstable.
termed(angina,unstable).
changes_in(angina,intensity).
changes_in(angina,character).
changes_in(angina,frequency).
% s26: Unstable angina may precede myocardial infarction.
{ precedes(unstable_angina,myocardial_infarction) }.
% s27: In adults who go to the emergency department with an unclear cause of pain, about 30% have pain due to coronary artery disease.
proportion(emergency_adults,pain_due_to_cad,30,percent).
presents_with(emergency_adults,unclear_pain_cause).
presents_at(emergency_adults,emergency_department).
cause_of_pain(coronary_artery_disease,emergency_adults).
% s28: Angina, shortness of breath, sweating, nausea or vomiting, and lightheadedness are signs of a heart attack or myocardial infarction, and imm
sign_of(angina,myocardial_infarction).
sign_of(shortness_of_breath,myocardial_infarction).
sign_of(sweating,myocardial_infarction).
sign_of(nausea,myocardial_infarction).
sign_of(vomiting,myocardial_infarction).
sign_of(lightheadedness,myocardial_infarction).
crucial(immediate_emergency_medical_services,myocardial_infarction).
synonym(heart_attack,myocardial_infarction).
% s29: With advanced coronary artery disease, the narrowing of the coronary arteries reduces the supply of oxygen-rich blood flowing to the heart, 
reduces(coronary_artery_narrowing,oxygen_rich_blood_supply,heart).
condition(advanced,coronary_artery_disease).
more_pronounced_during(reduced_blood_supply,strenuous_activity).
increased(oxygen_demand,heart,strenuous_activity).
heart_rate(heart,faster,strenuous_activity).
% s30: For some, the reduced supply of oxygen-rich blood to the heart causes severe symptoms, while others experience no symptoms at all.
proportion(coronary_artery_disease_patients,severe_symptoms,some).
proportion(coronary_artery_disease_patients,no_symptoms,some).
% s31: Coronary artery disease symptoms in females can differ from those in males, and the most common symptom reported by females of all races is 
differs(symptoms_in_females,symptoms_in_males,coronary_artery_disease).
most_common_symptom(shortness_of_breath,females).
% s32: Other symptoms of coronary artery disease more commonly reported by females than males are extreme fatigue, sleep disturbances, indigestion,
more_common_in(extreme_fatigue,females,males).
more_common_in(sleep_disturbance,females,males).
more_common_in(indigestion,females,males).
more_common_in(anxiety,females,males).
% s33: However, some females with coronary artery disease experience irregular heartbeat, dizziness, sweating, and nausea.
proportion(female_cad_patients,irregular_heartbeat,some).
proportion(female_cad_patients,dizziness,some).
proportion(female_cad_patients,sweating,some).
proportion(female_cad_patients,nausea,some).
has_disease(female_cad_patients,coronary_artery_disease).
% s34: Burning, pain, or pressure in the chest or upper abdomen that can travel to the arm or jaw can also be experienced in females, but females l
{ experienced_by(chest_burning_pain_pressure,females) }.
less_common_in(chest_burning_pain_pressure,females,males).
% s35: Generally, females experience coronary artery disease symptoms 10 years later than males.
later_onset(females,males,10,years) :- not -later_onset(females,males,10,years).
% s36: Females are less likely to recognize coronary artery disease symptoms and seek treatment.
less_likely(females,recognize_symptoms).
less_likely(females,seek_treatment).
% s37: Coronary artery disease is characterized by heart problems that result from atherosclerosis.
characterized_by(coronary_artery_disease,heart_problems).
result_of(heart_problems,atherosclerosis).
% s38: Atherosclerosis, a type of arteriosclerosis, is the "chronic inflammation of the arteries which causes them to harden and accumulate cholest
is_a(atherosclerosis,arteriosclerosis).
is_a(atherosclerosis,chronic_arterial_inflammation).
causes(atherosclerosis,artery_hardening).
causes(atherosclerosis,cholesterol_plaque_accumulation).
synonym(cholesterol_plaque,atheromatous_plaque).
% s39: Several well-determined risk factors contribute to atherosclerosis in coronary artery disease (CAD), including high blood pressure, smoking,
risk_factor(high_blood_pressure,atherosclerosis).
risk_factor(smoking,atherosclerosis).
risk_factor(diabetes_mellitus,atherosclerosis).
risk_factor(lack_of_exercise,atherosclerosis).
risk_factor(obesity,atherosclerosis).
risk_factor(high_blood_cholesterol,atherosclerosis).
risk_factor(poor_diet,atherosclerosis).
risk_factor(depression,atherosclerosis).
risk_factor(family_history,atherosclerosis).
risk_factor(psychological_stress,atherosclerosis).
risk_factor(excessive_alcohol_consumption,atherosclerosis).
well_determined(risk_factor,atherosclerosis).
% s40: Other risk factors for atherosclerosis in coronary artery disease include "abnormal (high) amounts of cholesterol and other fat in the blood
risk_factor(dyslipidemia,atherosclerosis).
risk_factor(overweight,atherosclerosis).
% s41: About half of coronary artery disease cases are linked to genetics.
proportion(coronary_artery_disease_cases,linked_to_genetics,half).
% s42: Apart from these well-established risk factors, several other risk factors have also been studied including high serum fibrinogen, high c-re
studied_risk_factor(high_serum_fibrinogen,coronary_artery_disease).
studied_risk_factor(high_c_reactive_protein,coronary_artery_disease).
studied_risk_factor(chronic_inflammatory_condition,coronary_artery_disease).
studied_risk_factor(hypovitaminosis_d,coronary_artery_disease).
studied_risk_factor(high_lipoprotein_a,coronary_artery_disease).
studied_risk_factor(serum_homocysteine,coronary_artery_disease).
% s43: Smoking and obesity are associated with about 36% and 20% of coronary artery disease cases, respectively.
associated_share(smoking,coronary_artery_disease,36,percent).
associated_share(obesity,coronary_artery_disease,20,percent).
% s44: Smoking just one cigarette per day about doubles the risk of CAD.
multiplies_risk(smoking,coronary_artery_disease,2,cigarettes_per_day,1).
% s45: Lack of exercise has been linked to 7–12% of coronary artery disease cases.
associated_share(lack_of_exercise,coronary_artery_disease,between,7,12,percent).
% s46: Exposure to the herbicide Agent Orange may increase the risk of coronary artery disease.
{ increases_risk(agent_orange,coronary_artery_disease) }.
% s47: Rheumatologic diseases such as rheumatoid arthritis, systemic lupus erythematosus, psoriasis, and psoriatic arthritis are independent risk f
independent_risk_factor(rheumatoid_arthritis,coronary_artery_disease).
independent_risk_factor(systemic_lupus_erythematosus,coronary_artery_disease).
independent_risk_factor(psoriasis,coronary_artery_disease).
independent_risk_factor(psoriatic_arthritis,coronary_artery_disease).
is_a(rheumatoid_arthritis,rheumatologic_disease).
is_a(systemic_lupus_erythematosus,rheumatologic_disease).
is_a(psoriasis,rheumatologic_disease).
is_a(psoriatic_arthritis,rheumatologic_disease).
% s48: Job stress appears to play a minor role in coronary artery disease, accounting for about 3% of cases.
role(job_stress,coronary_artery_disease,minor).
associated_share(job_stress,coronary_artery_disease,3,percent).
% s49: In one study, females who were free of stress from work life saw an increase in the diameter of their blood vessels, leading to decreased pr
increases(blood_vessel_diameter,females_without_work_stress).
decreases(atherosclerosis_progression,females_without_work_stress).
source(one_study).
% s50: In contrast, females who had high levels of work-related stress experienced a decrease in the diameter of their blood vessels and significan
decreases(blood_vessel_diameter,females_high_work_stress).
increases(atherosclerosis_progression,females_high_work_stress,significantly).
% s51: Air pollution, both indoor and outdoor, is responsible for roughly 28% of deaths from CAD.
includes(air_pollution,indoor).
includes(air_pollution,outdoor).
associated_share(air_pollution,cad_deaths,28,percent).
cause_of_death(cad_deaths,coronary_artery_disease).
% s52: This varies by region:
varies_by(air_pollution_share,region).
% s53: In highly developed areas, this is approximately 10%, whereas in Southern, East and West Africa, and South Asia, approximately 40% of deaths
air_pollution_share(highly_developed_areas,10,percent).
air_pollution_share(southern_africa,40,percent).
air_pollution_share(east_africa,40,percent).
air_pollution_share(west_africa,40,percent).
air_pollution_share(south_asia,40,percent).
% s54: In particular, fine particle pollution (PM2.5), which comes mostly from the burning of fossil fuels, is a key risk factor for CAD.
key_risk_factor(fine_particle_pollution,coronary_artery_disease).
comes_from(fine_particle_pollution,fossil_fuel_burning,mostly).
% s55: Different forms of dietary fats associated with increased atherosclerotic risk include trans-unsaturated fat, present in processed foods mad
increases_risk(trans_fat,atherosclerosis).
increases_risk(saturated_fat,atherosclerosis).
present_in(trans_fat,processed_food).
made_with(processed_food,partially_hydrogenated_oil).
derived_from(saturated_fat,animal_source,largely).
% s56: The linear configurations of trans-unsaturated and saturated fats promote the deposition of trans-unsaturated and saturated fats along the v
narrows(plaque_buildup,arterial_lumen).
promotes(linear_configuration,fat_deposition,vascular_endothelium).
leads_to(fat_deposition,plaque_buildup,vascular_endothelium).
% s57: The resultant reduction in the heart's blood supply due to atherosclerosis in the coronary arteries is consistent with the development of CA
caused_by(reduced_heart_blood_supply,atherosclerosis).
consistent_with(reduced_heart_blood_supply,cad_development).
development_of(cad_development,coronary_artery_disease).
% s58: The heritability of coronary artery disease has been estimated between 40% and 60%.
heritability(coronary_artery_disease,between,40,60,percent).
% s59: Genome-wide association studies have identified over 160 genetic susceptibility loci for coronary artery disease.
identified_loci(genome_wide_association_study,coronary_artery_disease,above,160).
% s60: Several RNA Transcripts associated with CAD - FoxP1, ICOSLG, IKZF4/Eos, SMYD3, TRIM28, and TCF3/E2A are likely markers of regulatory T cells
{ marker_of(foxp1,regulatory_t_cell) }.
{ marker_of(icosl,regulatory_t_cell) }.
{ marker_of(ikzf4,regulatory_t_cell) }.
{ marker_of(smyd3,regulatory_t_cell) }.
{ marker_of(trim28,regulatory_t_cell) }.
{ marker_of(tcf3,regulatory_t_cell) }.
associated_with(foxp1,coronary_artery_disease).
associated_with(icosl,coronary_artery_disease).
associated_with(ikzf4,coronary_artery_disease).
associated_with(smyd3,coronary_artery_disease).
associated_with(trim28,coronary_artery_disease).
associated_with(tcf3,coronary_artery_disease).
reduced_in(regulatory_t_cell,coronary_artery_disease).
% s61: The RNA changes associated with CAD are mostly related to ciliary and endocytic transcripts, which in the circulating immune system would be
mostly_related_to(rna_changes,ciliary_transcript,coronary_artery_disease).
mostly_related_to(rna_changes,endocytic_transcript,coronary_artery_disease).
related_to(ciliary_transcript,immune_synapse).
related_to(endocytic_transcript,immune_synapse).
% s62: One of the most differentially expressed genes, fibromodulin (FMOD), which is increased 2.8-fold in CAD, is found mainly in connective tissu
most_differentially_expressed(fibromodulin,coronary_artery_disease).
fold_increase(fibromodulin,coronary_artery_disease,28,tenths).
found_in(fibromodulin,connective_tissue,mainly).
modulator_of(fibromodulin,tgf_beta_signaling_pathway).
% s63: However, not all RNA changes associated with CAD may be related to the immune synapse.
{ -related_to(rna_changes,immune_synapse) }.
{ -related_to(cad_rna_changes,immune_synapse) }.
associated_with(cad_rna_changes,coronary_artery_disease).
% s64: For example, Nebulette, the most down-regulated transcript (2.4-fold), is found in cardiac muscle; Nebulette is a 'cytolinker' that connects
most_down_regulated(nebulette,transcript).
down_regulation(nebulette,24,tenths,fold).
found_in(nebulette,cardiac_muscle).
is_a(nebulette,cytolinker).
connects(nebulette,actin).
connects(nebulette,desmin).
used_to(nebulette,facilitate_cytoskeletal_function).
used_to(nebulette,facilitate_vesicular_movement).
% s65: The endocytic pathway is further modulated by changes in tubulin, a key microtubule protein, and fidgetin, a tubulin-severing enzyme that is
modulated_by(endocytic_pathway,tubulin).
modulated_by(endocytic_pathway,fidgetin).
is_a(tubulin,microtubule_protein).
key_protein(tubulin,microtubule).
is_a(fidgetin,tubulin_severing_enzyme).
marker_of(fidgetin,cardiovascular_risk).
identified_by(fidgetin,genome_wide_association_study).
% s66: Protein recycling would be modulated by changes in the proteasomal regulator SIAH3 and the ubiquitin ligase MARCHF10.
{ modulated_by(protein_recycling,siah3) }.
{ modulated_by(protein_recycling,marchf10) }.
is_a(siah3,proteasomal_regulator).
is_a(marchf10,ubiquitin_ligase).
% s67: On the ciliary aspect of the immune synapse, several of the modulated transcripts are related to ciliary length and function.
proportion(modulated_transcript,related_to_ciliary_function,several).
related_to(modulated_transcript,ciliary_length).
related_to(modulated_transcript,ciliary_function).
location(modulated_transcript,ciliary_aspect).
part_of(ciliary_aspect,immune_synapse).
% s68: Stereocilin is a partner to mesothelin, a related super-helical protein, whose transcript is also modulated in coronary artery disease (CAD)
partner_of(stereocilin,mesothelin).
is_a(mesothelin,super_helical_protein).
modulated_in(mesothelin_transcript,coronary_artery_disease).
% s69: DCDC2, a double-cortin protein, modulates ciliary length.
is_a(dcdc2,double_cortin_protein).
modulates(dcdc2,ciliary_length).
% s70: In the signaling pathways of the immune synapse, numerous transcripts are directly related to T-cell function and the control of differentia
proportion(transcript,related_to_differentiation_control,many).
proportion(transcript,related_to_t_cell,many).
related_to(transcript,t_cell_function).
location(transcript,signaling_pathway).
part_of(signaling_pathway,immune_synapse).
% s71: Butyrophilin is a co-regulator for T cell activation.
co_regulator_for(butyrophilin,t_cell_activation).
% s72: Fibromodulin modulates the TGF-beta signaling pathway, a primary determinant of Tre differentiation.
modulates(fibromodulin,tgf_beta_signaling_pathway).
primary_determinant_of(tgf_beta_signaling_pathway,treg_differentiation).
% s73: Further impact on the TGF-beta pathway is reflected in concurrent changes in the BMP receptor 1B RNA (BMPR1B), because the bone morphogenic 
concurrent_change(bmpr1b_rna,tgf_beta_pathway).
reflects_impact_on(bmpr1b_rna,tgf_beta_pathway).
member_of(bone_morphogenic_protein,tgf_beta_superfamily).
impacts(bone_morphogenic_protein,treg_differentiation).
is_a(bmpr1b,bmp_receptor_1b).
% s74: Several of the transcripts (TMEM98, NRCAM, SFRP5, SHISA2) are elements of the Wnt signaling pathway, which is a major determinant of Treg di
element_of(tmem98,wnt_signaling_pathway).
element_of(nrcam,wnt_signaling_pathway).
element_of(sfrp5,wnt_signaling_pathway).
element_of(shisa2,wnt_signaling_pathway).
major_determinant_of(wnt_signaling_pathway,treg_differentiation).
proportion(transcript,wnt_pathway_element,several).
% s75: Typically, coronary artery disease occurs when part of the smooth, elastic lining inside a coronary artery (the arteries that supply blood t
occurs_when(coronary_artery_disease,atherosclerosis,coronary_artery_lining) :- not -occurs_when(coronary_artery_disease,atherosclerosis,coronary_artery_lining).
supplies(coronary_artery,heart_muscle,blood).
lining(coronary_artery,smooth).
lining(coronary_artery,elastic).
% s76: With atherosclerosis, the artery's lining hardens, stiffens, and accumulates deposits of calcium, fatty lipids, and abnormal inflammatory ce
hardens(artery_lining,atherosclerosis).
stiffens(artery_lining,atherosclerosis).
accumulates(artery_lining,calcium,atherosclerosis).
accumulates(artery_lining,fatty_lipid,atherosclerosis).
accumulates(artery_lining,abnormal_inflammatory_cell,atherosclerosis).
forms(atherosclerosis,atheromatous_plaque).
% s77: Calcium phosphate (hydroxyapatite) deposits in the muscular layer of the blood vessels appear to play a significant role in stiffening the a
{ plays_role(calcium_phosphate_deposit,stiffening_arteries) }.
{ plays_role(calcium_phosphate_deposit,inducing_early_coronary_arteriosclerosis) }.
same_as(calcium_phosphate,hydroxyapatite).
location(calcium_phosphate_deposit,muscular_layer).
part_of(muscular_layer,blood_vessel).
% s78: Calcium phosphate (hydroxyapatite) deposits in the muscular layer of the blood vessels stiffening the arteries and inducing coronary arterio
{ seen_in(calcium_phosphate_deposit,metastatic_calciphylaxis) }.
occurs_in(metastatic_calciphylaxis,chronic_kidney_disease).
occurs_in(metastatic_calciphylaxis,hemodialysis).
% s79: Although people with chronic kidney disease and hemodialysis have kidney dysfunction, almost fifty percent of them die due to coronary arter
has_condition(chronic_kidney_disease_patient,kidney_dysfunction).
has_condition(hemodialysis_patient,kidney_dysfunction).
death_share(chronic_kidney_disease_patient,coronary_artery_disease,almost,50,percent).
death_share(hemodialysis_patient,coronary_artery_disease,almost,50,percent).
% s80: Plaques can be thought of as large "pimples" that protrude into the channel of an artery, causing partial obstruction to blood flow.
{ thought_of_as(plaque,large_pimple) }.
protrudes_into(plaque,artery_channel).
causes(plaque,blood_flow_obstruction).
degree(blood_flow_obstruction,partial).
% s81: People with coronary artery disease might have just one or two plaques or might have dozens distributed throughout their coronary arteries.
{ has_plaque_count(coronary_artery_disease_patient,between,1,2) }.
{ has_plaque_count(coronary_artery_disease_patient,at_least,24) }.
{ distributed_throughout(plaque,coronary_artery) }.
% s82: A more severe form of coronary artery disease is chronic total occlusion (CTO) when a coronary artery is completely obstructed for more than
more_severe_form(chronic_total_occlusion,coronary_artery_disease).
defined_as(chronic_total_occlusion,complete_obstruction_duration(above,3,months)).
abbreviation(cto,chronic_total_occlusion).
% s83: Coronary artery disease often causes a limitation of blood flow to the heart's muscle cells, resulting in ischemia (cell starvation secondar
causes(coronary_artery_disease,blood_flow_limitation) :- not -causes(coronary_artery_disease,blood_flow_limitation).
affects(blood_flow_limitation,heart_muscle_cell).
results_in(blood_flow_limitation,ischemia).
defined_as(ischemia,cell_starvation).
caused_by(cell_starvation,oxygen_lack).
% s84: The heart's muscle cells may die from lack of oxygen, and this is called a myocardial infarction (commonly referred to as a heart attack).
{ dies_from(heart_muscle_cell,oxygen_lack) }.
called(heart_muscle_cell_death,myocardial_infarction).
commonly_called(myocardial_infarction,heart_attack).
% s85: A myocardial infarction leads to damage, death, and eventual scarring of the heart muscle without regrowth of heart muscle cells.
leads_to(myocardial_infarction,heart_muscle_damage).
leads_to(myocardial_infarction,heart_muscle_death).
leads_to(myocardial_infarction,heart_muscle_scarring).
-regrowth(heart_muscle_cell,myocardial_infarction).
% s86: Chronic high-grade narrowing of the coronary arteries can induce transient ischemia, which leads to the induction of a ventricular arrhythmi
leads_to(transient_ischemia,ventricular_arrhythmia).
{ terminates_in(ventricular_arrhythmia,ventricular_fibrillation) }.
dangerous(ventricular_fibrillation).
leads_to(ventricular_fibrillation,death) :- not -leads_to(ventricular_fibrillation,death).
{ induces(coronary_artery_narrowing,transient_ischemia) }.
duration(coronary_artery_narrowing,chronic).
degree(coronary_artery_narrowing,high_grade).
% s87: Microvascular angina is a type of angina pectoris in which chest pain and chest discomfort occur without signs of blockages in the larger co
is_a(microvascular_angina,angina_pectoris).
symptom(microvascular_angina,chest_pain).
symptom(microvascular_angina,chest_discomfort).
observed_during(absence_of_blockage,angiogram).
-sign(microvascular_angina,blockage).
location(blockage,larger_coronary_artery).
% s88: The exact cause of microvascular angina is unknown.
cause_unknown(microvascular_angina).
exactness(cause_unknown,exact).
% s89: Explanations for microvascular angina include microvascular dysfunction or epicardial atherosclerosis.
explanation(microvascular_angina,microvascular_dysfunction).
explanation(microvascular_angina,epicardial_atherosclerosis).
% s90: For reasons that are not well understood, females are more likely than males to have microvascular angina; however, hormones and other risk 
more_likely(microvascular_angina,females,males).
-understood(reason_for_sex_difference,microvascular_angina).
{ plays_role(female_hormone,microvascular_angina) }.
{ plays_role(female_specific_risk_factor,microvascular_angina) }.
% s91: The diagnosis of coronary artery disease (CAD) depends largely on the nature of the symptoms and imaging.
depends_on(coronary_artery_disease_diagnosis,symptom_nature,largely).
depends_on(coronary_artery_disease_diagnosis,imaging,largely).
% s92: The first investigation when coronary artery disease (CAD) is suspected is an electrocardiogram (ECG/EKG), both for stable angina and acute 
first_investigation(coronary_artery_disease,ecg).
applies_to(first_investigation,stable_angina).
applies_to(first_investigation,acute_coronary_syndrome).
% s93: An X-ray of the chest, blood tests, and resting echocardiography may be performed when coronary artery disease is suspected.
{ performed_when_suspected(chest_x_ray,coronary_artery_disease) }.
{ performed_when_suspected(blood_test,coronary_artery_disease) }.
{ performed_when_suspected(resting_echocardiography,coronary_artery_disease) }.
% s94: For stable symptomatic patients, several non-invasive tests can diagnose coronary artery disease (CAD) depending on pre-assessment of the ri
proportion(non_invasive_test,diagnoses_coronary_artery_disease,several).
applies_to(non_invasive_test,stable_symptomatic_patient).
depends_on(test_choice,risk_profile_pre_assessment).
% s95: Noninvasive imaging options for diagnosing coronary artery disease include;
includes(noninvasive_imaging,diagnosing_coronary_artery_disease).
% s96: Noninvasive imaging options for diagnosing coronary artery disease include computed tomography angiography (CTA) (anatomical imaging, best t
includes(noninvasive_imaging,computed_tomography_angiography).
includes(noninvasive_imaging,positron_emission_tomography).
includes(noninvasive_imaging,spect).
includes(noninvasive_imaging,stress_echocardiography).
same_as(spect,nuclear_stress_test).
same_as(spect,myocardial_scintigraphy).
is_a(computed_tomography_angiography,anatomical_imaging).
best_test_for(computed_tomography_angiography,low_risk_profile_patient).
used_to(computed_tomography_angiography,rule_out).
is_a(spect,functional_noninvasive_method).
is_a(stress_echocardiography,functional_noninvasive_method).
better_for(functional_noninvasive_method,rule_in) :- not -better_for(functional_noninvasive_method,rule_in).
% s97: Exercise ECG or stress test is inferior to non-invasive imaging methods for diagnosing coronary artery disease due to the risk of false-nega
inferior_to(exercise_ecg,noninvasive_imaging).
recommended_because(noninvasive_imaging,false_negative_risk).
recommended_because(noninvasive_imaging,false_positive_risk).
% s98: The use of non-invasive imaging is not recommended on individuals who are exhibiting no symptoms and are otherwise at low risk for developin
-recommended(noninvasive_imaging,asymptomatic_low_risk_individual).
% s99: Invasive testing with coronary angiography (ICA) can be used when non-invasive testing is inconclusive or show a high event risk.
{ used_when(coronary_angiography,noninvasive_testing_inconclusive) }.
{ used_when(coronary_angiography,noninvasive_testing_high_risk) }.
risk_type(noninvasive_testing_high_risk,event).
% s100: The diagnosis of microvascular angina (previously known as cardiac syndrome X – the rare coronary artery disease that is more common in fema
previously_known_as(microvascular_angina,cardiac_syndrome_x).
rare(microvascular_angina).
more_common_in(microvascular_angina,females).
diagnosis_type(microvascular_angina,exclusion).
% s101: Therefore, usually, the same tests are used for microvascular angina as in any person suspected of having coronary artery disease:
same_tests_used(microvascular_angina,coronary_artery_disease) :- not -same_tests_used(microvascular_angina,coronary_artery_disease).
% s102: Stable angina is the most common manifestation of ischemic heart disease and is associated with reduced quality of life and increased mortal
most_common_manifestation(stable_angina,ischemic_heart_disease).
associated_with(stable_angina,quality_of_life,reduced).
associated_with(stable_angina,mortality,increased).
% s103: Stable angina is caused by epicardial coronary stenosis, which results in reduced blood flow and oxygen supply to the myocardium.
caused_by(stable_angina,epicardial_coronary_stenosis).
results_in(epicardial_coronary_stenosis,blood_flow,reduced).
results_in(epicardial_coronary_stenosis,myocardial_oxygen_supply,reduced).
% s104: Stable angina is short-term chest pain during physical exertion caused by an imbalance between myocardial oxygen supply and metabolic oxygen
is_a(stable_angina,short_term_chest_pain).
occurs_during(stable_angina,physical_exertion).
caused_by(stable_angina,oxygen_imbalance).
between(oxygen_imbalance,myocardial_oxygen_supply,metabolic_oxygen_demand).
% s105: Various forms of cardiac stress tests may be used to induce both symptoms and detect changes by way of electrocardiography (using an ECG), e
{ used_to(cardiac_stress_test,induce_symptom) }.
{ used_to(cardiac_stress_test,detect_change) }.
uses(cardiac_stress_test,ecg).
uses(cardiac_stress_test,echocardiography).
uses(cardiac_stress_test,scintigraphy).
uses(echocardiography,ultrasound_of_heart).
uses(scintigraphy,radionuclide_uptake).
location(radionuclide_uptake,heart_muscle).
% s106: If part of the heart seems to receive an insufficient blood supply, coronary angiography may be used to identify stenosis of the coronary ar
{ used_to(coronary_angiography,identify_coronary_stenosis) } :- insufficient_blood_supply(heart_part).
{ used_to(coronary_angiography,identify_suitability_for_angioplasty) } :- insufficient_blood_supply(heart_part).
{ used_to(coronary_angiography,identify_bypass_suitability) } :- insufficient_blood_supply(heart_part).
% s107: In minor to moderate cases, nitroglycerine may be used to alleviate acute symptoms of stable angina or may be used immediately before exerti
{ used_to(nitroglycerine,alleviate_acute_symptom) } :- case_severity(stable_angina,minor_to_moderate).
{ used_to(nitroglycerine,prevent_angina_onset) } :- case_severity(stable_angina,minor_to_moderate).
used_before(nitroglycerine,exertion).
% s108: Sublingual nitroglycerine is most commonly used to provide rapid relief for acute angina attacks and as a complement to anti-anginal treatme
used_to(sublingual_nitroglycerine,relieve_acute_angina_attack) :- not -used_to(sublingual_nitroglycerine,relieve_acute_angina_attack).
used_to(sublingual_nitroglycerine,complement_anti_anginal_treatment) :- not -used_to(sublingual_nitroglycerine,complement_anti_anginal_treatment).
applies_to(complement_anti_anginal_treatment,refractory_recurrent_angina_patient).
% s109: When nitroglycerine enters the bloodstream, nitroglycerine forms free radical nitric oxide, or NO, which activates guanylate cyclase and in 
forms(nitroglycerine,nitric_oxide).
is_a(nitric_oxide,free_radical).
activates(nitric_oxide,guanylate_cyclase).
stimulates(guanylate_cyclase,cyclic_gmp_release).
% s110: The molecular signaling of nitric oxide activating guanylate cyclase and stimulating the release of cyclic GMP stimulates smooth muscle rela
stimulates(nitric_oxide_signaling,smooth_muscle_relaxation).
results_in(smooth_muscle_relaxation,vasodilation).
results_in(vasodilation,improved_blood_flow).
location(improved_blood_flow,heart_region).
affected_by(heart_region,atheromatous_plaque).
% s111: Stable coronary artery disease (SCAD) is also often called stable ischemic heart disease (SIHD).
same_as(stable_coronary_artery_disease,stable_ischemic_heart_disease) :- not -same_as(stable_coronary_artery_disease,stable_ischemic_heart_disease).
abbreviation(scad,stable_coronary_artery_disease).
abbreviation(sihd,stable_coronary_artery_disease).
% s112: A 2015 monograph explains that "Regardless of the nomenclature, stable angina is the chief manifestation of SIHD or SCAD."
identified_in_year(monograph_2015,2015).
chief_manifestation(stable_angina,stable_coronary_artery_disease).
% s113: There are U.S. and European clinical practice guidelines for stable ischemic heart disease (SIHD)/stable coronary artery disease (SCAD).
exists(clinical_practice_guideline,us,stable_coronary_artery_disease).
exists(clinical_practice_guideline,europe,stable_coronary_artery_disease).
% s114: In patients with non-severe asymptomatic aortic valve stenosis and no overt coronary artery disease, the increased troponin T (above 14 pg/m
applies_to(troponin_association,asymptomatic_aortic_stenosis_patient).
-has(troponin_association_patient,coronary_artery_disease).
event_type(ischemic_cardiac_event,myocardial_infarction).
event_type(ischemic_cardiac_event,percutaneous_coronary_intervention).
event_type(ischemic_cardiac_event,coronary_artery_bypass_surgery).
associated_with(troponin_t(above,14,pg_per_ml),ischemic_cardiac_event_rate,increased).
period(ischemic_cardiac_event_rate,5,years).
% s115: Diagnosis of acute coronary syndrome generally takes place in the emergency department, where ECGs may be performed sequentially to identify
takes_place_in(acute_coronary_syndrome_diagnosis,emergency_department) :- not -takes_place_in(acute_coronary_syndrome_diagnosis,emergency_department).
{ performed_sequentially(ecg,acute_coronary_syndrome_diagnosis) }.
used_to(sequential_ecg,identify_evolving_change).
indicates(evolving_change,ongoing_heart_muscle_damage).
% s116: Diagnosis of acute coronary syndrome is clear-cut if ECGs show elevation of the "ST segment", which in the context of severe typical chest p
clear_cut(acute_coronary_syndrome_diagnosis,st_segment_elevation).
strongly_indicative_of(st_segment_elevation,acute_myocardial_infarction).
called(st_segment_elevation,stemi).
treated_as(stemi,emergency).
treated_with(stemi,urgent_coronary_angiography).
treated_with(stemi,percutaneous_coronary_intervention).
treated_with(stemi,thrombolysis).
treatment_choice(stemi,whichever_available).
is_a(percutaneous_coronary_intervention,angioplasty).
context(st_segment_elevation,severe_typical_chest_pain).
% s117: In the absence of ST-segment elevation, heart damage is detected by cardiac markers (blood tests that identify heart muscle damage).
detected_by(heart_damage,cardiac_marker) :- -present(st_segment_elevation).
is_a(cardiac_marker,blood_test).
% s118: If there is evidence of heart damage (infarction), the chest pain is attributed to a "non-ST elevation MI" (NSTEMI).
attributed_to(chest_pain,nstemi) :- evidence_of(heart_damage).
% s119: If there is no evidence of heart damage, the term "unstable angina" is used.
used_term(unstable_angina) :- -evidence_of(heart_damage).
% s120: This process usually necessitates hospital admission and close observation on a coronary care unit for possible complications (such as cardi
necessitates(acute_coronary_syndrome_diagnosis,hospital_admission) :- not -necessitates(acute_coronary_syndrome_diagnosis,hospital_admission).
necessitates(acute_coronary_syndrome_diagnosis,close_observation) :- not -necessitates(acute_coronary_syndrome_diagnosis,close_observation).
location(close_observation,coronary_care_unit).
used_to(close_observation,monitor_complication).
example_of(cardiac_arrhythmia,complication).
defined_as(cardiac_arrhythmia,heart_rate_irregularity).
% s121: Depending on the risk assessment, stress testing or angiography may be used to identify and treat coronary artery disease in patients who ha
{ used_to(stress_testing,identify_coronary_artery_disease) }.
{ used_to(angiography,identify_coronary_artery_disease) }.
{ used_to(stress_testing,treat_coronary_artery_disease) }.
{ used_to(angiography,treat_coronary_artery_disease) }.
applies_to(stress_testing,nstemi_patient).
applies_to(stress_testing,unstable_angina_patient).
depends_on(test_choice,risk_assessment).
% s122: There are various risk assessment systems for determining the risk of coronary artery disease, with various emphases on the different variab
exists(risk_assessment_system,coronary_artery_disease,various).
differs_in(risk_assessment_system,variable_emphasis).
% s123: A notable example of a coronary artery disease risk assessment system is Framingham Score, used in the Framingham Heart Study.
example_of(framingham_score,risk_assessment_system).
used_in(framingham_score,framingham_heart_study).
% s124: The Framingham Score is mainly based on age, gender, diabetes, total cholesterol, HDL cholesterol, tobacco smoking, and systolic blood press
based_on(framingham_score,age,mainly).
based_on(framingham_score,gender,mainly).
based_on(framingham_score,diabetes_mellitus,mainly).
based_on(framingham_score,total_cholesterol,mainly).
based_on(framingham_score,hdl_cholesterol,mainly).
based_on(framingham_score,smoking,mainly).
based_on(framingham_score,systolic_blood_pressure,mainly).
% s125: When predicting risk in younger adults (18–39 years old), the Framingham Risk Score remains below 10–12% for all deciles of baseline-predict
framingham_risk_score(younger_adults,age(between,18,39,years),below,between,10,12,percent).
applies_to(framingham_risk_score_result,baseline_risk_decile).
scope(baseline_risk_decile,all).
% s126: Polygenic score is another way of coronary artery disease risk assessment.
is_a(polygenic_score,risk_assessment_system).
used_for(polygenic_score,coronary_artery_disease).
% s127: In one study, the relative risk of incident coronary events was 91% higher among participants at high genetic risk than among those at low g
relative_risk_higher(incident_coronary_event,high_genetic_risk,low_genetic_risk,91,percent).
source(relative_risk_higher,one_study).
% s128: Up to 90% of cardiovascular disease may be preventable if established risk factors are avoided.
{ preventable(cardiovascular_disease) }.
preventable_share(cardiovascular_disease,at_most,90,percent).
preventable_if(cardiovascular_disease,established_risk_factors_avoided).
% s129: Prevention of coronary artery disease involves adequate physical exercise, decreasing obesity, treating high blood pressure, eating a health
prevention_involves(coronary_artery_disease,physical_exercise).
amount(physical_exercise,adequate).
prevention_involves(coronary_artery_disease,obesity_decrease).
prevention_involves(coronary_artery_disease,high_blood_pressure_treatment).
prevention_involves(coronary_artery_disease,healthy_diet).
prevention_involves(coronary_artery_disease,cholesterol_decrease).
prevention_involves(coronary_artery_disease,not_smoking).
% s130: Medications and exercise are roughly equally effective for preventing coronary artery disease.
equally_effective(medication,exercise,roughly).
effective_for_preventing(medication,coronary_artery_disease).
effective_for_preventing(exercise,coronary_artery_disease).
% s131: High levels of physical activity reduce the risk of coronary artery disease by about 25%.
risk_reduction(physical_activity,coronary_artery_disease,25,percent,about).
physical_activity_level(physical_activity,high).
% s132: Life's Essential 8 are the key measures for improving and maintaining cardiovascular health, as defined by the American Heart Association.
key_measure_for(lifes_essential_8,cardiovascular_health,improving).
key_measure_for(lifes_essential_8,cardiovascular_health,maintaining).
defined_by(lifes_essential_8,aha).
% s133: The American Heart Association (AHA) added sleep as a factor influencing heart health in 2022.
added_factor(aha,sleep,heart_health).
added_in_year(aha,sleep,2022).
% s134: Most guidelines recommend combining these preventive strategies.
proportion(guideline,recommends_combining_preventive_strategies,most).
% s135: A 2015 Cochrane Review found some evidence that counseling and education to bring about behavioral change might help in high-risk groups.
found_by(cochrane_review_2015,counseling_and_education,some_evidence_of_help).
{ helps(counseling_and_education,high_risk_groups) }.
purpose(counseling_and_education,behavioral_change).
published_in_year(cochrane_review_2015,2015).
% s136: However, there was insufficient evidence in the 2015 Cochrane Review to show an effect of counseling and education to bring about behavioral
-shows_effect(cochrane_review_2015,counseling_and_education,mortality).
-shows_effect(cochrane_review_2015,counseling_and_education,cardiovascular_events).
evidence_level(counseling_and_education,mortality,insufficient).
evidence_level(counseling_and_education,cardiovascular_events,insufficient).
% s137: In diabetes mellitus, there is little evidence that very tight blood sugar control improves cardiac risk, although improved sugar control ap
evidence_level(tight_blood_sugar_control,cardiac_risk,little).
setting(tight_blood_sugar_control,diabetes_mellitus).
appears_to_decrease(improved_sugar_control,kidney_failure).
appears_to_decrease(improved_sugar_control,blindness).
% s138: A 2024 study published in The Lancet Diabetes & Endocrinology found that the oral glucose tolerance test (OGTT) is more effective than hemog
published_in(study_2024,lancet_diabetes_endocrinology).
published_in_year(study_2024,2024).
more_effective_for(ogtt,hba1c,detecting_dysglycemia).
population(study_2024,coronary_artery_disease_patient).
% s139: The 2024 study published in The Lancet Diabetes & Endocrinology highlighted that 2-hour post-load glucose levels of at least 9 mmol/L were s
strong_predictor(post_load_glucose(at_least,9,mmol_per_l,2,hours),cardiovascular_outcomes).
significant_predictor(hba1c(at_least,59,tenth_percent),cardiovascular_outcomes).
-independently_associated(hba1c(at_least,59,tenth_percent),cardiovascular_outcomes).
condition(hba1c,combined_with_ogtt).
% s140: A diet high in fruits and vegetables decreases the risk of cardiovascular disease and death.
decreases_risk(fruit_vegetable_diet,cardiovascular_disease).
decreases_risk(fruit_vegetable_diet,death).
diet_level(fruit_vegetable_diet,high).
% s141: Vegetarians have a lower risk of heart disease, possibly due to vegetarians' greater consumption of fruits and vegetables.
risk(vegetarians,heart_disease,lower).
{ reason(risk(vegetarians,heart_disease,lower),fruit_vegetable_consumption) }.
consumption(vegetarians,fruits_and_vegetables,greater).
% s142: Evidence also suggests that the Mediterranean diet and a high fiber diet lower the risk of cardiovascular disease and death.
decreases_risk(mediterranean_diet,cardiovascular_disease).
decreases_risk(mediterranean_diet,death).
decreases_risk(high_fiber_diet,cardiovascular_disease).
decreases_risk(high_fiber_diet,death).
% s143: The consumption of trans fat (commonly found in hydrogenated products such as margarine) has been shown to cause a precursor to atherosclero
causes(trans_fat,atherosclerosis_precursor).
increases_risk(trans_fat,coronary_artery_disease).
found_in(trans_fat,hydrogenated_products).
found_in(trans_fat,margarine) :- not -found_in(trans_fat,margarine).
% s144: Evidence does not support a beneficial role for omega-3 fatty acid supplementation in preventing cardiovascular disease (including myocardia
-beneficial(omega_3_supplementation,preventing_cardiovascular_disease).
-beneficial(omega_3_supplementation,preventing_myocardial_infarction).
-beneficial(omega_3_supplementation,preventing_sudden_cardiac_death).
% s145: Secondary prevention of coronary artery disease is preventing further sequelae of already established disease.
is_a(secondary_prevention,preventing_further_sequelae).
applies_to(secondary_prevention,established_coronary_artery_disease).
% s146: Effective lifestyle changes for coronary artery disease prevention include:
lifestyle_change_for(effective_lifestyle_changes,coronary_artery_disease_prevention).
% s147: Aerobic exercise, like walking, jogging, or swimming, can reduce the risk of mortality from coronary artery disease.
example_of(walking,aerobic_exercise).
example_of(jogging,aerobic_exercise).
example_of(swimming,aerobic_exercise).
{ reduces_risk(aerobic_exercise,mortality) }.
risk_of(mortality,coronary_artery_disease).
% s148: Aerobic exercise can help decrease blood pressure and the amount of blood cholesterol (LDL) over time.
{ decreases(aerobic_exercise,blood_pressure) }.
{ decreases(aerobic_exercise,ldl_cholesterol) }.
timeframe(aerobic_exercise,over_time).
% s149: Aerobic exercise also increases HDL cholesterol.
increases(aerobic_exercise,hdl_cholesterol).
% s150: Although exercise is beneficial, it is unclear whether doctors should spend time counseling patients to exercise.
beneficial(exercise).
unclear(doctors_should_counsel_exercise).
% s151: The U.S. Preventive Services Task Force found "insufficient evidence" to recommend that doctors counsel patients on exercise, but "it did no
found_by(uspstf,counseling_on_exercise,insufficient_evidence).
-reviewed(uspstf,effectiveness_of_physical_activity).
reviewed(uspstf,effectiveness_of_counseling).
% s152: The American Heart Association, based on a non-systematic review, recommends that doctors counsel patients on exercise.
recommends(aha,doctors_counsel_exercise).
based_on(aha_recommendation,non_systematic_review).
% s153: Psychological symptoms are common in people with coronary heart disease (CHD).
common(psychological_symptoms,coronary_heart_disease_patient).
% s154: Many psychological treatments may be offered following cardiac events.
{ offered(psychological_treatment,after_cardiac_events) }.
has_many(cardiac_event_care,psychological_treatment,many).
% s155: There is no evidence that psychological treatments change mortality, the risk of revascularization procedures, or the rate of non-fatal myoc
-changes(psychological_treatment,mortality).
-changes(psychological_treatment,revascularization_risk).
-changes(psychological_treatment,myocardial_infarction,non_fatal).
% s156: Antibiotics for secondary prevention of coronary heart disease
topic(antibiotics,secondary_prevention).
prevention_of(secondary_prevention,coronary_heart_disease).
% s157: Early studies suggested that antibiotics might help patients with coronary disease reduce the risk of heart attacks and strokes.
{ helps(antibiotics,coronary_heart_disease_patient) }.
{ reduces_risk(antibiotics,myocardial_infarction) }.
{ reduces_risk(antibiotics,stroke) }.
suggested_by(early_studies,antibiotics).
% s158: However, a 2021 Cochrane meta-analysis found that antibiotics given for secondary prevention of coronary heart disease are harmful to people
found_harmful(cochrane_meta_analysis_2021,antibiotics,secondary_prevention).
increases(antibiotics,mortality).
increases(antibiotics,stroke).
published_in_year(cochrane_meta_analysis_2021,2021).
% s159: So, antibiotic use is not currently supported for preventing secondary coronary heart disease.
-supported(antibiotics,secondary_prevention).
% s160: A thorough systematic review found that there is a link between a coronary heart disease (CHD) condition and brain dysfunction in females.
found_link(systematic_review,coronary_heart_disease,brain_dysfunction).
population(brain_dysfunction_link,females).
% s161: Consequently, since research is showing that cardiovascular diseases, like CHD, can play a role as a precursor for dementia, like Alzheimer'
precursor_for(cardiovascular_disease,dementia).
example_of(coronary_heart_disease,cardiovascular_disease).
example_of(alzheimers_disease,dementia).
should_have(coronary_heart_disease_patient,neuropsychological_assessment).
% s162: There are several treatment options for coronary artery disease:
has_many(coronary_artery_disease,treatment_option,several).
% s163: For coronary artery disease, it is recommended that blood pressure be reduced to less than 140/90 mmHg.
recommended_target(coronary_artery_disease,blood_pressure(below,140,90,mmhg)).
% s164: For coronary artery disease, the diastolic blood pressure should not be below 60 mmHg.
should_not_be(coronary_artery_disease,diastolic_blood_pressure(below,60,mmhg)).
% s165: Beta-blockers are recommended first line for this use.
recommended_first_line(beta_blocker,coronary_artery_disease).
recommended_first_line(beta_blocker,blood_pressure).
% s166: In those with no previous history of heart disease, aspirin decreases the risk of a myocardial infarction but does not change the overall ri
decreases_risk(aspirin,myocardial_infarction).
-changes(aspirin,overall_death_risk).
population(aspirin_effect,no_previous_heart_disease).
% s167: Aspirin therapy to prevent heart disease is thus recommended only in adults who are at increased risk for cardiovascular events, which may i
purpose(aspirin,preventing_heart_disease).
{ includes(increased_risk_adults,postmenopausal_females) }.
risk_factor(coronary_heart_disease,high_blood_pressure).
risk_factor(coronary_heart_disease,diabetes_mellitus).
because(aspirin_recommendation,no_death_risk_change).
recommended_only_in(aspirin,adults,cardiovascular_risk,increased).
{ includes(increased_risk_adults,males) }.
age_group(males,age(above,40,years)).
{ includes(increased_risk_adults,younger_people) }.
risk_factor(coronary_heart_disease,family_history).
history_of(family_history,heart_disease).
has_risk_factor(younger_people,high_blood_pressure).
has_risk_factor(younger_people,family_history).
has_risk_factor(younger_people,diabetes_mellitus).
% s168: The benefits of aspirin therapy outweigh the harms most favorably in people at high risk for a cardiovascular event, where high risk is defi
outweigh_most_favorably(aspirin_benefits,harms,high_risk_people).
defined_as(high_cardiovascular_risk,risk(5,years,at_least,3,percent)).
{ worth_risk(aspirin,lower_risk_people) }.
% s169: Clopidogrel plus aspirin (dual antiplatelet therapy) reduces cardiovascular events more than aspirin alone in those with a STEMI.
reduces_more(clopidogrel_plus_aspirin,aspirin_alone,cardiovascular_events).
population(clopidogrel_plus_aspirin_benefit,stemi_patient).
synonym(clopidogrel_plus_aspirin,dual_antiplatelet_therapy).
% s170: In others at high risk but not having an acute event, the evidence for clopidogrel plus aspirin (dual antiplatelet therapy) is weak.
evidence_level(clopidogrel_plus_aspirin,high_risk_group,weak).
has_condition(high_risk_group,acute_event,none).
% s171: Specifically, its use does not change the risk of death in this group.
-changes(clopidogrel_plus_aspirin,death_risk).
population(clopidogrel_plus_aspirin,high_risk_group).
% s172: In those who have had a stent, more than 12 months of clopidogrel plus aspirin does not affect the risk of death.
-affects(clopidogrel_plus_aspirin_duration(above,12,months),death_risk).
population(clopidogrel_plus_aspirin_duration,stent_patient).
% s173: Revascularization for acute coronary syndrome has a mortality benefit.
mortality_benefit(revascularization,acute_coronary_syndrome).
% s174: Percutaneous revascularization for stable ischaemic heart disease does not appear to have benefits over medical therapy alone.
-better_than(percutaneous_revascularization,medical_therapy_alone) :- not better_than(percutaneous_revascularization,medical_therapy_alone).
population(percutaneous_revascularization,stable_coronary_artery_disease).
% s175: In those with coronary artery disease in more than one artery, coronary artery bypass grafts appear better than percutaneous coronary interv
better_than(coronary_artery_bypass_graft,percutaneous_coronary_intervention) :- not -better_than(coronary_artery_bypass_graft,percutaneous_coronary_intervention).
population(coronary_artery_bypass_graft,multivessel_coronary_artery_disease).
% s176: Newer "anaortic" or no-touch off-pump coronary artery revascularization techniques have shown reduced postoperative stroke rates comparable 
reduced_rate(off_pump_revascularization,postoperative_stroke).
technique_type(off_pump_revascularization,no_touch).
comparable_to(off_pump_revascularization,percutaneous_coronary_intervention).
% s177: Hybrid coronary revascularization has also been shown to be a safe and feasible procedure that may offer some advantages over conventional C
safe(hybrid_coronary_revascularization).
feasible(hybrid_coronary_revascularization).
{ advantages_over(hybrid_coronary_revascularization,conventional_cabg) }.
more_expensive(hybrid_coronary_revascularization,conventional_cabg).
% s178: As of 2010, coronary artery disease (CAD) was the leading cause of death globally resulting in over 7 million deaths.
leading_cause_of_death(coronary_artery_disease,globally).
deaths(coronary_artery_disease,globally,above,7,million).
as_of_year(deaths,2010).
% s179: This increased from 5.2 million deaths from CAD worldwide in 1990.
deaths(coronary_artery_disease,worldwide,52,tenth_million).
as_of_year(deaths_earlier,1990).
increased_from(deaths_2010,deaths_1990).
% s180: Coronary artery disease may affect individuals at any age but becomes dramatically more common at progressively older ages, with approximate
{ affects(coronary_artery_disease,any_age) }.
more_common_with_age(coronary_artery_disease,dramatically).
multiplier(coronary_artery_disease,3,per_decade).
% s181: Males are affected more often than females by coronary artery disease.
more_often_affected(coronary_artery_disease,males,females).
% s182: The World Health Organization reported that:
reported_by(statement_182,who).
% s183: "The world's biggest killer is ischemic heart disease, responsible for 13% of the world's total deaths.
biggest_killer(ischemic_heart_disease,world).
share_of_deaths(ischemic_heart_disease,13,percent).
% s184: Since 2000, the largest increase in deaths has been for ischemic heart disease, rising by 2.7 million to 9.1 million deaths in 2021."
largest_increase_in_deaths(ischemic_heart_disease,since_2000).
increase(ischemic_heart_disease,deaths,27,tenth_million).
deaths(ischemic_heart_disease,world,91,tenth_million).
as_of_year(deaths_ischemic,2021).
% s185: It is estimated that 60% of the world's cardiovascular disease burden will occur in the South Asian subcontinent despite only accounting for
estimated_share(south_asia,cardiovascular_disease_burden,60,percent).
share_of_population(south_asia,world,20,percent).
% s186: The South Asian subcontinent having 60% of the world's cardiovascular disease burden despite only accounting for 20% of the world's populati
{ secondary_to(south_asia_burden,genetic_predisposition) }.
{ secondary_to(south_asia_burden,environmental_factors) }.
% s187: Organizations such as the Indian Heart Association are working with the World Heart Federation to raise awareness about this issue.
working_with(indian_heart_association,world_heart_federation).
purpose(indian_heart_association,raise_awareness).
% s188: Coronary artery disease is the leading cause of death for both males and females and accounts for approximately 600,000 deaths in the United
leading_cause_of_death(coronary_artery_disease,males_united_states).
leading_cause_of_death(coronary_artery_disease,females_united_states).
deaths_per_year(coronary_artery_disease,united_states,600000,approximately).
% s189: According to present trends in the United States, half of healthy 40-year-old males will develop CAD in the future, and one in three healthy
ratio(healthy_males,coronary_artery_disease,1,2).
age(healthy_males,age(at_least,40,years)).
ratio(healthy_females,coronary_artery_disease,1,3).
age(healthy_females,age(at_least,40,years)).
% s190: Coronary artery disease is the most common reason for death of males and females over 20 years of age in the United States.
most_common_death_reason(coronary_artery_disease,males,age(above,20,years)).
most_common_death_reason(coronary_artery_disease,females,age(above,20,years)).
% s191: After analysing data from 2 111 882 patients, the recent meta-analysis revealed that the incidence of coronary artery diseases in breast can
patients_analysed(meta_analysis,2111882).
incidence(coronary_artery_disease,breast_cancer_survivors,429,hundredth_per_1000_person_years).
confidence_interval(incidence,95,percent,309,594,hundredths).
% s192: Other terms sometimes used for coronary artery disease are "hardening of the arteries" and "narrowing of the arteries".
{ alternative_term(coronary_artery_disease,hardening_of_the_arteries) }.
{ alternative_term(coronary_artery_disease,narrowing_of_the_arteries) }.
% s193: In Latin coronary artery disease is known as morbus ischaemicus cordis (MIC).
latin_name(coronary_artery_disease,morbus_ischaemicus_cordis).
abbreviation(morbus_ischaemicus_cordis,mic).
% s194: The Infarct Combat Project (ICP) is an international nonprofit organization founded in 1998 which tries to decrease ischemic heart diseases 
is_a(infarct_combat_project,nonprofit_organization).
abbreviation(infarct_combat_project,icp).
scope(infarct_combat_project,international).
founded_in_year(infarct_combat_project,1998).
tries_to(infarct_combat_project,decrease_ischemic_heart_disease).
method(infarct_combat_project,education).
method(infarct_combat_project,research).
% s195: In 2016 research into the internal documents of the Sugar Research Foundation, the trade association for the sugar industry in the US, had s
is_a(sugar_research_foundation,trade_association).
represents(sugar_research_foundation,sugar_industry,united_states).
sponsored(sugar_research_foundation,literature_review).
influential(literature_review).
downplayed(literature_review,sugar_diet,role_in_cad_development).
downplayed_findings_type(literature_review,early_findings).
emphasized(literature_review,role_of_fat).
influenced(literature_review,research_funding).
influenced(literature_review,healthy_eating_guidance).
influence_duration(literature_review,decades).
revealed_in_year(sugar_research_foundation_sponsorship,2016).
revealed_by(sugar_research_foundation_sponsorship,internal_documents_research).
published_in(literature_review,nejm).
published_in_year(literature_review,1965).
is_a(nejm,medical_journal).
% s196: Research efforts on coronary artery disease are focused on new angiogenic treatment modalities and various (adult) stem-cell therapies.
research_focus(coronary_artery_disease,angiogenic_treatment).
research_focus(coronary_artery_disease,adult_stem_cell_therapy).
% s197: A region on chromosome 17 was confined to families with multiple cases of myocardial infarction.
confined_to(chromosome_17_region,families_with_multiple_mi).
history_of(families_with_multiple_mi,myocardial_infarction).
% s198: Other genome-wide studies have identified a firm risk variant on chromosome 9 (9p21.3).
identified_by(risk_variant_9p21_3,genome_wide_association_study).
located_on(risk_variant_9p21_3,chromosome_9).
strength(risk_variant_9p21_3,firm).
% s199: However, the chromosome 17 region, the chromosome 9 risk variant (9p21.3) and other loci are found in intergenic segments and need further r
located_in(chromosome_17_region,intergenic_segment).
located_in(risk_variant_9p21_3,intergenic_segment).
located_in(other_loci,intergenic_segment).
needs_further_research(chromosome_17_region,phenotype_effect).
needs_further_research(risk_variant_9p21_3,phenotype_effect).
needs_further_research(other_loci,phenotype_effect).
% s200: A more controversial link is that between Chlamydophila pneumoniae infection and atherosclerosis.
link(chlamydophila_pneumoniae_infection,atherosclerosis,controversial).
more_controversial(link_chlamydophila_atherosclerosis).
% s201: While Chlamydophila pneumoniae, an intracellular organism, has been demonstrated in atherosclerotic plaques, evidence is inconclusive regard
is_a(chlamydophila_pneumoniae,intracellular_organism).
demonstrated_in(chlamydophila_pneumoniae,atheromatous_plaque).
evidence(chlamydophila_pneumoniae,causative_factor_of_atherosclerosis,inconclusive).
% s202: Treatment with antibiotics in patients with proven atherosclerosis has not demonstrated a decreased risk of heart attacks or other coronary 
-decreases_risk(antibiotic_treatment,myocardial_infarction).
-decreases_risk(antibiotic_treatment,coronary_vascular_disease).
applies_to(antibiotic_treatment,proven_atherosclerosis_patients).
% s203: Myeloperoxidase (MPO) has been proposed to be involved in the development of CAD.
proposed_involved_in(myeloperoxidase,cad_development).
abbreviation(myeloperoxidase,mpo).
% s204: In a 2024 study, MPO serum levels in individuals with CAD did not differ significantly from those in controls, though MPO serum levels were 
study_year(mpo_serum_study,2024).
-differs_significantly(mpo_serum_level,cad_individuals,controls).
lower_on_average(mpo_serum_level,cad_individuals,controls,slightly).
% s205: In addition, MPO serum concentration showed no significant association with the extent of CAD.
-significant_association(mpo_serum_level,extent_of_cad).
% s206: Plant-based nutrition has been suggested as a way to reverse coronary artery disease, but strong evidence is still lacking for claims of pot
suggested_for(plant_based_nutrition,reverse_coronary_artery_disease).
evidence(plant_based_nutrition,potential_benefits,lacking_strong).
% s207: Several immunosuppressive drugs targeting the chronic inflammation in coronary artery disease have been tested.
has_many(immunosuppressive_drug,tested_drug,several).
targets(immunosuppressive_drug,chronic_inflammation).
tested_for(immunosuppressive_drug,coronary_artery_disease).
