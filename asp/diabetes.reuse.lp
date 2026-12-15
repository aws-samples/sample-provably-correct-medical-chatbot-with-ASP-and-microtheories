% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_diseases,diabetes_mellitus_is_group_of,"common").
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production_by_pancreas).
caused_by(diabetes_mellitus,insulin_unresponsiveness_of_bodily_cells).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
means(polydipsia,excessive_thirst).
means(polyuria,excessive_urination).
means(polyphagia,excessive_hunger).
known_as(polydipsia_polyuria_polyphagia,three_ps).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication_if_untreated(cardiovascular_system_disorder,diabetes_mellitus) }.
{ complication_if_untreated(eye_disorder,diabetes_mellitus) }.
{ complication_if_untreated(kidney_disorder,diabetes_mellitus) }.
{ complication_if_untreated(nerve_disorder,diabetes_mellitus) }.
proportion(diabetes_mellitus,complication_if_untreated,"many").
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
resolves_shortly_after(gestational_diabetes,delivery) :- not -resolves_shortly_after(gestational_diabetes,delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(beta_cell_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from_birth_or_early_life(type_1_diabetes) :- not -present_from_birth_or_early_life(type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,body_resistant_to_insulin).
causes(insulin_resistance,glucose_remains_in_bloodstream).
-absorbed_by_cells(glucose,type_2_diabetes).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ caused_by(diabetes_mellitus,genetic_condition) }.
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
{ caused_by(diabetes_mellitus,pancreatic_disease) }.
example_of(pancreatitis,pancreatic_disease).
{ caused_by(diabetes_mellitus,certain_medication_or_chemical) }.
example_of(glucocorticoid,certain_medication_or_chemical).
example_of(drug_used_after_organ_transplantation,certain_medication_or_chemical).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
increased_sharply(diagnosed_diabetes_count_worldwide,"recent decades").
diagnosed_count("200 million","1990").
diagnosed_count("828 million","2024").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,"2 million").
proportion(people_with_diabetes,unaware_of_condition,"more than half").
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence(diabetes_mellitus,"1 in 7","adult human population").
proportion_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds_projection(diagnosed_diabetes_count,"783 million adults by 2045").
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
increasing(prevalence_of_diabetes_mellitus).
most_dramatic_increase_in(diabetes_mellitus,low_middle_income_nations).
leading_cause_of_death_rank(diabetes_mellitus,"seventh",low_middle_income_nations).
% s17: Diabetes rates are similar in women and men.
similar_rates(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_mellitus,"US$760 billion a year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(increased_thirst,diabetes_mellitus).
common_symptom(frequent_urination,diabetes_mellitus).
common_symptom(extreme_hunger,diabetes_mellitus).
common_symptom(unexplained_weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine_or_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue).
non_specific(blurred_vision).
non_specific(sweet_smelling_urine_or_semen).
non_specific(genital_itchiness).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(individuals_with_diabetes,asymptomatic,"about half").
{ asymptomatic(individuals_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents_abruptly_after(type_1_diabetes,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ remain_asymptomatic_for(patients,"many years") }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
possibly_if(occurs_in(diabetic_ketoacidosis,type_2_diabetes),longstanding_type_2_diabetes).
possibly_if(occurs_in(diabetic_ketoacidosis,type_2_diabetes),significant_beta_cell_dysfunction).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
caused_by(diabetic_ketoacidosis_signs,excessive_ketone_body_production).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_breath,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
means(kussmaul_breathing,deep_breathing).
sign_in_severe_cases(decreased_consciousness,diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,severe_hyperglycemia).
causes(dehydration,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
recognized_complication(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(sweating,acute_hypoglycemia).
symptom(trembling,acute_hypoglycemia).
symptom(palpitations,acute_hypoglycemia).
{ effect(impaired_cognition,acute_hypoglycemia) }.
{ effect(confusion,acute_hypoglycemia) }.
{ effect(seizures,acute_hypoglycemia) }.
{ effect(coma,acute_hypoglycemia) }.
{ effect(death,acute_hypoglycemia) }.
mild_symptom(sweating,acute_hypoglycemia).
mild_symptom(trembling,acute_hypoglycemia).
mild_symptom(palpitations,acute_hypoglycemia).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers(recurrent_hypoglycemic_episodes,glycemic_threshold_for_hypoglycemia_symptoms) }.
{ mild_symptoms_absent_before_cognitive_deterioration(recurrent_hypoglycemic_episodes) }.
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
major_long_term_complication_relates_to(diabetes_mellitus,macrovascular_blood_vessel_damage).
major_long_term_complication_relates_to(diabetes_mellitus,microvascular_blood_vessel_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
increases_risk(diabetes_mellitus,cardiovascular_disease,"doubles").
proportion(deaths_in_people_with_diabetes,due_to_coronary_artery_disease,"about 75%").
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
complication_of(stroke,diabetes_mellitus).
complication_of(peripheral_artery_disease,diabetes_mellitus).
major_long_term_complication_relates_to(diabetes_mellitus,stroke).
major_long_term_complication_relates_to(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
complication_if_untreated(microvascular_disease,diabetes_mellitus).
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(damage_to_retina,diabetic_retinopathy).
complication_of(diabetic_retinopathy,diabetes_mellitus).
most_common_cause_of(diabetic_retinopathy,blindness_in_people_of_working_age).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,eye) }.
{ complication_of(cataract,diabetes_mellitus) }.
{ complication_of(glaucoma,diabetes_mellitus) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit_frequency(people_with_diabetes,optometrist_or_ophthalmologist,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause_of(diabetic_nephropathy,chronic_kidney_disease).
proportion_of_cases(diabetic_nephropathy_among_dialysis_patients_in_united_states,"over 50%").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifests_as(diabetic_neuropathy,sensory_loss).
manifests_as(diabetic_neuropathy,neuropathic_pain).
manifests_as(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(loss_of_pain_sensation,trauma).
{ leads_to(trauma,diabetic_foot_problems) }.
example_of(ulceration,diabetic_foot_problems).
most_common_cause_of(diabetic_foot_problems,non_traumatic_lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication_of(hearing_loss,diabetes_mellitus).
major_long_term_complication_relates_to(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ caused_by(gallstones,type_2_diabetes) }.
based_on(causal_link_hypothesis_type_2_diabetes_gallstones,"extensive data and numerous cases of gallstone disease").
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
increases_risk(diabetes_mellitus,gallstones,"higher than without diabetes").
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
increases_risk(diabetes_mellitus,cognitive_decline,"greater risk than without diabetes").
increases_risk(diabetes_mellitus,rate_of_cognitive_decline,"greater rate than without diabetes").
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia,"increases").
risk_increases_with_earlier_diagnosis(diabetes_mellitus,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
predisposes_to(insulin_treatment,falls_in_elderly) :- not -predisposes_to(insulin_treatment,falls_in_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,world_health_organization,"six categories").
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus,"more variable than once thought").
{ combination_of_forms(individuals_with_diabetes) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
proportion_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_diagnosed_in(type_1_diabetes,patients_under_20_years).
-used(juvenile_onset_diabetes).
{ onset_in_adulthood(type_1_diabetes) }.
no_longer_used_because(juvenile_onset_diabetes,onset_in_adulthood_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,loss_of_beta_cell).
located_in(beta_cell,pancreatic_islet).
produces(beta_cell,insulin).
leads_to(loss_of_beta_cell,severe_insulin_deficiency).
{ subtype(immune_mediated,type_1_diabetes) }.
{ subtype(idiopathic,type_1_diabetes) }.
means(idiopathic,without_known_cause).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,"majority").
caused_by(loss_of_beta_cell,t_cell_mediated_autoimmune_attack).
leads_to(loss_of_beta_cell,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
irregular_unpredictable_blood_sugar(type_1_diabetes) :- not -irregular_unpredictable_blood_sugar(type_1_diabetes).
caused_by(irregular_unpredictable_blood_sugar,very_low_insulin).
caused_by(irregular_unpredictable_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,type_1_diabetes).
example_of(hla_genotype,multiple_genes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggered_by(onset_of_type_1_diabetes,environmental_factor) }.
condition_for_trigger(onset_of_type_1_diabetes,genetically_susceptible_people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1_diabetes,"several").
-evidence_for(stringent_evidence,viruses_trigger_diabetes_in_humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes_responsible_for_diabetes).
narrowed_down_by(genes_responsible_for_diabetes,investigating_gene_mutations_related_to_beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(genes_related_to_environmental_responses,genetic_risk_for_diabetes).
example_of(metabolism,genes_related_to_environmental_responses).
example_of(pregnancy_symptoms,genes_related_to_environmental_responses).
example_of(autoimmune_disorder_development,genes_related_to_environmental_responses).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(occurrence_of_diabetes,monozygotic_and_dizygotic_twins).
gives_insight_into(diabetes_rate_in_twins,genetic_component_of_diabetes).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_risk_than(monozygotic_twins_both_type_1_diabetes,dizygotic_twins_both_type_1_diabetes).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_rate(sibling_diabetes,type_2_diabetes,"much greater").
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_rates,large_environmental_factor_in_type_2_diabetes).
indicates(twin_sibling_rates,some_genetic_factor_in_type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,"about 50%").
means(concordance_rate,percentage_of_two_identical_twins_both_having_condition).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,some_inherited_risk_for_type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_in(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_during_adulthood,"significant proportion").
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
is_a(lada,diagnostic_term_for_type_1_diabetes_in_adults).
slower_onset_than(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
known_as(lada,type_1_5_diabetes).
unofficial_term(type_1_5_diabetes).
used_because(type_1_5_diabetes,slower_onset_than_type_1_diabetes_in_children).
proportion(people,use_term_type_1_5_diabetes,"some").
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada,type_2_diabetes) :- not -misdiagnosed_as(lada,type_2_diabetes).
misdiagnosed_based_on(lada,age,"rather than a cause").
occurs_in(misdiagnosis_of_lada,adults).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_insulin_production_than(lada,type_1_diabetes).
-sufficient_insulin_production_for_healthy_blood_sugar(lada).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,relatively_reduced_insulin_secretion) }.
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(defective_responsiveness_of_body_tissues_to_insulin_in_type_2_diabetes,insulin_receptor).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_defects_in_insulin_receptor_involved_in_defective_responsiveness_of_body_tissues_to_insulin).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases_due_to_known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
proportion_of_cases(type_2_diabetes,"95%").
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(people_with_type_2_diabetes,have_evidence_of_prediabetes_before_diagnosis,"many").
has_component(prediabetes,impaired_fasting_glucose).
has_component(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,lifestyle_changes) }.
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,medications_improving_insulin_sensitivity) }.
{ slowed_by(progression_of_prediabetes_to_type_2_diabetes,medications_reducing_liver_glucose_production) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
caused_by(type_2_diabetes,lifestyle_factors).
caused_by(type_2_diabetes,genetics).
caused_by(type_2_diabetes,lifestyle_factors) :- not -caused_by(type_2_diabetes,lifestyle_factors).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_to_development_of(obesity,type_2_diabetes).
important_to_development_of(lack_of_physical_activity,type_2_diabetes).
important_to_development_of(poor_diet,type_2_diabetes).
important_to_development_of(stress,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
defined_by(obesity,"body mass index greater than 30").
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with(excess_body_fat,type_2_diabetes,"30% of cases","people of Chinese and Japanese descent").
associated_with(excess_body_fat,type_2_diabetes,"60-80% of cases","people of European and African descent").
associated_with(excess_body_fat,type_2_diabetes,"100%","Pima Indians and Pacific Islanders").
% s79: Even those who are not obese may have a high waist–hip ratio.
{ high_waist_hip_ratio(non_obese_people) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increases_risk_of(sugar_sweetened_drinks,type_2_diabetes).
example_of(sugar_sweetened_drinks,dietary_factor).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_to_development_of(type_of_dietary_fat,type_2_diabetes).
increases_risk_of(saturated_fat,type_2_diabetes).
increases_risk_of(trans_fat,type_2_diabetes).
decreases_risk_of(polyunsaturated_fat,type_2_diabetes).
decreases_risk_of(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk_of(excessive_white_rice_eating,diabetes_mellitus) }.
increases_risk_of_especially_in(excessive_white_rice_eating,chinese_and_japanese_people) :- not -increases_risk_of_especially_in(excessive_white_rice_eating,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes,"32%").
example_of(abuse,adverse_childhood_experiences).
example_of(neglect,adverse_childhood_experiences).
example_of(household_difficulties,adverse_childhood_experiences).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor_for(antipsychotic_medication_side_effects,type_2_diabetes) }.
{ risk_factor_for(ssri_side_effects,type_2_diabetes) }.
{ risk_factor_for(snri_side_effects,type_2_diabetes) }.
example_of(metabolic_abnormalities,medication_side_effect).
example_of(dyslipidemia,medication_side_effect).
example_of(weight_gain,medication_side_effect).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
characterized_by(gestational_diabetes,relatively_inadequate_insulin_secretion).
characterized_by(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,"2-10%","pregnancies").
{ improves_after(gestational_diabetes,delivery) }.
{ disappears_after(gestational_diabetes,delivery) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_test(gestational_diabetes,pregnant_women,"starting around 24-28 weeks gestation").
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_or_third_trimester) :- not -diagnosed_in(gestational_diabetes,second_or_third_trimester).
caused_by(late_diagnosis_of_gestational_diabetes,increase_in_insulin_antagonist_hormone_levels).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion(women_with_gestational_diabetes,found_to_have_another_form_of_diabetes_after_pregnancy,"approximately 5-10%").
is_a(other_form_found_after_gestational_diabetes,type_2_diabetes) :- not -is_a(other_form_found_after_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision_throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ manages(dietary_changes,gestational_diabetes) }.
{ manages(blood_glucose_monitoring,gestational_diabetes) }.
{ manages(insulin,gestational_diabetes) }.
proportion(gestational_diabetes_cases,require_insulin,"some").
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health_of(untreated_gestational_diabetes,fetus) }.
{ damages_health_of(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby_from(macrosomia,untreated_gestational_diabetes).
risk_to_baby_from(congenital_heart_abnormalities,untreated_gestational_diabetes).
risk_to_baby_from(central_nervous_system_abnormalities,untreated_gestational_diabetes).
risk_to_baby_from(skeletal_muscle_malformations,untreated_gestational_diabetes).
means(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ caused_by(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs(perinatal_death,severe_gestational_diabetes) }.
caused_by(perinatal_death,poor_placental_perfusion) :- not -caused_by(perinatal_death,poor_placental_perfusion).
caused_by(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_for(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_if(caesarean_section,marked_fetal_distress) }.
{ performed_if(caesarean_section,increased_risk_of_injury_associated_with_macrosomia) }.
example_of(shoulder_dystocia,injury_associated_with_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
increases_risk(history_of_gestational_diabetes,type_2_diabetes,"about 10 times higher").
{ involves(postpartum_screening,dietary_intervention) }.
{ involves(postpartum_screening,lifestyle_intervention) }.
{ involves(postpartum_screening,drug_intervention) }.
used_to(postpartum_screening_interventions,prevent_or_delay_progression_of_type_2_diabetes).
recommended_because(postpartum_screening_interventions,higher_risk_of_type_2_diabetes_after_gestational_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
is_a(mody,diabetes_mellitus).
known_as(mody,maturity_onset_diabetes_of_the_young).
proportion(diabetes_cases,mody,"rare").
inherited_as(mody,autosomal_dominant).
caused_by(mody,single_gene_mutation).
proportion(single_gene_mutations,cause_mody,"several").
causes(single_gene_mutation,defects_in_insulin_production).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types_of_diabetes).
proportion_of_cases(mody,"1-2%").
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
refers_to(name_mody,early_hypotheses_about_nature_of_mody).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
caused_by(mody,defective_gene).
varies_with(mody_age_at_presentation,specific_gene_defect).
varies_with(mody_severity,specific_gene_defect).
subtype_count(mody,"at least 14").
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
known_as(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
resembles(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_damage_of_beta_cells).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(malnutrition_related_diabetes_mellitus,icd_10_1992).
icd_code(malnutrition_related_diabetes_mellitus,"E12").
deprecated_by(malnutrition_related_diabetes_mellitus,world_health_organization).
deprecated_when(malnutrition_related_diabetes_mellitus,"1999").
previously_deprecated(malnutrition_related_diabetes_mellitus).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
caused_by(insulin_receptor_resistance_diabetes,tissue_receptors_not_responding_to_insulin).
proportion(diabetes_cases,caused_by_tissue_receptors_not_responding_to_insulin,"some").
normal_insulin_levels_in(insulin_receptor_resistance_diabetes).
distinguishes_from(normal_insulin_levels,type_2_diabetes).
proportion(diabetes_cases,insulin_receptor_resistance_diabetes,"very uncommon").
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutation,defects_in_beta_cell_function) }.
subtype(autosomal,genetic_mutation).
subtype(mitochondrial,genetic_mutation).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
proportion(cases,genetically_determined_abnormal_insulin_action,"some").
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(disease_causing_extensive_pancreatic_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,disease_causing_extensive_pancreatic_damage).
example_of(cystic_fibrosis,disease_causing_extensive_pancreatic_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(disease_with_excessive_insulin_antagonistic_hormone_secretion,diabetes_mellitus) }.
resolved_by(diabetes_from_hormone_excess,removal_of_hormone_excess) :- not -resolved_by(diabetes_from_hormone_excess,removal_of_hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,"many").
proportion(toxins,damage_pancreatic_beta_cells,"some").
increases(other_toxins_or_drugs,insulin_resistance).
increases(glucocorticoid,insulin_resistance).
{ provokes(glucocorticoid,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
is_a(double_diabetes,form_of_diabetes).
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
defined_by(double_diabetes,type_1_diabetic_becoming_insulin_resistant).
defined_by(double_diabetes,type_1_diabetic_with_family_history_of_type_2_diabetes).
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in(double_diabetes,"1990 or 1991").
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ risk_factor_for(listed_disorder,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed(insulin_resistance_in_brain_caused_by_alzheimers_disease,type_3_diabetes).
proportion(researchers,term_alzheimers_insulin_resistance_type_3_diabetes,"some").
proportion(researchers,reject_type_3_diabetes_label,"some").
rejected_because(type_3_diabetes_label,avoid_confusion_with_other_types_classified_as_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-used_in(type_3_diabetes,human_health_care).
-used_in(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood_into_cells).
regulates_uptake_in(insulin,liver).
regulates_uptake_in(insulin,adipose_tissue).
regulates_uptake_in(insulin,muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,all_forms_of_diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,all_forms_of_diabetes_mellitus).
caused_by(central_role,insulin_regulation_of_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
source_of(intestinal_absorption_of_food,glucose).
source_of(glycogenolysis,glucose).
source_of(gluconeogenesis,glucose).
proportion(glucose_sources,main,"three").
is_a(glycogen,storage_form_of_glucose).
located_in(glycogen,liver).
means(gluconeogenesis,generation_of_glucose_from_non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role_in(insulin,regulating_glucose_levels).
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
occurs_after(rising_blood_glucose,eating) :- not -occurs_after(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by_cells(insulin,"about two-thirds").
used_to(insulin,absorb_glucose_from_blood).
used_to(absorbed_glucose,fuel).
used_to(absorbed_glucose,conversion_to_other_needed_molecules).
used_to(absorbed_glucose,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
causes(lower_blood_glucose,decreased_insulin_release_from_beta_cell).
causes(lower_blood_glucose,breakdown_of_glycogen_to_glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown_process,glucagon) :- not -controlled_by(glycogen_breakdown_process,glucagon).
is_a(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insufficient_insulin,glucose_not_absorbed_properly_by_body_cells).
causes(insufficient_insulin,glucose_not_stored_appropriately_in_liver_and_muscle).
causes(poor_cell_response_to_insulin,glucose_not_absorbed_properly_by_body_cells).
causes(poor_cell_response_to_insulin,glucose_not_stored_appropriately_in_liver_and_muscle).
causes(defective_insulin,glucose_not_absorbed_properly_by_body_cells).
causes(defective_insulin,glucose_not_stored_appropriately_in_liver_and_muscle).
means(poor_cell_response_to_insulin,insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
causes(impaired_glucose_uptake_and_storage,persistently_high_blood_glucose).
causes(impaired_glucose_uptake_and_storage,poor_protein_synthesis).
causes(impaired_glucose_uptake_and_storage,other_metabolic_derangement).
example_of(metabolic_acidosis,other_metabolic_derangement).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
causes(prolonged_excess_blood_glucose,kidneys_cannot_absorb_all_glucose).
means(kidneys_cannot_absorb_all_glucose,reaching_threshold_of_reabsorption).
causes(prolonged_excess_blood_glucose,extra_glucose_passed_out_in_urine).
means(extra_glucose_passed_out_in_urine,glycosuria).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_glucose_in_urine,osmotic_pressure_of_urine).
inhibits(extra_glucose_in_urine,reabsorption_of_water_by_kidney).
causes(extra_glucose_in_urine,increased_urine_production).
means(increased_urine_production,polyuria).
causes(extra_glucose_in_urine,increased_fluid_loss).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_by(lost_blood_volume,water_from_body_cells_and_other_body_compartments).
causes(osmotic_replacement_of_blood_volume,dehydration).
causes(osmotic_replacement_of_blood_volume,increased_thirst).
means(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
causes(intracellular_glucose_deficiency,excessive_food_intake).
means(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,demonstrating_any_one_of_diagnostic_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed_by(positive_result_for_diabetes_mellitus,repeat_of_any_diagnostic_method_on_different_day).
condition_for_confirmation(positive_result_for_diabetes_mellitus,absence_of_unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferred_for_diagnosing(fasting_glucose_measurement,diabetes_mellitus).
preferred_because(fasting_glucose_measurement,ease_of_measurement).
preferred_because(fasting_glucose_measurement,considerable_time_commitment_of_formal_glucose_tolerance_testing).
duration(formal_glucose_tolerance_testing,"two hours").
-offers_prognostic_advantage_over(formal_glucose_tolerance_testing,fasting_glucose_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements,diabetes_mellitus,"at or above 7.0 mmol/L (126 mg/dL)").
based_on(diagnostic_criterion_for_diabetes_mellitus,current_definition).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
defined_by(impaired_fasting_glucose,"fasting glucose from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) per WHO").
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
defined_by(impaired_glucose_tolerance,"plasma glucose at or above 7.8 mmol/L (140 mg/dL) but not over 11.1 mmol/L (200 mg/dL) two hours after 75 gram oral glucose load").
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
risk_factor_for(impaired_glucose_tolerance,progression_to_diabetes_mellitus).
risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
proportion(prediabetic_states,impaired_glucose_tolerance_is_major_risk_factor,"in particular").
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
defined_by(impaired_fasting_glucose_per_ada,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
used_since(ada_impaired_fasting_glucose_range,"2003").
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than_for_determining_risk_of(glycated_hemoglobin,fasting_glucose,cardiovascular_disease).
better_than_for_determining_risk_of(glycated_hemoglobin,fasting_glucose,death_from_any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known(specific_preventive_measure_for_type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor_of(islet_autoimmunity,onset_of_type_1_diabetes) }.
{ predictor_of(multiple_antibodies,onset_of_type_1_diabetes) }.
strength(predictor_of_onset_of_type_1_diabetes,"strong").
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_of_cases(type_2_diabetes,"85-90% of all cases of diabetes worldwide").
preventable_or_delayable_by(type_2_diabetes,maintaining_normal_body_weight) :- not -preventable_or_delayable_by(type_2_diabetes,maintaining_normal_body_weight).
preventable_or_delayable_by(type_2_diabetes,physical_activity) :- not -preventable_or_delayable_by(type_2_diabetes,physical_activity).
preventable_or_delayable_by(type_2_diabetes,healthy_diet) :- not -preventable_or_delayable_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
decreases_risk_of(higher_physical_activity,diabetes_mellitus).
defined_by(higher_physical_activity,"more than 90 minutes per day").
risk_reduction(higher_physical_activity,diabetes_mellitus,"28%").
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_preventing(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
effective_for_preventing(choosing_good_fats,diabetes_mellitus).
example_of(polyunsaturated_fat,good_fat).
found_in(polyunsaturated_fat,nuts).
found_in(polyunsaturated_fat,vegetable_oil).
found_in(polyunsaturated_fat,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
increases_risk_of(tobacco_smoking,diabetes_mellitus).
increases_risk_of(tobacco_smoking,diabetes_complication).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
important_because(smoking_cessation,tobacco_smoking_increases_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
risk_factor_for(excess_weight,type_2_diabetes).
risk_factor_for(unhealthy_diet,type_2_diabetes).
risk_factor_for(physical_inactivity,type_2_diabetes).
risk_factor_for(tobacco_use,type_2_diabetes).
similar_in(relationship_between_type_2_diabetes_and_modifiable_risk_factors,"all regions of the world").
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
evidence_for(underlying_determinants_of_diabetes,reflection_of_forces_driving_social_economic_cultural_change).
proportion(evidence,growing,"growing").
example_of(globalization,force_driving_social_economic_cultural_change).
example_of(urbanization,force_driving_social_economic_cultural_change).
example_of(population_aging,force_driving_social_economic_cultural_change).
example_of(general_health_policy_environment,force_driving_social_economic_cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impacts(comorbidities_of_diabetes_patients,medical_expenses_and_related_costs).
impact_size(comorbidities_of_diabetes_patients,"significant").
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
more_likely_in(respiratory_infection,patients_with_diabetes).
more_likely_in(urinary_tract_infection,patients_with_diabetes).
more_likely_in(skin_infection,patients_with_diabetes).
more_likely_in(atherosclerosis,patients_with_diabetes).
more_likely_in(hypertension,patients_with_diabetes).
more_likely_in(chronic_kidney_disease,patients_with_diabetes).
increases_risk(diabetes_mellitus,infection_and_complications_requiring_medical_attention,"increased").
demonstrated(more_likely_in_patients_with_diabetes).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely_in(certain_infection,patients_with_diabetes_mellitus).
example_of(covid_19,certain_infection).
prevalence(covid_19,"5.3 to 35.5%","patients with diabetes mellitus").
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal_of(maintaining_adequate_glycemic_control,diabetes_management).
critical_to(maintaining_adequate_glycemic_control,managing_diabetes).
used_to(maintaining_adequate_glycemic_control,prevent_or_postpone_diabetes_complication).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
greater_rate(autoimmune_disorder,type_1_diabetes,"higher than general population").
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
found_in_registry_analysis(type_1_diabetes,"27% of 25,000 participants had other autoimmune disorders").
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,"2%-16%","people with type 1 diabetes").
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,keeping_blood_sugar_close_to_normal).
concentrates_on(diabetes_management,avoiding_low_blood_sugar_while_keeping_blood_sugar_close_to_normal).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,dietary_changes) :- not -accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,dietary_changes).
accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,exercise) :- not -accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,exercise).
accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,weight_loss) :- not -accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,weight_loss).
accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,appropriate_medications) :- not -accomplished_with(keeping_blood_sugar_close_to_normal_without_low_blood_sugar,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important_because(learning_about_diabetes,complications_far_less_common_and_less_severe_with_well_managed_blood_sugar).
important_because(active_participation_in_diabetes_treatment,complications_far_less_common_and_less_severe_with_well_managed_blood_sugar).
more_likely_in(complications,people_with_poorly_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
primary_goal_of(hba1c_below_7_percent,diabetes_treatment).
defined_by(hba1c_goal,"below 7%").
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
{ accelerates(other_health_problems,negative_effects_of_diabetes) }.
attention_paid_to(other_health_problems_that_accelerate_diabetes_effects).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,negative_effects_of_diabetes) }.
{ accelerates(high_blood_pressure,negative_effects_of_diabetes) }.
{ accelerates(metabolic_syndrome,negative_effects_of_diabetes) }.
{ accelerates(obesity,negative_effects_of_diabetes) }.
{ accelerates(lack_of_regular_exercise,negative_effects_of_diabetes) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
used_to(specialized_footwear,reduce_risk_of_diabetic_foot_ulcers).
used_to(specialized_footwear,relieve_pressure_on_foot).
proportion(specialized_footwear,used_to_reduce_risk_of_diabetic_foot_ulcers,"widely").
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_visit_frequency(patients_with_diabetes,foot_examination,"annually").
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy_of_type_2_diabetes_self_management_interventions,severe_mental_illness).
-evidence_for(sufficient_scientific_evidence,similar_results_of_self_management_interventions_in_severe_mental_illness_and_general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(people_with_diabetes,education_about_diabetes_and_its_treatment) }.
{ benefits_from(people_with_diabetes,dietary_changes) }.
{ benefits_from(people_with_diabetes,exercise) }.
used_to(education_dietary_changes_and_exercise,keep_short_term_and_long_term_blood_glucose_within_acceptable_bounds).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_because(lifestyle_modifications_to_control_blood_pressure,higher_risks_of_cardiovascular_disease_associated_with_diabetes).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ preventable_or_delayable_by(progression_from_prediabetes_to_type_2_diabetes,weight_loss) }.
{ decreases_risk_of(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission_in_people_with_diabetes) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for(single_dietary_pattern,all_people_with_diabetes).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended_for(healthy_dietary_patterns,people_with_diabetes) :- not -recommended_for(healthy_dietary_patterns,people_with_diabetes).
example_of(mediterranean_diet,healthy_dietary_pattern).
example_of(low_carbohydrate_diet,healthy_dietary_pattern).
example_of(dash_diet,healthy_dietary_pattern).
-evidence_for(evidence,one_dietary_pattern_over_others).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
demonstrated(reducing_overall_carbohydrate_intake_has_most_evidence_for_improving_glycemia).
stated_by(reducing_overall_carbohydrate_intake_has_most_evidence_for_improving_glycemia,ada).
viable_approach_for(low_or_very_low_carbohydrate_diets,individuals_with_type_2_diabetes_who_cannot_meet_glycemic_targets).
viable_approach_for(low_or_very_low_carbohydrate_diets,individuals_with_type_2_diabetes_where_reducing_anti_glycemic_medications_is_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective_for(any_diet_achieving_weight_loss,overweight_people_with_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_systematic_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_systematic_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_systematic_review_2020,non_nutritive_sweeteners,tagatose).
is_a(tagatose,nutritive_low_calorie_sweetener).
unclear_results(cochrane_systematic_review_2020,hba1c).
unclear_results(cochrane_systematic_review_2020,body_weight).
unclear_results(cochrane_systematic_review_2020,adverse_events).
proportion(non_nutritive_sweeteners_compared,several,"several").
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty_of_studies(cochrane_systematic_review_2020,"mainly very low").
-reported(cochrane_systematic_review_2020,health_related_quality_of_life).
-reported(cochrane_systematic_review_2020,diabetes_complications).
-reported(cochrane_systematic_review_2020,all_cause_mortality).
-reported(cochrane_systematic_review_2020,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
increasing(prevalence_of_type_2_diabetes_in_pediatric_diabetes).
proportion_of_cases(type_2_diabetes_in_new_pediatric_diagnoses,"some 33%").
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor_for(ethnicity,type_2_diabetes).
risk_factor_for(family_history,type_2_diabetes).
risk_factor_for(sedentary_lifestyle,type_2_diabetes).
risk_factor_for(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor_for(female_gender,type_2_diabetes).
risk_factor_for(obesity,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increases_risk(children_with_type_2_diabetes,complications,"increased").
complication_of(insulin_resistance,type_2_diabetes_in_children).
complication_of(hyperglycemia,type_2_diabetes_in_children).
complication_of(polyuria,type_2_diabetes_in_children).
complication_of(ketosis,type_2_diabetes_in_children).
complication_of(dehydration,type_2_diabetes_in_children).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
used_to(early_recognition,prevent_long_term_diabetes_complications).
used_to(screening,prevent_long_term_diabetes_complications).
used_to(treatment,prevent_long_term_diabetes_complications).
used_to(education,prevent_long_term_diabetes_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
starts_at(screening_for_type_2_diabetes,"10 years old") :- not -starts_at(screening_for_type_2_diabetes,"10 years old").
applies_to(screening_for_type_2_diabetes,obese_children).
applies_to(screening_for_type_2_diabetes,children_with_at_least_two_risk_factors).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_for(plasma_blood_glucose,type_2_diabetes_in_children,"more than 200 mg/dL").
diagnostic_for(fasting_blood_glucose,type_2_diabetes_in_children,"above 126 mg/dL in children with overt symptoms").
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ involves(differentiating_type_1_from_type_2_diabetes,assessment_of_fasting_blood_insulin) }.
{ involves(differentiating_type_1_from_type_2_diabetes,assessment_of_c_peptide) }.
{ involves(differentiating_type_1_from_type_2_diabetes,determination_of_autoantibodies_for_type_1_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_for(healthy_lifestyle_practices,initial_treatment_of_children_with_type_2_diabetes).
recommended_for(metformin,initial_treatment_of_children_with_type_2_diabetes).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(healthy_lifestyle_changes_for_children_with_type_2_diabetes,daily_exercise).
duration(daily_exercise,"at least 60 minutes").
includes(healthy_lifestyle_changes_for_children_with_type_2_diabetes,reduced_screen_time).
includes(healthy_lifestyle_changes_for_children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
used_in(metformin,children_with_type_2_diabetes_upon_diagnosis).
dose(metformin,"500 mg per day").
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_in(insulin,children_with_blood_glucose_more_than_250_mg_per_dl).
used_in(insulin,children_with_hba1c_greater_than_8_5_percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_for_children,integration_of_family_and_health_care_team).
requires(diabetes_management_for_children,committed_and_continuous_involvement).
used_to(integration_of_family_and_health_care_team,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ part_of(pediatric_endocrinologist_or_physician_trained_in_pediatric_diabetes,health_care_team_for_childrens_diabetes_management) }.
{ part_of(diabetes_specialist_nurse,health_care_team_for_childrens_diabetes_management) }.
{ part_of(registered_dietitian,health_care_team_for_childrens_diabetes_management) }.
{ part_of(psychologist,health_care_team_for_childrens_diabetes_management) }.
{ part_of(social_worker,health_care_team_for_childrens_diabetes_management) }.
{ part_of(child_life_specialist,health_care_team_for_childrens_diabetes_management) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal_of(health_care_team_and_childs_family,empower_child_to_make_informed_decisions_for_health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(medications_used_to_treat_diabetes,act_by_lowering_blood_sugar_levels,"most").
acts_via(medications_used_to_treat_diabetes,different_mechanisms,lowering_blood_sugar_levels).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control_reduces_complications_in_people_with_diabetes,"broad").
defined_by(tight_glucose_control,"keeping glucose levels in blood within normal ranges").
fewer_complications_with(tight_glucose_control,people_with_diabetes).
example_of(kidney_problems,complication_of_diabetes_mellitus).
example_of(eye_problems,complication_of_diabetes_mellitus).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(tight_glucose_control_appropriate_for_people_with_diabetes_later_in_life).
debated(tight_glucose_control_cost_effective_for_people_with_diabetes_later_in_life).
{ more_significant_risk(hypoglycemia,people_with_diabetes_later_in_life) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,classes,"a number of different").
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin_treatment).
ideally_uses(insulin_treatment,type_1_diabetes,basal_bolus_regimen).
used_to(basal_bolus_regimen,most_closely_match_normal_insulin_release).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(people_with_type_2_diabetes,eventually_require_injectable_treatment,"some").
requires(people_with_type_2_diabetes_eventually,insulin).
requires(people_with_type_2_diabetes_eventually,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_for(metformin,type_2_diabetes) :- not -recommended_for(metformin,type_2_diabetes).
first_line_treatment_for(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_that_metformin_decreases_mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
works_by(metformin,decreasing_liver_glucose_production).
works_by(metformin,increasing_glucose_stored_in_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar_in(other_drug_groups,type_2_diabetes) }.
proportion(other_drug_groups,decrease_blood_sugar_in_type_2_diabetes,"several").
proportion(other_drug_groups,oral_medication,"mainly").
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
example_of(sulfonylurea,agent_increasing_insulin_release).
example_of(acarbose,agent_decreasing_sugar_absorption_from_intestines).
example_of(sitagliptin,dpp_4_inhibitor).
inhibits(dpp_4_inhibitor,dipeptidyl_peptidase_4).
inactivates(dipeptidyl_peptidase_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
example_of(thiazolidinedione,agent_increasing_insulin_sensitivity).
example_of(sglt2_inhibitor,agent_increasing_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(long_acting_insulin,oral_medication).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
proportion(severe_cases_of_type_2_diabetes,treated_with_insulin,"some").
{ treated_with(severe_cases_of_type_2_diabetes,insulin) }.
increased_gradually_until(insulin,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
serious(cardiovascular_disease).
proportion(international_guidelines,recommend_blood_pressure_targets_lower_than_140_90,"many").
recommended_target(people_with_diabetes,blood_pressure,"lower than 140/90 mmHg").
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence_level(lower_blood_pressure_targets_for_people_with_diabetes,"only limited").
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm_of_blood_pressure_targets_lower_than_140_mmHg).
-evidence_for(systematic_review_2019,additional_benefit_from_blood_pressure_lowering_to_130_140_mmHg).
increases_risk_of(blood_pressure_lowering_to_130_140_mmHg,adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommended_for(renin_angiotensin_system_inhibitor,people_with_diabetes_and_albuminuria).
stated_by(recommendation,american_diabetes_association_2015).
used_to(renin_angiotensin_system_inhibitor,reduce_risk_of_end_stage_renal_disease).
used_to(renin_angiotensin_system_inhibitor,reduce_risk_of_cardiovascular_events).
used_to(renin_angiotensin_system_inhibitor,reduce_risk_of_death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
evidence_for(aceis_superior_to_arbs_and_aliskiren_in_preventing_cardiovascular_disease,"some").
example_of(arb,renin_angiotensin_system_inhibitor).
example_of(aliskiren,renin_angiotensin_system_inhibitor).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
found(more_recent_review,similar_effects_of_aceis_and_arbs_on_major_cardiovascular_and_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-evidence_for(evidence,combining_aceis_and_arbs_provides_additional_benefits).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_use_to_prevent_cardiovascular_disease_in_diabetes).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
proportion(recommenders,recommend_aspirin_for_people_at_high_risk_of_cardiovascular_disease,"some").
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommended_for(low_dose_aspirin,adults_with_diabetes_at_intermediate_risk_of_cardiovascular_disease).
based_on(recommendation,"expert consensus or clinical experience").
defined_by(intermediate_risk_of_cardiovascular_disease,"10-year cardiovascular disease risk 5-10%").
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
-recommended_for(aspirin,people_with_type_1_or_type_2_diabetes_without_confirmed_cardiovascular_disease).
stated_by(recommendation,nice).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective_for(weight_loss_surgery,people_with_obesity_and_type_2_diabetes) :- not -effective_for(weight_loss_surgery,people_with_obesity_and_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
proportion(people_with_obesity_and_type_2_diabetes,maintain_normal_blood_sugar_with_little_or_no_medication_after_weight_loss_surgery,"many").
decreased_by(long_term_mortality,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
risk_to_baby_from(short_term_mortality_risk,weight_loss_surgery).
prevalence(short_term_mortality_from_weight_loss_surgery,"less than 1%","patients").
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-known(body_mass_index_cutoffs_for_appropriate_weight_loss_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_for(weight_loss_surgery,people_unable_to_control_both_weight_and_blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered_for(pancreas_transplant,people_with_type_1_diabetes_with_severe_complications) }.
example_of(end_stage_kidney_disease_requiring_kidney_transplantation,severe_complication_of_type_1_diabetes).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30%","all diabetes patients").
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_by(diabetic_peripheral_neuropathy,multiple_nerve_decompressions) } :- superimposed_with(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(diabetic_peripheral_neuropathy_compression_theory).
predisposes_to(diabetic_peripheral_neuropathy,peripheral_nerve_compression_at_anatomical_sites_of_narrowing).
proportion(diabetic_peripheral_neuropathy_symptoms,attributable_to_nerve_compression,"majority").
-attributable_to(diabetic_peripheral_neuropathy_symptoms,diabetic_peripheral_neuropathy_itself).
treatable_by(nerve_compression,treatment).
is_a(nerve_compression,treatable_condition).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression_surgery,lower_pain_scores,"lower","unspecified").
associated_with(multiple_nerve_decompression_surgery,higher_two_point_discrimination,"higher","unspecified").
means(two_point_discrimination,measure_of_sensory_improvement).
associated_with(multiple_nerve_decompression_surgery,lower_rate_of_ulcerations,"lower","unspecified").
associated_with(multiple_nerve_decompression_surgery,fewer_falls,"fewer","lower_extremity_decompression").
associated_with(multiple_nerve_decompression_surgery,fewer_amputations,"fewer","unspecified").
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ takes_place_mainly_outside_hospitals(diabetes_care,countries_using_general_practitioner_system) }.
example_of(united_kingdom,country_using_general_practitioner_system).
used_only_in(hospital_based_specialist_care,complications).
used_only_in(hospital_based_specialist_care,difficult_blood_sugar_control).
used_only_in(hospital_based_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_by(diabetes_care,general_practitioners_and_specialists).
involves(diabetes_care,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
found(evidence,social_prescribing_led_to_slight_improvements_in_blood_sugar_control_for_people_with_type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective_for(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_use_to_deliver_educational_programs_for_adults_with_type_2_diabetes,computer_based_self_management_interventions).
used_to(computer_based_self_management_interventions,collect_for_tailored_responses_to_facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_cholesterol).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_blood_pressure).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_behavioral_change).
example_of(physical_activity_levels,behavioral_change).
example_of(dietary_behavior,behavioral_change).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_depression).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_weight).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_health_related_quality_of_life).
-evidence_for(adequate_evidence,effects_of_computer_based_self_management_interventions_on_other_biological_cognitive_or_emotional_outcomes).
applies_to(computer_based_self_management_interventions,adults_with_type_2_diabetes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
diagnosed_count("382 million","2013").
diagnosed_count("108 million","1980").
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,"8.8%","adults").
prevalence(diabetes_mellitus,"4.7%","adults in 1980").
accounts_for(prevalence_figure,shifting_age_structure_of_global_population).
compared(prevalence_8_8_percent,nearly_double,prevalence_4_7_percent_in_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,"about 90%").
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
indicates(some_data,diabetes_rates_roughly_equal_in_women_and_men).
found(male_excess_in_diabetes,"many populations with higher type 2 incidence").
{ caused_by(male_excess_in_diabetes,sex_related_differences_in_insulin_sensitivity) }.
{ caused_by(male_excess_in_diabetes,sex_related_differences_in_consequences_of_obesity) }.
{ caused_by(male_excess_in_diabetes,sex_related_differences_in_regional_body_fat_deposition) }.
{ caused_by(male_excess_in_diabetes,high_blood_pressure) }.
{ caused_by(male_excess_in_diabetes,tobacco_smoking) }.
{ caused_by(male_excess_in_diabetes,alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_per_year(diabetes_mellitus,"1.5 million in 2012").
stated_by(diabetes_mellitus_deaths_1_5_million_in_2012,who).
leading_cause_of_death_rank(diabetes_mellitus,"8th",worldwide).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_per_year(high_blood_glucose_and_associated_complications,"another 2.2 million worldwide").
increases_risk_of(high_blood_glucose,cardiovascular_disease).
increases_risk_of(high_blood_glucose,other_associated_complications).
example_of(kidney_failure,associated_complication).
leads_to(cardiovascular_disease_and_other_associated_complications,premature_death) :- not -leads_to(cardiovascular_disease_and_other_associated_complications,premature_death).
listed_as_underlying_cause_on_death_certificates(cardiovascular_disease_and_other_associated_complications,"rather than diabetes") :- not -listed_as_underlying_cause_on_death_certificates(cardiovascular_disease_and_other_associated_complications,"rather than diabetes").
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths_per_year(diabetes_mellitus,"4.0 million in 2017").
stated_by(diabetes_mellitus_deaths_4_0_million_in_2017,international_diabetes_federation).
used_to(modeling,estimate_total_deaths_directly_or_indirectly_attributed_to_diabetes).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,throughout_the_world).
more_common_in(diabetes_mellitus,more_developed_countries).
more_common_in(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
proportion_of_cases(diabetic_deaths_in_low_middle_income_nations,"more than 80%").
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase_in(diabetes_prevalence,asia_and_africa).
{ lives_in(most_people_with_diabetes,asia_and_africa,"2030") }.
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(increase_in_diabetes_rates_in_developing_countries,urbanization_trend).
follows(increase_in_diabetes_rates_in_developing_countries,lifestyle_changes).
includes(lifestyle_changes,increasingly_sedentary_lifestyles).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
characterized_by(global_nutrition_transition,increased_intake_of_energy_dense_nutrient_poor_foods).
high_in(energy_dense_nutrient_poor_foods,sugar_and_saturated_fats) :- not -high_in(energy_dense_nutrient_poor_foods,sugar_and_saturated_fats).
known_as(energy_dense_nutrient_poor_diet,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_in(global_diabetes_cases,"48% between 2017 and 2045") }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,"38%","all US adults as of 2020").
% s245: Prediabetes is an early stage of diabetes.
is_a(prediabetes,early_stage_of_diabetes).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
is_a(diabetes_mellitus,one_of_first_diseases_described).
mentions(egyptian_manuscript,too_great_emptying_of_the_urine).
discovered_in(egyptian_manuscript,"c. 1500 BCE").
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,recommendation_for_drink_for_too_great_emptying_of_the_urine).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed_to_involve(first_described_cases_of_diabetes,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(diabetes,"230 BCE").
means(diabetes,to_pass_through).
introduced_by(term_diabetes,apollonius_of_memphis).
is_a(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare_during(diabetes_mellitus,roman_empire).
observed_cases(galen,"two cases during his career").
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ caused_by(diabetes_considered_rare_in_roman_empire,diet_and_lifestyle_of_people_of_that_time) }.
{ caused_by(diabetes_considered_rare_in_roman_empire,clinical_symptoms_observed_only_in_advanced_stage) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named_by(diabetes_mellitus,galen,diarrhea_of_the_urine).
known_as(diabetes_mellitus,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes_mellitus,indian_physicians,"sixth century CE").
classified_as(diabetes_mellitus,madhumeha).
means(madhumeha,honey_urine).
noted_by(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
hypothesis(author,dissolution_of_blood_and_flowing_of_urine_happen_through_combination_of_salts).
difficult_to_demonstrate(why_urine_of_diabetic_patients_is_sweet_like_honey).
expected_by(hypothesis,liquor_impregnated_with_salts_saltish_more_than_sweet).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-has_salt_taste(urine,diabetes_mellitus).
reason_for(urine_deprived_of_salt_taste,several_salts_of_different_nature_united_in_it).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(urine_of_diabetic_patients_is_not_salt,chymists_experiments).
causes(mingling_salts_of_different_kind_with_acid,sharpness_of_both_rebated_or_lost).
example_of(fixed_salt,salt_of_different_kind).
example_of(volatile_salt,salt_of_different_kind).
reason_for(urine_deprived_of_salt_taste,mingling_salts_of_different_kind_with_acid).
-reason_to_wonder(urine_of_diabetic_patients_is_not_salt).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
has_sweet_taste(urine,diabetes_mellitus).
resembles(urine_sweetness_in_diabetes_mellitus,sugar).
resembles(urine_sweetness_in_diabetes_mellitus,honey).
% s258: "—Thomas Willis (1684).
stated_by(willis_quotation,thomas_willis).
date_of(willis_quotation,"1684").
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_with_detailed_reference_to(aretaeus_of_cappadocia,diabetes_mellitus).
date_of(aretaeus_of_cappadocia,"2nd or early 3rd century CE").
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms_of_diabetes_mellitus).
described(aretaeus_of_cappadocia,course_of_diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief_in(aretaeus_of_cappadocia_attribution,pneumatic_school_of_medicine).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed(aretaeus_of_cappadocia,differential_diagnosis_from_snakebite).
provokes(snakebite,excessive_thirst).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
remained_unknown_in(work_of_aretaeus_of_cappadocia,the_west).
remained_unknown_until(work_of_aretaeus_of_cappadocia,"1552").
published_in(first_latin_edition_of_work_of_aretaeus_of_cappadocia,venice).
date_of(first_latin_edition_of_work_of_aretaeus_of_cappadocia,"1552").
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_by(two_types_of_diabetes_as_separate_conditions,indian_physicians_sushruta_and_charaka).
date_of(identification_of_two_types_of_diabetes,"400-500 CE").
first_time(identification_of_two_types_of_diabetes_as_separate_conditions).
associated_with(first_type_of_diabetes,youth).
associated_with(second_type_of_diabetes,being_overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed_until(effective_treatment_for_diabetes_mellitus,"early part of the 20th century").
isolated_and_purified(frederick_banting_and_charles_best,insulin).
nationality(frederick_banting_and_charles_best,canadian).
date_of(isolation_and_purification_of_insulin,"1921 and 1922").
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_and_purification_of_insulin,development_of_npenergy_placeholder).
date_of(development_of_npenergy_placeholder,"1940s").
is_a(npenergy_placeholder,long_acting_insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
derived_from(word_diabetes,latin_diabetes).
derived_from(latin_diabetes,ancient_greek_diabetes).
means(ancient_greek_diabetes,"a passer through; a siphon").
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_term(aretaeus_of_cappadocia,diabetes).
means(diabetes_as_used_by_aretaeus_of_cappadocia,excessive_discharge_of_urine).
date_of(aretaeus_of_cappadocia,"2nd century CE").
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
derived_from(word_diabetes,greek_diabainein).
means(greek_diabainein,"to pass through").
composed_of(greek_diabainein,dia).
composed_of(greek_diabainein,bainein).
means(dia,"through").
means(bainein,"to go").
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(word_diabetes,english_form_diabete).
date_of(first_english_record_of_diabetes,"around 1425").
recorded_in(first_english_record_of_diabetes,medical_text).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
derived_from(word_mellitus,classical_latin_mellitus).
means(classical_latin_mellitus,"sweetened with honey").
means(classical_latin_mellitus,"honey-sweet").
root_of(mel,classical_latin_mellitus).
means(mel,"honey").
means(mel,"sweetness").
means(mel,"pleasant thing").
suffixed_with(mel,itus).
is_a(itus,adjective_forming_suffix).
similar_to(itus,english_suffix_ish).
similar_to(itus,english_suffix_al).
similar_to(itus,english_suffix_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_mellitus_to_diabetes(thomas_willis,"1675").
noticed(thomas_willis,honey_sweet_taste_of_urine_in_diabetes_mellitus).
means(glycosuria,honey_sweet_taste_of_urine).
contrasted_with(mellitus,insipidus).
means(insipidus,"tasteless").
noticed_by(honey_sweet_taste_of_diabetic_urine,ancient_greeks).
noticed_by(honey_sweet_taste_of_diabetic_urine,ancient_chinese).
noticed_by(honey_sweet_taste_of_diabetic_urine,ancient_egyptians).
noticed_by(honey_sweet_taste_of_diabetic_urine,ancient_indians).
noticed_prior_to(honey_sweet_taste_of_diabetic_urine,"millennia before Willis").
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts_to_improve_care_of_people_with_diabetes).
date_of(st_vincent_declaration,"1989").
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important_for(improving_care_of_people_with_diabetes,quality_of_life).
important_for(improving_care_of_people_with_diabetes,life_expectancy).
important_for(improving_care_of_people_with_diabetes,economic_reasons).
major_drain_on(expenses_due_to_diabetes,health_resources).
major_drain_on(expenses_due_to_diabetes,productivity_related_resources).
affects(expenses_due_to_diabetes,healthcare_systems).
affects(expenses_due_to_diabetes,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
used_to(national_diabetes_programmes,improve_treatment_of_diabetes_mellitus).
proportion(national_diabetes_programmes,more_and_less_successful,"several").
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
means(diabetes_stigma,negative_attitudes_against_people_with_diabetes).
means(diabetes_stigma,judgment_against_people_with_diabetes).
means(diabetes_stigma,discrimination_against_people_with_diabetes).
means(diabetes_stigma,prejudice_against_people_with_diabetes).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
caused_by(diabetes_stigma,idea_that_diabetes_resulted_from_poor_lifestyle_and_unhealthy_food_choices) :- not -caused_by(diabetes_stigma,idea_that_diabetes_resulted_from_poor_lifestyle_and_unhealthy_food_choices).
applies_to(idea_that_diabetes_resulted_from_poor_lifestyle,type_2_diabetes).
-considered(idea_that_diabetes_resulted_from_genetics_and_social_determinants_of_health,diabetes_stigma).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures_and_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario_of(diabetes_stigma,diabetes_status_affecting_marriage_proposals).
scenario_of(diabetes_stigma,diabetes_status_affecting_workplace_employment).
scenario_of(diabetes_stigma,diabetes_status_affecting_social_standing_in_communities).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma,people_with_diabetes).
{ has_negative_beliefs_about_themselves(people_with_diabetes) }.
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,higher_diabetes_specific_distress) :- not -associated_with(self_stigma,higher_diabetes_specific_distress).
associated_with(self_stigma,lower_self_efficacy) :- not -associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,higher_rates_of_depression) :- not -associated_with(self_stigma,higher_rates_of_depression).
associated_with(self_stigma,poorer_provider_patient_interactions_during_diabetes_care) :- not -associated_with(self_stigma,poorer_provider_patient_interactions_during_diabetes_care).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies_with(diabetes_burden,country_widely).
varies_with(access_to_care,country_widely).
varies_within(diabetes_burden,countries_widely).
varies_within(access_to_care,countries_widely).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
greater_rate(diabetes_prevalence_in_low_and_middle_income_countries,high_income_countries,"rose faster between 1990 and 2022").
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_aged_30_and_over_with_diabetes_in_2022,not_taking_medication_for_diabetes,"more than half").
lowest_treatment_coverage_in(diabetes_mellitus,low_and_middle_income_countries).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
estimated_by(pooled_analysis_of_1108_population_based_studies,treatment_not_increased_enough_to_keep_pace_with_rising_prevalence).
applies_to(treatment_not_increased_enough,most_countries).
especially_in(treatment_not_increased_enough,low_and_middle_income_countries).
gap_in_treatment_coverage(women,"56 percentage points in 1990","78 percentage points in 2022").
gap_in_treatment_coverage(men,"43 percentage points in 1990","71 percentage points in 2022").
reported_by(essential_diabetes_medicines_available_in_about_half_of_facilities_in_low_and_lower_middle_income_countries,who).
date_of(who_report_on_essential_diabetes_medicines,"2021").
compared(who_report_on_essential_diabetes_medicines,"about 80% of facilities globally",low_and_lower_middle_income_countries).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(unaware_of_having_diabetes,international_diabetes_federation).
unaware_count("252 million","adults aged 20-79","2024").
% s286: Diabetes risk also differs between ethnic groups.
differs_between(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_at_younger_age(south_asian_people,type_2_diabetes) :- not -develops_at_younger_age(south_asian_people,type_2_diabetes).
develops_at_normal_body_mass_index(south_asian_people,type_2_diabetes) :- not -develops_at_normal_body_mass_index(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
diagnosed_at_lower_bmi(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes,"about 8 years earlier").
diagnosed_at_lower_bmi(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes,"about 3 kg/m² lower").
compared(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,low_genetic_risk,type_2_diabetes_diagnosis).
applies_to(study_of_british_pakistani_and_british_bangladeshi_participants,high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
differs_between(type_2_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
date_of(australian_survey_data,"2018-19").
age_standardised(australian_survey_data).
likelihood_ratio(first_nations_adults,non_indigenous_adults,reporting_diabetes_or_high_blood_sugar,"2.8 times").
prevalence(diabetes_or_high_blood_sugar,"17%","first_nations_adults_in_australia").
prevalence(diabetes_or_high_blood_sugar,"6.1%","non_indigenous_adults_in_australia").
more_likely_in(diabetes_or_high_blood_sugar,remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_diabetes_risk).
proportion(settings,socioeconomic_disadvantage_associated_with_higher_risk,"many").
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
found(meta_analysis_2011,lower_education_associated_with_higher_incidence_of_type_2_diabetes).
found(meta_analysis_2011,lower_occupation_associated_with_higher_incidence_of_type_2_diabetes).
found(meta_analysis_2011,lower_income_associated_with_higher_incidence_of_type_2_diabetes).
date_of(meta_analysis,"2011").
study_count(meta_analysis_2011,"23 studies").
relative_risk(socioeconomic_disadvantage_indicators,type_2_diabetes,"roughly 1.3 to 1.4").
evidence_level(data_from_low_and_middle_income_countries,"limited").
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
{ consistent_relationship(socioeconomic_disadvantage,diabetes_risk) }.
-consistent_relationship(socioeconomic_disadvantage,diabetes_risk).
found(systematic_review_china,lower_education_associated_with_higher_diabetes_prevalence).
associated_with(lower_education,higher_diabetes_prevalence) :- not -associated_with(lower_education,higher_diabetes_prevalence).
unclear_results(systematic_review_china,income).
unclear_results(systematic_review_china,occupation).
noted_by(systematic_review_china_authors,opposite_pattern_found_in_some_rapidly_developing_low_and_middle_income_countries).
proportion(rapidly_developing_low_and_middle_income_countries,opposite_pattern_found,"some").
% s294: Patterns of diabetes also differ between men and women and by region.
differs_between(diabetes_patterns,men_and_women).
differs_between(diabetes_patterns,regions).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
date_of(prevalence_data,"2022").
prevalence(diabetes_mellitus,"13.9%","women_worldwide").
prevalence(diabetes_mellitus,"14.3%","men_worldwide").
proportion(high_income_western_countries,diabetes_prevalence_higher_in_men,"most").
proportion(sub_saharan_africa_and_latin_america_and_caribbean,diabetes_prevalence_higher_in_women,"most").
proportion(high_income_western_countries_and_latin_america_and_caribbean,treatment_coverage_higher_in_women,"most").
proportion(sub_saharan_africa,treatment_coverage_higher_in_men,"most").
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
found(review_2023,men_tend_to_be_diagnosed_with_type_2_diabetes_at_younger_age).
found(review_2023,men_tend_to_be_diagnosed_with_type_2_diabetes_at_lower_bmi).
diagnosed_younger_and_at_lower_bmi(men,type_2_diabetes) :- not -diagnosed_younger_and_at_lower_bmi(men,type_2_diabetes).
date_of(review,"2023").
greater_risk_than(women_with_type_2_diabetes_cardiovascular_disease_and_death_relative_risk,men_with_type_2_diabetes).
greater_risk_than(men_absolute_cardiovascular_mortality,women_absolute_cardiovascular_mortality).
less_likely_to_receive(women,guideline_recommended_cardiovascular_risk_reduction) :- not -less_likely_to_receive(women,guideline_recommended_cardiovascular_risk_reduction).
less_likely_to_receive(younger_women,guideline_recommended_cardiovascular_risk_reduction) :- not -less_likely_to_receive(younger_women,guideline_recommended_cardiovascular_risk_reduction).
strongest_effect(younger_women,less_likely_to_receive_guideline_recommended_cardiovascular_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
prevalence_higher_in(diabetes_mellitus,racial_and_ethnic_minorities).
compared(racial_and_ethnic_minorities,non_minority_individuals,diabetes_prevalence).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_developing(type_2_diabetes,"40%","us_adults_overall").
chance_of_developing(type_2_diabetes,"more than 50%","hispanic_latino_adults").
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_in(diabetes_diagnosis,african_americans).
compared(african_americans,white_americans,diabetes_diagnosis).
likelihood_ratio(african_americans,white_americans,diabetes_diagnosis,"much more likely").
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk_in(diabetes_mellitus,asians).
develops_at_lower_bmi(asians,diabetes_mellitus).
caused_by(diabetes_at_lower_bmi_in_asians,differences_in_visceral_fat_compared_to_other_races).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
{ develops_at_younger_age(asians,diabetes_mellitus) }.
{ develops_at_lower_body_fat(asians,diabetes_mellitus) }.
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported_in(diabetes_mellitus,asian_american_people).
undiagnosed_proportion(diabetes_mellitus,"1 in 3","asian_american_people").
undiagnosed_proportion(diabetes_mellitus,"1 in 5","national_average").
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_ratio(people_with_diabetes_and_neuropathic_symptoms,people_with_diabetes_without_neuropathic_symptoms,unemployed,"twice").
example_of(numbness_or_tingling_in_feet_or_hands,neuropathic_symptoms).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
date_of(er_visit_data,"2010").
er_visit_rate(diabetes_related,"526 per 10,000 population","lowest_income_communities_us").
er_visit_rate(diabetes_related,"236 per 10,000 population","highest_income_communities_us").
greater_rate(lowest_income_communities_us,highest_income_communities_us,"higher diabetes-related er visit rate").
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
proportion_of_cases(diabetes_related_er_visits_for_uninsured,"approximately 9.4%").
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience_with(women,diabetes_and_diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
experience_more(women,mental_health_issues_associated_with_diabetes).
example_of(eating_disorders,mental_health_issues_associated_with_diabetes).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,housebound_with_diabetes,"three times").
caused_by(housebound_status_of_women_with_diabetes,societal_pressures_on_people_with_diabetes).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seeks_more_medical_help(women,men).
receives_less_help(women,men_of_same_race_and_economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with(transgender_people,diabetes_care).
reported(transgender_people,less_preferential_treatment_than_non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced(type_1_diabetes_term,childhood_onset_diabetes).
replaced(type_1_diabetes_term,juvenile_diabetes).
replaced(type_1_diabetes_term,insulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_1_diabetes_term,"several").
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced(type_2_diabetes_term,adult_onset_diabetes).
replaced(type_2_diabetes_term,obesity_related_diabetes).
replaced(type_2_diabetes_term,noninsulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_2_diabetes_term,"several").
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(diabetes_types_beyond_type_1_and_type_2).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
used_to(sugar_diabetes,differentiate_diabetes_mellitus_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
is_a(diabetes_insipidus,disease).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
caused_by(birds_not_developing_diabetes,unusually_high_tolerance_for_elevated_blood_glucose).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes_mellitus) }.
evidence_level(amphibians_ability_to_develop_diabetes,"some indication").
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
occurs_in(diabetes_mellitus,dogs) :- not -occurs_in(diabetes_mellitus,dogs).
occurs_in(diabetes_mellitus,cats) :- not -occurs_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
more_likely_in(diabetes_mellitus,female_dogs).
greater_rate(female_dogs,diabetes_mellitus,"twice as likely as male dogs").
proportion(sources,male_cats_more_prone_to_diabetes_than_female_cats,"some").
more_likely_in(diabetes_mellitus,male_cats).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(all_dog_breeds,diabetes_mellitus) }.
{ affected_by(all_cat_breeds,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_to_develop_diabetes,"some").
example_of(miniature_poodle,small_dog_breed_particularly_likely_to_develop_diabetes).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,human_type_2_diabetes).
similar_rates(feline_diabetes,human_type_2_diabetes,"strikingly similar").
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
greater_risk_than(burmese_cats,other_cat_breeds).
greater_risk_than(russian_blue_cats,other_cat_breeds).
greater_risk_than(abyssinian_cats,other_cat_breeds).
greater_risk_than(norwegian_forest_cats,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
risk_factor_for(overweight,diabetes_mellitus_in_cats).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom(fluid_loss,diabetes_mellitus_in_cats) }.
{ symptom(polyuria,diabetes_mellitus_in_cats) }.
{ onset(diabetes_mellitus_in_cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_likely_in(infection,diabetic_animals).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
major_long_term_complication_relates_to(diabetes_mellitus,long_term_complications_recognized_in_humans).
greater_rate(long_term_complications_in_animals,diabetes_mellitus,"much rarer than in humans").
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(principles_of_treatment_of_diabetes_in_animals,principles_of_treatment_of_diabetes_in_humans).
similar_to(management_of_emergencies_of_diabetes_in_animals,management_of_emergencies_of_diabetes_in_humans).
includes(principles_of_treatment_of_diabetes_in_animals,weight_loss).
includes(principles_of_treatment_of_diabetes_in_animals,oral_antidiabetics).
includes(principles_of_treatment_of_diabetes_in_animals,subcutaneous_insulin).
example_of(ketoacidosis,emergency_of_diabetes_in_animals).
