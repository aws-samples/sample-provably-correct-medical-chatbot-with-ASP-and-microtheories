% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
commonly_known_as(diabetes_mellitus,diabetes).
characterized_by(diabetes_mellitus,blood_sugar,high).
duration(blood_sugar_elevation,sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
caused_by(diabetes_mellitus,cell_response_to_insulin,unresponsive).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus).
classic_symptom(diabetes_mellitus,polydipsia).
classic_symptom(diabetes_mellitus,polyuria).
classic_symptom(diabetes_mellitus,polyphagia).
classic_symptom(diabetes_mellitus,weight_loss).
classic_symptom(diabetes_mellitus,blurred_vision).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(cardiovascular_disease,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(diabetes_mellitus,health_complications,many).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
is_a(insulin_injection,insulin_replacement_therapy).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
{ manages(lifestyle_modification,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(resolution,gestational_diabetes,shortly).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(beta_cell_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- insulin_resistance.
-absorbed_by(glucose,cells) :- insulin_resistance.
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ cause_of(genetic_condition,diabetes_mellitus) }.
is_a(neonatal_diabetes,monogenic_diabetes).
is_a(mody,monogenic_diabetes).
{ cause_of(monogenic_diabetes,diabetes_mellitus) }.
{ cause_of(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ cause_of(certain_medication,diabetes_mellitus) }.
{ cause_of(certain_chemical,diabetes_mellitus) }.
example_of(glucocorticoid,certain_medication).
{ cause_of(organ_transplant_drug,diabetes_mellitus) }.
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people_worldwide(diabetes_mellitus,200,million,1990).
diagnosed_people_worldwide(diabetes_mellitus,828,million,2024).
trend(diagnosed_people_worldwide,diabetes_mellitus,increased_sharply).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
ratio_above(diabetes_patient,unaware_of_condition,1,2).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
higher_than(diagnosed_people_worldwide,projection_2045).
projection(diabetes_mellitus,adults,783,million,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
most_dramatic_increase(prevalence,low_middle_income_countries).
leading_cause_of_death(diabetes_mellitus,low_middle_income_countries,7).
% s17: Diabetes rates are similar in women and men.
similar(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_mellitus,760,billion_us_dollars,yearly).
estimated(global_expenditure).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(diabetes_mellitus,thirst,increased).
common_symptom(diabetes_mellitus,urination,frequent).
common_symptom(diabetes_mellitus,hunger,extreme).
common_symptom(diabetes_mellitus,weight_loss,unexplained).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_onset,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(patient,many_years) } :- has_condition(patient,type_2_diabetes).
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
production(ketone_body,diabetic_ketoacidosis,excessive).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
symptom(decreased_consciousness,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,diabetes_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
caused_by(dehydration,hyperglycemia,severe).
leads_to(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
recognized(complication_of(hypoglycemia,insulin_treatment)).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(sweating,hypoglycemia,mild).
symptom(trembling,hypoglycemia,mild).
symptom(palpitations,hypoglycemia,mild).
symptom(impaired_cognition,hypoglycemia,serious).
symptom(confusion,hypoglycemia,serious).
symptom(seizures,hypoglycemia,serious).
symptom(coma,hypoglycemia,serious).
{ symptom(death,hypoglycemia) }.
acute(hypoglycemia_presentation).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_threshold_for_symptoms) }.
{ -appears_before(mild_symptoms,cognitive_deterioration) } :- recurrent_hypoglycemia.
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
located_on(acanthosis_nigricans,skin).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
major_long_term_complication(diabetes_mellitus,blood_vessel_damage).
level(blood_vessel_damage,macrovascular).
level(blood_vessel_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(diabetes_mellitus,coronary_artery_disease,75,percent).
cause_of_death(coronary_artery_disease,diabetes_patient).
approximate(share_of_deaths).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(diabetes_mellitus,stroke).
macrovascular_morbidity(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
occurs_in(microvascular_disease,diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,optometrist,1,yearly).
recommended_visit(diabetes_patient,ophthalmologist,1,yearly).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_patients(diabetic_nephropathy,dialysis,united_states,above,50,percent).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(diabetic_neuropathy,sensory_loss).
manifestation(diabetic_neuropathy,neuropathic_pain).
manifestation(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation in diabetic neuropathy predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most c
predisposes_to(pain_sensation_loss,trauma).
occurs_in(pain_sensation_loss,diabetic_neuropathy).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
cause_of(diabetic_foot_problem,lower_limb_amputation).
non_traumatic(lower_limb_amputation).
most_common_cause(diabetic_foot_problem,lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,extensive_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
risk(diabetes_patient,gallstones,higher).
higher_than(risk_diabetes_patient_gallstones,risk_non_diabetic_gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
risk(diabetes_patient,cognitive_decline,greater).
rate_of_decline(diabetes_patient,greater).
risk(diabetic_individuals,cognitive_decline,greater).
risk_compared_to(diabetic_individuals,individuals_without_diabetes,cognitive_decline,greater).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk(dementia,earlier_diagnosis) :- diagnosed_early(diabetes_mellitus).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
especially(predisposes_to_falls,insulin_treated_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus,more_than_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type_diagnosed(type_1_diabetes,patients(below,20,years)).
-used(juvenile_onset_diabetes).
possible_onset(type_1_diabetes,adulthood).
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subclass(type_1_diabetes,immune_mediated).
subclass(type_1_diabetes,idiopathic).
cause(idiopathic,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
caused_by(beta_cell_loss,t_cell_autoimmune_attack) :- immune_mediated(type_1_diabetes).
leads_to(beta_cell_loss,insulin_deficiency) :- immune_mediated(type_1_diabetes).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_pattern(type_1_diabetes_patient,irregular) :- not -blood_sugar_pattern(type_1_diabetes_patient,irregular).
blood_sugar_pattern(type_1_diabetes_patient,unpredictable) :- not -blood_sugar_pattern(type_1_diabetes_patient,unpredictable).
caused_by(irregular_blood_sugar,insulin,very_low).
caused_by(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(hla_genotype,diabetes_mellitus).
influences_risk(multiple_genes,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggered_by(type_1_diabetes,viral_infection) } :- genetically_susceptible(person).
{ triggered_by(type_1_diabetes,diet) } :- genetically_susceptible(person).
is_a(viral_infection,environmental_factor).
is_a(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,viruses_trigger_diabetes).
applies_to(viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(diabetes_genes).
narrowed_down_by(diabetes_genes,gene_mutation_investigation).
related_to(gene_mutation,beta_cell_insulin_capability).
investigated_for(diabetes_genes,gene_mutation).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_risk(environmental_response_genes,diabetes_mellitus).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
insight_into(twin_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance(type_1_diabetes,monozygotic_twins),concordance(type_1_diabetes,dizygotic_twins)).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate(type_2_diabetes),sibling_rate(type_1_diabetes)).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_data,large_environmental_factor,type_2_diabetes).
indicates(twin_data,some_genetic_factor,type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,monozygotic_twins,50,percent).
approximate(concordance_rate).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk,type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
compared_with(lada,type_1_diabetes_in_children).
full_name(lada,latent_autoimmune_diabetes).
applies_to_age_group(latent_autoimmune_diabetes,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_because(type_1_5_diabetes,lada_onset_difference).
proportion(people,use_term_type_1_5_diabetes,some).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada_adults,type_2_diabetes) :- not -misdiagnosed_as(lada_adults,type_2_diabetes).
misdiagnosis_basis(lada_adults,age).
-misdiagnosis_basis(lada_adults,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada_adults,higher_than_type_1_diabetes).
higher_than(insulin_production(lada),insulin_production(type_1_diabetes)).
-sufficient(insulin_production(lada),healthy_blood_glucose).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involved(insulin_receptor,tissue_insulin_responsiveness_defect).
occurs_in(tissue_insulin_responsiveness_defect,type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,tissue_insulin_responsiveness_defect).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_diabetes).
cause(known_defect_diabetes,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_drug) }.
{ slowed_by(prediabetes_progression,glucose_production_reducer) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(lifestyle_factors,type_2_diabetes).
proportion(lifestyle_factors,important_for_type_2_diabetes,many).
lifestyle_factor(obesity).
lifestyle_factor(physical_inactivity).
lifestyle_factor(poor_diet).
lifestyle_factor(stress).
example_of(western_pattern_diet,poor_diet).
defined_by(obesity,body_mass_index,above,30).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with(excess_body_fat,t2d_chinese_japanese,30,percent).
associated_with(excess_body_fat,t2d_european_african,between,60,80,percent).
associated_with(excess_body_fat,t2d_pima_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fats,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice,diabetes_mellitus) }.
especially(excessive_white_rice,chinese_people).
especially(excessive_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increased_risk(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect(metabolic_abnormalities).
side_effect(dyslipidemia).
side_effect(weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
degree(inadequate_insulin_secretion,relative).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_testing(pregnant_women,gestational_diabetes).
testing_start(gestational_diabetes,between,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,increased_insulin_antagonist_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_range(women_with_gestational_diabetes,other_diabetes_after_pregnancy,5,10,percent).
other_form(women_with_gestational_diabetes,type_2_diabetes) :- not -other_form(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision).
degree(medical_supervision,careful).
duration(medical_supervision,pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
definition(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ result_in(red_blood_cell_destruction,high_blood_bilirubin) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in_severe_cases(perinatal_death,gestational_diabetes) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed(caesarean_section,macrosomia_injury_risk) }.
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
recommended_because(postpartum_interventions,higher_type_2_diabetes_risk).
risk_ratio(type_2_diabetes,gd_history_women,about,10).
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
due_to(mody,single_gene_mutations).
proportion(single_gene_mutations,cause_mody,several).
causes(single_gene_mutations,insulin_production_defects).
full_name(mody,maturity_onset_diabetes).
applies_to_age_group(maturity_onset_diabetes,young_people).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,main_types_of_diabetes).
share_of(mody,diabetes_mellitus,between,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_with(mody_age_at_presentation,specific_gene_defect).
varies_with(mody_severity,specific_gene_defect).
subtypes(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patients,ketonuria).
-develops(type_5_diabetes_patients,ketosis).
develops(type_1_diabetes_patients,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(malnutrition_related_diabetes_mellitus,icd_10).
identified_in_year(icd_10,1992).
icd_code(malnutrition_related_diabetes_mellitus,e12).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
insulin_levels(tissue_receptor_nonresponse_diabetes,normal).
separates_from(normal_insulin_levels,type_2_diabetes).
prevalence(tissue_receptor_nonresponse_diabetes,very_uncommon).
proportion(diabetes_cases,receptor_insulin_nonresponse,some).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,beta_cell_function_defects) }.
type(genetic_mutations,autosomal).
type(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action,diabetes_mellitus) }.
proportion(diabetes_cases,genetically_determined_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreas_damage).
example_of(cystic_fibrosis,extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolves_when_removed(diabetes_mellitus,hormone_excess) :- not -resolves_when_removed(diabetes_mellitus,hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(drugs_and_toxins,increase_insulin_resistance,some).
especially(glucocorticoids,increase_insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
definition(double_diabetes,type_1_diabetic_insulin_resistant).
hallmark(insulin_resistance,type_2_diabetes).
definition(double_diabetes,type_1_with_type_2_traits).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
termed(insulin_resistance_in_brain,type_3_diabetes).
caused_by(insulin_resistance_in_brain,alzheimers_disease).
proportion(researchers,use_term_type_3_diabetes,some).
proportion(researchers,reject_term_type_3_diabetes,some).
rejected_to_avoid(type_3_diabetes,confusion_with_other_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_resistance).
subject_of(age_related_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone(insulin,glucose_uptake_regulation).
regulates_uptake(insulin,glucose,most_cells).
especially(insulin,liver).
especially(insulin,adipose_tissue).
especially(insulin,muscle).
-regulates_uptake_directly(insulin,smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
applies_to(central_role,every_diabetes_form).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption).
glucose_source(body,glycogen_breakdown).
glucose_source(body,gluconeogenesis).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(glycogenolysis,glycogen_breakdown).
definition(gluconeogenesis,glucose_generation).
source_substrate(gluconeogenesis,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ stimulates(insulin,fat_cell_glucose_transport) }.
{ stimulates(insulin,muscle_cell_glucose_transport) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
found_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
occurs_after(rising_blood_glucose,eating) :- not -occurs_after(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
ratio(body_cells,insulin_using_cells,2,3).
used_to(insulin,absorb_glucose_for_fuel).
used_to(insulin,absorb_glucose_for_conversion).
used_to(insulin,absorb_glucose_for_storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
result_in(lower_blood_glucose,decreased_insulin_release).
source(insulin_release,beta_cells).
result_in(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen_breakdown,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
controlled_by(glycogen_breakdown,glucagon) :- not -controlled_by(glycogen_breakdown,glucagon).
hormone(glucagon).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- cell_response_to_insulin(poor).
-absorbed_properly(glucose,body_cells) :- insulin_state(defective).
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,muscles) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,liver) :- insulin_state(defective).
-stored_appropriately(glucose,muscles) :- insulin_state(defective).
synonym(insulin_resistance,cell_response_to_insulin).
response(cells,insulin,poor).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
net_effect(insulin_state(defective),blood_glucose_level,persistently_high).
net_effect(insufficient_insulin,blood_glucose_level,persistently_high).
net_effect(poorly_effective_insulin,blood_glucose_level,persistently_high).
net_effect(insufficient_insulin,protein_synthesis,poor).
net_effect(insufficient_insulin,metabolic_derangements,other).
net_effect(complete_insulin_deficiency,metabolic_acidosis,present).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidneys,glucose) :- blood_glucose(too_high); duration(long).
reached(kidneys,reabsorption_threshold) :- blood_glucose(too_high); duration(long).
passed_out(extra_glucose,urine) :- blood_glucose(too_high); duration(long).
synonym(glucose_in_urine,glycosuria).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,osmotic_pressure_of_urine).
inhibits(glycosuria,water_reabsorption_by_kidney).
result_in(glycosuria,polyuria).
synonym(increased_urine_production,polyuria).
result_in(glycosuria,fluid_loss).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_osmotically(lost_blood_volume,body_cells_water).
replaced_osmotically(lost_blood_volume,other_body_compartments).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
synonym(increased_thirst,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
synonym(excessive_food_intake,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_criterion).
criteria_count(diabetes_mellitus_diagnosis,1,any).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus) :- -present(unequivocal_high_blood_sugar).
confirmation_method(repeat_of_any_method,different_day).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_measurement,diabetes_mellitus).
reason_preferred(fasting_glucose_measurement,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_test).
reason_preferred(fasting_glucose_measurement,time_commitment).
time_commitment(glucose_tolerance_test,considerable).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose(at_least,7,mmol_per_l),diabetes_mellitus).
diagnostic_for(fasting_glucose(at_least,126,mg_per_dl),diabetes_mellitus).
required_measurements(diagnosis,diabetes_mellitus,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
fasting_glucose_range(impaired_fasting_glucose,who,"6.1","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,who,110,125,mg_per_dl).
considered_to_have(P,impaired_fasting_glucose) :- fasting_glucose(P,between,6,9,mmol_per_l); who_criteria(P).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance_criterion(plasma_glucose,at_least,"7.8",mmol_per_l).
impaired_glucose_tolerance_criterion(plasma_glucose,at_least,140,mg_per_dl).
impaired_glucose_tolerance_criterion(plasma_glucose,at_most,"11.1",mmol_per_l).
impaired_glucose_tolerance_criterion(plasma_glucose,at_most,200,mg_per_dl).
measured_after(plasma_glucose,2,hours).
oral_glucose_load(75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,progression_to_diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
fasting_glucose_range(impaired_fasting_glucose,ada,"5.6","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,ada,100,125,mg_per_dl).
uses_since_year(ada,impaired_fasting_glucose_range,2003).
different_from(ada_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,cardiovascular_risk).
better_than(glycated_hemoglobin,fasting_glucose,all_cause_mortality).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known(specific_preventive_measure,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes_onset,strong) }.
{ predictor(multiple_antibodies,type_1_diabetes_onset,strong) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
accounts_for(type_2_diabetes,diabetes_mellitus_cases,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevented_by(type_2_diabetes,maintaining_normal_body_weight).
prevented_by(type_2_diabetes,physical_activity).
prevented_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
physical_activity(higher,above,90,minutes,daily).
reduces_risk(physical_activity(above,90,minutes,daily),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_dietary_change(diet_rich_in_fiber).
effective_dietary_change(choosing_good_fats).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
effective_dietary_change(whole_grain_diet).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
recommended_because(smoking_cessation,tobacco_smoking_increased_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,sedentary_lifestyle).
modifiable_risk_factor(type_2_diabetes,tobacco_smoking).
relationship_similar(type_2_diabetes,modifiable_risk_factors,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(diabetes_determinants,reflect,social_economic_cultural_change).
driving_force(globalization).
driving_force(urbanization).
driving_force(population_aging).
driving_force(general_health_policy_environment).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(diabetes_comorbidities,medical_expenses,significant).
impact(diabetes_comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely(diabetes_patients,respiratory_infection)).
more_likely(diabetes_patients,respiratory_infection).
more_likely(diabetes_patients,urinary_tract_infection).
more_likely(diabetes_patients,skin_infection).
more_likely(diabetes_patients,atherosclerosis).
more_likely(diabetes_patients,hypertension).
more_likely(diabetes_patients,chronic_kidney_disease).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
prevalence_range(covid_19,diabetes_patients,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
recommended_because(adequate_glycemic_control,critical_to_managing_diabetes).
recommended_because(adequate_glycemic_control,prevents_or_postpones_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes_patient,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes,autoimmune_disorders,27,percent).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes_patient,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_management,-causing_low_blood_sugar).
-causes(diabetes_management,low_blood_sugar).
goal(diabetes_management,blood_sugar_near_normal).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
medication_type(insulin,appropriate_medications).
medication_type(oral_medications,appropriate_medications).
accomplished_with(blood_sugar_near_normal,dietary_changes) :- not -accomplished_with(blood_sugar_near_normal,dietary_changes).
accomplished_with(blood_sugar_near_normal,exercise) :- not -accomplished_with(blood_sugar_near_normal,exercise).
accomplished_with(blood_sugar_near_normal,weight_loss) :- not -accomplished_with(blood_sugar_near_normal,weight_loss).
accomplished_with(blood_sugar_near_normal,appropriate_medications) :- not -accomplished_with(blood_sugar_near_normal,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
reason_important(well_managed_blood_sugar,complications_less_common).
reason_important(well_managed_blood_sugar,complications_less_severe).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c,below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems).
{ accelerates(other_health_problems,negative_effects_of_diabetes) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(tobacco_smoking,negative_effects_of_diabetes) }.
{ accelerates(hypertension,negative_effects_of_diabetes) }.
{ accelerates(metabolic_syndrome,negative_effects_of_diabetes) }.
{ accelerates(obesity,negative_effects_of_diabetes) }.
{ accelerates(sedentary_lifestyle,negative_effects_of_diabetes) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
reduces_risk_by(specialized_footwear,relieving_foot_pressure).
used_to(specialized_footwear,reduce_ulcer_risk).
risk_of(diabetic_foot_ulcer,reduced_by_footwear).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,type_2_diabetes_self_management,severe_mental_illness).
insufficient_evidence(similar_results,type_2_diabetes_self_management,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,treatment_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(education,short_term_glucose_control).
goal(education,long_term_glucose_control).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
used_to(lifestyle_modification,control_blood_pressure).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ result_in(weight_loss,partial_remission) }.
{ prevents(weight_loss,prediabetes_progression) }.
progression(prediabetes,type_2_diabetes).
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports(evidence,single_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
demonstrated_most_evidence(ada,reducing_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,reducing_antiglycemic_medications_priority).
viable_approach(very_low_carbohydrate_diet,reducing_antiglycemic_medications_priority).
viable_approach(low_carbohydrate_diet,unmet_glycemic_targets).
viable_approach(very_low_carbohydrate_diet,unmet_glycemic_targets).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patient).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
year_of(cochrane_systematic_review,2020).
compared(cochrane_systematic_review,non_nutritive_sweeteners,sugar).
compared(cochrane_systematic_review,non_nutritive_sweeteners,placebo).
compared(cochrane_systematic_review,non_nutritive_sweeteners,tagatose).
type_of(tagatose,nutritive_low_calorie_sweetener).
result_unclear(cochrane_systematic_review,hba1c).
result_unclear(cochrane_systematic_review,body_weight).
result_unclear(cochrane_systematic_review,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_systematic_review_studies,very_low).
proportion(cochrane_systematic_review_studies,very_low,most).
-reported(cochrane_systematic_review_studies,diabetes_complications).
-reported(cochrane_systematic_review_studies,all_cause_mortality).
-reported(cochrane_systematic_review_studies,socioeconomic_effects).
-reported(cochrane_systematic_review_studies,quality_of_life).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,type_2_diabetes,pediatric_diabetes).
prevalence(type_2_diabetes,pediatric_diabetes,increasing).
accounts_for(type_2_diabetes,new_pediatric_diagnoses,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(type_2_diabetes,ethnicity).
risk_factor(type_2_diabetes,family_history).
risk_factor(type_2_diabetes,sedentary_lifestyle).
risk_factor(type_2_diabetes,unhealthy_diet).
risk_factor(type_2_diabetes,mother_with_gestational_diabetes).
risk_factor(type_2_diabetes,female_gender).
risk_factor(type_2_diabetes,obesity).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk(children_with_type_2_diabetes,complications).
complication(children_with_type_2_diabetes,insulin_resistance).
complication(children_with_type_2_diabetes,hyperglycemia).
complication(children_with_type_2_diabetes,polyuria).
complication(children_with_type_2_diabetes,ketosis).
complication(children_with_type_2_diabetes,dehydration).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_diabetes_complications).
needed_to_prevent(screening,long_term_diabetes_complications).
needed_to_prevent(treatment,long_term_diabetes_complications).
needed_to_prevent(education,long_term_diabetes_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,10,years) :- obese_child(C); not -screening_starts(type_2_diabetes,10,years).
screening_starts(type_2_diabetes,10,years) :- risk_factor_count(C,at_least,2); not -screening_starts(type_2_diabetes,10,years).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose,above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose,above,126,mg_per_dl).
requires(diagnostic_criterion,overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ assessment(differentiating_type_1_from_type_2,fasting_blood_insulin) }.
{ assessment(differentiating_type_1_from_type_2,c_peptide) }.
{ assessment(differentiating_type_1_from_type_2,autoantibodies) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2_diabetes,exercise,at_least,60,minutes,daily).
lifestyle_change(children_with_type_2_diabetes,reduced_screen_time).
lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg,daily).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose_above(children,250,mg_per_dl); hba1c_above(children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(child_diabetes_management,family_integration).
requires(child_diabetes_management,health_care_team_integration).
required_property(child_diabetes_management,committed).
required_property(child_diabetes_management,continuous).
purpose(child_diabetes_management,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(child_diabetes_management,pediatric_endocrinologist) }.
{ team_member(child_diabetes_management,diabetes_specialist_nurse) }.
{ team_member(child_diabetes_management,registered_dietitian) }.
{ team_member(child_diabetes_management,psychologist) }.
{ team_member(child_diabetes_management,social_worker) }.
{ team_member(child_diabetes_management,child_life_specialist) }.
{ team_member(child_diabetes_management,pediatric_diabetes_physician) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
purpose(informed_decisions,health_promoting_lifestyle_choices).
goal(health_care_team,empower,child).
goal(child_family,empower,child).
purpose_of_empowering(child,informed_decisions).
informed_decisions_about(child,lifestyle_choices).
lifestyle_choices_effect(lifestyle_choices,health_promoting).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowering_blood_glucose,most).
acts_by(diabetes_medication,lowering_blood_glucose).
mechanism(diabetes_medication,different).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control,fewer_complications,broad).
fewer_complications(people_with_diabetes,tight_glucose_control).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
defined_as(tight_glucose_control,blood_glucose,within_normal_range).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(older_people_with_diabetes,hypoglycemia,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
classes(anti_diabetic_medication,several).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideally_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
component(basal_bolus,long_acting_insulin).
component(basal_bolus,short_acting_insulin).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treats(oral_medication,type_2_diabetes) :- not -treats(oral_medication,type_2_diabetes).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
{ treats(insulin,type_2_diabetes) }.
{ treats(glp_1,type_2_diabetes) }.
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
first_line_treatment(metformin,type_2_diabetes) :- not -first_line_treatment(metformin,type_2_diabetes).
recommended_because(metformin,decreases_mortality).
evidence(decreases_mortality,metformin,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_storage,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_glucose(drug_group,type_2_diabetes) }.
proportion(other_drug_group,oral_medication,most).
proportion(other_drug_group,lowering_blood_glucose,several).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
group_includes(other_drug_group,sulfonylurea).
mechanism(sulfonylurea,increase_insulin_release).
group_includes(other_drug_group,acarbose).
mechanism(acarbose,decrease_intestinal_sugar_absorption).
group_includes(other_drug_group,sitagliptin).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
group_includes(other_drug_group,thiazolidinedione).
mechanism(thiazolidinedione,increase_insulin_sensitivity).
group_includes(other_drug_group,sglt2_inhibitor).
mechanism(sglt2_inhibitor,increase_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(insulin_in_type_2_diabetes,oral_medication).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treats(insulin,severe_type_2_diabetes) }.
dose_change(insulin,increase,gradually).
continued_until(insulin_increase,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
serious_complication(cardiovascular_disease,diabetes_mellitus).
blood_pressure_target(people_with_diabetes,below,140,90,mmhg).
proportion(international_guidelines,recommend_bp_target,many).
recommends_target(international_guidelines,blood_pressure,below,140,90,mmhg).
target_population(international_guidelines,people_with_diabetes).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence(lower_blood_pressure_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
finding(systematic_review_2016,potential_harm_blood_pressure_target(below,140,mmhg)).
identified_in_year(systematic_review_2016,2016).
-additional_benefit(blood_pressure_lowering(between,130,140,mmhg),people_with_diabetes).
identified_in_year(systematic_review_later,2019).
increased_risk(blood_pressure_lowering(between,130,140,mmhg),adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
identified_in_year(ada_recommendation,2015).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
recommends(ada_2015,renin_angiotensin_inhibitor,albuminuria_patients).
has_condition(albuminuria_patients,diabetes_mellitus).
has_condition(albuminuria_patients,albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_progression,end_stage_renal_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_to(aceis,arbs,cardiovascular_disease_prevention).
superior_to(aceis,aliskiren,cardiovascular_disease_prevention).
superior_to(aceis,arbs,preventing_cardiovascular_disease).
superior_to(aceis,aliskiren,preventing_cardiovascular_disease).
evidence_level(superior_to(aceis,arbs),some).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
source(similar_effect,more_recent_review).
similar_effect(aceis,arbs,major_cardiovascular_outcomes).
similar_effect(aceis,arbs,major_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-additional_benefit(aceis_arbs_combination,people_with_diabetes).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_for_cardiovascular_prevention,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,people_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada_2015,low_dose_aspirin,intermediate_risk_adults).
identified_in_year(ada_aspirin_recommendation,2015).
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
risk(cardiovascular_disease,10,years,between,5,10,percent).
reasonable(low_dose_aspirin,intermediate_risk_adults).
has_condition(intermediate_risk_adults,diabetes_mellitus).
risk(intermediate_risk_adults,cardiovascular_disease,10,years,between,5,10,percent).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_in(nice,england).
applies_in(nice,wales).
-recommended(aspirin,diabetes_without_cvd).
recommends_against(nice,aspirin,diabetes_without_cvd).
has_condition(diabetes_without_cvd,type_1_diabetes).
has_condition(diabetes_without_cvd,type_2_diabetes).
-has_condition(diabetes_without_cvd,confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
decreased(long_term_mortality,weight_loss_surgery).
proportion(obesity_t2d_patient,maintain_normal_glucose,many).
after(maintain_normal_glucose,weight_loss_surgery).
needs(obesity_t2d_patient,medication,little_or_none).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended(weight_loss_surgery,uncontrolled_patients).
unable_to_control(uncontrolled_patients,weight).
unable_to_control(uncontrolled_patients,blood_glucose).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
example_complication(end_stage_kidney_disease,type_1_diabetes).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_by(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
predisposes(diabetic_peripheral_neuropathy,peripheral_nerves,compression_at_narrowing_sites).
proportion(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
-attributable_to(dpn_symptoms,diabetic_peripheral_neuropathy).
theory(dpn_nerve_compression).
predisposes(diabetic_peripheral_neuropathy,peripheral_nerves,compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_score,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- health_system(general_practitioner_system).
example_of(united_kingdom,general_practitioner_system).
specialist_care_used_only_for(hospital_specialist,complications).
specialist_care_used_only_for(hospital_specialist,difficult_blood_glucose_control).
specialist_care_used_only_for(hospital_specialist,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioners,specialists,diabetes_mellitus).
approach(shared_diabetes_care,team).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_glucose_control,type_2_diabetes).
degree(improvement,slight).
evidence(social_prescribing_improves_glucose,shown).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_for_adults,computer_based_self_management).
purpose(tailored_responses,facilitate_self_management).
purpose(computer_based_self_management,collect_data).
purpose(computer_based_self_management,tailored_responses).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_self_management,effect_on_cholesterol).
-evidence(computer_based_self_management,effect_on_blood_pressure).
-evidence(computer_based_self_management,effect_on_behavioral_change).
-evidence(computer_based_self_management,effect_on_depression).
-evidence(computer_based_self_management,effect_on_weight).
-evidence(computer_based_self_management,effect_on_cognitive_outcomes).
-evidence(computer_based_self_management,effect_on_emotional_outcomes).
-evidence(computer_based_self_management,effect_on,health_quality_of_life).
-evidence(computer_based_self_management,effect_on,biological_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
people_with_diabetes(worldwide,2013,382000000).
people_with_diabetes(worldwide,1980,108000000).
higher_than(people_with_diabetes_2013,people_with_diabetes_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence(diabetes_mellitus,adults_1980,"4.7",percent).
adjusted_for(prevalence,age_structure).
nearly_double(prevalence_now,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_mellitus,90).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
equal_rate(diabetes_mellitus,women,men,roughly).
source(equal_rate,some_data).
male_excess(diabetes_mellitus,populations_high_type_2_incidence).
proportion(populations,male_excess_diabetes,many).
{ cause(sex_differences_insulin_sensitivity,male_excess_diabetes) }.
{ cause(obesity_consequences,male_excess_diabetes) }.
{ cause(regional_body_fat_deposition,male_excess_diabetes) }.
{ cause(high_blood_pressure,male_excess_diabetes) }.
{ cause(tobacco_smoking,male_excess_diabetes) }.
{ cause(alcohol_intake,male_excess_diabetes) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_in_year(diabetes_mellitus,2012,1500000).
estimated_by(deaths_in_year,who).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable_to(high_blood_glucose,2012,2200000).
deaths_attributable_to(cardiovascular_disease_and_complications,2012,2200000).
example_complication(kidney_failure,diabetes_mellitus).
leads_to(diabetes_complications,premature_death) :- not -leads_to(diabetes_complications,premature_death).
listed_as_underlying_cause(cardiovascular_disease,death_certificate) :- not -listed_as_underlying_cause(cardiovascular_disease,death_certificate).
-listed_as_underlying_cause(diabetes_mellitus,death_certificate).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths_in_year(diabetes_mellitus,2017,4000000).
estimated_by(deaths_in_year_2017,international_diabetes_federation).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,world).
more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,low_income_countries).
greatest_increase(diabetes_rates,middle_income_countries).
deaths_share(diabetic_deaths,low_income_countries,above,80,percent).
deaths_share(diabetic_deaths,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected(fastest_increase(diabetes_prevalence),asia).
expected(fastest_increase(diabetes_prevalence),africa).
{ most_people_with_diabetes_live_in(asia_and_africa,2030) }.
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
lifestyle_change(sedentary_lifestyle,increasing).
lifestyle_change(physical_demand_of_work,less).
lifestyle_change(global_nutrition_transition,present).
high_in(energy_dense_food,sugar) :- not -high_in(energy_dense_food,sugar).
high_in(energy_dense_food,saturated_fat) :- not -high_in(energy_dense_food,saturated_fat).
marked_by(global_nutrition_transition,increased_intake,energy_dense_food).
marked_by(global_nutrition_transition,increased_intake,nutrient_poor_food).
alias(energy_dense_food,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(global_diabetes_cases,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
identified_in_year(prevalence_measurement,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
mentions(egyptian_manuscript,diabetes_mellitus).
date_approx(egyptian_manuscript,1500,bce).
mentioned_in(egyptian_manuscript,urine_emptying_excessive).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
recommended_for(drink_recommendation,urine_emptying_excessive).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(apollonius_of_memphis,diabetes).
meaning(diabetes,to_pass_through).
identified_in_year(term_diabetes,230,bce).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
cases_seen(galen,2).
commented(galen,seen_only_two_cases).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ cause(diet_and_lifestyle,diabetes_considered_rare) }.
{ cause(advanced_stage_observation,diabetes_considered_rare) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_of_the_urine).
latin_name(diarrhea_of_the_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified(indian_physicians,diabetes_mellitus).
time_period(indian_physicians,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
hard_to_demonstrate(urine_sweetness,diabetes_mellitus).
expected(urine,saltish_more_than_sweet).
hypothesis(author,blood_dissolution,causes_urine_flow).
through(blood_dissolution,salt_combination).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-has_salt_taste(urine,diabetes_mellitus).
reason(urine_lacks_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
rebated_or_lost(sharpness,salts_of_different_kind,acid).
mingled_with(salts_of_different_kind,acid).
-salt_taste(urine,diabetes_mellitus_patient).
no_reason_to_wonder(urine_not_salt,diabetes_mellitus_patient).
explains(sharpness_lost_in_mingling,urine_not_salt).
evident_from(chemists_experiments,salt_acid_mingling).
rebated(sharpness,salt_acid_mingling).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_mellitus_patient,wonderful).
similar_taste(urine,sugar).
similar_taste(urine,honey).
cause_unknown(urine_sweetness,diabetes_mellitus).
difficulty(explaining_urine_sweetness,hard).
stated_by(thomas_willis,1684).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work(aretaeus_of_cappadocia,diabetes_mellitus).
detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
period(aretaeus_of_cappadocia,second_century_ce).
period(aretaeus_of_cappadocia,early_third_century_ce).
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(work_of_aretaeus,west,until_year,1552).
published_in_year(first_latin_edition,1552).
published_in(first_latin_edition,venice).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate(type_1_diabetes,type_2_diabetes).
identified_by(two_types_of_diabetes,sushruta).
identified_by(two_types_of_diabetes,charaka).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_range(two_types_of_diabetes,400,500,ce).
first_time(identification_of_two_types).
associated_with(one_type_of_diabetes,youth).
associated_with(other_type_of_diabetes,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
developed_in(effective_treatment,early_twentieth_century).
isolated_and_purified(frederick_banting,insulin).
isolated_and_purified(charles_best,insulin).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
isolated_in_year(insulin,1921).
purified_in_year(insulin,1922).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_of_insulin,development_of_nph).
long_acting(nph,insulin).
developed_in_decade(nph,1940).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
comes_from(diabetes,latin_diabetes).
comes_from(latin_diabetes,greek_diabetes).
literal_meaning(greek_diabetes,passer_through).
literal_meaning(greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes).
name_of(diabetes,diabetes_mellitus).
intended_meaning(diabetes,excessive_urine_discharge).
nationality(aretaeus_of_cappadocia,ancient_greek).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimately_comes_from(diabetes,diabainein).
meaning(diabainein,pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
form(diabetes,diabete).
recorded_in_year(diabete,1425).
source_type(diabete,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
comes_from(mellitus,classical_latin_mellitus).
meaning(mellitus,honey_sweetened).
meaning(mellitus,honey_sweet).
root(mellitus,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
language(mel,latin).
suffixed_with(mel,itus).
type(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes).
added_in_year(mellitus,1675).
designation_for(mellitus,diabetes_mellitus).
noticed(thomas_willis,urine_taste,honey_sweet).
taste(urine,diabetes_mellitus_patient,honey_sweet).
name_of(honey_sweet_urine,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
taste(urine,diabetes_insipidus_patient,tasteless).
noticed_before(honey_sweet_urine,ancient_greeks).
noticed_before(honey_sweet_urine,chinese).
noticed_before(honey_sweet_urine,egyptians).
noticed_before(honey_sweet_urine,indians).
noticed_prior(honey_sweet_urine,millennia).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
declaration(st_vincent_declaration,1989).
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care,diabetes_mellitus).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economy).
shown(diabetes_expenses,major_drain,health_resources).
shown(diabetes_expenses,major_drain,productivity_resources).
drain_on(diabetes_expenses,healthcare_systems).
drain_on(diabetes_expenses,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_national_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
purpose(national_diabetes_programmes,improve_treatment).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes,people_with_diabetes).
describes(diabetes_stigma,judgment,people_with_diabetes).
describes(diabetes_stigma,discrimination,people_with_diabetes).
describes(diabetes_stigma,prejudice,people_with_diabetes).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
particularly(type_2_diabetes,diabetes_stigma).
other_causal_factor(genetics,diabetes_mellitus).
other_causal_factor(social_determinants_of_health,diabetes_mellitus).
stems_from(diabetes_stigma,poor_lifestyle_idea) :- not -stems_from(diabetes_stigma,poor_lifestyle_idea).
stems_from(diabetes_stigma,unhealthy_food_idea) :- not -stems_from(diabetes_stigma,unhealthy_food_idea).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs(people_with_diabetes,themselves) }.
% s279: Often these cases of diabetes self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depres
associated_with(diabetes_self_stigma,diabetes_distress,higher) :- not -associated_with(diabetes_self_stigma,diabetes_distress,higher).
associated_with(diabetes_self_stigma,self_efficacy,lower) :- not -associated_with(diabetes_self_stigma,self_efficacy,lower).
associated_with(diabetes_self_stigma,depression_rate,higher) :- not -associated_with(diabetes_self_stigma,depression_rate,higher).
associated_with(diabetes_self_stigma,provider_patient_interaction,poorer) :- not -associated_with(diabetes_self_stigma,provider_patient_interaction,poorer).
% s280: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,between_countries,widely).
varies(diabetes_burden,within_countries,widely).
varies(access_to_care,between_countries,widely).
varies(access_to_care,within_countries,widely).
% s281: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
faster_rise(diabetes_prevalence,low_middle_income_countries,high_income_countries).
period_years(diabetes_prevalence_rise,1990,2022).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
not_taking_medication(adults(at_least,30,years),diabetes_mellitus,more_than_half).
year(not_taking_medication,2022).
treatment_coverage(low_middle_income_countries,lowest).
proportion(adults_with_diabetes,not_taking_medication,majority).
age_group(adults_with_diabetes,at_least,30,years).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
analysis(pooled_analysis,1108,population_based_studies).
especially(low_middle_income_countries,treatment_not_increased_enough).
gap_widened(treatment_coverage,women,56,78,percentage_points).
gap_widened(treatment_coverage,men,43,71,percentage_points).
gap_years(treatment_coverage,1990,2022).
gap_between(treatment_coverage,low_middle_income_countries,high_income_countries).
estimated(pooled_analysis,treatment_not_increased_enough,most_countries).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,2021).
availability(essential_diabetes_medicines,facilities_global,80,percent).
availability(essential_diabetes_medicines,low_income_facilities,50,percent).
availability(essential_diabetes_medicines,lower_middle_facilities,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults).
unaware_of_diabetes(adults(between,20,79,years),252,million).
year(unaware_estimate,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
develops_at_normal_bmi(south_asian_people,type_2_diabetes) :- not -develops_at_normal_bmi(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_of(british_pakistani,british_bangladeshi).
genetic_risk(high,insulin_deficiency).
genetic_risk(high,unfavourable_fat_distribution).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
lower_bmi(high_genetic_risk_group,3,kg_per_m2).
compared_to(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
documented_disparity(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,2018,2019).
higher_rates(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",report_diabetes).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",report_high_glucose).
prevalence(first_nations_adults,diabetes_mellitus,17,percent).
prevalence(first_nations_adults,high_blood_sugar,17,percent).
prevalence(non_indigenous_adults,diabetes_mellitus,"6.1",percent).
prevalence(non_indigenous_adults,high_blood_sugar,"6.1",percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,socioeconomic_disadvantage_higher_risk,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year_2011,23,studies).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk_range(socioeconomic_factors,"1.3","1.4").
limited(data,low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
less_consistent(socioeconomic_disadvantage,type_2_diabetes).
{ associated_with(lower_education,higher_prevalence,china) }.
unclear(income,prevalence,china).
unclear(occupation,prevalence,china).
noted_by(systematic_review,authors).
found_opposite_pattern(studies,rapidly_developing_countries).
proportion(rapidly_developing_countries,found_opposite_pattern,some).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
year(prevalence_comparison,2022).
prevalence(women,diabetes_mellitus,"13.9",percent).
prevalence(men,diabetes_mellitus,"14.3",percent).
similar(prevalence,women,men).
higher_prevalence(women,most_sub_saharan_africa).
higher_prevalence(women,latin_america_and_caribbean).
higher_treatment_coverage(women,latin_america_and_caribbean).
higher_treatment_coverage(men,most_sub_saharan_africa).
higher_prevalence(men,high_income_western).
proportion(high_income_western,higher_prevalence_men,most).
higher_treatment_coverage(women,high_income_western).
proportion(high_income_western,higher_coverage_women,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(review,2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease).
higher_relative_risk(women_with_type_2_diabetes,death).
higher_absolute_cardiovascular_mortality(men,women).
less_likely(women_with_type_2_diabetes,guideline_cardiovascular_risk_reduction).
particularly(younger_women,less_likely_reduction).
less_likely(younger_women,receive_guideline_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_ethnic_minorities,diabetes_mellitus).
higher_prevalence(racial_ethnic_minorities,non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance_of_type_2_diabetes(us_adults,40,percent).
chance_of_type_2_diabetes(hispanic_latino_adults,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
caused_by(lower_bmi_development,differences_in_visceral_fat).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
ratio(undiagnosed_cases_asian_american,cases,1,3).
ratio(undiagnosed_cases_nation,cases,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
twice_as_likely_unemployed(diabetes_patients_with_neuropathy,diabetes_patients_without_neuropathy).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
higher_than(er_visit_rate_low,er_visit_rate_high).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_er_visits_uninsured(united_states,2010,"9.4",percent).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
more_likely_housebound(women,3,times).
caused_by(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seeks_more_medical_help(women_with_diabetes,men).
receives_less_help(women_with_diabetes,matched_men).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(diabetes_types_beyond_two).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
purpose(sugar_diabetes,differentiate_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
tolerance(birds,elevated_blood_glucose,unusually_high).
-develops(birds,diabetes_mellitus) :- tolerance(birds,elevated_blood_glucose,unusually_high).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
ratio_likelihood(female_dogs,male_dogs,2,1,diabetes_mellitus).
according_to(some_sources,more_prone(male_cats,female_cats,diabetes_mellitus)).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(all_breeds,diabetes_mellitus) }.
species(dogs).
species(cats).
particularly_likely(miniature_poodles,diabetes_mellitus).
proportion(small_dog_breeds,likelihood_of_diabetes,some).
likelihood(small_dog_breeds,diabetes_mellitus,particularly_high).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similarity(feline_diabetes,type_2_diabetes,strikingly_similar).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other breeds.
higher_risk(burmese,diabetes_mellitus,other_cat_breeds).
higher_risk(russian_blue,diabetes_mellitus,other_cat_breeds).
higher_risk(abyssinian,diabetes_mellitus,other_cat_breeds).
higher_risk(norwegian_forest_cat,diabetes_mellitus,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus,other_cats).
% s326: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_related_to(diabetes_mellitus,fluid_loss) }.
{ symptom_related_to(diabetes_mellitus,polyuria) }.
{ course(diabetes_mellitus,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complication_of(long_term_complications,diabetes_mellitus).
recognized_in(long_term_complications,humans).
frequency(long_term_complications,animals,much_rarer).
rarer_than(long_term_complication(animals),long_term_complication(humans)).
rarer_in(long_term_complications,animals,humans).
degree(rarer_in,long_term_complications,much).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles(animals),treatment_principles(humans)).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar_to(emergency_management(animals),emergency_management(humans)).
emergency_of(ketoacidosis,diabetes_mellitus).
