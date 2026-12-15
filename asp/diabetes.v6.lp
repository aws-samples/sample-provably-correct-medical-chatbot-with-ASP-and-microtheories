% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,group_of_endocrine_diseases).
commonly_known_as(diabetes_mellitus,diabetes).
is_a(diabetes_mellitus,common_disease).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
usually_progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production_by_pancreas).
caused_by(diabetes_mellitus,cell_unresponsiveness_to_insulin).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
classic_symptom(diabetes_mellitus,polydipsia).
classic_symptom(diabetes_mellitus,polyuria).
classic_symptom(diabetes_mellitus,polyphagia).
classic_symptom(diabetes_mellitus,weight_loss).
classic_symptom(diabetes_mellitus,blurred_vision).
means(polydipsia,excessive_thirst).
means(polyuria,excessive_urination).
means(polyphagia,excessive_hunger).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
may_cause_if_untreated(diabetes_mellitus,health_complications).
may_cause_if_untreated(diabetes_mellitus,cardiovascular_disorder).
may_cause_if_untreated(diabetes_mellitus,eye_disorder).
may_cause_if_untreated(diabetes_mellitus,kidney_disorder).
may_cause_if_untreated(diabetes_mellitus,nerve_disorder).
% s4: The major types of diabetes are type 1 and type 2.
major_type(diabetes_mellitus,type_1_diabetes).
major_type(diabetes_mellitus,type_2_diabetes).
% s5: The most common type of diabetes is type 2.
most_common_type(diabetes_mellitus,type_2_diabetes).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(type_1_diabetes,insulin_replacement_therapy).
is_a(insulin_replacement_therapy,insulin_injections).
may_be_used_to_manage(anti_diabetic_medication,type_2_diabetes).
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
may_be_used_to_manage(lifestyle_modification,type_2_diabetes).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
is_a(gestational_diabetes,diabetes_mellitus).
sometimes_arises_during(gestational_diabetes,pregnancy).
usually_resolves(gestational_diabetes,"shortly after delivery").
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(immune_system_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
usually_present_from(type_1_diabetes,birth_or_early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,body_insulin_resistance).
because(glucose_remains_in_bloodstream,insulin_resistance).
-absorbed_by_cells(glucose,type_2_diabetes).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
may_result_from(diabetes_mellitus,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
may_result_from(diabetes_mellitus,pancreatic_disease).
example_of(pancreatitis,pancreatic_disease).
may_result_from(diabetes_mellitus,certain_medications_and_chemicals).
example_of(glucocorticoid,certain_medications_and_chemicals).
example_of(drugs_used_after_organ_transplantation,certain_medications_and_chemicals).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
increased_sharply(diagnosed_diabetes_worldwide,"recent decades").
number_diagnosed(diabetes_mellitus,"200 million","1990").
number_diagnosed(diabetes_mellitus,"828 million","2024").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,"two million").
unaware_of_condition(diabetes_mellitus,"more than half").
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence(diabetes_mellitus,"one in seven","adult human population").
share_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds_projection(diagnosed_diabetes_worldwide,"783 million adults by 2045").
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
prevalence_increasing(diabetes_mellitus).
increasing_most_dramatically_in(diabetes_mellitus,low_middle_income_nations).
leading_cause_of_death(diabetes_mellitus,"seventh",low_middle_income_nations).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_mellitus,"US$760 billion","per year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(diabetes_mellitus,increased_thirst).
common_symptom(diabetes_mellitus,frequent_urination).
common_symptom(diabetes_mellitus,extreme_hunger).
common_symptom(diabetes_mellitus,unexplained_weight_loss).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
may_have_symptom(diabetes_mellitus,fatigue).
may_have_symptom(diabetes_mellitus,blurred_vision).
may_have_symptom(diabetes_mellitus,sweet_smelling_urine_or_semen).
may_have_symptom(diabetes_mellitus,genital_itchiness).
due_to(genital_itchiness,candida_infection).
is_a(several_symptoms,non_specific).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
may_be_asymptomatic(diabetes_mellitus,"about half").
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents_abruptly_after(type_1_diabetes,pre_clinical_phase).
has_onset(type_2_diabetes,insidious).
may_remain_asymptomatic(patient,"many years").
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
most_commonly_occurs_in(diabetic_ketoacidosis,type_1_diabetes).
may_occur_in(diabetic_ketoacidosis,type_2_diabetes).
may_occur_in_type_2_if(diabetic_ketoacidosis,longstanding_diabetes).
may_occur_in_type_2_if(diabetic_ketoacidosis,significant_beta_cell_dysfunction).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
caused_by(diabetic_ketoacidosis_symptoms,excessive_ketone_body_production).
symptom(diabetic_ketoacidosis,nausea).
symptom(diabetic_ketoacidosis,vomiting).
symptom(diabetic_ketoacidosis,abdominal_pain).
symptom(diabetic_ketoacidosis,acetone_breath).
symptom(diabetic_ketoacidosis,kussmaul_breathing).
means(kussmaul_breathing,deep_breathing).
symptom_in_severe_cases(diabetic_ketoacidosis,decreased_consciousness).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,diabetes_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,severe_hyperglycemia).
results_in(dehydration,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
may_lead_to(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
may_have_symptom(hypoglycemia,sweating).
may_have_symptom(hypoglycemia,trembling).
may_have_symptom(hypoglycemia,palpitations).
may_have_symptom(hypoglycemia,impaired_cognition).
may_have_symptom(hypoglycemia,confusion).
may_have_symptom(hypoglycemia,seizures).
may_have_symptom(hypoglycemia,coma).
rarely_causes(hypoglycemia,death).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
may_lower_symptom_threshold(recurrent_hypoglycemia,glycemic_threshold).
may_precede(cognitive_deterioration,mild_symptoms_of_hypoglycemia).
-appears_before(mild_symptoms,cognitive_deterioration).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
may_be_sign_of(acanthosis_nigricans,insulin_resistance).
symptom(type_2_diabetes,insulin_resistance).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication_relates_to(diabetes_mellitus,macrovascular_blood_vessel_damage).
long_term_complication_relates_to(diabetes_mellitus,microvascular_blood_vessel_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
increases_risk(diabetes_mellitus,cardiovascular_disease,"doubles").
cause_of_death(coronary_artery_disease,diabetes_mellitus,"about 75%").
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(diabetes_mellitus,stroke).
macrovascular_morbidity(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
microvascular_disease_affects(diabetes_mellitus,eyes).
microvascular_disease_affects(diabetes_mellitus,kidneys).
microvascular_disease_affects(diabetes_mellitus,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retinal_damage,diabetic_retinopathy).
most_common_cause_of_blindness(diabetic_retinopathy,"people of working age").
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
may_affect_eyes(diabetes_mellitus,cataract).
may_affect_eyes(diabetes_mellitus,glaucoma).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_mellitus,optometrist_or_ophthalmologist,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause_of(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,"over 50%","United States").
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
may_lead_to(trauma,diabetic_foot_problems).
example_of(ulceration,diabetic_foot_problems).
most_common_cause_of(diabetic_foot_problems,non_traumatic_lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
may_be_causal_link(type_2_diabetes,gallstones).
based_on(causal_link_hypothesis,"extensive data and numerous cases of gallstone disease").
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
associated_with_increased_risk(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(diabetes_mellitus,cognitive_deficit).
greater_risk(diabetes_mellitus,cognitive_decline).
greater_rate_of_decline(diabetes_mellitus,cognitive_decline).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
associated_with_increased_risk(diabetes_mellitus,dementia).
earlier_diagnosis_increases_risk(diabetes_mellitus,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
especially_in(falls_in_elderly,insulin_treated).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,world_health_organization,"six categories").
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
more_variable_than_once_thought(diabetes_mellitus).
may_have_combination_of_forms(individual_with_diabetes).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
share_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_in(type_1_diabetes,"patients under 20 years").
-used(juvenile_onset_diabetes).
because(-used(juvenile_onset_diabetes),adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,loss_of_beta_cells).
located_in(beta_cell,pancreatic_islets).
leads_to(loss_of_beta_cells,severe_insulin_deficiency).
classified_as(type_1_diabetes,immune_mediated).
classified_as(type_1_diabetes,idiopathic).
means(idiopathic,without_known_cause).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
majority_of(type_1_diabetes,immune_mediated).
causes(t_cell_mediated_autoimmune_attack,loss_of_beta_cells).
causes(loss_of_beta_cells,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
usually_has(type_1_diabetes,irregular_unpredictable_blood_sugar).
due_to(irregular_blood_sugar,very_low_insulin).
due_to(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
may_trigger_onset_in_susceptible(environmental_factor,type_1_diabetes).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in_triggering(virus,type_1_diabetes).
-stringent_evidence(viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes_responsible_for_diabetes).
narrowed_down_by(genes_responsible_for_diabetes,investigating_mutations_affecting_beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_genetic_risk(environmental_response_genes,diabetes_mellitus).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_and_dizygotic_twins).
gives_insight_into(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_concordance(type_1_diabetes,monozygotic_twins,dizygotic_twins).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_sibling_rate(type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_and_sibling_data,large_environmental_factor_in_type_2_diabetes).
indicates(twin_and_sibling_data,some_genetic_factor_in_type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,"about 50%").
means(concordance_rate,percentage_of_identical_twins_both_having_condition).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk_in_type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
may_occur_at(type_1_diabetes,any_age).
significant_proportion_diagnosed_during(type_1_diabetes,adulthood).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_developing_in_adults).
slower_onset_than(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term_used_by_some(type_1_5_diabetes,lada).
used_because(type_1_5_diabetes,lada_slower_onset_difference).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
usually_initially_misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_based_on(adults_with_lada,age).
-misdiagnosis_based_on(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_insulin_production_than(lada,type_1_diabetes).
-sufficient_insulin_production_for_healthy_blood_sugar(lada).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
may_be_combined_with(insulin_resistance,relatively_reduced_insulin_secretion).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(defective_tissue_responsiveness_to_insulin_in_type_2_diabetes,insulin_receptor).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_insulin_receptor_defects_in_defective_tissue_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_due_to_known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
most_common_type_of(type_2_diabetes,diabetes_mellitus).
accounts_for(type_2_diabetes,"95%","diabetes").
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
many_have_before_diagnosis(type_2_diabetes,prediabetes).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
may_slow_or_reverse_progression(lifestyle_changes,prediabetes,type_2_diabetes).
may_slow_or_reverse_progression(medications_improving_insulin_sensitivity,prediabetes,type_2_diabetes).
may_slow_or_reverse_progression(medications_reducing_liver_glucose_production,prediabetes,type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_to_development(obesity,type_2_diabetes).
important_to_development(lack_of_physical_activity,type_2_diabetes).
important_to_development(poor_diet,type_2_diabetes).
important_to_development(stress,type_2_diabetes).
defined_as(obesity,"body mass index greater than 30").
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with_cases(excess_body_fat,type_2_diabetes,"30%","people of Chinese and Japanese descent").
associated_with_cases(excess_body_fat,type_2_diabetes,"60-80%","people of European and African descent").
associated_with_cases(excess_body_fat,type_2_diabetes,"100%","Pima Indians and Pacific Islanders").
% s79: Even those who are not obese may have a high waist–hip ratio.
may_have(non_obese_people,high_waist_hip_ratio).
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
associated_with_increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_to_risk(type_of_dietary_fat,type_2_diabetes).
associated_with_increased_risk(saturated_fat,type_2_diabetes).
associated_with_increased_risk(trans_fat,type_2_diabetes).
decreases(polyunsaturated_fat,type_2_diabetes).
decreases(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
may_increase_risk(excessive_white_rice_eating,diabetes_mellitus).
especially_in(excessive_white_rice_eating,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood_later_in_life(adverse_childhood_experiences,type_2_diabetes,"32%").
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect_among(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
may_be_risk_factor(antipsychotic_medication_side_effects,type_2_diabetes).
may_be_risk_factor(ssri_side_effects,type_2_diabetes).
may_be_risk_factor(snri_side_effects,type_2_diabetes).
specific_side_effect(metabolic_abnormalities).
specific_side_effect(dyslipidemia).
specific_side_effect(weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
occurs_in(gestational_diabetes,"2-10%","all pregnancies").
may_improve_or_disappear_after(gestational_diabetes,delivery).
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_testing(all_pregnant_women,gestational_diabetes,"starting around 24-28 weeks gestation").
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
usually_diagnosed_in(gestational_diabetes,second_or_third_trimester).
diagnosed_then_because(gestational_diabetes,increase_in_insulin_antagonist_hormone_levels).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
found_to_have_other_diabetes_after_pregnancy(women_with_gestational_diabetes,"5-10%").
usually_found_form(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision_throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
may_include_management(gestational_diabetes,dietary_changes).
may_include_management(gestational_diabetes,blood_glucose_monitoring).
sometimes_required_management(gestational_diabetes,insulin).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
may_be_transient(gestational_diabetes).
may_damage_health_of(untreated_gestational_diabetes,fetus).
may_damage_health_of(untreated_gestational_diabetes,mother).
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby_from_untreated(gestational_diabetes,macrosomia).
synonym(macrosomia,high_birth_weight).
risk_to_baby_from_untreated(gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby_from_untreated(gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby_from_untreated(gestational_diabetes,skeletal_muscle_malformations).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
may_inhibit(increased_fetal_insulin,fetal_surfactant_production).
may_cause(increased_fetal_insulin,infant_respiratory_distress_syndrome).
% s95: A high blood bilirubin level may result from red blood cell destruction.
may_result_from(high_blood_bilirubin,red_blood_cell_destruction).
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
sometimes_in_severe_cases_occurs(perinatal_death,gestational_diabetes).
usually_caused_by(perinatal_death,poor_placental_perfusion).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
may_be_indicated_with(labor_induction,decreased_placental_function).
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
may_be_performed_if(caesarean_section,marked_fetal_distress).
may_be_performed_if(caesarean_section,increased_risk_of_injury_associated_with_macrosomia).
example_of(shoulder_dystocia,injury_associated_with_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_multiplier(type_2_diabetes,history_of_gestational_diabetes,"about 10 times higher").
may_involve(postpartum_screening,dietary_interventions).
may_involve(postpartum_screening,lifestyle_interventions).
may_involve(postpartum_screening,drug_interventions).
used_to(postpartum_interventions,prevent_or_delay_progression_of_type_2_diabetes).
recommended_because(postpartum_interventions,higher_risk_of_type_2_diabetes_after_gestational_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
is_a(mody,rare_autosomal_dominant_inherited_diabetes).
due_to(mody,single_gene_mutations).
causes(single_gene_mutations,defects_in_insulin_production).
number_of_causal_genes(mody,"one of several").
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types_of_diabetes).
constitutes(mody,"1-2%","all cases").
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses_about_its_nature).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_by_gene_defect(mody,age_at_presentation).
varies_by_gene_defect(mody,severity).
number_of_subtypes(mody,"at least 14").
% s104: People with MODY often can control MODY without using insulin.
usually_controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_called(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-caused_by(type_5_diabetes,autoimmune_damage_of_pancreas_beta_cells).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
develops(type_1_diabetes,ketonuria).
develops(type_1_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd10_entity(malnutrition_related_diabetes_mellitus,"E12","1992").
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_when(malnutrition_related_diabetes_mellitus,"1999, when current taxonomy was introduced").
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
caused_by(some_diabetes_cases,tissue_receptors_not_responding_to_insulin).
insulin_levels(tissue_receptor_form,normal).
separates_from_type_2_diabetes(tissue_receptor_form,normal_insulin_levels).
very_uncommon(tissue_receptor_form).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
may_lead_to(genetic_mutations,beta_cell_function_defects).
types_of(genetic_mutations,autosomal).
types_of(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
sometimes_genetically_determined(abnormal_insulin_action).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
may_lead_to(disease_causing_extensive_pancreas_damage,diabetes_mellitus).
example_of(chronic_pancreatitis,disease_causing_extensive_pancreas_damage).
example_of(cystic_fibrosis,disease_causing_extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
may_cause(diseases_with_excess_insulin_antagonistic_hormones,diabetes_mellitus).
usually_resolved_once(diabetes_from_hormone_excess,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
many_drugs_impair(insulin_secretion).
some_toxins_damage(pancreatic_beta_cells).
some_toxins_increase(insulin_resistance).
especially_increases_insulin_resistance(glucocorticoids).
may_provoke(glucocorticoids,steroid_diabetes).
% s114: Yet another form of diabetes that people may develop is double diabetes.
may_develop(people,double_diabetes).
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
defined_as(double_diabetes,type_1_diabetic_becoming_insulin_resistant).
defined_as(double_diabetes,type_1_diabetic_with_family_history_of_type_2_diabetes).
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
first_discovered(double_diabetes,"1990 or 1991").
% s117: The following is a list of disorders that may increase the risk of diabetes:
may_increase_risk_list_follows(disorders,diabetes_mellitus).
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed_by_some_researchers(insulin_resistance_in_brain_caused_by_alzheimers_disease,type_3_diabetes).
rejected_by_some(type_3_diabetes_label).
rejected_to_avoid(type_3_diabetes_label,confusion_with_other_types_classified_as_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used_in_human_health_care(type_3_diabetes).
-commonly_used_in_human_health_care(type_4_diabetes).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating_glucose_uptake(insulin,from_blood_into_most_cells).
especially_regulates_uptake_in(insulin,liver).
especially_regulates_uptake_in(insulin,adipose_tissue).
especially_regulates_uptake_in(insulin,muscle).
-regulates_uptake_via_insulin_directly(smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,all_forms_of_diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,all_forms_of_diabetes_mellitus).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
is_a(glycogenolysis,breakdown_of_glycogen).
storage_form_of_glucose_found_in(glycogen,liver).
is_a(gluconeogenesis,generation_of_glucose_from_non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role_in(insulin,regulating_glucose_levels).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
may_inhibit(insulin,glycogen_breakdown).
may_inhibit(insulin,gluconeogenesis).
may_stimulate(insulin,glucose_transport_into_fat_cells).
may_stimulate(insulin,glucose_transport_into_muscle_cells).
may_stimulate(insulin,glucose_storage_as_glycogen).
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans_in_pancreas).
released_in_response_to(insulin,rising_blood_glucose).
usually_occurs(rising_blood_glucose,after_eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by_proportion_of_cells(insulin,"about two-thirds","absorb glucose from blood").
used_for(glucose_absorbed,fuel).
used_for(glucose_absorbed,conversion_to_other_needed_molecules).
used_for(glucose_absorbed,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release_from_beta_cells).
results_in(lower_blood_glucose,breakdown_of_glycogen_to_glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controlled_by(glucose_regulation_process,glucagon).
is_hormone(glucagon).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insufficient_insulin,glucose_not_absorbed_by_body_cells).
causes(insufficient_insulin,glucose_not_stored_in_liver_and_muscles).
causes(insulin_resistance,glucose_not_absorbed_by_body_cells).
causes(insulin_resistance,glucose_not_stored_in_liver_and_muscles).
causes(defective_insulin,glucose_not_absorbed_by_body_cells).
causes(defective_insulin,glucose_not_stored_in_liver_and_muscles).
defined_as(insulin_resistance,cells_respond_poorly_to_insulin).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insulin_deficiency_or_resistance,persistently_high_blood_glucose).
net_effect(insulin_deficiency_or_resistance,poor_protein_synthesis).
net_effect(insulin_deficiency_or_resistance,other_metabolic_derangements).
example_of(metabolic_acidosis,other_metabolic_derangements).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
cannot_absorb_all_glucose(kidneys,prolonged_high_blood_glucose).
defined_as(kidney_glucose_limit,threshold_of_reabsorption).
results_in(prolonged_high_blood_glucose,extra_glucose_passed_in_urine).
also_called(extra_glucose_passed_in_urine,glycosuria).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_urinary_glucose,urine_osmotic_pressure).
inhibits(extra_urinary_glucose,kidney_water_reabsorption).
results_in(extra_urinary_glucose,polyuria).
results_in(extra_urinary_glucose,increased_fluid_loss).
also_called(increased_urine_production,polyuria).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_by(lost_blood_volume,water_from_body_cells_and_other_compartments).
mechanism(replacement_osmotic,lost_blood_volume).
causes(replacement_of_lost_blood_volume,dehydration).
causes(replacement_of_lost_blood_volume,polydipsia).
also_called(increased_thirst,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
also_called(excessive_food_intake,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_of_listed_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed_by(positive_result_for_diabetes_mellitus,repeat_of_any_method_on_different_day).
condition(confirmation_required,absence_of_unequivocal_hyperglycemia).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferred_for_diagnosis(fasting_glucose,diabetes_mellitus).
preferred_because(fasting_glucose,ease_of_measurement).
preferred_because(fasting_glucose,considerable_time_commitment_of_glucose_tolerance_test).
duration(glucose_tolerance_test,"two hours").
-offers_prognostic_advantage_over(glucose_tolerance_test,fasting_glucose_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements_at_or_above,diabetes_mellitus).
threshold(fasting_glucose_diagnostic,"7.0 mmol/L (126 mg/dL)").
source(diagnostic_definition,current_definition).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
considered_to_have(people_with_fasting_glucose,impaired_fasting_glucose).
range(fasting_glucose_impaired,"6.1 to 6.9 mmol/L (110 to 125 mg/dL)").
source(impaired_fasting_glucose_definition,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
considered_to_have(people_with_plasma_glucose_two_hours_after_75g_load,impaired_glucose_tolerance).
range(plasma_glucose_impaired_glucose_tolerance,"at or above 7.8 mmol/L (140 mg/dL) but not over 11.1 mmol/L (200 mg/dL)").
glucose_load(oral_glucose_tolerance_test,"75 gram").
timing(plasma_glucose_measurement,"two hours").
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor_for(impaired_glucose_tolerance,progression_to_diabetes_mellitus).
major_risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
uses_range(american_diabetes_association,impaired_fasting_glucose,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
since(ada_range,"2003").
differs_slightly_from(ada_impaired_fasting_glucose_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_of_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_of_death_from_any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
may_be_strong_predictor_of(islet_autoimmunity,type_1_diabetes_onset).
may_be_strong_predictor_of(multiple_antibodies,type_1_diabetes_onset).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
accounts_for(type_2_diabetes,"85-90%","all cases of diabetes worldwide").
usually_preventable_or_delayable_by(type_2_diabetes,maintaining_normal_body_weight).
usually_preventable_or_delayable_by(type_2_diabetes,physical_activity).
usually_preventable_or_delayable_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_more_than_90_minutes_per_day,diabetes,"28%").
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(diabetes_mellitus,diet_rich_in_whole_grains_and_fiber).
effective_for_prevention(diabetes_mellitus,choosing_good_fats).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
may_help_prevent(limiting_sugary_beverages,diabetes_mellitus).
may_help_prevent(eating_less_red_meat,diabetes_mellitus).
may_help_prevent(eating_less_saturated_fat,diabetes_mellitus).
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with_increased_risk(tobacco_smoking,diabetes_mellitus).
associated_with_increased_risk(tobacco_smoking,diabetes_complications).
may_be_preventive_measure(smoking_cessation,diabetes_mellitus).
important_because(smoking_cessation,tobacco_smoking_associated_with_increased_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
similar_relationship_in_all_regions(type_2_diabetes,excess_weight).
similar_relationship_in_all_regions(type_2_diabetes,unhealthy_diet).
similar_relationship_in_all_regions(type_2_diabetes,physical_inactivity).
similar_relationship_in_all_regions(type_2_diabetes,tobacco_use).
modifiable_risk_factor(excess_weight,type_2_diabetes).
modifiable_risk_factor(unhealthy_diet,type_2_diabetes).
modifiable_risk_factor(physical_inactivity,type_2_diabetes).
modifiable_risk_factor(tobacco_use,type_2_diabetes).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence_determinant_reflects(diabetes_mellitus,globalization).
growing_evidence_determinant_reflects(diabetes_mellitus,urbanization).
growing_evidence_determinant_reflects(diabetes_mellitus,population_aging).
growing_evidence_determinant_reflects(diabetes_mellitus,general_health_policy_environment).
major_force_driving(globalization,social_economic_cultural_change).
major_force_driving(urbanization,social_economic_cultural_change).
major_force_driving(population_aging,social_economic_cultural_change).
major_force_driving(general_health_policy_environment,social_economic_cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
significant_impact_on(diabetes_comorbidities,medical_expenses).
significant_impact_on(diabetes_comorbidities,related_costs).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
more_likely_in(respiratory_infection,diabetes_mellitus).
more_likely_in(urinary_tract_infection,diabetes_mellitus).
more_likely_in(skin_infection,diabetes_mellitus).
more_likely_in(atherosclerosis,diabetes_mellitus).
more_likely_in(hypertension,diabetes_mellitus).
more_likely_in(chronic_kidney_disease,diabetes_mellitus).
associated_with_increased_risk(diabetes_mellitus,infection_and_complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely_in(certain_infections,diabetes_mellitus).
example_of(covid_19,certain_infections).
prevalence(covid_19,"5.3 to 35.5%","patients with diabetes mellitus").
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
critical_for(adequate_glycemic_control,managing_diabetes).
critical_for(adequate_glycemic_control,preventing_or_postponing_complications).
goal_because(adequate_glycemic_control,critical_to_managing_diabetes_and_preventing_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rates_than_general_population(type_1_diabetes,autoimmune_disorders).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
found_in_registry(type_1_diabetes,"27% of 25,000 participants had other autoimmune disorders").
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,"2% to 16%","people with type 1 diabetes").
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,keeping_blood_sugar_close_to_normal).
without(diabetes_management,causing_low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
usually_accomplished_with(keeping_blood_sugar_close_to_normal,dietary_changes).
usually_accomplished_with(keeping_blood_sugar_close_to_normal,exercise).
usually_accomplished_with(keeping_blood_sugar_close_to_normal,weight_loss).
usually_accomplished_with(keeping_blood_sugar_close_to_normal,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(active_participation_in_treatment).
important_because(learning_and_participation,complications_far_less_common_and_less_severe_with_well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,"HbA1C below 7%").
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems_that_may_accelerate_negative_effects).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
may_accelerate_negative_effects_of(smoking,diabetes_mellitus).
may_accelerate_negative_effects_of(high_blood_pressure,diabetes_mellitus).
may_accelerate_negative_effects_of(metabolic_syndrome,diabetes_mellitus).
may_accelerate_negative_effects_of(obesity,diabetes_mellitus).
may_accelerate_negative_effects_of(lack_of_regular_exercise,diabetes_mellitus).
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
usually_used_to(specialized_footwear,reduce_risk_of_diabetic_foot_ulcers).
used_to(specialized_footwear,relieve_pressure_on_foot).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,"annually","patients with diabetes").
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy_of_type_2_diabetes_self_management_interventions,severe_mental_illness).
insufficient_evidence(similar_results_to_general_population,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
may_benefit_from(diabetes_mellitus,education_about_diabetes_and_treatment).
may_benefit_from(diabetes_mellitus,dietary_changes).
may_benefit_from(diabetes_mellitus,exercise).
goal(education_diet_exercise,short_term_and_long_term_blood_glucose_within_acceptable_bounds).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
may_prevent(weight_loss,progression_from_prediabetes_to_type_2_diabetes).
may_decrease_risk(weight_loss,cardiovascular_disease).
may_result_in(weight_loss,partial_remission_of_diabetes).
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,people_with_diabetes).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
usually_recommended(mediterranean_diet,diabetes_mellitus).
usually_recommended(low_carbohydrate_diet,diabetes_mellitus).
usually_recommended(dash_diet,diabetes_mellitus).
-evidence_supports_one_pattern_over_others(healthy_dietary_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
ada_states(reducing_overall_carbohydrate_intake,most_evidence_for_improving_glycemia).
viable_approach(low_or_very_low_carbohydrate_diets,type_2_diabetes_not_meeting_glycemic_targets).
viable_approach(low_or_very_low_carbohydrate_diets,type_2_diabetes_where_reducing_antiglycemic_medications_is_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(any_diet_achieving_weight_loss,overweight_people_with_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
is_nutritive_low_calorie_sweetener(tagatose).
unclear_results(cochrane_review_2020,hba1c).
unclear_results(cochrane_review_2020,body_weight).
unclear_results(cochrane_review_2020,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(studies_in_cochrane_review_2020,"mainly very low").
-reported(studies_in_cochrane_review_2020,health_related_quality_of_life).
-reported(studies_in_cochrane_review_2020,diabetes_complications).
-reported(studies_in_cochrane_review_2020,all_cause_mortality).
-reported(studies_in_cochrane_review_2020,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
increasing_prevalence(type_2_diabetes,pediatric_diabetes).
accounts_for(type_2_diabetes,"33%","new pediatric diagnoses").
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
needed_to_prevent_long_term_complications(early_recognition,diabetic_children).
needed_to_prevent_long_term_complications(screening,diabetic_children).
needed_to_prevent_long_term_complications(treatment,diabetic_children).
needed_to_prevent_long_term_complications(education,diabetic_children).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
usually_starts_at(screening_for_type_2_diabetes,"10 years old","obese children and those with at least two risk factors").
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes_in_children,"plasma blood glucose more than 200 mg/dl").
diagnostic_criterion(type_2_diabetes_in_children,"fasting blood glucose above 126 mg/dl in children with overt symptoms").
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
may_include(differentiating_type_1_from_type_2,fasting_blood_insulin_assessment).
may_include(differentiating_type_1_from_type_2,c_peptide_assessment).
may_include(differentiating_type_1_from_type_2,autoantibody_determination_for_type_1).
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(healthy_lifestyle_practices,children_with_type_2_diabetes).
recommended_initial_treatment(metformin,children_with_type_2_diabetes).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(healthy_lifestyle_changes_for_children,"daily exercise for at least 60 minutes").
includes(healthy_lifestyle_changes_for_children,reduced_screen_time).
includes(healthy_lifestyle_changes_for_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
used_upon_diagnosis(metformin,"500 mg per day").
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children_with_blood_glucose_more_than_250_mg_per_dl).
used_for(insulin,children_with_hba1c_greater_than_8_5_percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_for_children,integration_of_family_and_health_care_team).
requires(diabetes_management_for_children,committed_and_continuous_involvement).
used_to(family_and_team_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
may_include(childrens_diabetes_health_care_team,pediatric_endocrinologist_or_physician_trained_in_pediatric_diabetes).
may_include(childrens_diabetes_health_care_team,diabetes_specialist_nurse).
may_include(childrens_diabetes_health_care_team,registered_dietitian).
may_include(childrens_diabetes_health_care_team,psychologist).
may_include(childrens_diabetes_health_care_team,social_worker).
may_include(childrens_diabetes_health_care_team,child_life_specialist).
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal_of(health_care_team,empower_child_to_make_informed_decisions_for_health_promoting_lifestyle_choices).
goal_of(childs_family,empower_child_to_make_informed_decisions_for_health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
usually_acts_by(diabetes_medication,lowering_blood_sugar_levels).
acts_through(diabetes_medication,different_mechanisms).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
broad_consensus(tight_glucose_control_causes_fewer_complications_in_diabetes_mellitus).
defined_as(tight_glucose_control,keeping_blood_glucose_within_normal_ranges).
fewer_complications_with(tight_glucose_control,kidney_problems).
fewer_complications_with(tight_glucose_control,eye_problems).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(tight_glucose_control,appropriate,people_with_diabetes_later_in_life).
debated(tight_glucose_control,cost_effective,people_with_diabetes_later_in_life).
may_be_more_significant(risk_of_hypoglycemia,people_with_diabetes_later_in_life).
% s196: There are a number of different classes of anti-diabetic medications.
has_multiple_classes(anti_diabetic_medication).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
ideally_uses_regimen(type_1_diabetes,basal_bolus).
closely_matches(basal_bolus,normal_insulin_release).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
usually_treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
sometimes_requires(type_2_diabetes,insulin,"eventually").
sometimes_requires(type_2_diabetes,glp_1_agonists,"eventually").
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
usually_recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
decreases(metformin,mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored_in_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
may_decrease_blood_sugar(other_drug_groups,type_2_diabetes).
mainly_oral(other_drug_groups).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylureas,increase_insulin_release).
drug_group(acarbose,decrease_sugar_absorption_from_intestines).
drug_group(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretins).
example_of(glp_1,incretins).
example_of(gip,incretins).
drug_group(thiazolidinedione,increase_insulin_sensitivity).
drug_group(sgl_t2_inhibitors,increase_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
usually_added_initially(long_acting_insulin,type_2_diabetes).
continued_with(oral_medications,insulin_in_type_2_diabetes).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
sometimes_treated_with(severe_type_2_diabetes,insulin).
insulin_increased_gradually_until(glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
serious_complication_of(cardiovascular_disease,diabetes_mellitus).
guidelines_recommend(many_international_guidelines,blood_pressure_target,"lower than 140/90 mmHg","people with diabetes").
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
limited_evidence(lower_blood_pressure_targets_for_people_with_diabetes).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,"blood pressure targets lower than 140 mmHg").
-found(systematic_review_2019,additional_benefit,"blood pressure lowering to 130-140 mmHg").
found(systematic_review_2019,increased_risk_of_adverse_events,"blood pressure lowering to 130-140 mmHg").
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada_2015,renin_angiotensin_inhibitor,"people with diabetes and albuminuria").
used_to(renin_angiotensin_inhibitor,reduce_progression_to_end_stage_renal_disease).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
some_evidence_superior(aceis,arbs,preventing_cardiovascular_disease).
some_evidence_superior(aceis,aliskiren,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
found(recent_review,similar_effects,"aceis and arbs on major cardiovascular and renal outcomes").
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-evidence(combining_aceis_and_arbs,additional_benefits).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,prevent_cardiovascular_disease_in_diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by_some(aspirin,people_at_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
basis(ada_2015_aspirin_recommendation,"expert consensus or clinical experience").
reasonable(low_dose_aspirin,"adults with diabetes at intermediate cardiovascular risk").
defined_as(intermediate_risk,"10-year cardiovascular disease risk 5-10%").
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,"people with type 1 or type 2 diabetes without confirmed cardiovascular disease").
applies_in(nice_guidelines,"England and Wales").
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
usually_effective(weight_loss_surgery,"obesity and type 2 diabetes").
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
sometimes_maintain_normal_blood_sugar(people_with_obesity_and_type_2_diabetes,"little or no medications following weight loss surgery").
decreases(weight_loss_surgery,long_term_mortality).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,"less than 1%").
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(body_mass_index_cutoffs_for_weight_loss_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consider(weight_loss_surgery,"those unable to control both weight and blood sugar").
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
sometimes_considered(pancreas_transplant,"type 1 diabetes with severe complications").
includes_complication(severe_complications,end_stage_kidney_disease_requiring_kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30%","all diabetes patients").
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
may_be_treatable_with(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompressions).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn_predisposes_peripheral_nerves_to_compression_at_sites_of_narrowing).
theory(majority_of_dpn_symptoms_attributable_to_nerve_compression_not_dpn).
treatable(nerve_compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_rate_of_ulcerations).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
may_take_place_mainly_outside_hospitals(diabetes_care,"countries with general practitioner system such as United Kingdom").
hospital_specialist_care_used_only_for(complications).
hospital_specialist_care_used_only_for(difficult_blood_sugar_control).
hospital_specialist_care_used_only_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_care(general_practitioners,specialists,diabetes_care,"other circumstances").
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
led_to(social_prescribing,slight_improvement_in_blood_sugar_control,type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
may_be_effective(home_telehealth_support,diabetes_management).
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_educational_programs_type_2_diabetes,computer_based_self_management_interventions).
used_to(computer_based_self_management_interventions,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-adequate_evidence(computer_based_self_management_interventions,cholesterol).
-adequate_evidence(computer_based_self_management_interventions,blood_pressure).
-adequate_evidence(computer_based_self_management_interventions,behavioral_change).
-adequate_evidence(computer_based_self_management_interventions,depression).
-adequate_evidence(computer_based_self_management_interventions,weight).
-adequate_evidence(computer_based_self_management_interventions,health_related_quality_of_life).
-adequate_evidence(computer_based_self_management_interventions,other_biological_cognitive_or_emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,"382 million","worldwide 2013").
estimated_cases(diabetes_mellitus,"108 million","worldwide 1980").
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,"8.8%","adults, age-adjusted").
prevalence(diabetes_mellitus,"4.7%","adults 1980").
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,"about 90%").
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
some_data_indicate(diabetes_rates,"roughly equal in women and men").
found(male_excess_in_diabetes,"many populations with higher type 2 incidence").
may_be_due_to(male_excess_in_diabetes,sex_related_differences_in_insulin_sensitivity).
may_be_due_to(male_excess_in_diabetes,consequences_of_obesity).
may_be_due_to(male_excess_in_diabetes,regional_body_fat_deposition).
may_be_due_to(male_excess_in_diabetes,high_blood_pressure).
may_be_due_to(male_excess_in_diabetes,tobacco_smoking).
may_be_due_to(male_excess_in_diabetes,alcohol_intake).
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimated_deaths(who,diabetes_mellitus,"1.5 million","2012").
leading_cause_of_death_rank(diabetes_mellitus,"8th").
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
attributable_deaths(high_blood_glucose_and_associated_risks,"2.2 million","worldwide additional").
example_of(kidney_failure,associated_complications).
often_lead_to(associated_complications,premature_death).
often_listed_as_underlying_cause(associated_complications,death_certificates_rather_than_diabetes_mellitus).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimated_deaths(international_diabetes_federation,diabetes_mellitus,"4.0 million","2017 worldwide").
estimation_method(international_diabetes_federation,"modeling of deaths directly or indirectly attributed to diabetes").
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs(diabetes_mellitus,"throughout the world").
more_common(diabetes_mellitus,"more developed countries").
more_common(type_2_diabetes,"more developed countries, especially").
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,"low- and middle-income countries").
proportion_of_deaths(diabetic_deaths,"more than 80%","low- and middle-income countries").
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase(diabetes_prevalence,"Asia and Africa").
probably_most_people_with_diabetes_in(asia_and_africa,"2030").
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(increase_in_diabetes_rates_developing_countries,urbanization).
follows_trend(increase_in_diabetes_rates_developing_countries,lifestyle_changes).
includes(lifestyle_changes,increasingly_sedentary_lifestyles).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
marked_by(global_nutrition_transition,increased_intake_of_energy_dense_nutrient_poor_foods).
often_high_in(energy_dense_nutrient_poor_foods,sugar_and_saturated_fats).
sometimes_called(energy_dense_nutrient_poor_foods,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
may_increase(global_diabetes_cases,"48%","2017-2045").
% s244: As of 2020, 38% of all US adults had prediabetes.
proportion_with(us_adults,prediabetes,"38%","2020").
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
mentioned_in(egyptian_manuscript,"too great emptying of the urine","c. 1500 BCE").
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes_recommendation(ebers_papyrus,drink,"too great emptying of the urine").
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed_first_cases(type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used(term_diabetes,"230 BCE",apollonius_of_memphis).
means(term_diabetes,"to pass through").
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
seen_cases(galen,"two cases during his career").
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
possibly_due_to(diabetes_considered_rare_in_roman_empire,diet_and_lifestyle).
possibly_due_to(diabetes_considered_rare_in_roman_empire,symptoms_observed_only_in_advanced_stage).
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,"diarrhea of the urine (diarrhea urinosa)").
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes_mellitus,indian_physicians,"sixth century CE").
classified_as(diabetes_mellitus,madhumeha).
means(madhumeha,"honey urine").
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
hypothesis(author,dissolution_of_blood_and_urine_flow_through_combination_of_salts).
expected(author,liquor_impregnated_with_salts_saltish_more_than_sweet).
hard_to_demonstrate(author,why_urine_of_diabetics_is_sweet_like_honey).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
claims(author,urine_deprived_of_salt_taste_because_different_salts_united_in_it).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(experiments_among_chymists,"when salts of a different kind (fixed or volatile) are mingled with an acid, the sharpness of both is rebated or lost").
rebated_or_lost_when_mingled(sharpness_of_salts,different_kind_salts,acid).
kind_of_salt(fixed).
kind_of_salt(volatile).
no_reason_to_wonder(urine_of_diabetes_patients_not_salt).
-salt(urine,diabetes_mellitus).
no_reason_to_wonder_because(urine_not_salt_in_diabetes,salt_sharpness_lost_when_mingled_with_acid).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
sweet(urine,diabetes_mellitus).
like(urine_sweetness,sugar).
like(urine_sweetness,honey).
cause_of_sweet_urine(diabetes_mellitus,"a knot not easie to untie").
% s258: "—Thomas Willis (1684).
attributed_to("quote",thomas_willis).
year_of_statement(thomas_willis,"1684").
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_with_detailed_reference(diabetes_mellitus,aretaeus_of_cappadocia).
date_of_work(aretaeus_of_cappadocia,"2nd or early 3rd century CE").
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms_of_diabetes_mellitus).
described(aretaeus_of_cappadocia,course_of_diabetes_mellitus).
attributed_to_cause(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to_cause(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
attribution_reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,excessive_thirst).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(work_of_aretaeus_of_cappadocia,western_world,"until 1552").
first_latin_edition_published(work_of_aretaeus_of_cappadocia,venice,"1552").
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_conditions_first_time(two_types_of_diabetes,sushruta_and_charaka,"400-500 CE").
nationality(sushruta,indian).
nationality(charaka,indian).
profession(sushruta,physician).
profession(charaka,physician).
associated_with(diabetes_type_one_of_two,youth).
associated_with(diabetes_type_other_of_two,being_overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-effective_treatment_developed(diabetes_mellitus,"before the early 20th century").
developed_effective_treatment(diabetes_mellitus,"early part of the 20th century").
isolated_and_purified(frederick_banting_and_charles_best,insulin,"1921 and 1922").
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_and_purification_of_insulin,development_of_nph_insulin).
developed(nph_insulin,"1940s").
long_acting(nph_insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
word_origin(diabetes,latin_diabetes).
word_origin(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,"a passer through; a siphon").
pronunciation(diabetes,"/ˌdaɪ.əˈbiːtiːz/").
pronunciation(diabetes,"/ˌdaɪ.əˈbɪtɪs/").
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word_as_disease_name(aretaeus_of_cappadocia,diabetes).
intended_meaning(diabetes,"excessive discharge of urine").
profession(aretaeus_of_cappadocia,ancient_greek_physician).
lived(aretaeus_of_cappadocia,"fl. 2nd century CE").
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimate_origin(diabetes,greek_diabainein).
means(greek_diabainein,"to pass through").
composed_of(greek_diabainein,dia).
composed_of(greek_diabainein,bainein).
means(dia,"through").
means(bainein,"to go").
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,"form diabete","medical text written around 1425").
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
word_origin(mellitus,classical_latin_mellitus).
means(classical_latin_mellitus,"sweetened with honey").
means(classical_latin_mellitus,"honey-sweet").
root_of(mel,classical_latin_mellitus).
means(mel,"honey").
meaning_more_generally(mel,"sweetness").
meaning_more_generally(mel,"pleasant thing").
suffixed_with(mel,itus).
type_of_suffix(itus,adjective_forming).
roughly_similar_to(itus,english_ish).
roughly_similar_to(itus,english_al).
roughly_similar_to(itus,english_ite).
pronunciation(mellitus,"/məˈlaɪtəs/").
pronunciation(mellitus,"/ˈmɛlɪtəs/").
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_to_word_diabetes(thomas_willis,mellitus,"1675").
designation_for(diabetes_mellitus,disease).
added_because(mellitus,noticed_honey_sweet_urine_taste_in_diabetes_mellitus).
noticed(thomas_willis,honey_sweet_taste_of_urine,diabetes_mellitus).
name_for(glycosuria,honey_sweet_urine_taste).
contrasted_with(honey_sweet_urine_diabetes_mellitus,tasteless_diabetes_insipidus).
noticed_millennia_prior(sweet_taste_of_diabetic_urine,ancient_greeks).
noticed_millennia_prior(sweet_taste_of_diabetic_urine,ancient_chinese).
noticed_millennia_prior(sweet_taste_of_diabetic_urine,ancient_egyptians).
noticed_millennia_prior(sweet_taste_of_diabetic_urine,ancient_indians).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts_to_improve_care_of_diabetes_mellitus).
year(st_vincent_declaration,"1989").
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economics).
shown_to_be(expenses_due_to_diabetes_mellitus,major_drain_on_health_resources).
shown_to_be(expenses_due_to_diabetes_mellitus,major_drain_on_productivity_related_resources).
drains_resources_of(diabetes_mellitus,healthcare_systems).
drains_resources_of(diabetes_mellitus,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
purpose(national_diabetes_programmes,improve_treatment_of_diabetes_mellitus).
varied_in_success(national_diabetes_programmes,"more and less successful").
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,"negative attitudes, judgment, discrimination, or prejudice against people with diabetes").
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
usually_stems_from(diabetes_stigma,idea_that_diabetes_resulted_from_poor_lifestyle_and_unhealthy_food_choices).
particularly_applies_to(idea_that_diabetes_resulted_from_poor_lifestyle,type_2_diabetes).
usually_stems_from_rather_than(diabetes_stigma,genetics,social_determinants_of_health).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_across(diabetes_stigma,different_cultures_and_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario_of(diabetes_stigma,diabetes_status_affecting_marriage_proposals).
scenario_of(diabetes_stigma,diabetes_status_affecting_workplace_employment).
scenario_of(diabetes_stigma,diabetes_status_affecting_social_standing_in_communities).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma,people_with_diabetes).
have(people_with_diabetes,negative_beliefs_about_themselves).
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
usually_associated_with(self_stigma,higher_diabetes_specific_distress).
usually_associated_with(self_stigma,lower_self_efficacy).
usually_associated_with(self_stigma,higher_rates_of_depression).
usually_associated_with(self_stigma,poorer_provider_patient_interactions_during_diabetes_care).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies_widely(diabetes_burden,"between and within countries").
varies_widely(access_to_care,"between and within countries").
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prevalence_rose_faster(diabetes_mellitus,low_and_middle_income_countries,high_income_countries,"1990-2022").
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion_not_taking_medication(diabetes_mellitus,"more than half","adults aged 30 and over","2022").
lowest_treatment_coverage(diabetes_mellitus,low_and_middle_income_countries,"2022").
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
estimated_by(pooled_analysis_of_population_based_studies,"1,108 studies").
estimated(pooled_analysis,"in most countries, especially low and middle income, treatment had not increased enough to keep pace with rising prevalence").
treatment_coverage_gap_between_countries(women,"56 percentage points","1990").
treatment_coverage_gap_between_countries(men,"43 percentage points","1990").
treatment_coverage_gap_between_countries(women,"78 percentage points","2022").
treatment_coverage_gap_between_countries(men,"71 percentage points","2022").
widened(treatment_coverage_gap_between_countries,"1990-2022").
reported_by(who,"2021","essential diabetes medicines available in only about half of facilities in low and lower middle income countries").
availability_of_essential_diabetes_medicines(low_and_lower_middle_income_countries,"about half of facilities").
availability_of_essential_diabetes_medicines(global,"about 80% of facilities").
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,"252 million adults aged 20-79 unaware they had diabetes","2024").
% s286: Diabetes risk also differs between ethnic groups.
risk_differs_between(diabetes_mellitus,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
usually_develop_earlier_in_life(south_asian_people,type_2_diabetes).
usually_develop_at_normal_bmi(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani_and_british_bangladeshi_participants).
diagnosed_earlier(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes,"about 8 years","compared with low genetic risk").
diagnosed_at_lower_bmi(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes,"about 3 kg/m2","compared with low genetic risk").
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented_disparity(type_2_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
likelihood_ratio(first_nations_adults_australia,non_indigenous_adults,"2.8 times","report having diabetes or high blood sugar, 2018-19").
reported_diabetes_or_high_blood_sugar(first_nations_adults_australia,"17%").
reported_diabetes_or_high_blood_sugar(non_indigenous_adults_australia,"6.1%").
higher_rates_in(first_nations_adults_australia,remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with_higher_risk_in_many_settings(socioeconomic_disadvantage,diabetes_mellitus).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year_2011,"23 studies").
associated_with_higher_incidence(lower_education,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
associated_with_higher_incidence(lower_occupation,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
associated_with_higher_incidence(lower_income,type_2_diabetes,"relative risk roughly 1.3 to 1.4").
limited_data(low_and_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
less_consistent_relationship_elsewhere(socioeconomic_disadvantage,diabetes_mellitus).
probably_associated_with_higher_prevalence(lower_education,diabetes_mellitus,china).
unclear_results(income,diabetes_mellitus,china).
unclear_results(occupation,diabetes_mellitus,china).
authors_noted_opposite_pattern(some_rapidly_developing_low_and_middle_income_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
patterns_differ_between(diabetes_mellitus,men_and_women).
patterns_differ_by(diabetes_mellitus,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
age_standardised_prevalence(women,"13.9%","2022").
age_standardised_prevalence(men,"14.3%","2022").
similar_worldwide(prevalence_women_men,"2022").
higher_prevalence_in(men,most_high_income_western_countries).
higher_prevalence_in(women,most_of_sub_saharan_africa).
higher_prevalence_in(women,latin_america_and_the_caribbean).
higher_treatment_coverage_in(women,most_high_income_western_countries).
higher_treatment_coverage_in(women,latin_america_and_the_caribbean).
higher_treatment_coverage_in(men,most_of_sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
found_by_review(year_2023).
usually_diagnosed_younger_and_at_lower_bmi(men,type_2_diabetes).
higher_relative_risk_of_cardiovascular_disease_and_death(women_with_type_2_diabetes,men).
higher_absolute_cardiovascular_mortality(men).
less_likely_to_receive_guideline_recommended_cardiovascular_risk_reduction(women,"particularly younger women").
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_and_ethnic_minorities,higher_prevalence_of_diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_developing_type_2_diabetes(us_adults,"40%").
chance_of_developing_type_2_diabetes(hispanic_latino_adults,"more than 50%").
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans,"much more likely").
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
due_to(lower_bmi_development,differences_in_visceral_fat).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
highly_underreported(diabetes_mellitus,asian_american_people).
undiagnosed_proportion(asian_american_people,"1 in 3").
undiagnosed_proportion(united_states_average,"1 in 5").
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
twice_as_likely_unemployed(people_with_diabetes_with_neuropathic_symptoms,"numbness or tingling in feet or hands","compared to those without symptoms").
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities_us,"526 per 10,000 population","2010").
er_visit_rate(highest_income_communities_us,"236 per 10,000 population","2010").
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
proportion_of_diabetes_related_er_visits_uninsured("approximately 9.4%").
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experiences_with_diabetes_and_care(women,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
experience_more_mental_health_issues_associated_with_diabetes(women,"like eating disorders").
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
more_likely_housebound(women,"three times","because of societal pressures put on people with diabetes").
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_more_medical_help(women).
receive_less_help(women,"than men of the same race and economic class").
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with_diabetes_care(transgender_people).
report_less_preferential_treatment(transgender_people,"than non-transgender people").
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_terms(type_1_diabetes,childhood_onset_diabetes).
replaced_terms(type_1_diabetes,juvenile_diabetes).
replaced_terms(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_terms(type_2_diabetes,adult_onset_diabetes).
replaced_terms(type_2_diabetes,obesity_related_diabetes).
replaced_terms(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_upon_standard_nomenclature(diabetes_types_beyond_type_1_and_type_2).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
sometimes_known_as(diabetes_mellitus,sugar_diabetes).
used_to(sugar_diabetes,differentiate_diabetes_mellitus_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
may_mimic(diabetes_insipidus,diabetes_mellitus).
% s316: Diabetes can occur in mammals or reptiles.
may_occur_in(diabetes_mellitus,mammals).
may_occur_in(diabetes_mellitus,reptiles).
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develop(birds,diabetes_mellitus).
because(-develop(birds,diabetes_mellitus),unusually_high_tolerance_for_elevated_blood_glucose).
% s318: There is some indication that amphibians have the ability to develop diabetes.
some_indication_may_develop(amphibians,diabetes_mellitus).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
usually_most_commonly_encountered_in(diabetes_mellitus,dogs).
usually_most_commonly_encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
usually_most_commonly_affected_by(middle_aged_animal,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
more_likely_affected(female_dog,male_dog,"twice as likely").
sometimes_more_prone(male_cat,female_cat).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
may_be_affected(all_breeds,diabetes_mellitus,"dogs and cats").
particularly_likely_to_develop(small_dog_breed,diabetes_mellitus).
particularly_likely_to_develop(miniature_poodle,diabetes_mellitus).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
strikingly_similar(feline_diabetes,human_type_2_diabetes).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,diabetes_mellitus,"than other cat breeds").
higher_risk(russian_blue,diabetes_mellitus,"than other cat breeds").
higher_risk(abyssinian,diabetes_mellitus,"than other cat breeds").
higher_risk(norwegian_forest_cat,diabetes_mellitus,"than other cat breeds").
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cat,diabetes_mellitus,"than other cats").
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
may_relate_to(symptom_of_diabetes_in_cats,fluid_loss).
may_relate_to(symptom_of_diabetes_in_cats,polyuria).
may_have_course(diabetes_in_cats,insidious).
% s327: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animal,infection).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
much_rarer_in(long_term_complication_of_diabetes,animal,"than in humans").
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_in(treatment_principles_of_diabetes,animal,human).
treatment_principle(diabetes_in_animals,weight_loss).
treatment_principle(diabetes_in_animals,oral_antidiabetics).
treatment_principle(diabetes_in_animals,subcutaneous_insulin).
similar_in(emergency_management_of_diabetes,animal,human).
emergency_example(diabetes_mellitus,ketoacidosis).
