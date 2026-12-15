% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,many).
characterized_by(diabetes_mellitus,blood_sugar,high).
duration(blood_sugar_elevation,sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
caused_by(diabetes_mellitus,cell_unresponsiveness_to_insulin,present).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus) :- not -symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus) :- not -symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus) :- not -symptom(polyphagia,diabetes_mellitus).
definition(polydipsia,thirst,excessive).
definition(polyuria,urination,excessive).
definition(polyphagia,hunger,excessive).
symptom(weight_loss,diabetes_mellitus) :- not -symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus) :- not -symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complication,diabetes_mellitus) } :- untreated(diabetes_mellitus).
has_many(diabetes_mellitus,health_complication,many).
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
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(gestational_diabetes_resolution,shortly).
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
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
is_a(mody,maturity_onset_diabetes).
{ cause_of(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ cause_of(medication_use,diabetes_mellitus) }.
{ cause_of(chemical_use,diabetes_mellitus) }.
example_of(glucocorticoid,medication).
example_of(transplant_drug,medication).
used_after(transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_count(diabetes_mellitus,world,200,million,1990).
diagnosed_count(diabetes_mellitus,world,828,million,2024).
trend(diagnosed_count,diabetes_mellitus,increased_sharply).
period(diagnosed_count_increase,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
ratio_above(diabetes_patient,unaware_of_condition,half).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
risen_beyond(diagnosed_count,projection(783,million,adults,2045)).
trend(diagnosed_count,diabetes_mellitus,risen_beyond_projection).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
trend_degree(prevalence,low_middle_income_countries,most_dramatic).
leading_cause_of_death(diabetes_mellitus,low_middle_income_countries,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_mellitus,global,760,billion,usd,yearly).
status(expenditure_figure,estimated).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(increased_thirst,diabetes_mellitus) :- not -symptom(increased_thirst,diabetes_mellitus).
symptom(urination_frequent,diabetes_mellitus) :- not -symptom(urination_frequent,diabetes_mellitus).
symptom(hunger_extreme,diabetes_mellitus) :- not -symptom(hunger_extreme,diabetes_mellitus).
symptom(weight_loss_unexplained,diabetes_mellitus) :- not -symptom(weight_loss_unexplained,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
is_a(symptom_group,non_specific).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_presentation,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic(patient,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
cause_of(ketone_body_production,diabetic_ketoacidosis_symptom).
ketone_body_production(diabetic_ketoacidosis,excessive).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
symptom(consciousness_level_decreased,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency).
emergency_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration,present).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
result_in(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
recognized_complication(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
severity(sweating,mild).
severity(trembling,mild).
severity(palpitations,mild).
{ symptom(impaired_cognition,hypoglycemia) }.
{ symptom(confusion,hypoglycemia) }.
{ symptom(seizures,hypoglycemia) }.
{ symptom(coma,hypoglycemia) }.
{ symptom(death,hypoglycemia) }.
{ symptom(severe_effects,hypoglycemia) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ -precedes(mild_symptom,cognitive_deterioration) } :- lowers(recurrent_hypoglycemia,glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
major(long_term_complication,vascular_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2,times).
share_of_deaths(diabetes_patient,coronary_artery_disease,75,percent).
approximate(share_of_deaths_figure).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
microvascular_disease_in(diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retina_damage,diabetic_retinopathy).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
complication(cataract,diabetes_mellitus).
complication(glaucoma,diabetes_mellitus).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,eye_specialist,1,yearly).
is_a(optometrist,eye_specialist).
is_a(ophthalmologist,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_patients(diabetic_nephropathy,dialysis,above,50,percent,united_states).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(sensory_loss,diabetic_neuropathy).
manifestation(neuropathic_pain,diabetic_neuropathy).
manifestation(autonomic_dysfunction,diabetic_neuropathy).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation in diabetic neuropathy predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most c
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
occurs_in(pain_sensation_loss,diabetic_neuropathy).
most_common_cause(diabetic_foot_problem,amputation).
amputation_type(amputation,non_traumatic).
amputation_site(amputation,lower_limb).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstone) }.
based_on(causal_link_hypothesis,extensive_data).
based_on(causal_link_hypothesis,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patient,gallstone,non_diabetic_people).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetes_patient,cognitive_decline,non_diabetic_people).
greater_rate(diabetes_patient,cognitive_decline,non_diabetic_people).
shown_by(greater_risk,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
risk_higher_if(dementia,earlier_diagnosis).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
especially(falls,elderly,insulin_treated).
% s46: (age standardized)
standardized(figure,age).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
more_variable(diabetes_mellitus,than_once_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type_in(type_1_diabetes,patients,age(below,20,years)).
-used(juvenile_onset_diabetes).
possible(onset_in_adulthood,type_1_diabetes).
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss,present).
located_in(beta_cell,pancreatic_islet).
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
blood_sugar(type_1_diabetes_patient,irregular) :- not -blood_sugar(type_1_diabetes_patient,irregular).
blood_sugar(type_1_diabetes_patient,unpredictable) :- not -blood_sugar(type_1_diabetes_patient,unpredictable).
caused_by(irregular_blood_sugar,insulin,very_low).
caused_by(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(gene,type_1_diabetes).
has_many(type_1_diabetes,gene,multiple).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,virus_triggers_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
status(diabetes_genes,under_research).
narrowed_by(diabetes_genes,gene_mutation_investigation).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_gene,genetic_risk).
example_of(metabolism,environmental_response_gene).
example_of(pregnancy_symptoms,environmental_response_gene).
example_of(autoimmune_disorder_development,environmental_response_gene).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
insight_into(twin_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance(monozygotic_twins,type_1_diabetes),concordance(dizygotic_twins,type_1_diabetes)).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_rate(sibling_diabetes,type_2_diabetes,type_1_diabetes).
degree(sibling_rate_difference,much).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,environmental_factor,type_2_diabetes,large).
indicates(twin_sibling_data,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,50,percent).
approximate(concordance_rate_figure).
defined_as(concordance_rate,share_of_twin_pairs).
twin_type(twin_pair,identical).
condition_in_both(twin_pair,type_1_diabetes).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk,type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_patient,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes,adults).
onset(lada,slower,type_1_diabetes,children).
full_name(lada,latent_autoimmune_diabetes).
applies_to_adults(lada).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_because(type_1_5_diabetes,slower_onset_of_lada).
proportion(people,use_term_type_1_5_diabetes,some).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than,type_1_diabetes).
-sufficient(insulin_production,lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involves(defective_responsiveness_to_insulin,insulin_receptor,type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defect,defective_responsiveness_to_insulin).
specific(insulin_receptor_defect).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
proportion_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
{ includes_both(prediabetes,impaired_fasting_glucose,impaired_glucose_tolerance) }.
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ reversed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_drug) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_drug) }.
{ slowed_by(prediabetes_progression,liver_glucose_reducer) }.
{ reversed_by(prediabetes_progression,liver_glucose_reducer) }.
progresses_to(prediabetes,type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
defined_as(obesity,body_mass_index(above,30,kg_per_m2)).
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_cases_share(excess_body_fat,type_2_diabetes,chinese_and_japanese_descent,30,percent).
associated_cases_share(excess_body_fat,type_2_diabetes,european_and_african_descent,between,60,80,percent).
associated_cases_share(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_cases_share(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for(dietary_fat_type,type_2_diabetes).
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excessive_white_rice,diabetes_mellitus) }.
especially_in(excessive_white_rice,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect_of(metabolic_abnormalities,antipsychotic).
side_effect_of(dyslipidemia,antipsychotic).
side_effect_of(weight_gain,antipsychotic).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
degree(inadequate_insulin_secretion,relative).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,pregnancies,between,2,10,percent).
{ improves_after(gestational_diabetes,delivery) }.
{ disappears_after(gestational_diabetes,delivery) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(pregnant_women,gestational_diabetes,starting,between,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,increased_insulin_antagonist_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_of(women_with_gestational_diabetes,other_diabetes_after_pregnancy,between,5,10,percent).
other_form(women_with_gestational_diabetes,type_2_diabetes) :- not -other_form(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,medical_supervision).
degree(medical_supervision,careful).
duration_of(medical_supervision,pregnancy).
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
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormality).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformation).
synonym(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_from(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_when(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_when(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_risk_from_macrosomia).
{ performed_when(caesarean_section,injury_risk_from_macrosomia) }.
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_intervention) }.
{ involves(postpartum_screening,lifestyle_intervention) }.
{ involves(postpartum_screening,drug_intervention) }.
recommended_because(postpartum_screening,higher_type_2_risk).
relative_risk(type_2_diabetes,gd_history_women,10,times).
history_of(gd_history_women,gestational_diabetes).
used_to(postpartum_screening,prevent_type_2_diabetes).
used_to(postpartum_screening,delay_type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
due_to(mody,single_gene_mutation).
has_many(mody,gene_mutation,several).
causes(single_gene_mutation,defective_insulin_production).
full_name(mody,maturity_onset_diabetes).
onset_age(mody,young_people).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,main_types_of_diabetes).
share_of_cases(mody,diabetes_mellitus,between,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_with(mody,age_at_presentation,gene_defect).
varies_with(mody,severity,gene_defect).
subtype_count(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without(mody,insulin) :- not -controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes_mellitus,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
develops(type_1_diabetes_patient,ketonuria).
develops(type_1_diabetes_patient,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(malnutrition_related_diabetes_mellitus,icd_10).
icd_code(malnutrition_related_diabetes_mellitus,e12).
year_of(icd_10,1992).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
proportion(diabetes_cases,caused_by_receptor_nonresponse,some).
cause(tissue_receptors_not_responding,insulin_receptor_diabetes).
insulin_level(insulin_receptor_diabetes,normal).
distinguishes_from(normal_insulin_level,insulin_receptor_diabetes,type_2_diabetes).
rare(insulin_receptor_diabetes).
degree(rare,very).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutation,beta_cell_dysfunction) }.
type_of(genetic_mutation,autosomal).
type_of(genetic_mutation,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action,diabetes_mellitus) }.
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(pancreatic_damage_disease,diabetes_mellitus) }.
example_of(chronic_pancreatitis,pancreatic_damage_disease).
example_of(cystic_fibrosis,pancreatic_damage_disease).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
resolved_when(diabetes_mellitus,hormone_excess_removed) :- not -resolved_when(diabetes_mellitus,hormone_excess_removed).
{ causes(insulin_antagonist_excess,diabetes_mellitus) }.
associated_with(insulin_antagonist_excess,hormone_secretion).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(drugs_and_toxins,increase_insulin_resistance,some).
especially(glucocorticoid,increase_insulin_resistance).
{ provokes(glucocorticoid,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
defined_as_condition(double_diabetes,type_1_diabetes_patient,insulin_resistance).
defined_as_condition(double_diabetes,type_1_diabetes_patient,family_history_of_type_2).
hallmark(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
termed(alzheimers_insulin_resistance,type_3_diabetes).
proportion(researchers,use_term_type_3_diabetes,some).
cause(alzheimers_disease,brain_insulin_resistance).
proportion(researchers,reject_term_type_3_diabetes,some).
rejected_to_avoid(type_3_diabetes,confusion_with_other_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake).
uptake_into(glucose,liver).
uptake_into(glucose,adipose_tissue).
uptake_into(glucose,muscle).
uptake_source(glucose,blood).
exception(smooth_muscle,insulin_glucose_uptake).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
consequence_of(plays_central_role,insulin_principal_role).
plays_central_role(insulin_deficiency,diabetes_form).
plays_central_role(insulin_receptor_insensitivity,diabetes_form).
applies_to(plays_central_role,all_diabetes_forms).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
source_of(glucose,intestinal_absorption).
source_of(glucose,glycogenolysis).
source_of(glucose,gluconeogenesis).
has_many(body,glucose_source,three).
defined_as(glycogenolysis,glycogen_breakdown).
storage_form(glycogen,glucose).
found_in(glycogen,liver).
defined_as(gluconeogenesis,glucose_generation).
generated_from(glucose,non_carbohydrate_substrate).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role(insulin,glucose_regulation).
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
released_after(insulin,eating) :- not -released_after(insulin,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by(insulin,body_cells,glucose_absorption).
ratio(body_cells,insulin_using,2,3).
used_for(absorbed_glucose,fuel).
used_for(absorbed_glucose,conversion_to_molecules).
used_for(absorbed_glucose,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
result_in(lower_blood_glucose,decreased_insulin_release).
source_of(insulin_release,beta_cell).
result_in(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen_breakdown,glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
proportion(glucose_regulation_process,controlled_by_glucagon,most).
type_of(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- insulin_resistance(cells).
-absorbed_properly(glucose,body_cells) :- insulin_defective.
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscle) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- insulin_resistance(cells).
-stored_appropriately(glucose,muscle) :- insulin_resistance(cells).
-stored_appropriately(glucose,liver) :- insulin_defective.
-stored_appropriately(glucose,muscle) :- insulin_defective.
requires_glucose(body_cells).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
net_effect(insufficient_insulin,blood_glucose,persistently_high).
net_effect(poorly_effective_insulin,blood_glucose,persistently_high).
net_effect(defective_insulin,blood_glucose,persistently_high).
net_effect(insufficient_insulin,protein_synthesis,poor).
net_effect(insufficient_insulin,metabolic_derangement,other).
net_effect(complete_insulin_deficiency,metabolic_acidosis,present).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidney,glucose) :- blood_glucose(too_much); duration(long).
reached(kidney,reabsorption_threshold) :- blood_glucose(too_much); duration(long).
passed_out_via(extra_glucose,urine) :- blood_glucose(too_much); duration(long).
name_of(glycosuria,glucose_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption).
result_in(glycosuria,polyuria).
result_in(glycosuria,fluid_loss).
name_of(polyuria,increased_urine_production).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(blood_volume,body_cell_water).
replaced_from(blood_volume,body_compartment).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
name_of(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
name_of(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -present(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_test,diabetes_mellitus).
reason_preferred(fasting_glucose_test,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-offers_advantage(glucose_tolerance_test,prognostic,fasting_glucose_test).
reason_preferred(fasting_glucose_test,glucose_tolerance_test_burden).
time_commitment(glucose_tolerance_test,considerable).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
defined_as(diagnostic_for(diabetes_mellitus),two_fasting_glucose_measurements,fasting_glucose(at_least,70,tenth_mmol_per_l)).
defined_as(diagnostic_for(diabetes_mellitus),two_fasting_glucose_measurements,fasting_glucose(at_least,126,mg_per_dl)).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
defined_as(impaired_fasting_glucose,fasting_glucose(between,61,69,tenth_mmol_per_l)).
defined_as(impaired_fasting_glucose,fasting_glucose(between,110,125,mg_per_dl)).
source_of_definition(impaired_fasting_glucose,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
defined_as(impaired_glucose_tolerance,plasma_glucose_two_hours(between,78,111,tenth_mmol_per_l)).
defined_as(impaired_glucose_tolerance,plasma_glucose_two_hours(between,140,200,mg_per_dl)).
oral_glucose_load(impaired_glucose_tolerance,75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
type_of(impaired_fasting_glucose,prediabetic_state).
type_of(impaired_glucose_tolerance,prediabetic_state).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus_progression).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
defined_as_by(ada,impaired_fasting_glucose,fasting_glucose(between,56,69,tenth_mmol_per_l)).
defined_as_by(ada,impaired_fasting_glucose,fasting_glucose(between,100,125,mg_per_dl)).
uses_since_year(ada,impaired_fasting_glucose_range,2003).
different_from(ada_range,who_range,impaired_fasting_glucose).
difference_degree(ada_range,who_range,slightly).
range_of(ada_range,impaired_fasting_glucose).
range_of(who_range,impaired_fasting_glucose).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_death).
cause_of_death(death,any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor(islet_autoimmunity,type_1_diabetes_onset) }.
{ strong_predictor(multiple_antibodies,type_1_diabetes_onset) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
share_of_cases(type_2_diabetes,diabetes_mellitus,between,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity(above,90,minutes,daily),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_dietary_change(whole_grain_rich_diet,diabetes_mellitus).
effective_dietary_change(fiber_rich_diet,diabetes_mellitus).
effective_dietary_change(good_fat_choice,diabetes_mellitus).
example_of(polyunsaturated_fat,good_fat).
found_in(polyunsaturated_fat,nut).
found_in(polyunsaturated_fat,vegetable_oil).
found_in(polyunsaturated_fat,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(less_red_meat,diabetes_mellitus) }.
{ helps_prevent(less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complication).
{ important_preventive_measure(smoking_cessation) }.
reason_for(smoking_cessation,tobacco_smoking_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,sedentary_lifestyle).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar_in(modifiable_risk_factor,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(diabetes_determinant,reflects,major_forces).
driving_force(globalization,social_change).
driving_force(urbanization,social_change).
driving_force(population_aging,social_change).
driving_force(health_policy_environment,social_change).
driving_force(major_forces,economic_change).
driving_force(major_forces,cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(diabetes_comorbidity,medical_expense,significant).
impact(diabetes_comorbidity,related_cost,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely(diabetes_patient,respiratory_infection)).
demonstrated(more_likely(diabetes_patient,urinary_tract_infection)).
demonstrated(more_likely(diabetes_patient,skin_infection)).
demonstrated(more_likely(diabetes_patient,atherosclerosis)).
demonstrated(more_likely(diabetes_patient,hypertension)).
demonstrated(more_likely(diabetes_patient,chronic_kidney_disease)).
increased_risk(diabetes_patient,infection).
increased_risk(diabetes_patient,complication).
requires(complication,medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patient,covid_19).
prevalence(covid_19,diabetes_patient,between,53,355,tenth_percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,glycemic_control).
critical_for(glycemic_control,diabetes_management).
used_to(glycemic_control,prevent_complication).
used_to(glycemic_control,postpone_complication).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorder,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
found_by(type_1_diabetes_registry_analysis,autoimmune_disorder,27,percent).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,between,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
avoids(diabetes_management,hypoglycemia).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(blood_sugar_near_normal,dietary_change) :- not -accomplished_with(blood_sugar_near_normal,dietary_change).
accomplished_with(blood_sugar_near_normal,exercise) :- not -accomplished_with(blood_sugar_near_normal,exercise).
accomplished_with(blood_sugar_near_normal,weight_loss) :- not -accomplished_with(blood_sugar_near_normal,weight_loss).
accomplished_with(blood_sugar_near_normal,appropriate_medication) :- not -accomplished_with(blood_sugar_near_normal,appropriate_medication).
example_of(insulin,appropriate_medication).
example_of(oral_medication,appropriate_medication).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(active_participation_in_treatment).
complication_frequency(well_managed_blood_sugar,far_less_common).
complication_severity(well_managed_blood_sugar,less_severe).
important_because(learning_about_diabetes,complication_frequency_lower).
important_because(active_participation_in_treatment,complication_frequency_lower).
important_because(learning_about_diabetes,complication_severity_lower).
important_because(active_participation_in_treatment,complication_severity_lower).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problem).
{ accelerates(other_health_problem,negative_effect_of_diabetes) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,negative_effect_of_diabetes) }.
{ accelerates(hypertension,negative_effect_of_diabetes) }.
{ accelerates(metabolic_syndrome,negative_effect_of_diabetes) }.
{ accelerates(obesity,negative_effect_of_diabetes) }.
{ accelerates(lack_of_regular_exercise,negative_effect_of_diabetes) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
works_by(specialized_footwear,relieving_foot_pressure).
used_to(specialized_footwear,reduce_risk).
risk_of(reduce_risk,diabetic_foot_ulcer).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patient,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,type_2_diabetes_self_management,severe_mental_illness).
insufficient_evidence(type_2_diabetes_self_management,similar_results,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patient,diabetes_education) }.
{ benefits_from(diabetes_patient,dietary_change) }.
{ benefits_from(diabetes_patient,exercise) }.
goal(diabetes_education,acceptable_blood_glucose).
time_horizon(acceptable_blood_glucose,short_term).
time_horizon(acceptable_blood_glucose,long_term).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_to(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ prevents(weight_loss,prediabetes_progression) }.
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ result_in(weight_loss,partial_remission) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patient).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
often_recommended(mediterranean_diet,diabetes_patient).
often_recommended(low_carbohydrate_diet,diabetes_patient).
often_recommended(dash_diet,diabetes_patient).
-supports_evidence(one_dietary_pattern,over_others).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
according_to(ada,most_evidence_improving_glycemia,reduced_carbohydrate_intake).
viable_approach(low_carbohydrate_diet,type_2_diabetes_patient) :- cannot_meet_glycemic_targets(type_2_diabetes_patient).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patient) :- cannot_meet_glycemic_targets(type_2_diabetes_patient).
viable_approach(low_carbohydrate_diet,type_2_diabetes_patient) :- reducing_medication_priority(type_2_diabetes_patient).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patient) :- reducing_medication_priority(type_2_diabetes_patient).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patient).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared_in_review(non_nutritive_sweetener,sugar).
compared_in_review(non_nutritive_sweetener,placebo).
compared_in_review(non_nutritive_sweetener,tagatose).
type_of(tagatose,nutritive_low_calorie_sweetener).
year_of_review(cochrane_systematic_review,2020).
result_clarity(non_nutritive_sweetener,hba1c,unclear).
result_clarity(non_nutritive_sweetener,body_weight,unclear).
result_clarity(non_nutritive_sweetener,adverse_event,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_studies,very_low).
-reported(cochrane_review_studies,quality_of_life).
-reported(cochrane_review_studies,diabetes_complication).
-reported(cochrane_review_studies,all_cause_mortality).
-reported(cochrane_review_studies,socioeconomic_effect).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,type_2_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
proportion_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
proportion(pediatric_new_diagnoses,type_2_diabetes,some).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(type_2_diabetes,ethnicity).
risk_factor(type_2_diabetes,family_history).
risk_factor(type_2_diabetes,sedentary_lifestyle).
risk_factor(type_2_diabetes,unhealthy_diet).
risk_factor(type_2_diabetes,maternal_gestational_diabetes).
risk_factor(type_2_diabetes,female_gender).
risk_factor(type_2_diabetes,obesity).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk(child_with_type_2_diabetes,complication).
example_of(insulin_resistance,complication).
example_of(hyperglycemia,complication).
example_of(polyuria,complication).
example_of(ketosis,complication).
example_of(dehydration,complication).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_diabetes_complication).
needed_to_prevent(screening,long_term_diabetes_complication).
needed_to_prevent(treatment,long_term_diabetes_complication).
needed_to_prevent(education,long_term_diabetes_complication).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)).
screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)).
screening_risk_factors(children_with_risk_factors,at_least,2).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose(above,200,mg_per_dl)).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose(above,126,mg_per_dl)).
applies_when(fasting_glucose_criterion,overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ assessment_for_differentiating(type_1_diabetes,type_2_diabetes,fasting_blood_insulin) }.
{ assessment_for_differentiating(type_1_diabetes,type_2_diabetes,c_peptide) }.
{ assessment_for_differentiating(type_1_diabetes,type_2_diabetes,autoantibody) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(healthy_lifestyle,children_with_type_2_diabetes).
recommended_initial_treatment(metformin,children_with_type_2_diabetes).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes_lifestyle_change(children_with_type_2_diabetes,exercise(at_least,60,minutes,daily)).
includes_lifestyle_change(children_with_type_2_diabetes,reduced_screen_time).
includes_lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg,daily).
used_when(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_when(insulin,children,blood_glucose(above,250,mg_per_dl),hba1c(above,85,tenth_percent)).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
requires_commitment(diabetes_management_children,continuous).
used_to(family_team_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ member_of(pediatric_endocrinologist,health_care_team) }.
{ member_of(diabetes_specialist_nurse,health_care_team) }.
{ member_of(registered_dietitian,health_care_team) }.
{ member_of(psychologist,health_care_team) }.
{ member_of(social_worker,health_care_team) }.
{ member_of(child_life_specialist,health_care_team) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
empower_to(health_care_team,child,make_informed_decisions).
empower_to(childs_family,child,make_informed_decisions).
decisions_about(informed_decisions,health_promoting_lifestyle_choices).
goal(health_care_team,empower,child).
goal(childs_family,empower,child).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
acts_by(diabetes_medication,lowering_blood_sugar).
has_many(diabetes_medication,mechanism,many).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(diabetes_patient,tight_glucose_control).
defined_as(tight_glucose_control,blood_glucose_within(normal_ranges)).
complication_example(kidney_disorder,diabetes_mellitus).
complication_example(eye_disorder,diabetes_mellitus).
consensus(broad,reduces(tight_glucose_control,complications)).
reduces(tight_glucose_control,complication).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ more_significant(hypoglycemia_risk,older_people_with_diabetes) }.
% s196: There are a number of different classes of anti-diabetic medications.
has_many(anti_diabetic_medication,class,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
matches_most_closely(basal_bolus,normal_insulin_release).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
injectable_treatment(insulin).
injectable_treatment(glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
decreases(metformin,mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_storage,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases(other_drug_groups,blood_sugar) }.
mainly(other_drug_groups,oral_medication).
proportion(other_drug_groups,decrease_blood_sugar,several).
{ decreases_in(other_drug_groups,blood_sugar,type_2_diabetes) }.
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylurea).
drug_group(acarbose).
drug_group(sitagliptin).
drug_group(thiazolidinedione).
drug_group(sglt2_inhibitor).
increases(sulfonylurea,insulin_release).
decreases(acarbose,sugar_absorption_from_intestines).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
increases(thiazolidinedione,insulin_sensitivity).
increases(sglt2_inhibitor,urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- used(insulin,type_2_diabetes); not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(oral_medication,long_acting_insulin).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
proportion(severe_type_2_diabetes,treated_with_insulin,some).
gradually_increased_until(insulin,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
recommends_target(international_guidelines,diabetes_patient,blood_pressure(below,140,90,mmhg)).
proportion(international_guidelines,recommend_blood_pressure_target,many).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence_amount(lower_blood_pressure_targets,diabetes_patient,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,blood_pressure_target(below,140,mmhg)).
identified_in_year(systematic_review_2016,2016).
identified_in_year(systematic_review_2019,2019).
-found(systematic_review_2019,additional_benefit,blood_pressure_target(between,130,140,mmhg)).
increased_risk(blood_pressure_target(between,130,140,mmhg),adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
recommends(ada_2015,renin_angiotensin_inhibitor,diabetes_patient).
condition_of(ada_2015_recommendation,albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_progression,end_stage_renal_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_to(aceis,arbs).
superior_to(aceis,aliskiren).
evidence_amount(aceis,superior_to_arbs,some).
evidence_amount(aceis,superior_to_aliskiren,some).
evidence_for(aceis,preventing,cardiovascular_disease).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
recency(review,more_recent).
similar_effects(aceis,arbs,cardiovascular_outcomes).
similar_effects(aceis,arbs,renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-provides(combining_aceis_and_arbs,additional_benefit,diabetes_patient).
-evidence(combining_aceis_and_arbs,additional_benefit).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,prevention,cardiovascular_disease).
population(aspirin_prevention,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
recommended_by(aspirin,some,high_risk_people).
risk(high_risk_people,cardiovascular_disease,high).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
defined_as(intermediate_risk,risk(cardiovascular_disease,10,years,between,5,10,percent)).
recommends(ada_2015,low_dose_aspirin,intermediate_risk_adults).
has_condition(intermediate_risk_adults,diabetes_mellitus).
risk_level(intermediate_risk_adults,cardiovascular_disease,intermediate).
reasonable(low_dose_aspirin,intermediate_risk_adults).
basis(ada_2015_aspirin_recommendation,expert_consensus).
basis(ada_2015_aspirin_recommendation,clinical_experience).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_in(nice,england_and_wales).
recommends_against(nice,aspirin,diabetic_people_without_cvd).
has_condition(diabetic_people_without_cvd,type_1_diabetes).
has_condition(diabetic_people_without_cvd,type_2_diabetes).
-has_condition(diabetic_people_without_cvd,confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
requires(maintain_normal_blood_sugar,little_or_no_medication).
decreased(long_term_mortality,weight_loss_surgery).
proportion(obese_type_2_patients,maintain_normal_blood_sugar,many).
has_condition(obese_type_2_patients,obesity).
has_condition(obese_type_2_patients,type_2_diabetes).
follows(maintain_normal_blood_sugar,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
mortality_risk(weight_loss_surgery,short_term,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs_for_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consideration(weight_loss_surgery,uncontrolled_patients).
unable_to_control(uncontrolled_patients,weight).
unable_to_control(uncontrolled_patients,blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
includes_complication(severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
{ considered(pancreas_transplant,type_1_patients) }.
has_condition(type_1_patients,type_1_diabetes).
complication(type_1_patients,severe).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patient,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed_with(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
predisposes(diabetic_peripheral_neuropathy,peripheral_nerves_to_compression).
site_of_compression(anatomical_narrowing).
proportion(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
-attributable(dpn_symptoms,diabetic_peripheral_neuropathy_itself).
status(theory,this_account).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- uses_system(country,general_practitioner_system).
example_of(united_kingdom,general_practitioner_system_country).
used_only_in(hospital_specialist_care,complications).
used_only_in(hospital_specialist_care,difficult_blood_sugar_control).
used_only_in(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioners,specialists,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,type_2_diabetes,slight).
supported_by(social_prescribing,evidence).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education,self_management_intervention).
delivered_by(self_management_intervention,computer).
population(technology_education,adults_type_2).
used_to(self_management_intervention,facilitate,self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(self_management_intervention,effect_on,cholesterol).
-evidence(self_management_intervention,effect_on,blood_pressure).
-evidence(self_management_intervention,effect_on,behavioral_change).
-evidence(self_management_intervention,effect_on,depression).
-evidence(self_management_intervention,effect_on,weight).
-evidence(self_management_intervention,effect_on,quality_of_life).
-evidence(self_management_intervention,effect_on,other_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,2013,382,million).
estimated_cases(diabetes_mellitus,worldwide,1980,108,million).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,88,tenth_percent).
prevalence(diabetes_mellitus,adults_1980,47,tenth_percent).
adjusted_for(prevalence,age_structure).
higher_than(prevalence_adults,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rates,women,men).
status(roughly_equal_rates,some_data).
{ caused_by(male_excess_in_diabetes,obesity_consequences) }.
{ caused_by(male_excess_in_diabetes,regional_body_fat_deposition) }.
{ caused_by(male_excess_in_diabetes,high_blood_pressure) }.
{ caused_by(male_excess_in_diabetes,tobacco_smoking) }.
{ caused_by(male_excess_in_diabetes,alcohol_intake) }.
proportion(high_type_2_populations,male_excess,many).
{ caused_by(male_excess,sex_insulin_sensitivity) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_in_year(diabetes_mellitus,2012,15,tenth_million).
estimated_by(deaths_in_year_2012,who).
leading_cause_of_death(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable(high_blood_glucose,worldwide,22,tenth_million).
attributable_to(deaths,increased_cardiovascular_risk).
lead_to(cardiovascular_disease,premature_death) :- not -lead_to(cardiovascular_disease,premature_death).
example_of(kidney_failure,associated_complication).
listed_as_underlying_cause(cardiovascular_disease,death_certificates) :- not -listed_as_underlying_cause(cardiovascular_disease,death_certificates).
-listed_as_underlying_cause(diabetes_mellitus,death_certificates).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimated_by(idf,deaths_in_year_2017).
deaths_in_year(diabetes_mellitus,2017,40,tenth_million).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,worldwide).
more_common_in(diabetes_mellitus,developed_countries).
more_common_in(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase_in(diabetes_rates,low_income_countries).
greatest_increase_in(diabetes_rates,middle_income_countries).
share_of_deaths(diabetes_mellitus,low_income_countries,above,80,percent).
share_of_deaths(diabetes_mellitus,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected(diabetes_prevalence,asia).
fastest_increase_expected(diabetes_prevalence,africa).
live_in(people_with_diabetes_2030,asia_and_africa) :- not -live_in(people_with_diabetes_2030,asia_and_africa).
proportion(people_with_diabetes_2030,live_in_asia,most).
proportion(people_with_diabetes_2030,live_in_africa,most).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_rate_increase,urbanization).
follows(diabetes_rate_increase,lifestyle_changes).
lifestyle_change(sedentary_lifestyle,increasing).
lifestyle_change(physically_demanding_work,less).
lifestyle_change(global_nutrition_transition,present).
high_in(energy_dense_food,sugar) :- not -high_in(energy_dense_food,sugar).
high_in(energy_dense_food,saturated_fat) :- not -high_in(energy_dense_food,saturated_fat).
called(global_nutrition_transition_diet,western_style_diet).
marked_by(global_nutrition_transition,increased_intake,energy_dense_food).
marked_by(global_nutrition_transition,increased_intake,nutrient_poor_food).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases,global,2017,2045,48,percent) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,2020,38,percent).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
date(egyptian_manuscript,1500,bce).
mentioned_in(urine_emptying,egyptian_manuscript).
amount(urine_emptying,too_great).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
recommended_for(drink,urine_emptying).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_by(term_diabetes,apollonius_of_memphis).
first_used_in_year(term_diabetes,230,bce).
meaning(term_diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
cases_seen(galen,diabetes_mellitus,2).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ caused_by(diabetes_rarity,roman_diet) }.
{ caused_by(diabetes_rarity,roman_lifestyle) }.
{ caused_by(diabetes_rarity,late_symptom_observation) }.
time_period(diabetes_rarity,roman_empire).
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_of_the_urine).
latin_name(diarrhea_of_the_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes_mellitus,indian_physicians).
identified_in_century(diabetes_mellitus,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(why_urine_is_sweet,diabetes_mellitus).
expected(liquor_impregnated_with_salts,saltish_more_than_sweet).
hypothesis(author,blood_dissolution).
hypothesis(author,urine_flow).
caused_by(urine_flow,salt_combination).
caused_by(blood_dissolution,salt_combination).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
deprived_of(urine,salt_taste).
cause(urine_lacks_salt_taste,united_salts).
nature(united_salts,different).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
rebated_or_lost(sharpness,salt,acid) :- mingled_with(salt,acid); salt_kind(salt,different_kind).
salt_kind(fixed_salt,different_kind).
salt_kind(volatile_salt,different_kind).
mingled_with(fixed_salt,acid).
mingled_with(volatile_salt,acid).
-salty(urine,diabetes_mellitus).
no_reason_to_wonder(urine_not_salty,diabetes_mellitus).
because(urine_not_salty,sharpness_rebated_or_lost).
evident_from(chymist_experiments,mingling_salts_acid).
effect_of(mingling_salts_acid,sharpness,rebated_or_lost).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_mellitus,wonderful).
similar_to(urine_sweetness,sugar).
similar_to(urine_sweetness,honey).
difficult_to_explain(urine_sweetness,diabetes_mellitus).
stated_by(urine_sweetness_difficulty,thomas_willis).
identified_in_year(thomas_willis_statement,1684).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work(aretaeus_of_cappadocia,diabetes_mellitus).
detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
period(aretaeus_of_cappadocia,second_century_ce,early_third_century_ce).
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,excessive_thirst).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_work,west,until,1552).
published(first_latin_edition,aretaeus_work,1552).
published_in(first_latin_edition,venice).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_types(sushruta,diabetes_mellitus).
identified_separate_types(charaka,diabetes_mellitus).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_period(diabetes_types,between,400,500,ce).
first_time(diabetes_types_identified_separate).
associated_with(diabetes_type_one,youth).
associated_with(diabetes_type_other,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,until,early_20th_century).
isolated_and_purified(frederick_banting,insulin).
isolated_and_purified(charles_best,insulin).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
identified_in_year(insulin_isolation,1921).
identified_in_year(insulin_purification,1922).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation_and_purification,development_of_npH).
is_a(nph,long_acting_insulin).
developed_in(nph,decade,1940).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
comes_from(diabetes_mellitus,latin_diabetes).
comes_from(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes_mellitus).
period(aretaeus_of_cappadocia,second_century_ce).
intended_meaning(diabetes_mellitus,excessive_discharge_of_urine).
name_of(diabetes_mellitus,disease).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimately_comes_from(diabetes_mellitus,greek_diabainein).
meaning(greek_diabainein,to_pass_through).
composed_of(greek_diabainein,dia).
composed_of(greek_diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes_mellitus,english).
form(diabetes_mellitus,diabete).
recorded_in_year(diabetes_mellitus,1425).
source_type(diabetes_mellitus,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
comes_from(mellitus,classical_latin_mellitus).
meaning(classical_latin_mellitus,sweetened_with_honey).
root_of(mel,classical_latin_mellitus).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
is_a(itus,adjective_forming_suffix).
similar_to(itus,ish).
similar_to(itus,al).
similar_to(itus,ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes_mellitus).
identified_in_year(mellitus_addition,1675).
noticed(thomas_willis,honey_sweet_taste,urine,diabetes_mellitus).
is_a(honey_sweet_taste,glycosuria).
contrasted_with(honey_sweet_taste,tasteless_diabetes).
equivalent(tasteless_diabetes,diabetes_insipidus).
noticed_earlier(sweet_urine_taste,ancient_greeks).
noticed_earlier(sweet_urine_taste,chinese).
noticed_earlier(sweet_urine_taste,egyptians).
noticed_earlier(sweet_urine_taste,indians).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
results_from(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care,diabetes_mellitus).
identified_in_year(st_vincent_declaration,1989).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economic_reasons).
major_drain(diabetes_expenses,health_resources).
major_drain(diabetes_expenses,productivity_resources).
shown(diabetes_expenses,major_drain).
affects(diabetes_expenses,healthcare_systems).
affects(diabetes_expenses,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(country,national_diabetes_programme).
proportion(country,established_national_diabetes_programme,several).
success_level(national_diabetes_programmes,mixed).
purpose(national_diabetes_programmes,improve_treatment).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
target(diabetes_stigma,diabetes_patient).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_poor_lifestyle_cause) :- not -stems_from(diabetes_stigma,idea_poor_lifestyle_cause).
particularly(type_2_diabetes,diabetes_stigma).
-attributed_to(diabetes_stigma_idea,genetics).
-attributed_to(diabetes_stigma_idea,social_determinants_of_health).
stems_from(diabetes_stigma,idea_poor_diet_cause).
cause_idea(diabetes_stigma,diabetes_mellitus,unhealthy_food_choices) :- not -cause_idea(diabetes_stigma,diabetes_mellitus,unhealthy_food_choices).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs(diabetes_patient,themselves) }.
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
faster_rise(prevalence,diabetes_mellitus,low_middle_income_countries,high_income_countries,between,1990,2022,years).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_with_diabetes,not_taking_medication,majority).
age(adults_with_diabetes,at_least,30,years).
identified_in_year(not_taking_medication_finding,2022).
treatment_coverage(low_middle_income_countries,lowest).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
analysis(pooled_analysis,studies,1108).
proportion(country,treatment_not_keeping_pace,most).
especially(low_middle_income_countries,treatment_not_keeping_pace).
coverage_gap(low_middle_income_countries,high_income_countries,women,1990,56,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,men,1990,43,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,women,2022,78,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,men,2022,71,percentage_points).
estimated(pooled_analysis,treatment_lags_prevalence).
keeps_pace(diabetes_treatment,diabetes_prevalence,not_enough).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,essential_diabetes_medicines_availability).
identified_in_year(who_report,2021).
availability(essential_diabetes_medicines,facilities_globally,about,80,percent).
availability(essential_diabetes_medicines,low_income_facilities,about_half).
availability(essential_diabetes_medicines,lower_middle_facilities,about_half).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults,252,million).
age(unaware_adults,between,20,79,years).
identified_in_year(unaware_estimate,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_onset(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_onset(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_of(british_pakistani,british_bangladeshi,participants).
diagnosed_earlier(high_genetic_risk_group,low_genetic_risk_group,type_2_diabetes,8,years).
lower_bmi_at_diagnosis(high_genetic_risk_group,low_genetic_risk_group,3,kg_per_m2).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
disparities_documented(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,age_standardised,2018,2019).
higher_rates(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,diabetes_mellitus,28,tenths).
likelihood_ratio(first_nations_adults,non_indigenous_adults,high_blood_sugar,28,tenths).
prevalence(first_nations_adults,diabetes_mellitus,17,percent).
prevalence(first_nations_adults,high_blood_sugar,17,percent).
prevalence(non_indigenous_adults,diabetes_mellitus,61,tenth_percent).
prevalence(non_indigenous_adults,high_blood_sugar,61,tenth_percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,socioeconomic_disadvantage_higher_risk,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year,2011,studies,23).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk(socioeconomic_disadvantage,type_2_diabetes,between,13,14,tenths).
limited_data(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
less_consistent(socioeconomic_disadvantage_type_2_diabetes,outside_study_settings).
{ associated_with(lower_education,higher_prevalence,type_2_diabetes,china) }.
unclear(income,prevalence,type_2_diabetes,china).
unclear(occupation,prevalence,type_2_diabetes,china).
opposite_pattern_found(developing_countries,some).
rapidly_developing(developing_countries).
income_level(developing_countries,low_middle).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,age_standardised,139,tenth_percent,2022).
prevalence(men,age_standardised,143,tenth_percent,2022).
similar(prevalence_women,prevalence_men,worldwide).
higher_prevalence(men,high_income_western_countries) :- not -higher_prevalence(men,high_income_western_countries).
higher_prevalence(women,sub_saharan_africa) :- not -higher_prevalence(women,sub_saharan_africa).
higher_prevalence(women,latin_america_caribbean) :- not -higher_prevalence(women,latin_america_caribbean).
higher_treatment_coverage(women,high_income_western_countries) :- not -higher_treatment_coverage(women,high_income_western_countries).
higher_treatment_coverage(women,latin_america_caribbean) :- not -higher_treatment_coverage(women,latin_america_caribbean).
higher_treatment_coverage(men,sub_saharan_africa) :- not -higher_treatment_coverage(men,sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
lower_bmi_at_diagnosis(men,type_2_diabetes) :- not -lower_bmi_at_diagnosis(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease,men).
higher_relative_risk(women_with_type_2_diabetes,death,men).
higher_absolute_mortality(men,cardiovascular_disease).
less_likely(women_with_type_2_diabetes,receive_risk_reduction).
review_year(2023).
particularly(younger_women,less_likely_treated).
less_likely(younger_women,receive_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(racial_ethnic_minorities,diabetes_mellitus,non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
because(lower_bmi_development,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
ratio(undiagnosed_cases_asian_american,diabetes_mellitus,1,3).
ratio(undiagnosed_cases_nation,diabetes_mellitus,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(unemployment,people_with_neuropathic_symptoms,people_without_symptoms,2,times).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(united_states,lowest_income_communities,526,per_10000,2010).
er_visit_rate(united_states,highest_income_communities,236,per_10000,2010).
higher_than(er_visit_rate(lowest_income_communities),er_visit_rate(highest_income_communities)).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_of_visits(diabetes_er_visits,uninsured,94,tenth_percent,2010).
location(diabetes_er_visits,united_states).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_issues(women,mental_health,diabetes_mellitus).
example(eating_disorders,mental_health).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,housebound,men,3,times).
because(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seeks_more_help(women_with_diabetes,medical_help).
receives_less_help(women_with_diabetes,men_matched_group).
matched_on(men_matched_group,race).
matched_on(men_matched_group,economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
reports_less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_1_diabetes,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_2_diabetes,several).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-exists(standard_nomenclature,beyond_two_types).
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
-develops(birds,diabetes_mellitus) :- tolerance(birds,elevated_blood_glucose,unusually_high).
tolerance(birds,elevated_blood_glucose,unusually_high).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes_mellitus) }.
proportion(indication,amphibians_diabetes_ability,some).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
{ more_prone(male_cats,female_cats,diabetes_mellitus) }.
source_basis(more_prone(male_cats,female_cats,diabetes_mellitus),some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_diabetes,some).
particularly_likely(miniature_poodle,diabetes_mellitus).
group_member(miniature_poodle,small_dog_breeds).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes).
similarity_degree(feline_diabetes,type_2_diabetes,striking).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other breeds.
higher_risk(burmese,diabetes_mellitus,other_cat_breeds).
higher_risk(russian_blue,diabetes_mellitus,other_cat_breeds).
higher_risk(abyssinian,diabetes_mellitus,other_cat_breeds).
higher_risk(norwegian_forest_cat,diabetes_mellitus,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus,other_cats).
% s326: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_relates_to(diabetes_mellitus,fluid_loss) }.
{ symptom_relates_to(diabetes_mellitus,polyuria) }.
{ course(diabetes_mellitus,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infection).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
long_term_complication(diabetes_mellitus,humans).
rarer(long_term_complication,animals,humans).
rarity_degree(long_term_complication,animals,much).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_animals,treatment_principles_humans).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar_to(emergency_management_animals,emergency_management_humans).
emergency(diabetes_mellitus,ketoacidosis).
