% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_diseases,diabetes_mellitus,common).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production_by_pancreas).
caused_by(diabetes_mellitus,cell_unresponsiveness_to_insulin).
produces(pancreas,insulin).
is_a(insulin,hormone).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
meaning(polydipsia,excessive_thirst).
meaning(polyuria,excessive_urination).
meaning(polyphagia,excessive_hunger).
known_as(polydipsia_polyuria_polyphagia,three_ps).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(cardiovascular_disorders,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorders,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorders,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorders,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(health_complications,lead_from_untreated_diabetes,many).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
administered_by(insulin_replacement_therapy,insulin_injection).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
{ manages(lifestyle_modification,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
is_a(gestational_diabetes,diabetes_form).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_shortly_after(gestational_diabetes,delivery) :- not -resolves_shortly_after(gestational_diabetes,delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(attack_on_beta_cells,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from_birth(type_1_diabetes) :- not -present_from_birth(type_1_diabetes).
develops_early_in_life(type_1_diabetes) :- not -develops_early_in_life(type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
consequence(insulin_resistance,glucose_remains_in_bloodstream).
-absorbed_by_cells(glucose,type_2_diabetes).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ caused_by(diabetes_mellitus,genetic_condition) }.
{ caused_by(diabetes_mellitus,pancreatic_disease) }.
{ caused_by(diabetes_mellitus,certain_medication) }.
{ caused_by(diabetes_mellitus,certain_chemical) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(pancreatitis,pancreatic_disease).
example_of(glucocorticoid,certain_medication).
example_of(drug_used_after_organ_transplantation,certain_medication).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people_worldwide(diabetes_mellitus,200000000,1990).
diagnosed_people_worldwide(diabetes_mellitus,828000000,2024).
increased_sharply(diagnosed_people_worldwide,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(people_with_diabetes,unaware_of_condition,majority).
more_than_percent(people_with_diabetes,unaware_of_condition,50).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
more_than_percent_of_cases(type_2_diabetes,diabetes_mellitus,95).
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds(diagnosed_people_2024,projection_2045).
projection(diabetes_mellitus,adults,783000000,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
increasing(prevalence_of_diabetes) :- not -increasing(prevalence_of_diabetes).
increasing_most_dramatically_in(prevalence_of_diabetes,low_middle_income_nations).
leading_cause_of_death_rank(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure_per_year(diabetes_mellitus,healthcare,760,billion_usd).
estimated(global_expenditure_diabetes_healthcare).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(increased_thirst,diabetes_mellitus) :- not -symptom(increased_thirst,diabetes_mellitus).
symptom(frequent_urination,diabetes_mellitus) :- not -symptom(frequent_urination,diabetes_mellitus).
symptom(extreme_hunger,diabetes_mellitus) :- not -symptom(extreme_hunger,diabetes_mellitus).
symptom(unexplained_weight_loss,diabetes_mellitus) :- not -symptom(unexplained_weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue).
non_specific(blurred_vision).
non_specific(sweet_smelling_urine).
non_specific(genital_itchiness).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(individuals_with_diabetes,asymptomatic,half).
{ asymptomatic(individuals_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents_abruptly_after(type_1_diabetes,pre_clinical_phase).
onset_type(type_2_diabetes,insidious).
{ asymptomatic_for_many_years(patients_with_type_2_diabetes) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- significant_beta_cell_dysfunction(individual).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
cause(excessive_ketone_body_production,diabetic_ketoacidosis_signs).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_smell_in_breath,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
meaning(kussmaul_breathing,deep_breathing).
sign_in_severe_cases(decreased_consciousness,diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,severe_hyperglycemia).
results_in(dehydration,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
recognized_complication(hypoglycemia).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
mild_symptom(sweating).
mild_symptom(trembling).
mild_symptom(palpitations).
{ effect(impaired_cognition,hypoglycemia) }.
{ effect(confusion,hypoglycemia) }.
{ effect(seizures,hypoglycemia) }.
{ effect(coma,hypoglycemia) }.
{ effect(death,hypoglycemia) }.
{ rare(death,hypoglycemia) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers_glycemic_threshold(recurrent_hypoglycemic_episodes,symptom_onset) }.
{ mild_symptoms_absent_before_cognitive_deterioration(recurrent_hypoglycemic_episodes) }.
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication_relates_to(diabetes_mellitus,macrovascular_damage).
long_term_complication_relates_to(diabetes_mellitus,microvascular_damage).
major(long_term_complications_of_diabetes).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
percent_of_deaths_due_to(people_with_diabetes,coronary_artery_disease,75).
approximate(percent_of_deaths_due_to_coronary_artery_disease).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease_in_diabetes,eyes).
affects(microvascular_disease_in_diabetes,kidneys).
affects(microvascular_disease_in_diabetes,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retinal_damage,diabetic_retinopathy).
most_common_cause_of(diabetic_retinopathy,blindness_in_working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,eyes_via_cataract) }.
{ affects(diabetes_mellitus,eyes_via_glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_frequency(optometrist_or_ophthalmologist_visit,people_with_diabetes,1,per_year).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause_of(diabetic_nephropathy,chronic_kidney_disease).
percent_of_dialysis_patients(diabetic_nephropathy,united_states,50,more_than).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(diabetic_neuropathy,sensory_loss).
manifestation(diabetic_neuropathy,neuropathic_pain).
manifestation(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(loss_of_pain_sensation,trauma).
{ leads_to(trauma,diabetic_foot_problems) }.
example_of(ulceration,diabetic_foot_problems).
most_common_cause_of(diabetic_foot_problems,non_traumatic_lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication_associated(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,extensive_data).
based_on(causal_link_hypothesis,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
greater_risk(people_with_diabetes,gallstones,people_without_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetic_individuals,cognitive_decline,non_diabetic_individuals).
greater_rate(cognitive_decline,diabetic_individuals,non_diabetic_individuals).
shown_by(link_cognitive_deficit_diabetes,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increased_risk_of(diabetes_mellitus,dementia).
higher_risk_if_earlier_diagnosis(diabetes_mellitus,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
higher_risk_of_falls(elderly_treated_with_insulin) :- not -higher_risk_of_falls(elderly_treated_with_insulin).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,world_health_organization).
category_count(diabetes_mellitus_classification,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
more_variable_than_once_thought(diabetes_mellitus).
{ combination_of_forms(individuals_with_diabetes) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
percent_of_cases_range(type_1_diabetes,diabetes_mellitus,5,10).
most_common_type_in(type_1_diabetes,patients_under_20_years).
-used(juvenile_onset_diabetes_term).
{ adult_onset(type_1_diabetes) }.
reason_not_used(juvenile_onset_diabetes_term,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,loss_of_beta_cells).
located_in(beta_cell,pancreatic_islets).
produces(beta_cell,insulin).
leads_to(loss_of_beta_cells,severe_insulin_deficiency).
subclass(immune_mediated,type_1_diabetes).
subclass(idiopathic,type_1_diabetes).
meaning(idiopathic,without_known_cause).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
caused_by(loss_of_beta_cells,t_cell_mediated_autoimmune_attack).
leads_to(loss_of_beta_cells,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
irregular_blood_sugar(type_1_diabetes) :- not -irregular_blood_sugar(type_1_diabetes).
unpredictable_blood_sugar(type_1_diabetes) :- not -unpredictable_blood_sugar(type_1_diabetes).
caused_by(irregular_blood_sugar,very_low_insulin).
caused_by(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers_onset(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1_diabetes,several).
-stringent_evidence(viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes_responsible_for_diabetes).
narrowed_down_by(genes_responsible_for_diabetes,investigating_beta_cell_insulin_production_mutations).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_genetic_risk(environmental_response_genes,diabetes_mellitus).
example_of(metabolism,environmental_response_genes_domain).
example_of(pregnancy_symptoms,environmental_response_genes_domain).
example_of(autoimmune_disorder_development,environmental_response_genes_domain).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight_into(twin_diabetes_rates,genetic_component_of_diabetes).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_than(sibling_rate_type_2_diabetes,sibling_rate_type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_and_sibling_data,large_environmental_factor_in_type_2_diabetes).
indicates(twin_and_sibling_data,some_genetic_factor_in_type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,50,percent).
approximate(concordance_rate_type_1_diabetes).
defined_as(concordance_rate,percentage_of_identical_twins_both_having_condition).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,some_inherited_risk_type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_any_age(type_1_diabetes) }.
proportion(type_1_diabetes_cases,diagnosed_during_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_developing_in_adults).
full_name(lada,latent_autoimmune_diabetes_of_adults).
slower_onset_than(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
proportion(people,use_term_type_1_5_diabetes_for_lada,some).
unofficial_term(type_1_5_diabetes,lada).
reason_for_term(type_1_5_diabetes,slower_onset_than_type_1_diabetes_in_children).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
initially_misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -initially_misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_based_on(type_2_diabetes,age).
-misdiagnosis_based_on(type_2_diabetes,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_than(insulin_production_in_lada,insulin_production_in_type_1_diabetes).
-sufficient_for_healthy_blood_sugar(insulin_production_in_lada).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,relatively_reduced_insulin_secretion) }.
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(defective_tissue_responsiveness_to_insulin_in_type_2_diabetes,insulin_receptor).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_insulin_receptor_defects_in_defective_tissue_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases_due_to_known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
percentage_of_diabetes(type_2_diabetes,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(people_with_type_2_diabetes,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,lifestyle_changes) }.
{ reversed_by(progression_of_prediabetes_to_type_2_diabetes,lifestyle_changes) }.
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,medications_improving_insulin_sensitivity) }.
{ reversed_by(progression_of_prediabetes_to_type_2_diabetes,medications_improving_insulin_sensitivity) }.
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,medications_reducing_liver_glucose_production) }.
{ reversed_by(progression_of_prediabetes_to_type_2_diabetes,medications_reducing_liver_glucose_production) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_to_development(obesity,type_2_diabetes).
important_to_development(lack_of_physical_activity,type_2_diabetes).
important_to_development(poor_diet,type_2_diabetes).
important_to_development(stress,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
defined_by(obesity,body_mass_index_greater_than,30).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with_cases(excess_body_fat,type_2_diabetes,chinese_and_japanese_descent,30,percent).
associated_with_cases_range(excess_body_fat,type_2_diabetes,european_and_african_descent,60,80,percent).
associated_with_cases(excess_body_fat,type_2_diabetes,pima_indians_and_pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ high_waist_hip_ratio(non_obese_people) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
associated_with_increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_to_risk(type_of_dietary_fat,type_2_diabetes).
increased_risk_of(saturated_fat,type_2_diabetes).
increased_risk_of(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk_of(excessive_white_rice_eating,diabetes_mellitus) }.
especially_in(excessive_white_rice_eating,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood_later_in_life(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_medication_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
specific_side_effect(metabolic_abnormalities).
specific_side_effect(dyslipidemia).
specific_side_effect(weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(gestational_diabetes,all_pregnant_women).
screening_start_range(gestational_diabetes,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,increase_in_insulin_antagonist_hormone_levels).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_range(women_with_gestational_diabetes,found_to_have_another_form_of_diabetes_after_pregnancy,5,10,percent).
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision_throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
proportion(gestational_diabetes_cases,require_insulin,some).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health_of(untreated_gestational_diabetes,fetus) }.
{ damages_health_of(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
synonym(macrosomia,high_birth_weight).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin_levels,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin_levels,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_in(red_blood_cell_destruction,high_blood_bilirubin_level) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in_severe_cases(perinatal_death,gestational_diabetes) }.
causes(poor_placental_perfusion,perinatal_death) :- not -causes(poor_placental_perfusion,perinatal_death).
caused_by(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_with(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_if(caesarean_section,marked_fetal_distress) }.
{ performed_if(caesarean_section,increased_risk_of_injury_from_macrosomia) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
ratio(risk_of_type_2_diabetes_in_women_with_history_of_gestational_diabetes,risk_in_other_women,10,1).
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
used_to(postpartum_interventions,prevent_or_delay_progression_of_type_2_diabetes).
reason_for(postpartum_screening,higher_risk_of_type_2_diabetes_after_gestational_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inherited_form_of(mody,diabetes_mellitus).
inheritance_pattern(mody,autosomal_dominant).
caused_by(mody,single_gene_mutations).
proportion(single_gene_mutations,cause_mody,several).
causes(single_gene_mutations,defects_in_insulin_production).
full_name(mody,maturity_onset_diabetes_of_the_young).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types_of_diabetes).
prevalence_range(mody,all_diabetes_cases,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses_about_nature_of_mody).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
caused_by(mody,defective_gene).
varies_by_specific_gene_defect(mody,age_at_presentation).
varies_by_specific_gene_defect(mody,severity).
subtype_count_at_least(mody,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
alias(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_damage_of_pancreas_beta_cells).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
develops(type_1_diabetes,ketonuria).
develops(type_1_diabetes,ketosis).
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity_in(malnutrition_related_diabetes_mellitus,icd_10).
identified_in_year(icd_10,1992).
icd_10_code(malnutrition_related_diabetes_mellitus,e12).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_when(malnutrition_related_diabetes_mellitus,current_taxonomy_introduced).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
proportion(diabetes_cases,caused_by_tissue_receptors_not_responding_to_insulin,some).
occurs_with_normal_insulin_levels(tissue_receptor_nonresponse_diabetes).
separates_from_type_2_diabetes(normal_insulin_levels,tissue_receptor_nonresponse_diabetes).
very_uncommon(tissue_receptor_nonresponse_diabetes).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,defects_in_beta_cell_function) }.
type_of(autosomal_mutation,genetic_mutations).
type_of(mitochondrial_mutation,genetic_mutations).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
proportion(cases_of_abnormal_insulin_action,genetically_determined,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(disease_causing_extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,disease_causing_extensive_pancreas_damage).
example_of(cystic_fibrosis,disease_causing_extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(diseases_with_excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_once_hormone_excess_removed(diabetes_mellitus) :- not -resolved_once_hormone_excess_removed(diabetes_mellitus).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_pancreatic_beta_cells,some).
proportion(toxins,increase_insulin_resistance,some).
proportion(drugs,increase_insulin_resistance,some).
especially_increases_insulin_resistance(glucocorticoids).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
definition(double_diabetes,type_1_diabetic_becomes_insulin_resistant).
definition(double_diabetes,type_1_diabetic_has_family_history_of_type_2_diabetes).
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
first_discovered_in_year(double_diabetes,1990).
first_discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk_of(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed_by_some_researchers(insulin_resistance_in_brain_caused_by_alzheimers_disease,type_3_diabetes).
proportion(researchers,reject_type_3_diabetes_label,some).
reason_for_rejection(type_3_diabetes_label,avoid_confusion_with_other_types_classified_as_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used_in_human_health_care(type_3_diabetes).
-commonly_used_in_human_health_care(type_4_diabetes).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood_into_cells).
regulates_uptake_into(insulin,liver).
regulates_uptake_into(insulin,adipose_tissue).
regulates_uptake_into(insulin,muscle).
-regulates_uptake_via_insulin(smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,all_forms_of_diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,all_forms_of_diabetes_mellitus).
caused_by(insulin_deficiency,insulin_regulates_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(intestinal_absorption_of_food).
glucose_source(glycogenolysis).
glucose_source(gluconeogenesis).
synonym(glycogenolysis,breakdown_of_glycogen).
storage_form_of_glucose(glycogen).
found_in(glycogen,liver).
definition(gluconeogenesis,generation_of_glucose_from_non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role_in_regulating_glucose_levels(insulin).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_transport_into_fat_cells) }.
{ stimulates(insulin,glucose_transport_into_muscle_cells) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose) :- not -released_in_response_to(insulin,rising_blood_glucose).
occurs_after(rising_blood_glucose,eating) :- not -occurs_after(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
proportion(body_cells,use_insulin_to_absorb_glucose,two_thirds).
used_to(insulin_glucose_absorption,use_as_fuel).
used_to(insulin_glucose_absorption,conversion_to_other_needed_molecules).
used_to(insulin_glucose_absorption,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release_from_beta_cells).
results_in(lower_blood_glucose,glycogen_breakdown_to_glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controlled_by(glycogen_breakdown_process,glucagon).
is_a(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
not_absorbed_properly(glucose,body_cells_requiring_it) :- insufficient_insulin.
not_absorbed_properly(glucose,body_cells_requiring_it) :- insulin_resistance.
not_absorbed_properly(glucose,body_cells_requiring_it) :- defective_insulin.
not_stored_appropriately(glucose,liver) :- insufficient_insulin.
not_stored_appropriately(glucose,muscle) :- insufficient_insulin.
not_stored_appropriately(glucose,liver) :- insulin_resistance.
not_stored_appropriately(glucose,muscle) :- insulin_resistance.
not_stored_appropriately(glucose,liver) :- defective_insulin.
not_stored_appropriately(glucose,muscle) :- defective_insulin.
synonym(cells_respond_poorly_to_insulin,insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insufficient_insulin_action,persistently_high_blood_glucose).
net_effect(insufficient_insulin_action,poor_protein_synthesis).
net_effect(insufficient_insulin_action,other_metabolic_derangements).
example_of(metabolic_acidosis,other_metabolic_derangements).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
kidneys_cannot_absorb_all_glucose :- prolonged_excess_blood_glucose.
reach_threshold_of_reabsorption(kidneys) :- prolonged_excess_blood_glucose.
extra_glucose_passed_in_urine :- kidneys_cannot_absorb_all_glucose.
synonym(extra_glucose_in_urine,glycosuria).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(glucose_in_urine,osmotic_pressure_of_urine).
inhibits(glucose_in_urine,water_reabsorption_by_kidney).
results_in(inhibited_water_reabsorption,polyuria).
results_in(inhibited_water_reabsorption,increased_fluid_loss).
synonym(increased_urine_production,polyuria).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_osmotically_from(lost_blood_volume,water_in_body_cells).
replaced_osmotically_from(lost_blood_volume,other_body_compartments).
causes(osmotic_replacement_of_blood_volume,dehydration).
causes(osmotic_replacement_of_blood_volume,polydipsia).
synonym(increased_thirst,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(increased_appetite,polyphagia).
synonym(excessive_food_intake,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,demonstrating_any_one_of_listed_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed_by(positive_result_diabetes_mellitus,repeat_of_any_method_on_different_day) :- absent(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_measurement,diabetes_mellitus).
preferable_because(fasting_glucose_measurement,ease_of_measurement).
preferable_because(fasting_glucose_measurement,considerable_time_commitment_of_glucose_tolerance_testing).
duration(glucose_tolerance_test,2,hours).
-offers_prognostic_advantage_over(glucose_tolerance_test,fasting_glucose_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements_at_or_above_threshold,diabetes_mellitus).
fasting_glucose_threshold(diabetes_mellitus,"7.0",mmol_per_l).
fasting_glucose_threshold(diabetes_mellitus,126,mg_per_dl).
number_of_measurements_required(diabetes_mellitus,2).
according_to(current_definition,diagnostic_criterion_for_diabetes_mellitus).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
fasting_glucose_range(impaired_fasting_glucose,"6.1","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,110,125,mg_per_dl).
defined_by(impaired_fasting_glucose,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
plasma_glucose_at_least(impaired_glucose_tolerance,"7.8",mmol_per_l).
plasma_glucose_at_least(impaired_glucose_tolerance,140,mg_per_dl).
plasma_glucose_not_over(impaired_glucose_tolerance,"11.1",mmol_per_l).
plasma_glucose_not_over(impaired_glucose_tolerance,200,mg_per_dl).
measured_after(impaired_glucose_tolerance,oral_glucose_load,2,hours).
oral_glucose_load_amount(75,grams).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
is_a(impaired_fasting_glucose,prediabetic_state).
is_a(impaired_glucose_tolerance,prediabetic_state).
major_risk_factor_for(impaired_glucose_tolerance,progression_to_diabetes_mellitus).
major_risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
fasting_glucose_range(impaired_fasting_glucose_ada,"5.6","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose_ada,100,125,mg_per_dl).
uses_since_year(ada,impaired_fasting_glucose_ada,2003).
different_from(impaired_fasting_glucose_ada,impaired_fasting_glucose).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_of_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_of_death_from_any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor_of(islet_autoimmunity,onset_of_type_1_diabetes) }.
{ strong_predictor_of(multiple_antibodies,onset_of_type_1_diabetes) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_of_cases(type_2_diabetes,diabetes_mellitus,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(maintaining_normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_over_90_minutes_per_day,diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_in_preventing(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
effective_in_preventing(choosing_good_fats,diabetes_mellitus).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with_increased_risk(tobacco_smoking,diabetes_mellitus).
associated_with_increased_risk(tobacco_smoking,diabetes_complications).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,tobacco_smoking_increases_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(excess_weight,type_2_diabetes).
modifiable_risk_factor(unhealthy_diet,type_2_diabetes).
modifiable_risk_factor(physical_inactivity,type_2_diabetes).
modifiable_risk_factor(tobacco_use,type_2_diabetes).
similar_relationship_in_all_regions(type_2_diabetes,main_modifiable_risk_factors).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(underlying_determinants_of_diabetes,reflect_forces_of_change).
driving_force(globalization,social_economic_cultural_change).
driving_force(urbanization,social_economic_cultural_change).
driving_force(population_aging,social_economic_cultural_change).
driving_force(general_health_policy_environment,social_economic_cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
significant_impact_on(diabetes_comorbidities,medical_expenses).
significant_impact_on(diabetes_comorbidities,related_costs).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated_more_likely(diabetes_mellitus,respiratory_infection).
demonstrated_more_likely(diabetes_mellitus,urinary_tract_infection).
demonstrated_more_likely(diabetes_mellitus,skin_infection).
demonstrated_more_likely(diabetes_mellitus,atherosclerosis).
demonstrated_more_likely(diabetes_mellitus,hypertension).
demonstrated_more_likely(diabetes_mellitus,chronic_kidney_disease).
increased_risk_of(diabetes_mellitus,infection_and_complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_mellitus,covid_19_infection).
prevalence_range(covid_19,diabetes_mellitus,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
critical_for(adequate_glycemic_control,managing_diabetes).
critical_for(adequate_glycemic_control,preventing_or_postponing_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate_than(autoimmune_disorders_in_type_1_diabetes,autoimmune_disorders_in_general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes_registry,other_autoimmune_disorders,27,percent).
registry_participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_close_to_normal).
avoids(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,dietary_changes) :- not -accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,dietary_changes).
accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,exercise) :- not -accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,exercise).
accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,weight_loss) :- not -accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,weight_loss).
accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,appropriate_medications) :- not -accomplished_with(blood_sugar_close_to_normal_without_hypoglycemia,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(active_participation_in_treatment).
important_because(learning_about_diabetes,complications_less_common_and_less_severe_with_well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c_below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems_accelerating_diabetes_effects).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates_negative_effects(smoking,diabetes_mellitus) }.
{ accelerates_negative_effects(high_blood_pressure,diabetes_mellitus) }.
{ accelerates_negative_effects(metabolic_syndrome,diabetes_mellitus) }.
{ accelerates_negative_effects(obesity,diabetes_mellitus) }.
{ accelerates_negative_effects(lack_of_regular_exercise,diabetes_mellitus) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
proportion(specialized_footwear_use,widely_used,majority).
used_to(specialized_footwear,reduce_risk_of_diabetic_foot_ulcers).
used_to(specialized_footwear,relieve_pressure_on_foot).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,patients_with_diabetes,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored_efficacy(type_2_diabetes_self_management_interventions,severe_mental_illness).
insufficient_evidence(similar_results_to_general_population,type_2_diabetes_self_management_interventions_in_severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(people_with_diabetes,diabetes_education) }.
{ benefits_from(people_with_diabetes,dietary_changes) }.
{ benefits_from(people_with_diabetes,exercise) }.
goal_of(diabetes_education_and_lifestyle,short_term_blood_glucose_within_acceptable_bounds).
goal_of(diabetes_education_and_lifestyle,long_term_blood_glucose_within_acceptable_bounds).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modifications,control_blood_pressure).
recommended_because(lifestyle_modifications,higher_cardiovascular_risk_with_diabetes).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ prevents(weight_loss,progression_from_prediabetes_to_type_2_diabetes) }.
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ results_in(weight_loss,partial_remission_of_diabetes) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,people_with_diabetes).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended_for(mediterranean_diet,diabetes_mellitus) :- not -recommended_for(mediterranean_diet,diabetes_mellitus).
recommended_for(low_carbohydrate_diet,diabetes_mellitus) :- not -recommended_for(low_carbohydrate_diet,diabetes_mellitus).
recommended_for(dash_diet,diabetes_mellitus) :- not -recommended_for(dash_diet,diabetes_mellitus).
-evidence_supports_over_others(one_dietary_pattern,healthy_dietary_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
ada_statement(reducing_overall_carbohydrate_intake,most_evidence_for_improving_glycemia).
viable_approach(low_or_very_low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
viable_approach(low_or_very_low_carbohydrate_diet,type_2_diabetes_reducing_antiglycemic_medications_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(diet_achieving_weight_loss,overweight_people_with_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
is_a(tagatose,nutritive_low_calorie_sweetener).
identified_in_year(cochrane_review_2020,2020).
unclear_results(cochrane_review_2020,hba1c).
unclear_results(cochrane_review_2020,body_weight).
unclear_results(cochrane_review_2020,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty_level(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,health_related_quality_of_life).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
increasing_prevalence(type_2_diabetes,pediatric_diabetes).
proportion_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
proportion(type_2_diabetes_pediatric_new_diagnoses,approximately_33_percent,some).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
risk_factor(obesity,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk_of_complications(children_with_type_2_diabetes).
complication(insulin_resistance,children_with_type_2_diabetes).
complication(hyperglycemia,children_with_type_2_diabetes).
complication(polyuria,children_with_type_2_diabetes).
complication(ketosis,children_with_type_2_diabetes).
complication(dehydration,children_with_type_2_diabetes).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_diabetes_complications_in_children).
needed_to_prevent(screening,long_term_diabetes_complications_in_children).
needed_to_prevent(treatment,long_term_diabetes_complications_in_children).
needed_to_prevent(education,long_term_diabetes_complications_in_children).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts_at_age(type_2_diabetes,10,years) :- not -screening_starts_at_age(type_2_diabetes,10,years).
screening_applies_to(type_2_diabetes,obese_children).
screening_applies_to(type_2_diabetes,children_with_at_least_two_risk_factors).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes_in_children,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes_in_children,fasting_glucose_above,126,mg_per_dl).
applies_to_criterion(fasting_glucose_above_126,children_with_overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ includes(differentiating_type_1_from_type_2,fasting_blood_insulin_assessment) }.
{ includes(differentiating_type_1_from_type_2,c_peptide_assessment) }.
{ includes(differentiating_type_1_from_type_2,autoantibody_determination_for_type_1_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle_practices).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2_diabetes,daily_exercise,60,minutes).
lifestyle_change(children_with_type_2_diabetes,reduced_screen_time).
lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose_per_day(metformin,500,mg).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children_with_blood_glucose_above_250_mg_per_dl_and_hba1c_above_8_5_percent).
blood_glucose_threshold(insulin_use_children,250,mg_per_dl).
hba1c_threshold(insulin_use_children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_for_children,integration_of_family_and_health_care_team).
requires(diabetes_management_for_children,committed_and_continuous_involvement).
used_to(family_and_health_care_team_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ member_of(pediatric_endocrinologist,childrens_diabetes_health_care_team) }.
{ member_of(physician_trained_in_pediatric_diabetes,childrens_diabetes_health_care_team) }.
{ member_of(diabetes_specialist_nurse,childrens_diabetes_health_care_team) }.
{ member_of(registered_dietitian,childrens_diabetes_health_care_team) }.
{ member_of(psychologist,childrens_diabetes_health_care_team) }.
{ member_of(social_worker,childrens_diabetes_health_care_team) }.
{ member_of(child_life_specialist,childrens_diabetes_health_care_team) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal_of(health_care_team,empower_child_to_make_informed_decisions).
goal_of(child_family,empower_child_to_make_informed_decisions).
empower_for(child,informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(medications_used_to_treat_diabetes,act_by_lowering_blood_sugar,most).
acts_through_different_mechanisms(medications_used_to_treat_diabetes).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
broad_consensus(tight_glucose_control_reduces_complications).
fewer_complications_if(tight_glucose_control,people_with_diabetes).
defined_as(tight_glucose_control,keeping_blood_glucose_within_normal_ranges).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(appropriate_tight_glucose_control,people_with_diabetes_later_in_life).
debated(cost_effective_tight_glucose_control,people_with_diabetes_later_in_life).
{ more_significant_risk(hypoglycemia,people_with_diabetes_later_in_life) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication_classes,exist,several).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
most_closely_matches(basal_bolus,normal_insulin_release).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(people_with_type_2_diabetes,eventually_require_injectable_treatment,some).
injectable_treatment(insulin,type_2_diabetes).
injectable_treatment(glp_1_agonist,type_2_diabetes).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
decreases(metformin,mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
works_by(metformin,decrease_liver_glucose_production).
works_by(metformin,increase_glucose_stored_in_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
proportion(other_drug_groups,mainly_oral,most).
proportion(other_drug_groups,exist,several).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylurea,increase_insulin_release).
drug_group(acarbose,decrease_sugar_absorption_from_intestines).
drug_group(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretins).
example_of(glp_1,incretins).
example_of(gip,incretins).
drug_group(thiazolidinedione,increase_insulin_sensitivity).
drug_group(sglt2_inhibitor,increase_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(oral_medications,insulin_in_type_2_diabetes).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(severe_type_2_diabetes_cases,treated_with_insulin,some).
insulin_increased_gradually_until(glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
serious_complication(cardiovascular_disease,diabetes_mellitus).
proportion(international_guidelines,recommend_blood_pressure_target_below_140_90,many).
blood_pressure_target_below(diabetes_mellitus,140,90,mmHg).
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
limited_evidence(lower_blood_pressure_targets,diabetes_mellitus).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
finding(systematic_review,2016,potential_harm_blood_pressure_target_below_140).
finding(systematic_review,2019,no_additional_benefit_blood_pressure_130_to_140).
increased_risk(adverse_events,blood_pressure_lowering_130_to_140).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommended_by(ada_2015,renin_angiotensin_inhibitor,diabetes_with_albuminuria).
recommended_to_reduce(renin_angiotensin_inhibitor,progression_to_end_stage_renal_disease).
recommended_to_reduce(renin_angiotensin_inhibitor,cardiovascular_events).
recommended_to_reduce(renin_angiotensin_inhibitor,death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
some_evidence(aceis_superior_to_arbs_and_aliskiren,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
finding(recent_review,similar_effects_aceis_arbs_on_cardiovascular_and_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-additional_benefit(combining_aceis_arbs).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_for_cardiovascular_prevention,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by_some(aspirin,high_cardiovascular_risk_people).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommended_by(ada_2015,low_dose_aspirin,adults_with_diabetes_intermediate_cardiovascular_risk).
basis(ada_2015_aspirin_recommendation,expert_consensus_or_clinical_experience).
reasonable(low_dose_aspirin,adults_with_diabetes_intermediate_cardiovascular_risk).
ten_year_cardiovascular_risk_range(intermediate_risk,5,10,percent).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,type_1_or_type_2_diabetes_without_confirmed_cardiovascular_disease).
applies_to(nice,england_and_wales).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_and_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_and_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
proportion(people_with_obesity_and_type_2_diabetes,maintain_normal_blood_sugar_after_weight_loss_surgery,many).
decreased(long_term_mortality,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk_below(weight_loss_surgery,1,percent).
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,weight_loss_surgery_appropriateness).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consider(weight_loss_surgery,unable_to_control_weight_and_blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_with_severe_complications) }.
example_complication(end_stage_kidney_disease_requiring_kidney_transplantation,type_1_diabetes).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompressions) }.
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn_predisposes_peripheral_nerves_to_compression_at_narrowing_sites).
theory(majority_of_dpn_symptoms_due_to_nerve_compression).
treatable(nerve_compression).
theory(-symptoms_attributable_to(dpn_itself)).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_mainly_outside_hospitals(diabetes_care,general_practitioner_system_countries) }.
example_of(united_kingdom,general_practitioner_system_countries).
hospital_specialist_care_only_for(complications).
hospital_specialist_care_only_for(difficult_blood_sugar_control).
hospital_specialist_care_only_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_care(general_practitioners,specialists,other_circumstances).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
led_to(social_prescribing,slight_improvement_blood_sugar_control,type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_for_type_2_diabetes,computer_based_self_management_interventions).
purpose(computer_based_self_management_interventions,tailored_responses_to_facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-adequate_evidence(computer_based_self_management_interventions,cholesterol).
-adequate_evidence(computer_based_self_management_interventions,blood_pressure).
-adequate_evidence(computer_based_self_management_interventions,behavioral_change).
-adequate_evidence(computer_based_self_management_interventions,depression).
-adequate_evidence(computer_based_self_management_interventions,weight).
-adequate_evidence(computer_based_self_management_interventions,health_related_quality_of_life).
-adequate_evidence(computer_based_self_management_interventions,other_biological_cognitive_emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,382000000,2013).
estimated_cases(diabetes_mellitus,worldwide,108000000,1980).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_in_year(diabetes_mellitus,adults,"4.7",percent,1980).
adjusted_for(prevalence,age_structure).
nearly_double(prevalence_2013,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_cases,90).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rates,women,men).
proportion(populations_with_higher_type_2_incidence,male_excess_in_diabetes,many).
{ caused_by(male_excess_in_diabetes,sex_related_differences_in_insulin_sensitivity) }.
{ caused_by(male_excess_in_diabetes,obesity_consequences) }.
{ caused_by(male_excess_in_diabetes,regional_body_fat_deposition) }.
{ caused_by(male_excess_in_diabetes,high_blood_pressure) }.
{ caused_by(male_excess_in_diabetes,tobacco_smoking) }.
{ caused_by(male_excess_in_diabetes,alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_in_year(diabetes_mellitus,1500000,2012,who).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable_to(high_blood_glucose_and_complications,2200000,worldwide).
often(listed_as_underlying_cause(cardiovascular_disease_and_complications,death_certificates)).
leads_to(complications,premature_death) :- not -leads_to(complications,premature_death).
example_complication(kidney_failure,diabetes_mellitus).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths_in_year(diabetes_mellitus,4000000,2017,idf).
estimated_using(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_throughout_world(diabetes_mellitus).
more_common_in(diabetes_mellitus,more_developed_countries) :- not -more_common_in(diabetes_mellitus,more_developed_countries).
more_common_in(type_2_diabetes,more_developed_countries) :- not -more_common_in(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase_in_rates(diabetes_mellitus,low_and_middle_income_countries).
deaths_share_percent_over(diabetic_deaths,low_and_middle_income_countries,80).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase(diabetes_prevalence,asia).
expected_fastest_increase(diabetes_prevalence,africa).
{ most_people_with_diabetes_live_in(asia_and_africa,2030) }.
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(diabetes_increase_developing_countries,urbanization).
follows_trend(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyles).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
marked_by(global_nutrition_transition,high_energy_dense_nutrient_poor_foods).
often(high_in(these_foods,sugar_and_saturated_fats)).
alias(western_style_diet,global_nutrition_transition_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_percent(global_diabetes_cases,48,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence_in_year(prediabetes,us_adults,38,percent,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
among_first_diseases_described(diabetes_mellitus).
mentioned_in(egyptian_manuscript,too_great_emptying_of_the_urine).
date_bce(egyptian_manuscript,1500).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,drink_recommendation_for_too_great_emptying_of_the_urine).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases_were(type_1_diabetes)).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
term_first_used_in_year_bce(diabetes,230).
first_used_by(diabetes,apollonius_of_memphis).
nationality(apollonius_of_memphis,greek).
meaning(diabetes,to_pass_through).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare_during(diabetes_mellitus,roman_empire).
cases_seen_by(galen,2).
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ caused_by(rarity_of_diabetes_in_roman_empire,diet_and_lifestyle) }.
{ caused_by(rarity_of_diabetes_in_roman_empire,symptoms_observed_only_in_advanced_stage) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named_by(diabetes,galen,diarrhea_of_the_urine).
latin_name(diarrhea_of_the_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes,indian_physicians,sixth_century_ce).
classified_as(diabetes,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
author_hypothesis(blood_dissolution_and_urine_flow_through_combination_of_salts).
author_expects(urine,saltish_more_than_sweet).
difficult_to_demonstrate(why_urine_of_diabetics_is_sweet).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
author_claims(urine_deprived_of_salt_taste).
caused_by(urine_lacks_salt_taste,several_salts_of_different_nature_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(salts_mingled_with_acid_lose_sharpness,experiments_among_chymists).
rebated_or_lost(sharpness,salts_of_different_kind,mingled_with_acid).
example_of_salt_kind(fixed,different_kind_of_salt).
example_of_salt_kind(volatile,different_kind_of_salt).
-salt(urine,diabetes_mellitus).
no_reason_to_wonder(urine_in_diabetes_mellitus_not_salt).
caused_by(no_reason_to_wonder(urine_in_diabetes_mellitus_not_salt),salts_mingled_with_acid_lose_sharpness).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
sweet(urine,diabetes_mellitus,wonderfully).
similar_taste(urine_in_diabetes_mellitus,sugar).
similar_taste(urine_in_diabetes_mellitus,honey).
-easy_to_explain(sweetness_of_urine,diabetes_mellitus).
% s258: "—Thomas Willis (1684).
author_of_quote(thomas_willis,1684).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_with_detailed_reference(diabetes_mellitus,aretaeus_of_cappadocia).
period_of_work(aretaeus_of_cappadocia,second_or_early_third_century_ce).
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms_of_diabetes_mellitus).
described(aretaeus_of_cappadocia,course_of_diabetes_mellitus).
attributed_to(diabetes_mellitus,moisture,aretaeus_of_cappadocia).
attributed_to(diabetes_mellitus,coldness,aretaeus_of_cappadocia).
reflects_belief_in(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,excessive_thirst).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in_west_until_year(work_of_aretaeus_of_cappadocia,1552).
first_latin_edition_published(work_of_aretaeus_of_cappadocia,venice,1552).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_conditions(diabetes_type_a,diabetes_type_b,sushruta).
identified_as_separate_conditions(diabetes_type_a,diabetes_type_b,charaka).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_period(two_types_of_diabetes,400,500,ce).
first_time(identification_of_two_types_of_diabetes).
associated_with(diabetes_type_a,youth).
associated_with(diabetes_type_b,being_overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed_in_decade(effective_treatment_for_diabetes_mellitus,early_twentieth_century).
isolated_and_purified(frederick_banting,insulin,1921).
isolated_and_purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_and_purification_of_insulin,development_of_npg_insulin).
developed_in_decade(nph_insulin,1940).
long_acting(nph_insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
etymology(diabetes,latin_diabetes).
etymology(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
pronunciation_variants(diabetes,2).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word_as_name_for_disease(aretaeus_of_cappadocia,diabetes,diabetes_mellitus).
intended_meaning(diabetes,excessive_discharge_of_urine).
nationality(aretaeus_of_cappadocia,ancient_greek).
profession(aretaeus_of_cappadocia,physician).
floruit_century(aretaeus_of_cappadocia,second_century_ce).
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
etymology(diabetes,diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
language_of(diabainein,greek).
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,diabete).
first_recorded_year_approx(diabetes,1425).
recorded_in(diabetes,medical_text).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
etymology(mellitus,classical_latin_mellitus).
meaning(mellitus,sweetened_with_honey).
meaning(mellitus,honey_sweet).
root_of(mellitus,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
language_of(mel,latin).
suffixed_with(mel,itus).
adjective_forming_suffix(itus).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation_for(mellitus_added_to_diabetes,disease).
noticed_because(thomas_willis,urine_honey_sweet,diabetes_mellitus).
taste(urine,diabetes_mellitus,honey_sweet).
equivalent(honey_sweet_taste_of_urine,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_taste_in_diabetic_urine(ancient_greeks).
noticed_taste_in_diabetic_urine(chinese).
noticed_taste_in_diabetic_urine(egyptians).
noticed_taste_in_diabetic_urine(indians).
noticed_before_millennia(taste_in_diabetic_urine,thomas_willis).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts_to_improve_care_of_diabetes_mellitus).
year_of(st_vincent_declaration,1989).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_care_of_diabetes_mellitus,quality_of_life).
important(improving_care_of_diabetes_mellitus,life_expectancy).
important(improving_care_of_diabetes_mellitus,economic_reasons).
shown_to_be(expenses_due_to_diabetes_mellitus,major_drain_on_health_resources).
drain_on(diabetes_mellitus,productivity_related_resources).
drain_on(diabetes_mellitus,healthcare_systems).
drain_on(diabetes_mellitus,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
proportion(countries,established_national_diabetes_programmes,several).
established_to(national_diabetes_programmes,improve_treatment_of_diabetes_mellitus).
success_level(national_diabetes_programmes,mixed).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes_against_people_with_diabetes_mellitus).
describes(diabetes_stigma,judgment_against_people_with_diabetes_mellitus).
describes(diabetes_stigma,discrimination_against_people_with_diabetes_mellitus).
describes(diabetes_stigma,prejudice_against_people_with_diabetes_mellitus).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_diabetes_results_from_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_diabetes_results_from_poor_lifestyle).
stems_from(diabetes_stigma,idea_diabetes_results_from_unhealthy_food_choices) :- not -stems_from(diabetes_stigma,idea_diabetes_results_from_unhealthy_food_choices).
particularly_applies(idea_of_poor_lifestyle_cause,type_2_diabetes).
other_causal_factor(genetics,diabetes_mellitus).
other_causal_factor(social_determinants_of_health,diabetes_mellitus).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario_of(diabetes_stigma,diabetes_status_affecting_marriage_proposals).
scenario_of(diabetes_stigma,diabetes_status_affecting_workplace_employment).
scenario_of(diabetes_stigma,diabetes_status_affecting_social_standing_in_communities).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ has(people_with_diabetes_mellitus,negative_beliefs_about_themselves) }.
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,higher_diabetes_specific_distress) :- not -associated_with(self_stigma,higher_diabetes_specific_distress).
associated_with(self_stigma,lower_self_efficacy) :- not -associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,higher_rates_of_depression) :- not -associated_with(self_stigma,higher_rates_of_depression).
associated_with(self_stigma,poorer_provider_patient_interactions_during_diabetes_care) :- not -associated_with(self_stigma,poorer_provider_patient_interactions_during_diabetes_care).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies_widely(diabetes_burden,between_countries).
varies_widely(diabetes_burden,within_countries).
varies_widely(access_to_care,between_countries).
varies_widely(access_to_care,within_countries).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
higher_than(rise_in_diabetes_prevalence_low_middle_income_countries,rise_in_diabetes_prevalence_high_income_countries).
period(rise_in_diabetes_prevalence,1990,2022).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_aged_30_and_over_with_diabetes_mellitus,not_taking_medication,majority).
year_of(not_taking_medication_statistic,2022).
lowest_treatment_coverage(low_and_middle_income_countries,2022).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
analysis_of(pooled_analysis,population_based_studies,1108).
estimated(pooled_analysis,treatment_not_increased_enough_to_keep_pace_with_rising_prevalence).
proportion(countries,treatment_not_keeping_pace_with_prevalence,most).
especially_in(treatment_not_keeping_pace,low_and_middle_income_countries).
treatment_coverage_gap(women,1990,56,percentage_points).
treatment_coverage_gap(men,1990,43,percentage_points).
treatment_coverage_gap(women,2022,78,percentage_points).
treatment_coverage_gap(men,2022,71,percentage_points).
widened(treatment_coverage_gap_between_countries,1990,2022).
reported_by(who,2021,essential_diabetes_medicines_available_in_about_half_of_facilities_in_low_and_lower_middle_income_countries).
availability_facilities_percent(essential_diabetes_medicines,low_and_lower_middle_income_countries,50,percent).
availability_facilities_percent(essential_diabetes_medicines,global,80,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_of_diabetes_adults_aged_20_to_79,252000000,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs_between(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier_in_life(type_2_diabetes,south_asian_people) :- not -develops_earlier_in_life(type_2_diabetes,south_asian_people).
develops_at_normal_bmi(type_2_diabetes,south_asian_people) :- not -develops_at_normal_bmi(type_2_diabetes,south_asian_people).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani_participants).
study_population(british_bangladeshi_participants).
diagnosed_earlier_years(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes,8,years).
lower_bmi(high_genetic_risk_group,3,kg_per_m2).
compared_with(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented_disparity(type_2_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,2018,2019,age_standardised).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",report_diabetes_or_high_blood_sugar).
prevalence(first_nations_adults,diabetes_or_high_blood_sugar,17,percent).
prevalence(non_indigenous_adults,diabetes_or_high_blood_sugar,"6.1",percent).
higher_rates(first_nations_adults,remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk_of_diabetes_mellitus) :- not -associated_with(socioeconomic_disadvantage,higher_risk_of_diabetes_mellitus).
associated_in_many_settings(socioeconomic_disadvantage,higher_risk).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year,2011,studies,23).
associated_with(lower_education,higher_incidence_of_type_2_diabetes).
associated_with(lower_occupation,higher_incidence_of_type_2_diabetes).
associated_with(lower_income,higher_incidence_of_type_2_diabetes).
relative_risk_range(lower_socioeconomic_status,type_2_diabetes,"1.3","1.4").
limited_data(low_and_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
less_consistent(relationship_socioeconomic_disadvantage_diabetes_risk,outside_high_income_settings).
systematic_review_in(china).
{ associated_with(lower_education,higher_prevalence_of_diabetes_mellitus) }.
unclear(association,income,diabetes_prevalence).
unclear(association,occupation,diabetes_prevalence).
noted_by_authors(opposite_pattern_in_some_rapidly_developing_low_and_middle_income_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs_between(patterns_of_diabetes,men_and_women).
differs_between(patterns_of_diabetes,regions).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence_age_standardised(women,2022,"13.9",percent).
prevalence_age_standardised(men,2022,"14.3",percent).
similar(prevalence_women,prevalence_men).
higher_in(prevalence,men,high_income_western_countries,most).
higher_in(prevalence,women,sub_saharan_africa,most).
higher_in(prevalence,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,women,high_income_western_countries,most).
higher_in(treatment_coverage,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,men,sub_saharan_africa,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_at_lower_bmi(men,type_2_diabetes) :- not -diagnosed_at_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease,men).
higher_relative_risk(women_with_type_2_diabetes,death,men).
higher_than(absolute_cardiovascular_mortality_men,absolute_cardiovascular_mortality_women).
less_likely(women,guideline_recommended_cardiovascular_risk_reduction).
particularly_less_likely(younger_women,guideline_recommended_cardiovascular_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_and_ethnic_minorities,diabetes_mellitus).
higher_than(prevalence_minorities,prevalence_non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_developing(us_adults,type_2_diabetes,40,percent).
chance_of_developing_more_than(hispanic_latino_adults,type_2_diabetes,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans).
proportion(african_americans,more_likely_diagnosed,much).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
caused_by(develops_at_lower_bmi,differences_in_visceral_fat_compared_to_other_races).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
highly_underreported(diabetes_mellitus,asian_american_people).
ratio(undiagnosed_cases_asian_american,cases,1,3).
ratio(undiagnosed_cases_nation_average,cases,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_ratio(people_with_diabetes_and_neuropathic_symptoms,those_without_symptoms,2,unemployed).
neuropathic_symptom(numbness_in_feet_or_hands).
neuropathic_symptom(tingling_in_feet_or_hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(diabetes_related,united_states,lowest_income_communities,526,per_10000,2010).
er_visit_rate(diabetes_related,united_states,highest_income_communities,236,per_10000,2010).
higher_than(er_rate_lowest_income,er_rate_highest_income).
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
proportion_percent(diabetes_related_er_visits,uninsured,"9.4",approximately).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experiences(women,diabetes_and_diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues_associated_with_diabetes(women).
example_of(eating_disorders,mental_health_issues_associated_with_diabetes).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,3,housebound).
caused_by(housebound,societal_pressures_on_people_with_diabetes_mellitus).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_more_medical_help(women).
receive_less_help(women,men_of_same_race_and_economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with_diabetes_care(transgender_people).
report_less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_terms(type_1_diabetes,childhood_onset_diabetes).
replaced_terms(type_1_diabetes,juvenile_diabetes).
replaced_terms(type_1_diabetes,insulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_1_diabetes,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_terms(type_2_diabetes,adult_onset_diabetes).
replaced_terms(type_2_diabetes,obesity_related_diabetes).
replaced_terms(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_2_diabetes,several).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(diabetes_types_beyond_type_1_and_type_2).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
used_to(sugar_diabetes,differentiate_diabetes_mellitus_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
caused_by(-develops(birds,diabetes_mellitus),unusually_high_tolerance_for_elevated_blood_glucose).
% s318: There is some indication that amphibians have the ability to develop diabetes.
proportion(amphibians,ability_to_develop_diabetes,some).
indication_of(amphibians,ability_to_develop_diabetes).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
occurs_in(diabetes_mellitus,dogs) :- not -occurs_in(diabetes_mellitus,dogs).
occurs_in(diabetes_mellitus,cats) :- not -occurs_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
according_to_some_sources(more_prone_than(male_cats,female_cats,diabetes_mellitus)).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(all_dog_breeds,diabetes_mellitus) }.
{ affected_by(all_cat_breeds,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_to_develop_diabetes,some).
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes).
similarity_degree(feline_diabetes,type_2_diabetes,strikingly).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk_than(burmese,other_cat_breeds,diabetes_mellitus).
higher_risk_than(russian_blue,other_cat_breeds,diabetes_mellitus).
higher_risk_than(abyssinian,other_cat_breeds,diabetes_mellitus).
higher_risk_than(norwegian_forest_cat,other_cat_breeds,diabetes_mellitus).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_of_diabetes_in_cats(fluid_loss) }.
{ symptom_of_diabetes_in_cats(polyuria) }.
{ course(diabetes_in_cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
recognized_in(long_term_complications_of_diabetes,humans).
much_rarer_in(long_term_complications_of_diabetes,animals,humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_in_animals,treatment_principles_in_humans).
treatment_principle(weight_loss).
treatment_principle(oral_antidiabetics).
treatment_principle(subcutaneous_insulin).
similar_to(emergency_management_in_animals,emergency_management_in_humans).
emergency_of_diabetes(ketoacidosis).
