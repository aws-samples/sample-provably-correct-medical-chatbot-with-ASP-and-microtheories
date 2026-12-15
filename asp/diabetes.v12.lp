% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,common,most).
characterized_by(diabetes_mellitus,blood_sugar,high).
duration(blood_sugar_elevation,sustained,state).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
due_to(diabetes_mellitus,insulin_production_by_pancreas,reduced).
due_to(diabetes_mellitus,cell_responsiveness_to_insulin,reduced).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
meaning(polydipsia,thirst,excessive).
meaning(polyuria,urination,excessive).
meaning(polyphagia,hunger,excessive).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ leads_to(diabetes_mellitus,health_complications) } :- untreated(diabetes_mellitus).
proportion(health_complication,diabetes_mellitus,many).
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
administered_by(insulin_replacement_therapy,injection).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
{ manages(lifestyle_modification,type_2_diabetes) }.
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
form_of(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolved_after(gestational_diabetes,delivery) :- not -resolved_after(gestational_diabetes,delivery).
timing(resolves_after,gestational_diabetes,shortly).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(immune_system_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- occurs_when(type_2_diabetes,insulin_resistance).
-absorbed_by(glucose,cell) :- occurs_when(type_2_diabetes,insulin_resistance).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ caused_by(diabetes_mellitus,genetic_condition) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
{ caused_by(diabetes_mellitus,pancreatic_disease) }.
example_of(pancreatitis,pancreatic_disease).
{ caused_by(diabetes_mellitus,certain_medication) }.
{ caused_by(diabetes_mellitus,certain_chemical) }.
example_of(glucocorticoid,certain_medication).
example_of(post_transplant_drug,certain_medication).
used_after(post_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
increased_sharply(diagnosed_people,diabetes_mellitus,recent_decades).
diagnosed_count(diabetes_mellitus,world,1990,200,million).
diagnosed_count(diabetes_mellitus,world,2024,828,million).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2,million).
proportion(diabetes_patient,unaware_of_condition,majority).
more_than_percent(diabetes_patient,unaware_of_condition,50).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
more_than_percent(type_2_diabetes,diabetes_cases,95).
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds(diagnosed_count_2024,projection_2045).
projection(diabetes_mellitus,adults,2045,783,million).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
most_dramatic_increase(diabetes_mellitus,low_middle_income_nations).
leading_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
-differs(diabetes_rate,women,men).
similar(diabetes_rate,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure_per_year(diabetes_healthcare,global,760,billion_usd).
estimated(expenditure_per_year,diabetes_healthcare).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(thirst_increased,diabetes_mellitus).
common_symptom(urination_frequent,diabetes_mellitus).
common_symptom(hunger_extreme,diabetes_mellitus).
common_symptom(weight_loss_unexplained,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue,diabetes_mellitus).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_presentation,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for_years(type_2_diabetes_patient) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
medical_emergency(diabetic_ketoacidosis).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(type_2_diabetes,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
causes(ketone_body_production,diabetic_ketoacidosis_signs).
ketone_body_production(diabetic_ketoacidosis,excessive).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
meaning(kussmaul_breathing,breathing,deep).
symptom(consciousness,diabetic_ketoacidosis,decreased) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
emergency_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia,severe).
results_in(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
recognized_complication(hypoglycemia,insulin_treatment).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia,mild) }.
{ symptom(trembling,hypoglycemia,mild) }.
{ symptom(palpitations,hypoglycemia,mild) }.
{ symptom(impaired_cognition,hypoglycemia,serious) }.
{ symptom(confusion,hypoglycemia,serious) }.
{ symptom(seizures,hypoglycemia,serious) }.
{ symptom(coma,hypoglycemia,serious) }.
{ symptom(death,hypoglycemia,serious) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers(recurrent_hypoglycemia,glycemic_symptom_threshold) }.
{ absent_before_cognitive_deterioration(mild_symptoms) } :- lowers(recurrent_hypoglycemia,glycemic_symptom_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
major(long_term_complication,diabetes_mellitus).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
percent_of_deaths_due_to(diabetes_patient,coronary_artery_disease,75).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_frequency(diabetes_patient,eye_exam,1,per_year).
visits(diabetes_patient,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
percent_of_dialysis_patients(diabetic_nephropathy,united_states,50,over).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifests_as(diabetic_neuropathy,sensory_loss).
manifests_as(diabetic_neuropathy,neuropathic_pain).
manifests_as(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,extensive_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patient,gallstones).
higher_than(risk_diabetes_patient,risk_non_diabetic).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
higher_risk(diabetes_patient,cognitive_decline).
higher_rate(diabetes_patient,cognitive_decline).
higher_than(decline_rate_diabetes_patient,decline_rate_non_diabetic).
shown_by(link,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk(dementia,earlier_diagnosis).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
higher_risk(insulin_treated_elderly,falls) :- not -higher_risk(insulin_treated_elderly,falls).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
more_variable(diabetes_mellitus,previously_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
percent_range(type_1_diabetes,diabetes_cases,5,10).
most_common_type(type_1_diabetes,diabetes_patient_under_20).
-used(juvenile_onset_diabetes).
{ onset_in_adulthood(type_1_diabetes) }.
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subtype(immune_mediated,type_1_diabetes).
subtype(idiopathic,type_1_diabetes).
cause(idiopathic,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_level(type_1_diabetes_patient,irregular) :- not -blood_sugar_level(type_1_diabetes_patient,irregular).
blood_sugar_level(type_1_diabetes_patient,unpredictable) :- not -blood_sugar_level(type_1_diabetes_patient,unpredictable).
due_to(irregular_blood_sugar,insulin,very_low).
due_to(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes,diabetes_mellitus).
narrowed_by(genes,gene_mutation_study).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_genes,genetic_risk).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate_type_2,sibling_rate_type_1).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(sibling_rate_type_2,large_environmental_factor_type_2).
indicates(twin_results_type_1,some_genetic_factor_type_1).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,identical_twins,50,percent).
approximate(concordance_rate,50).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk_type_1).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
comparison_basis(lada,type_1_diabetes_in_children).
slower_onset_than(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(lada,type_1_5_diabetes).
proportion(people,use_term_type_1_5_diabetes,some).
used_because(type_1_5_diabetes,slower_onset_than_children).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1_diabetes).
-sufficient_insulin_production(lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
insulin_secretion(type_2_diabetes,relatively_reduced).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
prevalence(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
component_of(impaired_fasting_glucose,prediabetes).
component_of(impaired_glucose_tolerance,prediabetes).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ reversed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ slowed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ slowed_by(progression_prediabetes_to_type_2,glucose_production_reducing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,glucose_production_reducing_medication) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor(obesity,type_2_diabetes).
risk_factor(physical_inactivity,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
risk_factor(stress,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
defined_by(obesity,body_mass_index_above,30).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
percentage_of_cases_with_excess_body_fat(type_2_diabetes,chinese_and_japanese_descent,30,30,percent).
percentage_of_cases_with_excess_body_fat(type_2_diabetes,european_and_african_descent,60,80,percent).
percentage_of_cases_with_excess_body_fat(type_2_diabetes,pima_indians,100,100,percent).
percentage_of_cases_with_excess_body_fat(type_2_diabetes,pacific_islanders,100,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excessive_white_rice_eating,diabetes_mellitus) }.
higher_risk_effect(excessive_white_rice_eating,chinese_people) :- not -higher_risk_effect(excessive_white_rice_eating,chinese_people).
higher_risk_effect(excessive_white_rice_eating,japanese_people) :- not -higher_risk_effect(excessive_white_rice_eating,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes).
increase_in_likelihood(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_medication_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect_of(metabolic_abnormalities,antipsychotic_medication).
side_effect_of(dyslipidemia,antipsychotic_medication).
side_effect_of(weight_gain,antipsychotic_medication).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ transient(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_test(pregnant_women,gestational_diabetes).
recommended_test_timing(gestational_diabetes,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,increased_insulin_antagonist_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision).
duration_of_supervision(gestational_diabetes,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
proportion(gestational_diabetes_patients,require_insulin,some).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
synonym(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ result_of(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
caused_by(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_for(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_for(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_associated_with_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
caused_by(mody,single_gene_mutations).
proportion(single_gene_mutations,cause_mody,several).
causes(single_gene_mutations,insulin_production_defects).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,main_diabetes_types).
percentage_of_cases(mody,diabetes_mellitus,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses_about_nature).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
caused_by(mody,defective_gene).
varies_by(mody,age_at_presentation,specific_gene_defect).
varies_by(mody,severity,specific_gene_defect).
subtype_count_at_least(mody,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patients,ketonuria).
-develops(type_5_diabetes_patients,ketosis).
differs_from(type_5_diabetes,type_1_diabetes).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_entity(malnutrition_related_diabetes_mellitus,e12).
icd_10_year(malnutrition_related_diabetes_mellitus,1992).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
reason_for_deprecation(malnutrition_related_diabetes_mellitus,current_taxonomy_introduced).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
insulin_levels(tissue_receptor_nonresponse_diabetes,normal).
separates_from(normal_insulin_levels,type_2_diabetes).
rare(tissue_receptor_nonresponse_diabetes).
frequency(tissue_receptor_nonresponse_diabetes,very_uncommon).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,beta_cell_function_defects) }.
type_of(autosomal_mutations,genetic_mutations).
type_of(mitochondrial_mutations,genetic_mutations).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
proportion(abnormal_insulin_action_cases,genetically_determined,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreatic_damage_disease,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage_disease).
example_of(cystic_fibrosis,extensive_pancreatic_damage_disease).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
resolved_after(diabetes_mellitus,hormone_excess_removal) :- not -resolved_after(diabetes_mellitus,hormone_excess_removal).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(toxins,increase_insulin_resistance,some).
increases_insulin_resistance(glucocorticoids) :- not -increases_insulin_resistance(glucocorticoids).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
proportion(researchers,use_term_type_3_diabetes,some).
proportion(researchers,reject_term_type_3_diabetes,some).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used_in(type_3_diabetes,human_health_care).
-commonly_used_in(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood).
regulates_uptake_in(insulin,liver).
regulates_uptake_in(insulin,adipose_tissue).
regulates_uptake_in(insulin,muscle).
-regulates_uptake_in(insulin,smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
source_count(glucose,3).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(glycogenolysis,breakdown_of_glycogen).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
follows(rising_blood_glucose,eating) :- not -follows(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_to(glucose_absorption,fuel).
used_to(glucose_absorption,conversion_to_other_molecules).
used_to(glucose_absorption,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release).
source_of(beta_cells,insulin_release).
release_change(insulin,beta_cells,decreased) :- blood_glucose(body,lower).
breakdown(glycogen,glucose) :- blood_glucose(body,lower).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controls(glucagon,glycogen_breakdown_process).
proportion(glycogen_breakdown_process,controlled_by_glucagon,most).
hormone(glucagon).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
glucose_absorption(body_cells,not_proper) :- insulin_amount(body,insufficient).
glucose_absorption(body_cells,not_proper) :- response_to_insulin(cells,poor).
glucose_absorption(body_cells,not_proper) :- insulin_state(body,defective).
glucose_storage(liver_and_muscles,not_appropriate) :- insulin_amount(body,insufficient).
glucose_storage(liver_and_muscles,not_appropriate) :- response_to_insulin(cells,poor).
glucose_storage(liver_and_muscles,not_appropriate) :- insulin_state(body,defective).
synonym(poor_response_to_insulin,insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insulin_deficiency_or_resistance,blood_glucose,persistently_high).
net_effect(insulin_deficiency_or_resistance,protein_synthesis,poor).
net_effect(insulin_deficiency_or_resistance,metabolic_derangements,other).
example_of(metabolic_acidosis,metabolic_derangements).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
cannot_absorb_all_glucose(kidneys) :- blood_glucose_duration(blood,too_much,long).
reached(kidneys,reabsorption_threshold) :- blood_glucose_duration(blood,too_much,long).
passed_out_through(extra_glucose,urine) :- blood_glucose_duration(blood,too_much,long).
name_of(glycosuria,glucose_in_urine).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_urinary_glucose,urine_osmotic_pressure).
inhibits(extra_urinary_glucose,water_reabsorption_by_kidney).
results_in(extra_urinary_glucose,polyuria).
results_in(extra_urinary_glucose,fluid_loss_increase).
synonym(polyuria,increased_urine_production).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,water_in_body_cells,osmotic).
replaced_from(lost_blood_volume,other_body_compartments,osmotic).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
synonym(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(appetite_stimulation,polyphagia).
synonym(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- absent(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose,diabetes_mellitus).
preferable_because(fasting_glucose,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements,diabetes_mellitus).
fasting_glucose_at_or_above(diabetes_mellitus,7,"0",mmol_per_l).
fasting_glucose_at_or_above(diabetes_mellitus,126,mg_per_dl).
number_of_measurements(diabetes_mellitus,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
fasting_glucose_range(impaired_fasting_glucose,who,"6.1","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,who,110,125,mg_per_dl).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
plasma_glucose_at_or_above(impaired_glucose_tolerance,"7.8",mmol_per_l).
plasma_glucose_at_or_above(impaired_glucose_tolerance,140,mg_per_dl).
plasma_glucose_not_over(impaired_glucose_tolerance,"11.1",mmol_per_l).
plasma_glucose_not_over(impaired_glucose_tolerance,200,mg_per_dl).
measured_after(impaired_glucose_tolerance,2,hours).
glucose_load(impaired_glucose_tolerance,75,grams_oral).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
healthy_dietary_pattern(impaired_fasting_glucose).
healthy_dietary_pattern(impaired_glucose_tolerance).
risk_factor(impaired_glucose_tolerance,diabetes_mellitus,major).
risk_factor(impaired_glucose_tolerance,cardiovascular_disease,major).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
fasting_glucose_range(impaired_fasting_glucose,ada,"5.6","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,ada,100,125,mg_per_dl).
uses_since_year(ada,impaired_fasting_glucose_range,2003).
differs_slightly(ada_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than_for_risk(glycated_hemoglobin,fasting_glucose,cardiovascular_disease).
better_than_for_risk(glycated_hemoglobin,fasting_glucose,death_any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes,strong) }.
{ predictor(multiple_antibodies,type_1_diabetes,strong) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
percentage_range(type_2_diabetes,all_diabetes_cases_worldwide,85,90).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevented_by(type_2_diabetes,normal_body_weight).
prevented_by(type_2_diabetes,physical_activity).
prevented_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_high,diabetes_mellitus,28,percent).
physical_activity_above(high,90,minutes_per_day).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_dietary_change(diabetes_mellitus,diet_rich_in_fiber).
effective_dietary_change(diabetes_mellitus,good_fats).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
helps_prevent(limiting_sugary_beverages,diabetes_mellitus).
helps_prevent(less_red_meat,diabetes_mellitus).
helps_prevent(less_saturated_fat,diabetes_mellitus).
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,diabetes_mellitus,increased).
associated_with(tobacco_smoking,diabetes_complications,increased).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,tobacco_smoking_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
similar_relationship_in_regions(type_2_diabetes,modifiable_risk_factors,all).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(diabetes_determinants,reflect_social_change_forces).
driving_force(globalization).
driving_force(urbanization).
driving_force(population_aging).
driving_force(general_health_policy_environment).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact_on(comorbidities,medical_expenses,significant).
impact_on(comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
more_likely(diabetes_patients,respiratory_infection).
more_likely(diabetes_patients,urinary_tract_infection).
more_likely(diabetes_patients,skin_infection).
more_likely(diabetes_patients,atherosclerosis).
more_likely(diabetes_patients,hypertension).
more_likely(diabetes_patients,chronic_kidney_disease).
increases_risk(diabetes_patients,infection).
increases_risk(diabetes_patients,complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
prevalence_range(covid_19,diabetes_patients,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
critical_for(adequate_glycemic_control,diabetes_management).
prevents_or_postpones(adequate_glycemic_control,diabetes_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes_patients,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes_registry,27,percent,other_autoimmune_disorders).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes_patients,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
-causes(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_by(blood_sugar_near_normal,dietary_changes) :- not -accomplished_by(blood_sugar_near_normal,dietary_changes).
accomplished_by(blood_sugar_near_normal,exercise) :- not -accomplished_by(blood_sugar_near_normal,exercise).
accomplished_by(blood_sugar_near_normal,weight_loss) :- not -accomplished_by(blood_sugar_near_normal,weight_loss).
accomplished_by(blood_sugar_near_normal,appropriate_medications) :- not -accomplished_by(blood_sugar_near_normal,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
complications(well_managed_blood_sugar,less_common).
complications(well_managed_blood_sugar,less_severe).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c_below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems).
{ accelerates_effects(other_health_problems,diabetes_mellitus) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates_effects(smoking,diabetes_mellitus) }.
{ accelerates_effects(high_blood_pressure,diabetes_mellitus) }.
{ accelerates_effects(metabolic_syndrome,diabetes_mellitus) }.
{ accelerates_effects(obesity,diabetes_mellitus) }.
{ accelerates_effects(lack_of_exercise,diabetes_mellitus) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
works_by(specialized_footwear,relieving_foot_pressure).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(self_management_efficacy,type_2_diabetes,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
used_to(diabetes_education,keep_blood_glucose_acceptable).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ prevents(weight_loss,progression_prediabetes_to_type_2) }.
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
healthy_dietary_pattern(mediterranean_diet).
healthy_dietary_pattern(low_carbohydrate_diet).
healthy_dietary_pattern(dash_diet).
-evidence_supports_one_pattern_over_others(healthy_dietary_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
most_evidence_for(ada,reducing_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,reducing_antiglycemic_medication_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(any_weight_loss_diet,overweight_type_2_diabetes_patients).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
nutritive_low_calorie_sweetener(tagatose).
results_unclear(cochrane_review_2020,hba1c).
results_unclear(cochrane_review_2020,body_weight).
results_unclear(cochrane_review_2020,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
share_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increases_risk(children_with_type_2,complications).
complication(insulin_resistance,children_with_type_2).
complication(hyperglycemia,children_with_type_2).
complication(polyuria,children_with_type_2).
complication(ketosis,children_with_type_2).
complication(dehydration,children_with_type_2).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_diabetes_complications).
needed_to_prevent(screening,long_term_diabetes_complications).
needed_to_prevent(treatment,long_term_diabetes_complications).
needed_to_prevent(education,long_term_diabetes_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts_at_age(type_2_diabetes,10,years) :- not -screening_starts_at_age(type_2_diabetes,10,years).
screening_group(obese_children).
risk_factors_at_least(screening_group,2).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose_above,126,mg_per_dl).
applies_to(fasting_glucose_criterion,children_with_overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates_by(type_1_from_type_2,fasting_blood_insulin) }.
{ differentiates_by(type_1_from_type_2,c_peptide) }.
{ differentiates_by(type_1_from_type_2,autoantibodies) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended(children_with_type_2,healthy_lifestyle).
recommended(children_with_type_2,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2,daily_exercise).
exercise_duration(children_with_type_2,60,minutes_at_least).
lifestyle_change(children_with_type_2,reduced_screen_time).
lifestyle_change(children_with_type_2,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose_per_day(metformin,500,mg).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children_with_type_2).
blood_glucose_above(children_insulin_use,250,mg_per_dl).
hba1c_above(children_insulin_use,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
commitment(diabetes_management_children,continuous).
used_to(family_and_team_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(pediatric_diabetes_management,pediatric_endocrinologist) }.
{ team_member(pediatric_diabetes_management,diabetes_specialist_nurse) }.
{ team_member(pediatric_diabetes_management,registered_dietitian) }.
{ team_member(pediatric_diabetes_management,psychologist) }.
{ team_member(pediatric_diabetes_management,social_worker) }.
{ team_member(pediatric_diabetes_management,child_life_specialist) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal(health_care_team,empower(child,informed_decisions)).
goal(child_family,empower(child,informed_decisions)).
empowers(health_care_team,child).
empowers(child_family,child).
lifestyle_choices(child,health_promoting).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
mechanism(diabetes_medication,lowering_blood_sugar,different).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control,fewer_complications,broad).
definition(tight_glucose_control,glucose_levels,within_normal_range).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ hypoglycemia_risk(older_people_with_diabetes,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
requires_eventually(type_2_diabetes_patient,insulin).
requires_eventually(type_2_diabetes_patient,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,decreases_mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
form(other_drug_groups,oral,mainly).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
includes(other_drug_groups,sulfonylureas).
includes(other_drug_groups,acarbose).
includes(other_drug_groups,sitagliptin).
includes(other_drug_groups,thiazolidinedione).
includes(other_drug_groups,sglt2_inhibitors).
increases(sulfonylureas,insulin_release).
decreases(acarbose,sugar_absorption_from_intestines).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretins).
example_of(glp_1,incretins).
example_of(gip,incretins).
increases(thiazolidinedione,insulin_sensitivity).
increases(sglt2_inhibitors,urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued(oral_medication,type_2_diabetes_with_insulin).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,some).
increased_gradually(insulin,until_glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
proportion(international_guidelines,recommend_bp_target_below_140_90,many).
blood_pressure_target_below(people_with_diabetes,140,90,mmhg).
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence(lower_blood_pressure_targets,diabetes_mellitus,limited).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,bp_target_below_140).
discovered_in_year(systematic_review_2016,2016).
-found(systematic_review_2019,additional_benefit,bp_lowering_130_to_140).
discovered_in_year(systematic_review_2019,2019).
found(systematic_review_2019,increased_risk,adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
discovered_in_year(ada_2015,2015).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_for(aceis,arbs,preventing_cardiovascular_disease).
superior_for(aceis,aliskiren,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
found(recent_review,similar_effects_aceis_arbs,cardiovascular_and_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-evidence(combining_aceis_arbs,additional_benefit).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by_some(aspirin,people_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_in(nice,england_and_wales).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_and_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_and_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
decreases(weight_loss_surgery,long_term_mortality).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk_below(weight_loss_surgery,1,percent).
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,weight_loss_surgery_appropriateness).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
example_complication(end_stage_kidney_disease,type_1_diabetes).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompressions) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn,predisposes_nerves_to_compression).
theory(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
-attributable_to(majority_dpn_symptoms,dpn_itself).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals,mainly) } :- general_practitioner_system_country(united_kingdom).
example_of(united_kingdom,general_practitioner_system_country).
used_only_in(hospital_specialist_care,complications).
used_only_in(hospital_specialist_care,difficult_blood_sugar_control).
used_only_in(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioners,specialists,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
evidence(social_prescribing,improves_blood_sugar_control,shown).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
target_group(educational_technology,adults_with_type_2_diabetes).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_interventions,effect_on_cholesterol).
-evidence(computer_based_interventions,effect_on_blood_pressure).
-evidence(computer_based_interventions,effect_on_behavioral_change).
-evidence(computer_based_interventions,effect_on_depression).
-evidence(computer_based_interventions,effect_on_weight).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
cases_in_year(diabetes_mellitus,world,2013,382000000).
cases_in_year(diabetes_mellitus,world,1980,108000000).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_in_year(diabetes_mellitus,adults,1980,"4.7",percent).
nearly_double(prevalence_2013,prevalence_1980).
adjusted_for(prevalence,age_structure).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
prevalence(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rate_women,diabetes_rate_men).
{ caused_by(male_excess_diabetes,sex_differences_insulin_sensitivity) }.
{ caused_by(male_excess_diabetes,obesity_consequences) }.
{ caused_by(male_excess_diabetes,regional_body_fat_deposition) }.
{ caused_by(male_excess_diabetes,high_blood_pressure) }.
{ caused_by(male_excess_diabetes,tobacco_smoking) }.
{ caused_by(male_excess_diabetes,alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,diabetes_deaths,1500000,2012).
rank_cause_of_death(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
premature_death(cardiovascular_disease_complications) :- not -premature_death(cardiovascular_disease_complications).
listed_as_underlying_cause(cardiovascular_disease_complications,death_certificates) :- not -listed_as_underlying_cause(cardiovascular_disease_complications,death_certificates).
example_complication(kidney_failure,diabetes_mellitus).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,diabetes_deaths,4000000,2017).
method(idf_estimate,modeling).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,world).
more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase(diabetes_prevalence,asia).
expected_fastest_increase(diabetes_prevalence,africa).
location_of_most_patients_2030(asia_and_africa) :- not -location_of_most_patients_2030(asia_and_africa).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
lifestyle_change(sedentary_lifestyle,increasing).
lifestyle_change(physical_demand_of_work,less).
lifestyle_change(global_nutrition_transition,present).
high_in(western_style_diet,sugar) :- not -high_in(western_style_diet,sugar).
high_in(western_style_diet,saturated_fat) :- not -high_in(western_style_diet,saturated_fat).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_percent(diabetes_cases,48,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence_in_year(prediabetes,us_adults,2020,38,percent).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
among_first_described(diabetes_mellitus).
date_bce(egyptian_manuscript,1500).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,drink_recommendation).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_by(term_diabetes,apollonius_of_memphis).
date_bce(term_diabetes,230).
literal_meaning(term_diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
rarity(diabetes_mellitus,roman_empire,rare).
cases_seen(galen,2).
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ caused_by(rarity_in_roman_empire,diet_and_lifestyle) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_of_the_urine).
alternative_name(diarrhea_urinosa,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes_mellitus).
time_period(indian_physicians,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
literal_meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(urine_sweetness,diabetes_mellitus).
expected(urine_in_diabetes,saltish,more_than_sweet).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-taste(urine,salt).
reason(urine_lacks_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(salts_mingled_with_acid,chymists_experiments).
mingled_with(salts_different_kind,acid).
example_of(fixed,salts_different_kind).
example_of(volatile,salts_different_kind).
rebated_or_lost(sharpness,salts_different_kind,mingled_with_acid).
rebated_or_lost(sharpness,acid,mingled_with_salts).
-salt_taste(urine,diabetes_mellitus).
no_reason_to_wonder(urine_not_salt,diabetes_mellitus).
reason_because(urine_not_salt,sharpness_lost_by_mingling).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
sweetness(urine,diabetes_mellitus,wonderful).
similar_to(urine_sweetness,sugar).
similar_to(urine_sweetness,honey).
difficult_to_explain(urine_sweetness,diabetes_mellitus).
% s258: "—Thomas Willis (1684).
attributed_to(quotation,thomas_willis).
year_of_work(thomas_willis,1684).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
period(aretaeus_of_cappadocia,second_century_ce).
period(aretaeus_of_cappadocia,early_third_century_ce).
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(diabetes_mellitus,moisture,aretaeus_of_cappadocia).
attributed_to(diabetes_mellitus,coldness,aretaeus_of_cappadocia).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_work,west).
until_year(unknown_in_west,1552).
first_latin_edition_published(aretaeus_work,venice,1552).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_types(sushruta,diabetes_mellitus).
identified_separate_types(charaka,diabetes_mellitus).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_period(diabetes_types,400,500,ce).
first_time(identified_separate_types,diabetes_types).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
developed_when(effective_treatment,early_20th_century).
isolated_and_purified(frederick_banting,insulin).
isolated_and_purified(charles_best,insulin).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
year_of(insulin_isolation,1921).
year_of(insulin_isolation,1922).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,development_of_nph).
type_of(nph,long_acting_insulin).
developed_in_decade(nph,1940).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
etymology(diabetes,latin_diabetes).
etymology(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
pronunciation_variants(diabetes,2).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes).
nationality(aretaeus_of_cappadocia,ancient_greek).
occupation(aretaeus_of_cappadocia,physician).
flourished(aretaeus_of_cappadocia,second_century_ce).
intended_meaning(diabetes,excessive_discharge_of_urine).
name_of(diabetes,diabetes_mellitus).
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
etymology(diabetes,diabainein).
literal_meaning(diabainein,pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
literal_meaning(dia,through).
literal_meaning(bainein,go).
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
recorded_form(diabetes,diabete).
recorded_in(diabetes,1425).
recorded_in(diabetes,medical_text).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
etymology(mellitus,classical_latin_mellitus).
literal_meaning(mellitus,sweetened_with_honey).
literal_meaning(mellitus,honey_sweet).
root(mellitus,mel).
literal_meaning(mel,honey).
literal_meaning(mel,sweetness).
literal_meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_term(thomas_willis,mellitus,diabetes,1675).
designation_for(diabetes_mellitus,disease).
reason_because(added_mellitus,noticed_honey_sweet_urine).
noticed_by(thomas_willis,honey_sweet_urine).
taste(urine,diabetes_mellitus,honey_sweet).
name_for(glycosuria,honey_sweet_taste).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
literal_meaning(insipidus,tasteless).
noticed_by(ancient_greeks,honey_sweet_urine).
noticed_by(chinese,honey_sweet_urine).
noticed_by(egyptians,honey_sweet_urine).
noticed_by(indians,honey_sweet_urine).
noticed_prior(honey_sweet_urine,millennia).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care_diabetes).
year_of(st_vincent_declaration,1989).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improve_care_diabetes,quality_of_life).
important(improve_care_diabetes,life_expectancy).
important(improve_care_diabetes,economic).
shown(diabetes_expenses,major_drain,health).
drain_on(diabetes,productivity_resources).
drain_on(diabetes,healthcare_systems).
drain_on(diabetes,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_programmes,several).
success_level(national_diabetes_programmes,mixed).
purpose(national_diabetes_programmes,improve_treatment).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
directed_at(diabetes_stigma,people_with_diabetes).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_poor_lifestyle).
stems_from(diabetes_stigma,idea_unhealthy_food_choices) :- not -stems_from(diabetes_stigma,idea_unhealthy_food_choices).
particularly(type_2_diabetes,diabetes_stigma).
-attributed_to(stigma_idea,genetics).
-attributed_to(stigma_idea,social_determinants).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs(people_with_diabetes,themselves) }.
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,diabetes_distress,higher) :- not -associated_with(self_stigma,diabetes_distress,higher).
associated_with(self_stigma,self_efficacy,lower) :- not -associated_with(self_stigma,self_efficacy,lower).
associated_with(self_stigma,depression_rate,higher) :- not -associated_with(self_stigma,depression_rate,higher).
associated_with(self_stigma,provider_patient_interaction,poorer) :- not -associated_with(self_stigma,provider_patient_interaction,poorer).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,between_countries,widely).
varies(diabetes_burden,within_countries,widely).
varies(access_to_care,between_countries,widely).
varies(access_to_care,within_countries,widely).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prevalence_rise_period(diabetes_mellitus,1990,2022).
faster_rise(low_middle_income_countries,high_income_countries).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_30_plus_with_diabetes,not_taking_medication,majority).
year_of(medication_data,2022).
lowest(treatment_coverage,low_middle_income_countries).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
analysis_of(pooled_analysis,1108,population_based_studies).
applies_in(treatment_not_keeping_pace,countries) :- not -applies_in(treatment_not_keeping_pace,countries).
especially(treatment_not_keeping_pace,low_middle_income_countries).
coverage_gap(women,1990,56,percentage_points).
coverage_gap(men,1990,43,percentage_points).
coverage_gap(women,2022,78,percentage_points).
coverage_gap(men,2022,71,percentage_points).
widened(coverage_gap,between_countries).
reported_by(who,2021,essential_medicines_availability).
availability(essential_diabetes_medicines,facilities_globally,80,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults).
unaware_of_diabetes(adults_20_79,252000000,2024).
% s286: Diabetes risk also differs between ethnic groups.
risk_differs(diabetes_mellitus,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
develops_at_normal_bmi(south_asian_people,type_2_diabetes) :- not -develops_at_normal_bmi(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani).
study_population(british_bangladeshi).
genetic_risk(high_risk_group,insulin_deficiency,high).
genetic_risk(high_risk_group,unfavourable_fat_distribution,high).
diagnosed_earlier(high_risk_group,low_risk_group,8,years).
bmi_lower(high_risk_group,low_risk_group,3,kg_per_m2).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented_disparity(type_2_diabetes,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_year(australia,2018,2019).
prevalence(first_nations_adults,"17",percent).
prevalence(non_indigenous_adults,"6.1",percent).
higher_rates(first_nations_adults,remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk) :- not -associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,association_found,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year_2011,23,studies).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk_range(socioeconomic_factors,"1.3","1.4").
limited_data(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
less_consistent(socioeconomic_disadvantage_relationship,diabetes_risk).
{ associated_with(lower_education,higher_prevalence,china) }.
unclear(income,prevalence,china).
unclear(occupation,prevalence,china).
proportion(rapidly_developing_countries,opposite_pattern,some).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,sex).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,"13.9",percent,2022).
prevalence(men,"14.3",percent,2022).
similar(prevalence_women,prevalence_men).
higher_in(prevalence,men,high_income_western_countries).
higher_in(prevalence,women,sub_saharan_africa).
higher_in(prevalence,women,latin_america_caribbean).
higher_in(treatment_coverage,women,high_income_western_countries).
higher_in(treatment_coverage,women,latin_america_caribbean).
higher_in(treatment_coverage,men,sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(year_2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2,cardiovascular_disease).
higher_relative_risk(women_with_type_2,death).
higher_absolute_cardiovascular_mortality(men,women).
particularly(younger_women,less_likely_receive_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_ethnic_minorities,diabetes_mellitus).
higher_prevalence(racial_ethnic_minorities,non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_type_2(us_adults,40,percent).
chance_of_type_2(hispanic_latino_adults,50,percent_more_than).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increases_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
reason_because(lower_bmi_development,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_younger(asians,diabetes_mellitus).
develops_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_americans).
ratio(undiagnosed_asian_american_cases,cases,1,3).
ratio(undiagnosed_national_cases,cases,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_ratio(neuropathic_symptoms_group,without_symptoms_group,2,unemployed).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
higher_than(er_rate_lowest_income,er_rate_highest_income).
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
proportion_er_visits_uninsured("9.4",percent).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,men,diabetes_care).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example_of(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,3,housebound).
reason_because(housebound,societal_pressures).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seeks_more_help(women,men).
receives_less_help(women,men).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with_care(transgender_people,diabetes_mellitus).
less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes).
proportion(former_terms,replaced,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(beyond_two_types).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
purpose(sugar_diabetes,differentiate_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
tolerance(birds,elevated_blood_glucose,unusually_high).
-develops(birds,diabetes_mellitus) :- tolerance(birds,elevated_blood_glucose,unusually_high).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes_mellitus) }.
proportion(indication,amphibians_develop,some).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_affected_age(diabetes_mellitus,middle_aged_animals) :- not -most_affected_age(diabetes_mellitus,middle_aged_animals).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2,1).
higher_than(risk(female_dogs,diabetes_mellitus),risk(male_dogs,diabetes_mellitus)).
according_to_some_sources(more_prone(male_cats,female_cats,diabetes_mellitus)).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
particularly_likely(develop(miniature_poodle,diabetes_mellitus)).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar(feline_diabetes,type_2_diabetes,strikingly).
similar_to(feline_diabetes,humans).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,diabetes_mellitus).
higher_risk(russian_blue,diabetes_mellitus).
higher_risk(abyssinian,diabetes_mellitus).
higher_risk(norwegian_forest_cat,diabetes_mellitus).
higher_than(risk(burmese,diabetes_mellitus),risk(other_cat_breeds,diabetes_mellitus)).
higher_than(risk(russian_blue,diabetes_mellitus),risk(other_cat_breeds,diabetes_mellitus)).
higher_than(risk(abyssinian,diabetes_mellitus),risk(other_cat_breeds,diabetes_mellitus)).
higher_than(risk(norwegian_forest_cat,diabetes_mellitus),risk(other_cat_breeds,diabetes_mellitus)).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_related_to(diabetes_mellitus,cats,fluid_loss) }.
{ symptom_related_to(diabetes_mellitus,cats,polyuria) }.
{ course(diabetes_mellitus,cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complication(long_term_complications,diabetes_mellitus,humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar(treatment_principles_animals,treatment_principles_humans,diabetes_mellitus).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar(emergency_management_animals,emergency_management_humans,diabetes_mellitus).
emergency(diabetes_mellitus,ketoacidosis).
