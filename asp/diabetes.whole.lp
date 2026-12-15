% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,group_of_endocrine_diseases).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_diseases,is_diabetes_mellitus,"common").
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
due_to(diabetes_mellitus,reduced_insulin_production_by_pancreas).
due_to(diabetes_mellitus,unresponsiveness_of_cells_to_insulin).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
means(polydipsia,excessive_thirst).
means(polyuria,excessive_urination).
means(polyphagia,excessive_hunger).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication_if_untreated(health_complications,diabetes_mellitus) }.
proportion(health_complications,complication_if_untreated_diabetes_mellitus,"many").
complication_if_untreated(cardiovascular_system_disorder,diabetes_mellitus).
complication_if_untreated(eye_disorder,diabetes_mellitus).
complication_if_untreated(kidney_disorder,diabetes_mellitus).
complication_if_untreated(nerve_disorder,diabetes_mellitus).
% s4: The major types of diabetes are type 1 and type 2.
major_type_of(type_1_diabetes,diabetes_mellitus).
major_type_of(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type_of(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
administered_by(insulin_replacement_therapy,injection).
{ used_to_manage(anti_diabetic_medication,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
{ used_to_manage(lifestyle_modification,type_2_diabetes) }.
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
form_of(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
resolves_timing(gestational_diabetes,"shortly after delivery").
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(beta_cell_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from_birth_or_early_life(type_1_diabetes) :- not -present_from_birth_or_early_life(type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,body_resistant_to_insulin).
consequence(insulin_resistance,glucose_remains_in_bloodstream).
-absorbed_by_cells(glucose,type_2_diabetes).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ due_to(diabetes_mellitus,genetic_condition) }.
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
{ due_to(diabetes_mellitus,pancreatic_disease) }.
example_of(pancreatitis,pancreatic_disease).
{ due_to(diabetes_mellitus,certain_medications_and_chemicals) }.
example_of(glucocorticoid,certain_medications_and_chemicals).
example_of(drugs_used_after_organ_transplantation,certain_medications_and_chemicals).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
trend(people_diagnosed_with_diabetes,"increased sharply in recent decades").
prevalence(diabetes_mellitus,"200 million","worldwide 1990").
prevalence(diabetes_mellitus,"828 million","worldwide 2024").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,"two million").
proportion(people_with_diabetes,unaware_of_condition,"more than half").
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence(diabetes_mellitus,"1 in 7","adults").
proportion_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds_projection(diagnosed_diabetes_numbers,"783 million adults by 2045").
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(diabetes_prevalence,"continues to increase").
increase_most_dramatic_in(diabetes_prevalence,low_middle_income_nations).
rank_cause_of_death(diabetes_mellitus,"seventh",low_middle_income_nations).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_mellitus,"US$760 billion a year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
classic_symptom(increased_thirst,diabetes_mellitus).
classic_symptom(frequent_urination,diabetes_mellitus).
classic_symptom(extreme_hunger,diabetes_mellitus).
classic_symptom(unexplained_weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ nonspecific_symptom(fatigue,diabetes_mellitus) }.
{ nonspecific_symptom(blurred_vision,diabetes_mellitus) }.
{ nonspecific_symptom(sweet_smelling_urine_or_semen,diabetes_mellitus) }.
{ nonspecific_symptom(genital_itchiness,diabetes_mellitus) }.
due_to(genital_itchiness,candida_infection).
proportion(symptoms_of_diabetes,nonspecific,"several").
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(individuals_with_diabetes,asymptomatic,"about half").
{ asymptomatic(individuals_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents(type_1_diabetes,abruptly).
follows(type_1_diabetes_presentation,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for_many_years(patients,type_2_diabetes) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
{ occurs_in_type_2_if(diabetic_ketoacidosis,longstanding_type_2_diabetes) }.
{ occurs_in_type_2_if(diabetic_ketoacidosis,significant_beta_cell_dysfunction) }.
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
cause(excessive_ketone_body_production,diabetic_ketoacidosis_signs).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_smell_on_breath,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
means(kussmaul_breathing,deep_breathing).
sign_in_severe_cases(decreased_consciousness,diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration_secondary_to_severe_hyperglycemia).
results_in(hyperosmolar_hyperglycemic_state,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
recognized_complication_of(hypoglycemia,insulin_treatment).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
{ symptom(impaired_cognition,hypoglycemia) }.
{ symptom(confusion,hypoglycemia) }.
{ symptom(seizures,hypoglycemia) }.
{ symptom(coma,hypoglycemia) }.
{ symptom(death,hypoglycemia) }.
severity(sweating,mild).
severity(trembling,mild).
severity(palpitations,mild).
rarely(death,hypoglycemia).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers_glycemic_threshold(recurrent_hypoglycemic_episodes,symptom_onset) }.
{ mild_symptoms_absent_before_cognitive_deterioration(recurrent_hypoglycemia) }.
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication_relates_to(diabetes_mellitus,macrovascular_blood_vessel_damage).
long_term_complication_relates_to(diabetes_mellitus,microvascular_blood_vessel_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,"2 times").
proportion(deaths_in_diabetes,due_to_coronary_artery_disease,"about 75%").
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease_in_diabetes,eye).
affects(microvascular_disease_in_diabetes,kidney).
affects(microvascular_disease_in_diabetes,nerve).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retinal_damage,diabetic_retinopathy).
most_common_cause_of(diabetic_retinopathy,blindness_in_working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects_eye(diabetes_mellitus,cataract) }.
{ affects_eye(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_frequency(optometrist_or_ophthalmologist_visit,people_with_diabetes,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause_of(diabetic_nephropathy,chronic_kidney_disease).
proportion(dialysis_patients_in_united_states,due_to_diabetic_nephropathy,"over 50%").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(sensory_loss,diabetic_neuropathy).
manifestation(neuropathic_pain,diabetic_neuropathy).
manifestation(autonomic_dysfunction,diabetic_neuropathy).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(loss_of_pain_sensation,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause_of(diabetic_foot_problem,non_traumatic_lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,"extensive data and numerous cases of gallstone disease").
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetes_mellitus,cognitive_decline).
greater_rate_of_decline(diabetes_mellitus,cognitive_decline).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
risk_higher_if_earlier_diagnosis(dementia,diabetes_mellitus).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
especially(falls_in_elderly,insulin_treated).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,world_health_organization).
number_of_categories(diabetes_mellitus,"six").
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus,"more variable than once thought").
{ combination_of_forms(individuals_with_diabetes) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
proportion_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_diagnosed_in(type_1_diabetes,patients_under_20_years).
-used(juvenile_onset_diabetes,"older term").
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
{ onset_in_adulthood(type_1_diabetes) }.
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,loss_of_beta_cells).
located_in(beta_cell,pancreatic_islets).
leads_to(loss_of_beta_cells,severe_insulin_deficiency).
{ classified_as(type_1_diabetes,immune_mediated) }.
{ classified_as(type_1_diabetes,idiopathic) }.
means(idiopathic,without_known_cause).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,"majority").
cause(t_cell_mediated_autoimmune_attack,loss_of_beta_cells).
cause(loss_of_beta_cells,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
irregular_unpredictable_blood_sugar(type_1_diabetes) :- not -irregular_unpredictable_blood_sugar(type_1_diabetes).
due_to(irregular_blood_sugar,very_low_insulin).
due_to(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggered_by(type_1_diabetes_onset,environmental_factor) }.
condition_for_trigger(type_1_diabetes_onset,genetically_susceptible).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1_diabetes,"several").
-stringent_evidence(viruses_trigger_diabetes_in_humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes_responsible_for_diabetes).
narrowed_by(genes_for_diabetes,investigating_mutations_affecting_beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_genetic_risk(genes_related_to_environmental_responses,diabetes_mellitus).
example_of(metabolism,environmental_response_gene_function).
example_of(pregnancy_symptoms,environmental_response_gene_function).
example_of(autoimmune_disorder_development,environmental_response_gene_function).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_and_dizygotic_twins).
gives_insight_into(twin_diabetes_rates,genetic_component_of_diabetes).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_concordance(monozygotic_twins,dizygotic_twins,type_1_diabetes).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_sibling_rate(type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_findings,large_environmental_factor_in_type_2_diabetes).
indicates(twin_sibling_findings,some_genetic_factor_in_type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,"about 50%","identical twins").
defined_as(concordance_rate,percentage_of_two_identical_twins_both_having_condition).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,some_inherited_risk_for_type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_any_age(type_1_diabetes) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,"significant").
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(latent_autoimmune_diabetes_of_adults,type_1_diabetes_in_adults).
slower_onset(latent_autoimmune_diabetes_of_adults,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,latent_autoimmune_diabetes_of_adults).
reason_for_term(type_1_5_diabetes,slower_onset_difference).
proportion(people,use_term_type_1_5_diabetes,"some").
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
initially_misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -initially_misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_based_on(age,not_cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_insulin_production(latent_autoimmune_diabetes_of_adults,type_1_diabetes).
-sufficient_insulin_production(latent_autoimmune_diabetes_of_adults).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,relatively_reduced_insulin_secretion) }.
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involved(insulin_receptor,defective_responsiveness_in_type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_insulin_receptor_defects,type_2_diabetes).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases_due_to_known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
proportion_of_cases(type_2_diabetes,"95%").
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(people_with_type_2_diabetes,prediabetes_before_diagnosis,"many").
example_of(impaired_fasting_glucose,prediabetes).
example_of(impaired_glucose_tolerance,prediabetes).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_prediabetes_to_type_2_diabetes,lifestyle_changes) }.
{ reversed_by(progression_prediabetes_to_type_2_diabetes,lifestyle_changes) }.
{ slowed_by(progression_prediabetes_to_type_2_diabetes,medications_improving_insulin_sensitivity_or_reducing_liver_glucose_production) }.
{ reversed_by(progression_prediabetes_to_type_2_diabetes,medications_improving_insulin_sensitivity_or_reducing_liver_glucose_production) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor(obesity,type_2_diabetes).
defined_as(obesity,"body mass index greater than 30").
risk_factor(lack_of_physical_activity,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
risk_factor(stress,type_2_diabetes).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
attributable_proportion(excess_body_fat,type_2_diabetes,"30%","Chinese and Japanese descent").
attributable_proportion(excess_body_fat,type_2_diabetes,"60-80%","European and African descent").
attributable_proportion(excess_body_fat,type_2_diabetes,"100%","Pima Indians and Pacific Islanders").
% s79: Even those who are not obese may have a high waist–hip ratio.
{ high_waist_hip_ratio(non_obese_people) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases(polyunsaturated_fat,type_2_diabetes).
decreases(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excessive_white_rice_eating,diabetes_mellitus) }.
especially(white_rice_risk,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood(adverse_childhood_experiences,type_2_diabetes_later_in_life,"32%").
example_of(abuse,adverse_childhood_experiences).
example_of(neglect,adverse_childhood_experiences).
example_of(household_difficulties,adverse_childhood_experiences).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect_of(metabolic_abnormalities,antipsychotic_ssri_snri).
side_effect_of(dyslipidemia,antipsychotic_ssri_snri).
side_effect_of(weight_gain,antipsychotic_ssri_snri).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,"2-10%","pregnancies").
{ improves_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(gestational_diabetes,all_pregnant_women,"starting around 24-28 weeks gestation").
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_or_third_trimester) :- not -diagnosed_in(gestational_diabetes,second_or_third_trimester).
diagnosed_because(gestational_diabetes,increase_in_insulin_antagonist_hormone_levels).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion(women_with_gestational_diabetes,found_to_have_other_diabetes_after_pregnancy,"5-10%").
other_form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -other_form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision_throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
condition_for(insulin,gestational_diabetes,"in some cases").
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health_of(untreated_gestational_diabetes,fetus) }.
{ damages_health_of(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby_from_untreated_gestational_diabetes(macrosomia).
means(macrosomia,high_birth_weight).
risk_to_baby_from_untreated_gestational_diabetes(congenital_heart_abnormality).
risk_to_baby_from_untreated_gestational_diabetes(central_nervous_system_abnormality).
risk_to_baby_from_untreated_gestational_diabetes(skeletal_muscle_malformation).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ result_of(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in_severe_cases(perinatal_death) }.
cause_of(perinatal_death,poor_placental_perfusion) :- not -cause_of(perinatal_death,poor_placental_perfusion).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_if(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_if(caesarean_section,marked_fetal_distress) }.
{ performed_if(caesarean_section,increased_injury_risk_from_macrosomia) }.
example_of(shoulder_dystocia,injury_risk_from_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_multiplier(history_of_gestational_diabetes,type_2_diabetes,"about 10 times").
{ postpartum_screening_involves(dietary_lifestyle_and_drug_interventions) }.
used_to(postpartum_interventions,prevent_or_delay_type_2_diabetes_progression).
because(postpartum_interventions,higher_type_2_diabetes_risk).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
is_a(maturity_onset_diabetes_of_the_young,form_of_diabetes).
rare(maturity_onset_diabetes_of_the_young).
inheritance(maturity_onset_diabetes_of_the_young,autosomal_dominant).
due_to(maturity_onset_diabetes_of_the_young,single_gene_mutation).
proportion(single_gene_mutations,cause_mody,"several").
causes(single_gene_mutation,defect_in_insulin_production).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(maturity_onset_diabetes_of_the_young,three_main_types_of_diabetes).
proportion_of_cases(maturity_onset_diabetes_of_the_young,"1-2%").
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(maturity_onset_diabetes_of_the_young,early_hypotheses_about_its_nature).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(maturity_onset_diabetes_of_the_young,defective_gene).
varies_by_gene_defect(maturity_onset_diabetes_of_the_young,age_at_presentation).
varies_by_gene_defect(maturity_onset_diabetes_of_the_young,severity).
subtypes(maturity_onset_diabetes_of_the_young,"at least 14").
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(maturity_onset_diabetes_of_the_young) :- not -controllable_without_insulin(maturity_onset_diabetes_of_the_young).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-related_to(type_5_diabetes,autoimmune_damage_of_beta_cells).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd10_code(malnutrition_related_diabetes_mellitus,"E12").
icd10_year(malnutrition_related_diabetes_mellitus,"1992").
deprecated_by(malnutrition_related_diabetes_mellitus,world_health_organization).
deprecated_when(malnutrition_related_diabetes_mellitus,"1999").
reason_deprecated(malnutrition_related_diabetes_mellitus,current_taxonomy_introduced).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
proportion(diabetes_cases,caused_by_tissue_receptors_not_responding_to_insulin,"some").
normal_insulin_levels(receptor_nonresponse_form).
differs_from(receptor_nonresponse_form,type_2_diabetes).
very_uncommon(receptor_nonresponse_form).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutation,beta_cell_function_defect) }.
type_of(autosomal,genetic_mutation).
type_of(mitochondrial,genetic_mutation).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
proportion(cases,abnormal_insulin_action_genetically_determined,"some").
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreatic_damage_disease,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage_disease).
example_of(cystic_fibrosis,extensive_pancreatic_damage_disease).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormone_disease,diabetes_mellitus) }.
resolves_when(diabetes_from_hormone_excess,hormone_excess_removed) :- not -resolves_when(diabetes_from_hormone_excess,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,"many").
proportion(toxins,damage_beta_cells,"some").
increases_insulin_resistance(other_toxins_and_drugs).
especially(glucocorticoid,increases_insulin_resistance).
{ provokes(glucocorticoid,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
form_of(double_diabetes,diabetes_mellitus).
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
defined_as(double_diabetes,type_1_diabetic_becomes_insulin_resistant).
defined_as(double_diabetes,type_1_diabetic_has_family_history_of_type_2_diabetes).
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
first_discovered(double_diabetes,"1990 or 1991").
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed(insulin_resistance_in_brain_caused_by_alzheimers_disease,type_3_diabetes).
proportion(researchers,use_term_type_3_diabetes,"some").
proportion(researchers,reject_term_type_3_diabetes,"some").
reason_rejected(type_3_diabetes,avoid_confusion_with_other_types_classified_as_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating_glucose_uptake(insulin).
regulates_uptake_from_blood_into(insulin,most_cells).
especially_in(insulin,liver).
especially_in(insulin,adipose_tissue).
especially_in(insulin,muscle).
-acts_via_insulin_directly(insulin,smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,all_forms_of_diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,all_forms_of_diabetes_mellitus).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(intestinal_absorption_of_food).
glucose_source(glycogenolysis).
glucose_source(gluconeogenesis).
means(glycogenolysis,breakdown_of_glycogen).
storage_form_of_glucose(glycogen).
found_in(glycogen,liver).
means(gluconeogenesis,glucose_generation_from_non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role(insulin,regulating_glucose_levels).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_transport_into_fat_and_muscle_cells) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cell).
located_in(beta_cell,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
proportion(body_cells,use_insulin_to_absorb_glucose,"about two-thirds").
used_to(insulin_glucose_absorption,fuel).
used_to(insulin_glucose_absorption,conversion_to_other_molecules).
used_to(insulin_glucose_absorption,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
causes(lower_blood_glucose,decreased_insulin_release).
causes(lower_blood_glucose,glycogen_breakdown_to_glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controlled_by(lower_glucose_response,glucagon).
acts_opposite_to(glucagon,insulin).
is_a(glucagon,hormone).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insufficient_insulin,glucose_not_absorbed_properly).
causes(insulin_resistance,glucose_not_absorbed_properly).
causes(defective_insulin,glucose_not_absorbed_properly).
causes(insufficient_insulin_or_resistance_or_defect,glucose_not_stored_in_liver_and_muscles).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(persistently_high_blood_glucose).
net_effect(poor_protein_synthesis).
net_effect(metabolic_derangements).
example_of(metabolic_acidosis,metabolic_derangements).
condition_for(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
causes(prolonged_excess_blood_glucose,kidneys_unable_to_absorb_all_glucose).
means(kidneys_unable_to_absorb_all_glucose,reabsorption_threshold_reached).
causes(kidney_threshold_exceeded,glycosuria).
means(glycosuria,glucose_passed_in_urine).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(urinary_glucose,urine_osmotic_pressure).
inhibits(urinary_glucose,kidney_water_reabsorption).
results_in(inhibited_water_reabsorption,polyuria).
results_in(inhibited_water_reabsorption,increased_fluid_loss).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_osmotically_from(lost_blood_volume,water_in_body_cells_and_other_compartments).
causes(blood_volume_replacement_from_cells,dehydration).
causes(blood_volume_replacement_from_cells,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(increased_appetite,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,demonstrating_any_one_of_listed_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed_by(positive_result,repeat_test_on_different_day).
condition_for_confirmation(positive_result,absence_of_unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_measurement).
because(fasting_glucose_preferred,ease_of_measurement).
because(fasting_glucose_preferred,time_commitment_of_glucose_tolerance_test).
duration(glucose_tolerance_test,"two hours").
-prognostic_advantage_over_fasting_test(glucose_tolerance_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements,"at or above 7.0 mmol/L (126 mg/dL)",diabetes_mellitus).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose_range(who,"6.1 to 6.9 mmol/L (110 to 125 mg/dL)").
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance_range("at or above 7.8 mmol/L (140 mg/dL) but not over 11.1 mmol/L (200 mg/dL)","two hours after 75 gram oral glucose load").
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
is_a(impaired_fasting_glucose,prediabetic_state).
is_a(impaired_glucose_tolerance,prediabetic_state).
major_risk_factor_for(impaired_glucose_tolerance,progression_to_diabetes_mellitus).
major_risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
impaired_fasting_glucose_range(american_diabetes_association,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
used_since(american_diabetes_association_range,"2003").
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than_for_risk_prediction(glycated_hemoglobin,fasting_glucose,cardiovascular_disease_and_all_cause_death).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor_of(islet_autoimmunity,type_1_diabetes_onset) }.
{ strong_predictor_of(multiple_antibodies,type_1_diabetes_onset) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_of_cases(type_2_diabetes,"85-90%").
preventable_or_delayable_by(type_2_diabetes,normal_body_weight) :- not -preventable_or_delayable_by(type_2_diabetes,normal_body_weight).
preventable_or_delayable_by(type_2_diabetes,physical_activity) :- not -preventable_or_delayable_by(type_2_diabetes,physical_activity).
preventable_or_delayable_by(type_2_diabetes,healthy_diet) :- not -preventable_or_delayable_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_over_90_minutes_per_day,diabetes_mellitus,"28%").
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
effective_for_prevention(choosing_good_fats,diabetes_mellitus).
example_of(polyunsaturated_fat_from_nuts_vegetable_oils_fish,good_fats).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
increases_risk(tobacco_smoking,diabetes_mellitus).
increases_risk(tobacco_smoking,diabetes_complications).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
similar_relationship_in_all_regions(type_2_diabetes,modifiable_risk_factors).
modifiable_risk_factor(excess_weight,type_2_diabetes).
modifiable_risk_factor(unhealthy_diet,type_2_diabetes).
modifiable_risk_factor(physical_inactivity,type_2_diabetes).
modifiable_risk_factor(tobacco_use,type_2_diabetes).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(determinants_of_diabetes,reflect_social_economic_cultural_change_forces).
driving_force(globalization,diabetes_determinants).
driving_force(urbanization,diabetes_determinants).
driving_force(population_aging,diabetes_determinants).
driving_force(general_health_policy_environment,diabetes_determinants).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
significant_impact_on(diabetes_comorbidities,medical_expenses_and_related_costs).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
more_likely(patients_with_diabetes,respiratory_infection).
more_likely(patients_with_diabetes,urinary_tract_infection).
more_likely(patients_with_diabetes,skin_infection).
more_likely(patients_with_diabetes,atherosclerosis).
more_likely(patients_with_diabetes,hypertension).
more_likely(patients_with_diabetes,chronic_kidney_disease).
increased_risk_of(patients_with_diabetes,infection_and_complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(patients_with_diabetes,certain_infections).
example_of(covid_19,certain_infections).
prevalence(covid_19_in_diabetes,"5.3 to 35.5%","patients with diabetes").
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
because(glycemic_control_goal,critical_to_managing_diabetes).
because(glycemic_control_goal,prevents_or_postpones_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
proportion(type_1_diabetes_registry_participants,other_autoimmune_disorders,"27% of 25,000").
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
proportion(type_1_diabetes_patients,celiac_disease,"2% to 16%").
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_close_to_normal).
-causes(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
achievable_by(normal_blood_sugar_without_hypoglycemia,dietary_changes) :- not -achievable_by(normal_blood_sugar_without_hypoglycemia,dietary_changes).
achievable_by(normal_blood_sugar_without_hypoglycemia,exercise) :- not -achievable_by(normal_blood_sugar_without_hypoglycemia,exercise).
achievable_by(normal_blood_sugar_without_hypoglycemia,weight_loss) :- not -achievable_by(normal_blood_sugar_without_hypoglycemia,weight_loss).
achievable_by(normal_blood_sugar_without_hypoglycemia,appropriate_medications) :- not -achievable_by(normal_blood_sugar_without_hypoglycemia,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes_and_participating_in_treatment).
because(learning_important,complications_less_common_in_well_managed_blood_sugar).
because(learning_important,complications_less_severe_in_well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,"HbA1C below 7%").
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems_accelerating_diabetes_effects).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
accelerates_diabetes_effects(smoking).
accelerates_diabetes_effects(high_blood_pressure).
accelerates_diabetes_effects(metabolic_syndrome).
accelerates_diabetes_effects(obesity).
accelerates_diabetes_effects(lack_of_regular_exercise).
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
used_to(specialized_footwear,reduce_diabetic_foot_ulcer_risk).
works_by(specialized_footwear,relieving_foot_pressure).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,patients_with_diabetes,"annually").
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy_of_type_2_diabetes_self_management,severe_mental_illness).
insufficient_evidence(self_management_similar_results_in_severe_mental_illness_and_general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefit_from(people_with_diabetes,diabetes_education) }.
{ benefit_from(people_with_diabetes,dietary_changes) }.
{ benefit_from(people_with_diabetes,exercise) }.
goal_of(diabetes_education_diet_exercise,short_and_long_term_blood_glucose_within_acceptable_bounds).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_to(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk_with_diabetes).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ prevents(weight_loss,progression_from_prediabetes_to_type_2_diabetes) }.
{ decreases(weight_loss,cardiovascular_disease_risk) }.
{ results_in(weight_loss,partial_remission_of_diabetes) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,people_with_diabetes).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
often_recommended(mediterranean_diet,people_with_diabetes).
often_recommended(low_carbohydrate_diet,people_with_diabetes).
often_recommended(dash_diet,people_with_diabetes).
-evidence_supports_one_pattern_over_others(healthy_dietary_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
ada_statement(reducing_carbohydrate_intake,"has demonstrated the most evidence for improving glycemia").
viable_approach(low_or_very_low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
viable_approach(low_or_very_low_carbohydrate_diet,type_2_diabetes_where_reducing_antiglycemic_medication_is_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(diet_achieving_weight_loss,overweight_people_with_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared_in(cochrane_review_2020,non_nutritive_sweeteners,"sugar, placebo and tagatose").
is_a(tagatose,nutritive_low_calorie_sweetener).
unclear_results(cochrane_review_2020,"HbA1C, body weight and adverse events").
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,"mainly very low-certainty").
-reported(cochrane_review_2020_studies,health_related_quality_of_life).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
proportion_of_new_pediatric_diagnoses(type_2_diabetes,"some 33%").
trend(type_2_diabetes_pediatric_prevalence,"increasing").
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk_of_complication(children_with_type_2_diabetes,insulin_resistance).
increased_risk_of_complication(children_with_type_2_diabetes,hyperglycemia).
increased_risk_of_complication(children_with_type_2_diabetes,polyuria).
increased_risk_of_complication(children_with_type_2_diabetes,ketosis).
increased_risk_of_complication(children_with_type_2_diabetes,dehydration).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_complications_in_diabetic_children).
needed_to_prevent(screening,long_term_complications_in_diabetic_children).
needed_to_prevent(treatment,long_term_complications_in_diabetic_children).
needed_to_prevent(education,long_term_complications_in_diabetic_children).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,"10 years old") :- not -screening_starts(type_2_diabetes,"10 years old").
screening_applies_to(type_2_diabetes,obese_children).
screening_applies_to(type_2_diabetes,children_with_at_least_two_risk_factors).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion_in_children(type_2_diabetes,"plasma blood glucose more than 200 mg/dl").
diagnostic_criterion_in_children(type_2_diabetes,"fasting blood glucose above 126 mg/dl in children with overt symptoms").
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates_type_1_from_type_2(fasting_blood_insulin_assessment) }.
{ differentiates_type_1_from_type_2(c_peptide_assessment) }.
{ differentiates_type_1_from_type_2(autoantibody_determination) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(healthy_lifestyle_practices,children_with_type_2_diabetes).
recommended_initial_treatment(metformin,children_with_type_2_diabetes).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(healthy_lifestyle_changes_for_children,"daily exercise for at least 60 minutes").
includes(healthy_lifestyle_changes_for_children,reduced_screen_time).
includes(healthy_lifestyle_changes_for_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose_used_upon_diagnosis(metformin,"500 mg per day").
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children_with_blood_glucose_over_250_mg_per_dl_and_hba1c_over_8_5_percent).
threshold(blood_glucose,"more than 250 mg/dl").
threshold(hba1c,"greater than 8.5%").
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(pediatric_diabetes_management,integration_of_family_and_health_care_team).
requires(pediatric_diabetes_management,committed_and_continuous_involvement).
purpose(pediatric_diabetes_management_involvement,promotion_of_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ health_care_team_member(pediatric_endocrinologist_or_pediatric_diabetes_physician) }.
{ health_care_team_member(diabetes_specialist_nurse) }.
{ health_care_team_member(registered_dietitian) }.
{ health_care_team_member(psychologist) }.
{ health_care_team_member(social_worker) }.
{ health_care_team_member(child_life_specialist) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal(health_care_team_and_family,empower_child_to_make_informed_health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medications,lower_blood_sugar_through_different_mechanisms,"most").
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
broad_consensus(tight_glucose_control,fewer_complications).
defined_as(tight_glucose_control,keeping_blood_glucose_within_normal_ranges).
example_of(kidney_problems,fewer_complications).
example_of(eye_problems,fewer_complications).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(tight_glucose_control,appropriateness_in_later_life_diabetes).
debated(tight_glucose_control,cost_effectiveness_in_later_life_diabetes).
reason_for_debate(hypoglycemia_risk_more_significant_later_in_life).
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication_classes,exist,"a number").
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin_treatment).
ideal_regimen(type_1_diabetes,basal_bolus).
matches_closely(basal_bolus_regimen,normal_insulin_release).
component(long_acting_insulin,basal_bolus_regimen,basal_rate).
component(short_acting_insulin,basal_bolus_regimen,with_meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(people_with_type_2_diabetes,eventually_require_injectable_treatment,"some").
injectable_treatment(insulin).
injectable_treatment(glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line_treatment(metformin,type_2_diabetes) :- not -recommended_first_line_treatment(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
works_by(metformin,decreasing_liver_glucose_production).
works_by(metformin,increasing_glucose_stored_in_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar_in_type_2_diabetes(other_drug_groups) }.
proportion(other_drug_groups,oral,"mainly").
proportion(other_drug_groups,decrease_blood_sugar_in_type_2_diabetes,"several").
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylurea,increase_insulin_release).
drug_group(acarbose,decrease_intestinal_sugar_absorption).
drug_group(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretins).
example_of(glp_1,incretins).
example_of(gip,incretins).
drug_group(thiazolidinedione,increase_insulin_sensitivity).
drug_group(sglt2_inhibitor,increase_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes_insulin_use) :- not -added_initially(long_acting_insulin,type_2_diabetes_insulin_use).
continued_with(long_acting_insulin,oral_medications).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,"some").
insulin_dose_increased_gradually_until(glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
serious_complication(cardiovascular_disease,diabetes_mellitus).
proportion(international_guidelines,recommend_bp_target_below_140_90,"many").
recommended_blood_pressure_target(people_with_diabetes,"lower than 140/90 mmHg").
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
limited_evidence(lower_blood_pressure_targets_for_diabetes).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
finding(systematic_review_2016,"potential harm treating to blood pressure lower than 140 mmHg").
finding(systematic_review_2019,"no evidence of additional benefit from lowering to 130-140 mmHg").
finding(systematic_review_2019,"increased risk of adverse events").
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(american_diabetes_association_2015,renin_angiotensin_inhibitor,people_with_diabetes_and_albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_progression_to_end_stage_renal_disease).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
some_evidence(aceis_superior_to_arbs_and_aliskiren,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
finding(recent_review,similar_effects_of_aceis_and_arbs_on_cardiovascular_and_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-evidence(combining_aceis_and_arbs,additional_benefit).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_use,preventing_cardiovascular_disease_in_diabetes).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by_some(aspirin,people_at_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommendation_basis(american_diabetes_association_2015_aspirin,"expert consensus or clinical experience").
reasonable(low_dose_aspirin,adults_with_diabetes_at_intermediate_cardiovascular_risk).
intermediate_risk_definition("10-year cardiovascular disease risk 5-10%").
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,people_with_type_1_or_type_2_diabetes_without_confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_and_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_and_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
proportion(people_with_obesity_and_type_2_diabetes,maintain_normal_blood_sugar_with_little_or_no_medication_after_surgery,"many").
decreases(weight_loss_surgery,long_term_mortality).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,"less than 1%").
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(body_mass_index_cutoffs_for_weight_loss_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consideration(weight_loss_surgery,those_unable_to_control_weight_and_blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered_occasionally(pancreas_transplant,type_1_diabetes_with_severe_complications) }.
example_of(end_stage_kidney_disease_requiring_transplantation,severe_complication).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30%","diabetes patients").
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_by(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompressions) }.
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn_predisposes_peripheral_nerves_to_compression_at_narrowing_sites).
theory(majority_of_dpn_symptoms_due_to_nerve_compression_not_dpn).
treatable(nerve_compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression_surgery,lower_pain_scores).
associated_with(multiple_nerve_decompression_surgery,higher_two_point_discrimination).
associated_with(multiple_nerve_decompression_surgery,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression_surgery,fewer_amputations).
measure_of(two_point_discrimination,sensory_improvement).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ diabetes_care_mainly_outside_hospitals(general_practitioner_system_countries) }.
example_of(united_kingdom,general_practitioner_system_country).
hospital_specialist_care_used_only_for(complications).
hospital_specialist_care_used_only_for(difficult_blood_sugar_control).
hospital_specialist_care_used_only_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
{ shared_care(general_practitioners_and_specialists,diabetes_care) }.
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves_slightly(social_prescribing,blood_sugar_control_in_type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_for_type_2_diabetes,computer_based_self_management_interventions).
purpose(computer_based_interventions,collect_data_for_tailored_responses_to_facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-adequate_evidence(computer_based_self_management_effects,cholesterol).
-adequate_evidence(computer_based_self_management_effects,blood_pressure).
-adequate_evidence(computer_based_self_management_effects,behavioral_change).
-adequate_evidence(computer_based_self_management_effects,depression).
-adequate_evidence(computer_based_self_management_effects,weight).
-adequate_evidence(computer_based_self_management_effects,health_related_quality_of_life).
-adequate_evidence(computer_based_self_management_effects,other_biological_cognitive_emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
prevalence(diabetes_mellitus,"382 million","worldwide 2013").
prevalence(diabetes_mellitus,"108 million","worldwide 1980").
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,"8.8%","adults, age-adjusted").
prevalence(diabetes_mellitus,"4.7%","adults 1980").
trend(diabetes_prevalence,"nearly double since 1980").
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,"about 90%").
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
some_data(diabetes_rates_roughly_equal,women,men).
{ male_excess_in_diabetes(populations_with_higher_type_2_incidence) }.
proportion(populations_with_higher_type_2_incidence,male_excess,"many").
{ cause_of_male_excess(sex_related_differences_in_insulin_sensitivity) }.
{ cause_of_male_excess(consequences_of_obesity_and_regional_body_fat_deposition) }.
{ cause_of_male_excess(high_blood_pressure) }.
{ cause_of_male_excess(tobacco_smoking) }.
{ cause_of_male_excess(alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths(diabetes_mellitus,"1.5 million","2012, WHO estimate").
rank_cause_of_death(diabetes_mellitus,"8th",worldwide).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths(high_blood_glucose_and_associated_complications,"2.2 million","worldwide additional").
often_listed_as_underlying_cause_instead_of_diabetes(cardiovascular_disease_and_complications_deaths).
often(premature_death,complications_of_diabetes).
example_of(kidney_failure,complication_of_diabetes).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths(diabetes_mellitus,"4.0 million","2017, IDF estimate").
method(idf_estimate,modeling_of_deaths_directly_or_indirectly_attributable_to_diabetes).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_throughout_world(diabetes_mellitus).
more_common_in(diabetes_mellitus,more_developed_countries).
especially(type_2_diabetes,more_common_in_more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase_in(diabetes_rates,low_and_middle_income_countries).
proportion(diabetic_deaths_in_low_and_middle_income_countries,of_total,"more than 80%").
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_expected_increase(diabetes_prevalence,"Asia and Africa").
probably(most_people_with_diabetes_live_in,"Asia and Africa 2030").
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(diabetes_increase_in_developing_countries,urbanization).
follows_trend(diabetes_increase_in_developing_countries,lifestyle_changes).
includes(lifestyle_changes,increasingly_sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
marked_by(global_nutrition_transition,increased_intake_of_energy_dense_nutrient_poor_foods).
sometimes_called(energy_dense_nutrient_poor_diet,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(global_diabetes_cases,"48% between 2017 and 2045") }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,"38%","US adults 2020").
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_diseases_described(diabetes_mellitus).
described_in(diabetes_mellitus,egyptian_manuscript,"c. 1500 BCE").
mentions(egyptian_manuscript,"too great emptying of the urine").
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,drink_recommendation_for_too_great_emptying_of_the_urine).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_diabetes_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used(term_diabetes,"230 BCE",apollonius_of_memphis).
means(diabetes,"to pass through").
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
galen_seen_cases(diabetes_mellitus,"two cases").
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ reason_rare_in_roman_empire(diet_and_lifestyle) }.
{ reason_rare_in_roman_empire(symptoms_only_observed_in_advanced_stage) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,"diarrhea of the urine (diarrhea urinosa)").
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes_mellitus,indian_physicians,"sixth century CE").
classified_as(diabetes_mellitus,madhumeha).
means(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
author_remark(thomas_willis,"urine of diabetic patients is wonderfully sweet, tastes like honey, contrary to salt hypothesis").
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
author_remark(thomas_willis,"urine lacks salt taste because several salts of different nature are united in it").
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
author_remark(thomas_willis,"salts of different kinds mingled with an acid lose sharpness, so diabetic urine is not salty").
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
author_remark(thomas_willis,"why diabetic urine is sweet like sugar or honey is difficult to explain").
% s258: "—Thomas Willis (1684).
source_year(thomas_willis_quote,"1684").
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(aretaeus_of_cappadocia,diabetes_mellitus,"2nd or early 3rd century CE").
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms_and_course_of_diabetes).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture_and_coldness).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,snakebite).
provokes(snakebite,excessive_thirst).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in_west_until(work_of_aretaeus,"1552").
first_latin_edition(work_of_aretaeus,"1552",venice).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
first_identified_separate_types(sushruta_and_charaka,"400-500 CE").
nationality(sushruta_and_charaka,indian).
associated_with(first_type,youth).
associated_with(second_type,being_overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
effective_treatment_developed(diabetes_mellitus,"early 20th century").
isolated_and_purified(frederick_banting_and_charles_best,insulin,"1921 and 1922").
nationality(frederick_banting_and_charles_best,canadian).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,development_of_npH_long_acting_insulin).
development_date(npH_long_acting_insulin,"1940s").
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
word_origin(diabetes,latin_diabetes).
word_origin(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,"a passer through; a siphon").
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,"fl. 2nd century CE").
intended_meaning(diabetes,"excessive discharge of urine").
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimate_origin(diabetes,greek_diabainein).
means(diabainein,"to pass through").
composed_of(diabainein,dia_and_bainein).
means(dia,"through").
means(bainein,"to go").
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,"diabete, c. 1425").
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
word_origin(mellitus,classical_latin_mellitus).
means(mellitus,"sweetened with honey or honey-sweet").
root(mellitus,mel).
means(mel,"honey, also sweetness and pleasant thing").
suffix(mellitus,"-itus, adjective-forming suffix").
similar_to(suffix_itus,"English -ish, -al and -ite").
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_mellitus(thomas_willis,diabetes,"1675").
reason(thomas_willis_naming,noticed_honey_sweet_urine_taste).
contrasted_with(mellitus,insipidus_tasteless_diabetes).
noticed_earlier(sweet_urine_taste,"ancient Greeks, Chinese, Egyptians and Indians").
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration_1989,international_efforts_to_improve_diabetes_care).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economic_reasons).
shown(diabetes_expenses,major_drain_on_health_and_productivity_resources).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
purpose(national_diabetes_programmes,improve_diabetes_treatment).
varying_success(national_diabetes_programmes,"more and less successful").
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
defined_as(diabetes_stigma,negative_attitudes_judgment_discrimination_prejudice_against_people_with_diabetes).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
diabetes_stigma_stems_from(idea_diabetes_resulted_from_poor_lifestyle_and_food_choices) :- not -diabetes_stigma_stems_from(idea_diabetes_resulted_from_poor_lifestyle_and_food_choices).
particularly(type_2_diabetes,stigma_idea).
other_causal_factors(genetics).
other_causal_factors(social_determinants_of_health).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_across(diabetes_stigma,different_cultures_and_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing_in_communities).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma,self_negative_beliefs).
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,higher_diabetes_specific_distress) :- not -associated_with(self_stigma,higher_diabetes_specific_distress).
associated_with(self_stigma,lower_self_efficacy) :- not -associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,higher_depression_rates) :- not -associated_with(self_stigma,higher_depression_rates).
associated_with(self_stigma,poorer_provider_patient_interactions) :- not -associated_with(self_stigma,poorer_provider_patient_interactions).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies_widely(diabetes_burden,between_and_within_countries).
varies_widely(access_to_care,between_and_within_countries).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
rose_faster(diabetes_prevalence,low_and_middle_income_countries,high_income_countries,"1990-2022").
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_30_and_over_with_diabetes_not_on_medication,of_total,"more than half","2022").
lowest_treatment_coverage(low_and_middle_income_countries,"2022").
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
finding(pooled_analysis_1108_studies,treatment_not_increased_enough_to_keep_pace_with_prevalence).
especially(treatment_gap,low_and_middle_income_countries).
proportion(countries,treatment_not_keeping_pace,"most").
treatment_coverage_gap(women,"56 percentage points 1990","78 percentage points 2022").
treatment_coverage_gap(men,"43 percentage points 1990","71 percentage points 2022").
availability(essential_diabetes_medicines,"about half of facilities in low and lower middle income countries","who 2021").
availability(essential_diabetes_medicines,"about 80% of facilities globally","who 2021").
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
unaware_of_diabetes(adults_20_to_79,"252 million","2024, IDF estimate").
% s286: Diabetes risk also differs between ethnic groups.
differs_by(diabetes_risk,ethnic_group).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develop_type_2_diabetes_earlier(south_asian_people) :- not -develop_type_2_diabetes_earlier(south_asian_people).
develop_type_2_diabetes_at_normal_bmi(south_asian_people) :- not -develop_type_2_diabetes_at_normal_bmi(south_asian_people).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study(british_pakistani_and_british_bangladeshi_participants,high_genetic_risk_diagnosed_about_8_years_earlier).
bmi_difference(high_genetic_risk_group,"about 3 kg/m2 lower").
genetic_risk_of(high_risk_group,insulin_deficiency_and_unfavourable_fat_distribution).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented(disparities_in_type_2_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
relative_likelihood(first_nations_adults_australia,"2.8 times","non-Indigenous adults, 2018-19").
prevalence(first_nations_adults_australia,"17%","diabetes or high blood sugar").
prevalence(non_indigenous_adults_australia,"6.1%","diabetes or high blood sugar").
higher_rates(first_nations_adults,remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with_higher_risk(socioeconomic_disadvantage,"many settings").
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,"23 studies").
associated_with_higher_incidence(lower_education,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
associated_with_higher_incidence(lower_occupation,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
associated_with_higher_incidence(lower_income,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
limited_data(low_and_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
less_consistent(socioeconomic_disadvantage_and_diabetes_risk,elsewhere).
probably(associated(lower_education,higher_prevalence,china)).
unclear(income_and_occupation_results,china).
opposite_pattern_found(some_rapidly_developing_low_and_middle_income_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs_between(diabetes_patterns,men_and_women).
differs_by(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(diabetes_women_worldwide,"13.9%","2022 age-standardised").
prevalence(diabetes_men_worldwide,"14.3%","2022 age-standardised").
similar_prevalence(women,men,"2022").
higher_in_men(diabetes_prevalence,most_high_income_western_countries).
higher_in_women(diabetes_prevalence,"most of sub-Saharan Africa and Latin America and the Caribbean").
higher_in_women(treatment_coverage,"most high-income western countries and Latin America and the Caribbean").
higher_in_men(treatment_coverage,most_of_sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
men_diagnosed_type_2_diabetes_younger_and_lower_bmi :- not -men_diagnosed_type_2_diabetes_younger_and_lower_bmi.
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease_and_death).
higher_absolute_cardiovascular_mortality(men).
less_likely(women,guideline_recommended_cardiovascular_risk_reduction).
especially(younger_women,less_likely_to_receive_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_and_ethnic_minorities,diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_type_2_diabetes(us_adults,"40%").
chance_of_type_2_diabetes(hispanic_latino_adults,"more than 50%").
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
because(asian_risk,diabetes_develops_at_lower_bmi_due_to_visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
{ develops_at_younger_age_and_lower_body_fat(diabetes,asians) }.
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
highly_underreported(diabetes_mellitus,asian_american_people).
undiagnosed_proportion(asian_american_cases,"1 in 3").
undiagnosed_proportion(national_average,"1 in 5").
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_unemployed(people_with_diabetes_with_neuropathic_symptoms,"twice").
neuropathic_symptom(numbness_or_tingling_in_feet_or_hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(diabetes_related,"526 per 10,000","lowest income communities, US 2010").
er_visit_rate(diabetes_related,"236 per 10,000","highest income communities, US 2010").
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
proportion(diabetes_related_er_visits,uninsured,"approximately 9.4%").
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experiences(women,diabetes_and_diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes).
example_of(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
more_likely_housebound(women,"three times").
because(housebound,societal_pressures_on_people_with_diabetes).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_more_medical_help(women).
receive_less_help(women,men_same_race_and_economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
reports_less_preferential_treatment(transgender_people,non_transgender_people).
struggle_with(transgender_people,diabetes_care).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_terms(type_1_diabetes,childhood_onset_diabetes).
replaced_terms(type_1_diabetes,juvenile_diabetes).
replaced_terms(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_terms(type_2_diabetes,adult_onset_diabetes).
replaced_terms(type_2_diabetes,obesity_related_diabetes).
replaced_terms(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(beyond_type_1_and_type_2).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
differentiates(sugar_diabetes,diabetes_mellitus,diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes,mammals) }.
{ occurs_in(diabetes,reptiles) }.
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes).
because(birds_no_diabetes,high_tolerance_for_elevated_blood_glucose).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
most_commonly_encountered_in(diabetes,dogs).
most_commonly_encountered_in(diabetes,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_commonly_affected(diabetes,middle_aged_animals).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
relative_likelihood(female_dogs,"twice","male dogs").
{ more_prone(male_cats,female_cats) }.
source_qualifier(male_cat_proneness,"some sources").
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected(all_breeds,diabetes,dogs_and_cats) }.
particularly_likely(some_small_dog_breeds,diabetes).
example_of(miniature_poodle,small_dog_breed_particularly_likely).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,human_type_2_diabetes).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,diabetes).
higher_risk(russian_blue,diabetes).
higher_risk(abyssinian,diabetes).
higher_risk(norwegian_forest_cat,diabetes).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_in_cats(fluid_loss,diabetes) }.
{ symptom_in_cats(polyuria,diabetes) }.
{ insidious_course(diabetes,cats) }.
% s327: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
rarer_in_animals(long_term_complications_of_diabetes).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_in_animals_and_humans(treatment_principles_of_diabetes).
treatment_principle(weight_loss).
treatment_principle(oral_antidiabetics).
treatment_principle(subcutaneous_insulin).
similar_in_animals_and_humans(management_of_emergencies_of_diabetes).
example_of(ketoacidosis,diabetes_emergency).
