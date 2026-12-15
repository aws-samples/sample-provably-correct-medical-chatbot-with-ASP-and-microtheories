% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
isa(diabetes,diabetes_mellitus).
synonym(diabetes_mellitus,diabetes).
isa(diabetes_mellitus,endocrine_disease).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
has_effect(diabetes_mellitus,progressive_severity).
cause_of(reduced_insulin_production,diabetes_mellitus).
cause_of(insulin_resistance,diabetes_mellitus).
part_of(pancreas,endocrine_system).
mechanism_of(reduced_insulin_production_by_pancreas,diabetes_mellitus).
mechanism_of(unresponsiveness_of_cells_to_insulin,diabetes_mellitus).
% s2: Classic symptoms include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive hunger), tog
symptom_of(polydipsia,diabetes_mellitus).
symptom_of(polyuria,diabetes_mellitus).
symptom_of(polyphagia,diabetes_mellitus).
symptom_of(weight_loss,diabetes_mellitus).
symptom_of(blurred_vision,diabetes_mellitus).
synonym(polydipsia,excessive_thirst).
synonym(polyuria,excessive_urination).
synonym(polyphagia,excessive_hunger).
% s3: If left untreated, the disease can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and ner
complication_of(cardiovascular_disorders,diabetes_mellitus).
complication_of(eye_disorders,diabetes_mellitus).
complication_of(kidney_disorders,diabetes_mellitus).
complication_of(nerve_disorders,diabetes_mellitus).
% s4: The major types of diabetes are type 1 and type 2.
isa(type_1_diabetes,diabetes_mellitus).
isa(type_2_diabetes,diabetes_mellitus).
% s5: The most common type is type 2.
more_common_in(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as metformin
treats(insulin_replacement_therapy,type_1_diabetes).
synonym(insulin_replacement_therapy,insulin_injections).
treats(anti_diabetic_medications,type_2_diabetes).
treats(lifestyle_modifications,type_2_diabetes).
isa(metformin,anti_diabetic_medications).
isa(semaglutide,anti_diabetic_medications).
isa(tirzepatide,anti_diabetic_medications).
% s7: Gestational diabetes, a form that sometimes arises during pregnancy, normally resolves shortly after delivery.
isa(gestational_diabetes,diabetes_mellitus).
occurs_in(gestational_diabetes,pregnant_women).
has_effect(gestational_diabetes,resolves_after_delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
isa(type_1_diabetes,autoimmune_condition).
mechanism_of(immune_attack_on_beta_cells,type_1_diabetes).
part_of(beta_cells,pancreas).
has_effect(type_1_diabetes,impaired_insulin_production).
% s9: This condition typically is present from birth or develops early in life.
onset(type_1_diabetes,birth_or_early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
mechanism_of(insulin_resistance,type_2_diabetes).
characterized_by(type_2_diabetes,insulin_resistance).
cause_of(insulin_resistance,type_2_diabetes).
characterized_by(type_2_diabetes,glucose_remaining_in_bloodstream).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
cause_of(genetic_conditions,diabetes_mellitus).
cause_of(monogenic_diabetes_syndromes,diabetes_mellitus).
isa(monogenic_diabetes_syndromes,genetic_conditions).
isa(neonatal_diabetes,monogenic_diabetes_syndromes).
isa(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndromes).
cause_of(pancreatic_diseases,diabetes_mellitus).
isa(pancreatitis,pancreatic_diseases).
affects(pancreatic_diseases,pancreas).
cause_of(certain_medications,diabetes_mellitus).
cause_of(certain_chemicals,diabetes_mellitus).
cause_of(glucocorticoids,diabetes_mellitus).
isa(glucocorticoids,certain_medications).
cause_of(drugs_used_after_organ_transplantation,diabetes_mellitus).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
measure(diabetes_mellitus,people_diagnosed_worldwide_1990,"200 million").
measure(diabetes_mellitus,people_diagnosed_worldwide_2024,"828 million").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected are unaware of their condition.
measure(diabetes_mellitus,deaths_per_year,"2 million").
measure(diabetes_mellitus,proportion_unaware_of_condition,"more than 50%").
% s14: It affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
measure(diabetes_mellitus,adult_prevalence,"1 in 7").
measure(type_2_diabetes,proportion_of_cases,"more than 95%").
affects(diabetes_mellitus,adults).
% s15: These numbers have already risen beyond earlier projections of 783 million adults by 2045.
measure(diabetes_mellitus,projected_adults_2045,"783 million").
% s16: The prevalence of the disease continues to increase, most dramatically in low-middle income nations, where it is now the seventh leading cau
more_common_in(diabetes_mellitus,low_middle_income_nations).
measure(diabetes_mellitus,death_cause_rank_low_middle_income_nations,"seventh").
% s17: Rates are similar in women and men.
occurs_in(diabetes_mellitus,women).
occurs_in(diabetes_mellitus,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
measure(diabetes_mellitus,global_healthcare_expenditure_per_year,"US$760 billion").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom_of(excessive_thirst,diabetes_mellitus).
symptom_of(excessive_urination,diabetes_mellitus).
symptom_of(excessive_hunger,diabetes_mellitus).
symptom_of(weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms may also occur, including fatigue, blurred vision, sweet smelling urine/semen and genital itch
symptom_of(fatigue,diabetes_mellitus).
symptom_of(blurred_vision,diabetes_mellitus).
symptom_of(sweet_smelling_urine,diabetes_mellitus).
symptom_of(sweet_smelling_semen,diabetes_mellitus).
symptom_of(genital_itchiness,diabetes_mellitus).
cause_of(candida_infection,genital_itchiness).
% s21: About half of affected individuals may also be asymptomatic.
occurs_in(asymptomatic_disease,affected_individuals).
measure(asymptomatic_disease,proportion_of_affected_individuals,"about half").
% s22: Type 1 presents abruptly following a pre-clinical phase, while type 2 has a more insidious onset; patients may remain asymptomatic for many 
onset(type_1_diabetes,abrupt_after_preclinical_phase).
onset(type_2_diabetes,insidious).
has_effect(type_2_diabetes,asymptomatic_for_many_years).
has_effect(type_1_diabetes,asymptomatic_for_many_years).
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1, but may also occur in type 2 if it has been longstanding o
isa(diabetic_ketoacidosis,medical_emergency).
more_common_in(diabetic_ketoacidosis,type_1_diabetes).
complication_of(diabetic_ketoacidosis,type_1_diabetes).
complication_of(diabetic_ketoacidosis,type_2_diabetes) :- longstanding_type_2_diabetes_case.
risk_factor_for(longstanding_disease,diabetic_ketoacidosis).
risk_factor_for(significant_beta_cell_dysfunction,diabetic_ketoacidosis).
% s24: Excessive production of ketone bodies leads to signs and symptoms including nausea, vomiting, abdominal pain, the smell of acetone in the br
cause_of(excessive_ketone_body_production,nausea).
cause_of(excessive_ketone_body_production,vomiting).
cause_of(excessive_ketone_body_production,abdominal_pain).
cause_of(excessive_ketone_body_production,acetone_breath).
cause_of(excessive_ketone_body_production,kussmaul_breathing).
cause_of(excessive_ketone_body_production,decreased_level_of_consciousness).
symptom_of(nausea,diabetic_ketoacidosis).
symptom_of(vomiting,diabetic_ketoacidosis).
symptom_of(abdominal_pain,diabetic_ketoacidosis).
symptom_of(acetone_breath,diabetic_ketoacidosis).
symptom_of(kussmaul_breathing,diabetic_ketoacidosis).
symptom_of(decreased_level_of_consciousness,diabetic_ketoacidosis).
synonym(deep_breathing,kussmaul_breathing).
% s25: Hyperosmolar hyperglycemic state is another emergency characterized by dehydration secondary to severe hyperglycemia, with resultant hyperna
isa(hyperosmolar_hyperglycemic_state,medical_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
cause_of(severe_hyperglycemia,dehydration).
cause_of(dehydration,hypernatremia).
cause_of(hypernatremia,altered_mental_state).
cause_of(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_replacement_therapy).
used_for(insulin_replacement_therapy,diabetes_mellitus).
% s27: An acute presentation can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects including impaired co
symptom_of(sweating,hypoglycemia).
symptom_of(trembling,hypoglycemia).
symptom_of(palpitations,hypoglycemia).
symptom_of(impaired_cognition,hypoglycemia).
symptom_of(confusion,hypoglycemia).
symptom_of(seizures,hypoglycemia).
symptom_of(coma,hypoglycemia).
symptom_of(death,hypoglycemia).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
cause_of(recurrent_hypoglycemic_episodes,lowered_glycemic_threshold_for_symptoms).
has_effect(recurrent_hypoglycemic_episodes,cognitive_deterioration_without_warning_symptoms).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
symptom_of(acanthosis_nigricans,insulin_resistance).
symptom_of(insulin_resistance,type_2_diabetes).
affects(acanthosis_nigricans,skin).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication_of(macrovascular_damage,diabetes_mellitus).
complication_of(microvascular_damage,diabetes_mellitus).
isa(macrovascular_damage,blood_vessel_damage).
isa(microvascular_damage,blood_vessel_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_factor_for(diabetes_mellitus,cardiovascular_disease).
measure(diabetes_mellitus,cardiovascular_disease_risk_multiplier,"2x").
measure(coronary_artery_disease,proportion_of_deaths_in_diabetes,"about 75%").
cause_of(coronary_artery_disease,death).
occurs_in(coronary_artery_disease,diabetes_mellitus).
% s32: Other macrovascular morbidities include stroke and peripheral artery disease.
complication_of(stroke,diabetes_mellitus).
complication_of(peripheral_artery_disease,diabetes_mellitus).
isa(stroke,macrovascular_morbidity).
isa(peripheral_artery_disease,macrovascular_morbidity).
% s33: Microvascular disease affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
synonym(retinal_damage,diabetic_retinopathy).
complication_of(diabetic_retinopathy,diabetes_mellitus).
cause_of(diabetic_retinopathy,blindness).
more_common_in(blindness,working_age_adults).
measure(diabetic_retinopathy,rank_as_cause_of_blindness_in_working_age,"most_common").
% s35: The eyes can also be affected in other ways, including development of cataract and glaucoma.
complication_of(cataract,diabetes_mellitus).
complication_of(glaucoma,diabetes_mellitus).
affects(cataract,eyes).
affects(glaucoma,eyes).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_for(annual_eye_examination,diabetes_mellitus).
recommended_for(optometrist_or_ophthalmologist_visit_yearly,diabetes_mellitus).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
complication_of(diabetic_nephropathy,diabetes_mellitus).
cause_of(diabetic_nephropathy,chronic_kidney_disease).
measure(diabetic_nephropathy,proportion_of_dialysis_patients_united_states,"over 50%").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
complication_of(diabetic_neuropathy,diabetes_mellitus).
definition(diabetic_neuropathy,"Damage to nerves in diabetes.").
symptom_of(sensory_loss,diabetic_neuropathy).
symptom_of(neuropathic_pain,diabetic_neuropathy).
symptom_of(autonomic_dysfunction,diabetic_neuropathy).
symptom_of(postural_hypotension,autonomic_dysfunction).
symptom_of(diarrhea,autonomic_dysfunction).
symptom_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
risk_factor_for(loss_of_pain_sensation,trauma).
cause_of(trauma,diabetic_foot_problems).
isa(ulceration,diabetic_foot_problems).
cause_of(diabetic_foot_problems,non_traumatic_lower_limb_amputation).
measure(diabetic_foot_problems,rank_as_cause_of_non_traumatic_lower_limb_amputation,"most_common").
% s40: Hearing loss is another long-term complication associated with diabetes.
complication_of(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
cause_of(type_2_diabetes,gallstones).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
risk_factor_for(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
complication_of(cognitive_decline,diabetes_mellitus).
risk_factor_for(diabetes_mellitus,cognitive_decline).
has_effect(diabetes_mellitus,greater_rate_of_cognitive_decline).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
risk_factor_for(diabetes_mellitus,dementia).
has_effect(earlier_diabetes_diagnosis,higher_dementia_risk).
% s45: The condition also predisposes to falls in the elderly, especially those treated with insulin.
risk_factor_for(diabetes_mellitus,falls).
occurs_in(falls,elderly).
more_common_in(falls,insulin_treated_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
definition(diabetes_mellitus,"Diabetes is classified by the World Health Organization into six categories.").
% s48: Diabetes is a more variable disease than once thought, and individuals may have a combination of forms.
has_effect(diabetes_mellitus,variable_disease_course).
has_effect(diabetes_mellitus,combination_of_forms_possible).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
measure(type_1_diabetes,proportion_of_diabetes_cases,"5 to 10%").
more_common_in(type_1_diabetes,patients_under_20_years).
synonym(type_1_diabetes,juvenile_onset_diabetes).
onset(type_1_diabetes,adulthood_possible).
% s50: The disease is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency, and
characterized_by(type_1_diabetes,loss_of_beta_cells).
affects(type_1_diabetes,beta_cells).
has_effect(loss_of_beta_cells,severe_insulin_deficiency).
isa(immune_mediated_type_1_diabetes,type_1_diabetes).
isa(idiopathic_type_1_diabetes,type_1_diabetes).
definition(idiopathic_type_1_diabetes,"Type 1 diabetes without known cause.").
% s51: The majority of cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus insulin deficienc
cause_of(t_cell_mediated_autoimmune_attack,loss_of_beta_cells).
cause_of(loss_of_beta_cells,severe_insulin_deficiency).
mechanism_of(t_cell_mediated_autoimmune_attack,immune_mediated_type_1_diabetes).
% s52: Patients often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-response to hypoglycemia.
has_effect(type_1_diabetes,irregular_blood_sugar_levels).
cause_of(very_low_insulin,irregular_blood_sugar_levels).
cause_of(impaired_counter_response_to_hypoglycemia,irregular_blood_sugar_levels).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
risk_factor_for(hla_genotypes,type_1_diabetes).
risk_factor_for(multiple_genes,type_1_diabetes).
mechanism_of(partial_inheritance,type_1_diabetes).
% s54: In genetically susceptible people, the onset of diabetes can be triggered by one or more environmental factors, such as a viral infection or
cause_of(environmental_factors,diabetes_mellitus) :- occurs_in(environmental_factors,genetically_susceptible_people).
occurs_in(onset_trigger_environmental_factors,genetically_susceptible_people).
risk_factor_for(viral_infection,diabetes_mellitus).
risk_factor_for(diet,diabetes_mellitus).
% s55: Several viruses have been implicated, but to date there is no stringent evidence to support this hypothesis in humans.
has_effect(viral_infection,implicated_in_diabetes).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
mechanism_of(gene_mutations_affecting_beta_cell_insulin_production,diabetes_mellitus).
% s58: also contribute to a person's amount of genetic risk for diabetes.
risk_factor_for(genes_related_to_environmental_responses,diabetes_mellitus).
% s59: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and these rates can give insight into the genetic component o
diagnoses(twin_concordance_studies,genetic_component_of_diabetes).
% s60: In type 1 diabetes, the chance of monozygotic twins both developing the disease was greater than the risk for dizygotic twins.
more_common_in(concordance_in_monozygotic_twins,type_1_diabetes).
has_effect(monozygotic_twin_status,greater_disease_concordance_than_dizygotic_twins).
% s61: However, the rate of any siblings contracting the disease was much greater with type 2 diabetes.
more_common_in(sibling_concordance,type_2_diabetes).
% s62: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
has_effect(type_2_diabetes,large_environmental_factor).
has_effect(type_1_diabetes,some_genetic_factor).
% s63: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
measure(type_1_diabetes,twin_concordance_rate,"about 50%").
% s64: Thus, it is not fully genetic, but the results from the twin studies point to some inherited risk.
has_effect(type_1_diabetes,inherited_risk).
exception(fully_genetic_default,type_1_diabetes).
% s65: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
occurs_in(type_1_diabetes,adults).
occurs_in(type_1_diabetes,any_age).
% s66: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; it has a slower onset th
isa(latent_autoimmune_diabetes_of_adults,type_1_diabetes).
synonym(latent_autoimmune_diabetes_of_adults,lada).
occurs_in(latent_autoimmune_diabetes_of_adults,adults).
onset(latent_autoimmune_diabetes_of_adults,slower_than_in_children).
% s67: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
synonym(latent_autoimmune_diabetes_of_adults,type_1_5_diabetes).
% s68: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
has_effect(latent_autoimmune_diabetes_of_adults,misdiagnosis_as_type_2_diabetes).
occurs_in(misdiagnosis_as_type_2_diabetes,adults).
% s69: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
has_effect(latent_autoimmune_diabetes_of_adults,higher_insulin_production_than_type_1_diabetes).
has_effect(latent_autoimmune_diabetes_of_adults,insufficient_insulin_production_for_healthy_blood_sugar).
% s70: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
characterized_by(type_2_diabetes,relatively_reduced_insulin_secretion).
% s71: The defective responsiveness of body tissues to insulin is believed to involve the insulin receptor.
mechanism_of(insulin_receptor_involvement,defective_responsiveness_of_tissues_to_insulin).
% s72: However, the specific defects are not known.
prop(defective_responsiveness_of_tissues_to_insulin,specific_defects,unknown).
% s73: Diabetes mellitus cases due to a known defect are classified separately.
prop(diabetes_mellitus_due_to_known_defect,classification,separate).
% s74: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
isa(type_2_diabetes,diabetes_mellitus).
more_common_in(type_2_diabetes,diabetes_mellitus).
measure(type_2_diabetes,proportion_of_diabetes_cases,"95%").
% s75: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
prop(prediabetes,precedes,type_2_diabetes).
characterized_by(prediabetes,impaired_fasting_glucose).
characterized_by(prediabetes,impaired_glucose_tolerance).
% s76: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
prevents(lifestyle_modifications,type_2_diabetes).
prevents(insulin_sensitizing_medications,type_2_diabetes).
prevents(medications_reducing_liver_glucose_production,type_2_diabetes).
% s77: Type 2 diabetes is primarily due to lifestyle factors and genetics.
cause_of(lifestyle_factors,type_2_diabetes).
cause_of(genetics,type_2_diabetes).
% s78: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor_for(obesity,type_2_diabetes).
risk_factor_for(lack_of_physical_activity,type_2_diabetes).
risk_factor_for(poor_diet,type_2_diabetes).
risk_factor_for(western_pattern_diet,type_2_diabetes).
risk_factor_for(stress,type_2_diabetes).
measure(obesity,bmi_threshold,"greater than 30").
% s79: Excess body fat is associated with 30% of cases in people of Chinese and Japanese descent, 60–80% of cases in those of European and African 
measure(excess_body_fat,proportion_of_cases_chinese_japanese,"30%").
measure(excess_body_fat,proportion_of_cases_european_african,"60-80%").
measure(excess_body_fat,proportion_of_cases_pima_indians_pacific_islanders,"100%").
% s80: Even those who are not obese may have a high waist–hip ratio.
prop(high_waist_hip_ratio,occurs_in,non_obese_people).
% s81: Dietary factors such as sugar-sweetened drinks are associated with an increased risk.
risk_factor_for(sugar_sweetened_drinks,type_2_diabetes).
% s82: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
risk_factor_for(saturated_fat,type_2_diabetes).
risk_factor_for(trans_fats,type_2_diabetes).
prevents(polyunsaturated_fat,type_2_diabetes).
prevents(monounsaturated_fat,type_2_diabetes).
% s83: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
risk_factor_for(excessive_white_rice_intake,diabetes_mellitus).
more_common_in(excessive_white_rice_intake,chinese_and_japanese_people).
% s84: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
risk_factor_for(adverse_childhood_experiences,type_2_diabetes).
measure(adverse_childhood_experiences,increased_likelihood_of_type_2_diabetes,"32%").
isa(abuse,adverse_childhood_experiences).
isa(neglect,adverse_childhood_experiences).
isa(household_difficulties,adverse_childhood_experiences).
has_effect(neglect,strongest_effect_on_type_2_diabetes_risk).
% s85: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
risk_factor_for(antipsychotic_medication,type_2_diabetes).
risk_factor_for(ssri,type_2_diabetes).
risk_factor_for(snri,type_2_diabetes).
has_effect(antipsychotic_medication,metabolic_abnormalities).
has_effect(antipsychotic_medication,dyslipidemia).
has_effect(antipsychotic_medication,weight_gain).
% s86: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
characterized_by(gestational_diabetes,relatively_inadequate_insulin_secretion).
characterized_by(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s87: It occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
measure(gestational_diabetes,proportion_of_pregnancies,"2-10%").
occurs_in(gestational_diabetes,pregnant_women).
has_effect(gestational_diabetes,may_improve_or_disappear_after_delivery).
% s88: It is recommended that all pregnant women get tested starting around 24–28 weeks gestation.
recommended_for(gestational_diabetes_testing,pregnant_women).
measure(gestational_diabetes_testing,recommended_start_gestation,"24-28 weeks").
% s89: It is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels that occurs at this
onset(gestational_diabetes,second_or_third_trimester).
mechanism_of(increased_insulin_antagonist_hormone_levels,gestational_diabetes).
% s90: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
measure(gestational_diabetes,proportion_with_another_diabetes_form_after_pregnancy,"5-10%").
occurs_in(gestational_diabetes,pregnant_women).
cause_of(gestational_diabetes,type_2_diabetes).
% s91: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treats(medical_supervision,gestational_diabetes).
recommended_for(medical_supervision,pregnant_women).
% s92: Management may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
treats(dietary_changes,gestational_diabetes).
treats(blood_glucose_monitoring,gestational_diabetes).
treats(insulin_injections,gestational_diabetes).
% s93: Though it may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
complication_of(fetal_health_damage,gestational_diabetes).
complication_of(maternal_health_damage,gestational_diabetes).
% s94: Risks to the baby include macrosomia (high birth weight), congenital heart and central nervous system abnormalities, and skeletal muscle mal
complication_of(macrosomia,gestational_diabetes).
complication_of(congenital_heart_abnormalities,gestational_diabetes).
complication_of(central_nervous_system_abnormalities,gestational_diabetes).
complication_of(skeletal_muscle_malformations,gestational_diabetes).
synonym(macrosomia,high_birth_weight).
% s95: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
has_effect(increased_fetal_insulin,inhibited_fetal_surfactant_production).
cause_of(increased_fetal_insulin,infant_respiratory_distress_syndrome).
% s96: A high blood bilirubin level may result from red blood cell destruction.
cause_of(red_blood_cell_destruction,high_blood_bilirubin).
% s97: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
complication_of(perinatal_death,gestational_diabetes).
cause_of(poor_placental_perfusion,perinatal_death).
cause_of(vascular_impairment,poor_placental_perfusion).
% s98: Labor induction may be indicated with decreased placental function.
recommended_for(labor_induction,decreased_placental_function).
% s99: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
recommended_for(caesarean_section,marked_fetal_distress).
recommended_for(caesarean_section,increased_risk_of_injury_with_macrosomia).
isa(shoulder_dystocia,injury_associated_with_macrosomia).
% s100: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_factor_for(history_of_gestational_diabetes,type_2_diabetes).
measure(history_of_gestational_diabetes,type_2_diabetes_risk_multiplier,"about 10 times higher").
occurs_in(history_of_gestational_diabetes,women).
recommended_for(postpartum_screening,women_with_history_of_gestational_diabetes).
used_for(postpartum_screening,prevent_or_delay_type_2_diabetes).
prevents(dietary_interventions,type_2_diabetes).
prevents(lifestyle_modifications,type_2_diabetes).
prevents(drug_interventions,type_2_diabetes).
% s101: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
isa(maturity_onset_diabetes_of_the_young,diabetes_mellitus).
synonym(maturity_onset_diabetes_of_the_young,mody).
prop(maturity_onset_diabetes_of_the_young,inheritance,autosomal_dominant).
cause_of(single_gene_mutations,maturity_onset_diabetes_of_the_young).
mechanism_of(defects_in_insulin_production,maturity_onset_diabetes_of_the_young).
measure(maturity_onset_diabetes_of_the_young,rarity,"rare").
% s102: It is significantly less common than the three main types, constituting 1–2% of all cases.
measure(maturity_onset_diabetes_of_the_young,proportion_of_cases,"1-2%").
% s104: Being due to a defective gene, this disease varies in age at presentation and in severity according to the specific gene defect; thus, there
cause_of(defective_gene,maturity_onset_diabetes_of_the_young).
measure(maturity_onset_diabetes_of_the_young,number_of_subtypes,"at least 14").
% s105: People with MODY often can control it without using insulin.
treats(lifestyle_modifications,maturity_onset_diabetes_of_the_young).
% s106: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
isa(malnutrition_related_diabetes,diabetes_mellitus).
synonym(malnutrition_related_diabetes,type_5_diabetes).
characterized_by(type_5_diabetes,reduced_insulin_production).
cause_of(malnutrition,type_5_diabetes).
% s107: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
exception(ketosis_default,type_5_diabetes).
exception(ketonuria_default,type_5_diabetes).
% s108: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
prop(malnutrition_related_diabetes,icd_10_code,e12).
prop(malnutrition_related_diabetes,who_status,deprecated_1999).
% s109: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
isa(insulin_receptor_resistance_diabetes,diabetes_mellitus).
cause_of(unresponsiveness_of_cells_to_insulin,insulin_receptor_resistance_diabetes).
characterized_by(insulin_receptor_resistance_diabetes,normal_insulin_levels).
measure(insulin_receptor_resistance_diabetes,rarity,"very uncommon").
% s110: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
cause_of(genetic_mutations,defects_in_beta_cell_function).
affects(genetic_mutations,beta_cells).
% s111: Abnormal insulin action may also have been genetically determined in some cases.
cause_of(genetic_factors,abnormal_insulin_action).
% s112: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
cause_of(extensive_pancreatic_damage,diabetes_mellitus).
cause_of(chronic_pancreatitis,diabetes_mellitus).
cause_of(cystic_fibrosis,diabetes_mellitus).
isa(chronic_pancreatitis,pancreatic_diseases).
% s113: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
cause_of(excess_insulin_antagonistic_hormones,diabetes_mellitus).
% s114: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
has_effect(certain_medications,impaired_insulin_secretion).
cause_of(certain_chemicals,loss_of_beta_cells).
cause_of(certain_medications,insulin_resistance).
cause_of(glucocorticoids,steroid_diabetes).
cause_of(glucocorticoids,insulin_resistance).
% s115: Yet another form of diabetes that people may develop is double diabetes.
isa(double_diabetes,diabetes_mellitus).
% s116: This is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 diabetes.
definition(double_diabetes,"A type 1 diabetic becomes insulin resistant or has a family history of type 2 diabetes.").
occurs_in(double_diabetes,type_1_diabetes).
% s117: It was first discovered in 1990 or 1991.
discovered_by(double_diabetes,"1990_or_1991").
% s119: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though this label is a
synonym(type_3_diabetes,insulin_resistance_in_brain_caused_by_alzheimers_disease).
cause_of(alzheimers_disease,insulin_resistance_in_brain).
% s120: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
prop(type_4_diabetes,used_to_describe,age_related_insulin_resistance_in_lean_mice).
occurs_in(age_related_insulin_resistance,lean_mice).
synonym(type_4_diabetes,age_related_insulin_resistance).
% s121: Neither of these terms are commonly used in human health care.
prop(type_3_diabetes,use_in_human_health_care,uncommon).
prop(type_4_diabetes,use_in_human_health_care,uncommon).
% s122: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
definition(insulin,"Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body.").
isa(insulin,hormone).
affects(insulin,liver).
affects(insulin,adipose_tissue).
affects(insulin,muscle).
exception(insulin_glucose_uptake,smooth_muscle).
mechanism_of(igf_1,insulin_action_in_smooth_muscle).
% s123: Therefore, deficiency of insulin or the insensitivity of its receptors play a central role in all forms of diabetes mellitus.
cause_of(insulin_deficiency,diabetes_mellitus).
cause_of(insulin_receptor_insensitivity,diabetes_mellitus).
% s124: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
prop(glucose,source,intestinal_absorption_of_food).
prop(glucose,source,glycogenolysis).
prop(glucose,source,gluconeogenesis).
definition(glycogenolysis,"The breakdown of glycogen, the storage form of glucose found in the liver.").
definition(gluconeogenesis,"The generation of glucose from non-carbohydrate substrates in the body.").
part_of(glycogen,liver).
% s125: Insulin plays a critical role in regulating glucose levels in the body.
used_for(insulin,regulating_glucose_levels).
% s126: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, it can stimulate the transport of glucose into fat and musc
has_effect(insulin,inhibition_of_glycogen_breakdown).
has_effect(insulin,inhibition_of_gluconeogenesis).
has_effect(insulin,stimulation_of_glucose_transport_into_fat_and_muscle_cells).
has_effect(insulin,stimulation_of_glycogen_storage).
% s127: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
prop(insulin,released_by,beta_cells).
part_of(beta_cells,islets_of_langerhans).
part_of(islets_of_langerhans,pancreas).
mechanism_of(rising_blood_glucose,insulin_release).
% s128: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
measure(insulin,proportion_of_body_cells_using_it,"about two-thirds").
used_for(insulin,absorbing_glucose_from_blood).
% s129: Lower glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
has_effect(lower_glucose_levels,decreased_insulin_release).
has_effect(lower_glucose_levels,glycogen_breakdown_to_glucose).
% s130: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mechanism_of(glucagon,regulating_glucose_levels).
isa(glucagon,hormone).
has_effect(glucagon,opposite_action_to_insulin).
% s131: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
cause_of(insulin_deficiency,glucose_not_absorbed_by_body_cells).
cause_of(insulin_resistance,glucose_not_absorbed_by_body_cells).
cause_of(defective_insulin,glucose_not_absorbed_by_body_cells).
cause_of(insulin_deficiency,glucose_not_stored_in_liver_and_muscles).
cause_of(insulin_resistance,glucose_not_stored_in_liver_and_muscles).
cause_of(defective_insulin,glucose_not_stored_in_liver_and_muscles).
% s132: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
has_effect(diabetes_mellitus,persistently_high_blood_glucose).
has_effect(diabetes_mellitus,poor_protein_synthesis).
has_effect(diabetes_mellitus,metabolic_derangements).
cause_of(complete_insulin_deficiency,metabolic_acidosis).
% s133: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cause_of(sustained_high_blood_sugar,glycosuria).
mechanism_of(renal_reabsorption_threshold_exceeded,glycosuria).
% s134: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
cause_of(glycosuria,polyuria).
mechanism_of(increased_urine_osmotic_pressure,polyuria).
mechanism_of(inhibited_water_reabsorption_by_kidney,polyuria).
cause_of(glycosuria,increased_fluid_loss).
% s135: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
cause_of(lost_blood_volume,dehydration).
cause_of(lost_blood_volume,polydipsia).
% s136: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
cause_of(intracellular_glucose_deficiency,polyphagia).
synonym(polyphagia,excessive_food_intake).
% s137: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnoses(blood_glucose_test,diabetes_mellitus).
% s138: A positive result, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above methods on a differen
recommended_for(repeat_testing_on_different_day,positive_result_without_unequivocal_high_blood_sugar).
used_for(repeat_testing_on_different_day,confirming_diagnosis).
% s139: It is preferable to measure a fasting glucose level because of the ease of measurement and the considerable time commitment of formal glucos
recommended_for(fasting_glucose_test,diabetes_mellitus).
measure(glucose_tolerance_test,duration,"2 hours").
has_effect(glucose_tolerance_test,no_prognostic_advantage_over_fasting_test).
% s140: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnoses(fasting_glucose_test,diabetes_mellitus).
measure(fasting_glucose_test,diagnostic_threshold,"7.0 mmol/L (126 mg/dL) on two measurements").
% s141: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
measure(impaired_fasting_glucose,who_fasting_glucose_range,"6.1 to 6.9 mmol/L (110 to 125 mg/dL)").
isa(impaired_fasting_glucose,prediabetes).
% s142: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
measure(impaired_glucose_tolerance,plasma_glucose_two_hours_after_75g_load,"7.8 to 11.1 mmol/L (140 to 200 mg/dL)").
isa(impaired_glucose_tolerance,prediabetes).
% s143: Of these two prediabetic states, the latter in particular is a major risk factor for progression to full-blown diabetes mellitus, as well as
risk_factor_for(impaired_glucose_tolerance,diabetes_mellitus).
risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
% s144: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
measure(impaired_fasting_glucose,ada_fasting_glucose_range,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
onset(ada_impaired_fasting_glucose_range,since_2003).
% s145: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
prop(glycated_hemoglobin,better_than_fasting_glucose_for,cardiovascular_disease_and_death_risk).
% s146: There is no known specific preventive measure for type 1 diabetes.
exception(preventive_measure_default,type_1_diabetes).
% s147: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
prop(islet_autoimmunity,predictor_of,type_1_diabetes_onset).
prop(multiple_antibodies,predictor_of,type_1_diabetes_onset).
% s148: Type 2 diabetes—which accounts for 85–90% of all cases worldwide—can often be prevented or delayed by maintaining a normal body weight, enga
measure(type_2_diabetes,proportion_of_cases,"85-90%").
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s149: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
prevents(physical_activity,diabetes_mellitus).
measure(physical_activity,risk_reduction_for_diabetes,"28% with more than 90 minutes per day").
% s150: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
prevents(whole_grain_and_fiber_rich_diet,diabetes_mellitus).
prevents(polyunsaturated_fat,diabetes_mellitus).
prevents(good_fats,diabetes_mellitus).
isa(polyunsaturated_fat,good_fats).
prevents(dietary_changes,diabetes_mellitus).
% s151: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
prevents(limiting_sugary_beverages,diabetes_mellitus).
prevents(eating_less_red_meat,diabetes_mellitus).
prevents(reduced_saturated_fat_intake,diabetes_mellitus).
% s152: Tobacco smoking is also associated with an increased risk of diabetes and its complications, so smoking cessation can be an important preven
risk_factor_for(tobacco_smoking,diabetes_mellitus).
risk_factor_for(tobacco_smoking,diabetes_complications).
prevents(smoking_cessation,diabetes_mellitus).
% s153: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
risk_factor_for(excess_body_fat,type_2_diabetes).
risk_factor_for(poor_diet,type_2_diabetes).
risk_factor_for(lack_of_physical_activity,type_2_diabetes).
risk_factor_for(tobacco_smoking,type_2_diabetes).
occurs_in(type_2_diabetes_risk_factor_relationship,all_world_regions).
% s154: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
risk_factor_for(globalization,diabetes_mellitus).
risk_factor_for(urbanization,diabetes_mellitus).
risk_factor_for(population_aging,diabetes_mellitus).
risk_factor_for(health_policy_environment,diabetes_mellitus).
% s156: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
complication_of(respiratory_infection,diabetes_mellitus).
complication_of(urinary_tract_infection,diabetes_mellitus).
complication_of(skin_infection,diabetes_mellitus).
complication_of(atherosclerosis,diabetes_mellitus).
complication_of(hypertension,diabetes_mellitus).
complication_of(chronic_kidney_disease,diabetes_mellitus).
% s157: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_common_in(covid_19,diabetes_mellitus).
measure(covid_19,prevalence_in_diabetes_mellitus,"5.3 to 35.5%").
% s158: Maintaining adequate glycemic control is the primary goal of diabetes management since it is critical to managing diabetes and preventing or
treats(glycemic_control,diabetes_mellitus).
prevents(glycemic_control,diabetes_complications).
used_for(glycemic_control,diabetes_management).
% s159: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
more_common_in(autoimmune_disorders,type_1_diabetes).
% s160: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
measure(type_1_diabetes_registry_analysis,proportion_with_other_autoimmune_disorders,"27% of 25,000 participants").
% s161: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
measure(celiac_disease,proportion_in_type_1_diabetes,"2% to 16%").
more_common_in(celiac_disease,type_1_diabetes).
% s162: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
characterized_by(diabetes_management,keeping_blood_sugar_near_normal).
prevents(diabetes_management,hypoglycemia).
% s163: This can usually be accomplished with dietary changes, exercise, weight loss, and use of appropriate medications (insulin, oral medications)
treats(dietary_changes,diabetes_mellitus) :- not exception(management_default,dietary_changes).
treats(exercise,diabetes_mellitus) :- not exception(management_default,exercise).
treats(weight_loss,diabetes_mellitus) :- not exception(management_default,weight_loss).
treats(insulin,diabetes_mellitus).
treats(oral_medications,diabetes_mellitus).
% s164: Learning about the disease and actively participating in the treatment is important, since complications are far less common and less severe
prevents(well_managed_blood_sugar,complications_of_diabetes).
has_effect(well_managed_blood_sugar,less_common_and_less_severe_complications).
% s165: The goal of treatment is an HbA1C level below 7%.
measure(hba1c,treatment_goal,"below 7%").
% s166: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
has_effect(smoking,accelerated_negative_effects_of_diabetes).
has_effect(high_blood_pressure,accelerated_negative_effects_of_diabetes).
has_effect(metabolic_syndrome,accelerated_negative_effects_of_diabetes).
has_effect(obesity,accelerated_negative_effects_of_diabetes).
has_effect(lack_of_physical_activity,accelerated_negative_effects_of_diabetes).
% s168: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
prevents(specialized_footwear,diabetic_foot_problems).
mechanism_of(pressure_relief_on_foot,specialized_footwear).
% s169: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_for(foot_examination,diabetes_mellitus).
measure(foot_examination,frequency,"annually").
characterized_by(foot_examination,sensation_testing).
characterized_by(foot_examination,foot_biomechanics).
characterized_by(foot_examination,vascular_integrity).
characterized_by(foot_examination,foot_structure).
% s170: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
prop(type_2_diabetes_self_management_interventions,efficacy_in_severe_mental_illness,poorly_explored).
% s171: People with diabetes can benefit from education about the disease and treatment, dietary changes, and exercise, with the goal of keeping bot
recommended_for(education_about_disease_and_treatment,diabetes_mellitus).
recommended_for(dietary_changes,diabetes_mellitus).
recommended_for(exercise,diabetes_mellitus).
used_for(education_about_disease_and_treatment,keeping_blood_glucose_within_acceptable_bounds).
used_for(dietary_changes,keeping_blood_glucose_within_acceptable_bounds).
used_for(exercise,keeping_blood_glucose_within_acceptable_bounds).
% s172: In addition, given the associated higher risks of cardiovascular disease, lifestyle modifications are recommended to control blood pressure.
recommended_for(lifestyle_modifications,blood_pressure_control).
used_for(lifestyle_modifications,blood_pressure_control).
risk_factor_for(diabetes_mellitus,cardiovascular_disease).
% s173: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
prevents(weight_loss,type_2_diabetes).
prevents(weight_loss,cardiovascular_disease).
has_effect(weight_loss,partial_remission_of_diabetes).
% s174: No single dietary pattern is best for all people with diabetes.
exception(single_best_diet,diabetes_mellitus).
% s175: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended, although evidence does
recommended_for(mediterranean_diet,diabetes_mellitus).
recommended_for(low_carbohydrate_diet,diabetes_mellitus).
recommended_for(dash_diet,diabetes_mellitus).
isa(mediterranean_diet,healthy_dietary_pattern).
isa(low_carbohydrate_diet,healthy_dietary_pattern).
isa(dash_diet,healthy_dietary_pattern).
% s176: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
has_effect(reduced_carbohydrate_intake,improved_glycemia).
recommended_for(low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
recommended_for(very_low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
discovered_by(reduced_carbohydrate_intake_evidence_statement,ada).
% s177: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
recommended_for(weight_loss_diet,overweight_people_with_type_2_diabetes).
has_effect(weight_loss_diet,weight_loss).
% s180: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_common_in(type_1_diabetes,pediatric_diabetes).
occurs_in(type_2_diabetes,pediatric_diabetes).
measure(type_2_diabetes,proportion_of_new_pediatric_diagnoses,"33%").
% s181: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor_for(ethnicity,type_2_diabetes).
risk_factor_for(family_history,type_2_diabetes).
risk_factor_for(sedentary_lifestyle,type_2_diabetes).
risk_factor_for(unhealthy_diet,type_2_diabetes).
risk_factor_for(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor_for(female_gender,type_2_diabetes).
risk_factor_for(obesity,type_2_diabetes).
% s182: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
occurs_in(type_2_diabetes,children).
complication_of(insulin_resistance,type_2_diabetes).
complication_of(hyperglycemia,type_2_diabetes).
complication_of(polyuria,type_2_diabetes).
complication_of(ketosis,type_2_diabetes).
complication_of(dehydration,type_2_diabetes).
% s183: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term disease complications.
recommended_for(early_recognition,diabetic_children).
recommended_for(screening,diabetic_children).
recommended_for(treatment,diabetic_children).
recommended_for(education,diabetic_children).
prevents(early_recognition,long_term_disease_complications).
prevents(screening,long_term_disease_complications).
prevents(treatment,long_term_disease_complications).
prevents(education,long_term_disease_complications).
% s184: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
used_for(screening,type_2_diabetes).
recommended_for(screening,obese_children).
recommended_for(screening,children_with_two_risk_factors).
onset(screening,"10_years").
% s185: Diagnostic criteria include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood glucose above 126 mg per dl in ch
diagnoses(plasma_blood_glucose,type_2_diabetes).
measure(plasma_blood_glucose,diagnostic_threshold,"above 200 mg/dl").
diagnoses(fasting_glucose_test,type_2_diabetes).
measure(fasting_glucose_test,diagnostic_threshold,"above 126 mg/dl").
occurs_in(plasma_blood_glucose,children_with_overt_symptoms).
% s186: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
diagnoses(fasting_blood_insulin,type_2_diabetes).
diagnoses(c_peptide,type_2_diabetes).
diagnoses(autoantibodies,type_1_diabetes).
used_for(fasting_blood_insulin,differentiating_type_1_from_type_2_diabetes).
used_for(c_peptide,differentiating_type_1_from_type_2_diabetes).
used_for(autoantibodies,differentiating_type_1_from_type_2_diabetes).
% s187: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments.
recommended_for(lifestyle_modifications,initial_treatment_of_pediatric_type_2_diabetes).
recommended_for(metformin,initial_treatment_of_pediatric_type_2_diabetes).
treats(lifestyle_modifications,type_2_diabetes).
treats(metformin,type_2_diabetes).
% s188: Lifestyle changes include daily exercise for at least 60 minutes, reduced screen time, and dietary education.
characterized_by(lifestyle_modifications,daily_exercise).
measure(daily_exercise,minimum_duration,"60 minutes").
characterized_by(lifestyle_modifications,reduced_screen_time).
characterized_by(lifestyle_modifications,dietary_education).
% s189: Metformin at 500 mg per day is used upon diagnosis.
measure(metformin,pediatric_dose,"500 mg per day").
used_for(metformin,type_2_diabetes_upon_diagnosis).
% s190: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
recommended_for(insulin,children).
measure(insulin,blood_glucose_threshold_children,"more than 250 mg/dl").
measure(insulin,hba1c_threshold_children,"greater than 8.5%").
% s191: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
recommended_for(family_and_health_care_team_integration,children_with_diabetes).
used_for(family_and_health_care_team_integration,promotion_of_self_management).
% s192: A health care team may include a pediatric endocrinologist or physician trained in pediatric diabetes, a diabetes specialist nurse, a regist
part_of(pediatric_endocrinologist,health_care_team).
part_of(diabetes_specialist_nurse,health_care_team).
part_of(registered_dietitian,health_care_team).
part_of(psychologist,health_care_team).
part_of(social_worker,health_care_team).
part_of(child_life_specialist,health_care_team).
% s193: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
used_for(health_care_team,empower_child_informed_lifestyle_decisions).
% s194: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
mechanism_of(lowering_blood_sugar_levels,anti_diabetic_medications).
treats(anti_diabetic_medications,diabetes_mellitus).
% s195: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
prevents(tight_glucose_control,complications_of_diabetes).
prevents(tight_glucose_control,kidney_disorders).
prevents(tight_glucose_control,eye_disorders).
characterized_by(tight_glucose_control,blood_glucose_within_normal_ranges).
% s196: There is, however, debate as to whether this is appropriate and cost effective for people later in life in whom the risk of hypoglycemia may
risk_factor_for(later_life,hypoglycemia).
occurs_in(hypoglycemia,elderly).
% s197: There are a number of different classes of anti-diabetic medications.
isa(anti_diabetic_medications,medication_class).
% s198: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
treats(insulin,type_1_diabetes).
recommended_for(basal_bolus_regimen,type_1_diabetes).
characterized_by(basal_bolus_regimen,long_acting_insulin_for_basal_rate).
characterized_by(basal_bolus_regimen,short_acting_insulin_with_meals).
has_effect(basal_bolus_regimen,closely_matches_normal_insulin_release).
% s199: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g.
treats(oral_medication,type_2_diabetes).
% s200: metformin) although some eventually require injectable treatment with insulin or GLP-1 agonists.
treats(insulin,type_2_diabetes).
treats(glp_1_agonists,type_2_diabetes).
exception(injectable_default,type_2_diabetes).
% s201: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that it decreases mortality.
recommended_for(metformin,type_2_diabetes).
treats(metformin,type_2_diabetes).
prop(metformin,treatment_line,first_line).
has_effect(metformin,decreased_mortality).
% s202: It works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
mechanism_of(decreased_liver_glucose_production,metformin).
mechanism_of(increased_glucose_storage_in_peripheral_tissue,metformin).
% s203: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
treats(oral_medication,type_2_diabetes).
has_effect(oral_medication,decreased_blood_sugar).
% s204: These include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the intestines (acarbose),
isa(sulfonylureas,oral_medication).
isa(acarbose,oral_medication).
isa(sitagliptin,dpp_4_inhibitors).
isa(thiazolidinedione,oral_medication).
isa(sglt2_inhibitors,oral_medication).
mechanism_of(increased_insulin_release,sulfonylureas).
mechanism_of(decreased_intestinal_sugar_absorption,acarbose).
mechanism_of(inhibition_of_dpp_4_enzyme,dpp_4_inhibitors).
mechanism_of(increased_insulin_sensitivity,thiazolidinedione).
mechanism_of(increased_urinary_glucose_excretion,sglt2_inhibitors).
has_effect(dpp_4,inactivation_of_incretins).
isa(glp_1,incretins).
isa(gip,incretins).
% s205: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
recommended_for(long_acting_insulin,type_2_diabetes).
prop(long_acting_insulin,initial_use,added_to_oral_medications).
% s206: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
treats(insulin,severe_type_2_diabetes).
isa(severe_type_2_diabetes,type_2_diabetes).
prop(insulin,dosing,increased_gradually_until_glucose_targets).
% s207: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
recommended_for(blood_pressure_treatment_target,diabetes_mellitus).
measure(blood_pressure_treatment_target,guideline_threshold,"lower than 140/90 mmHg").
% s208: However, there is only limited evidence regarding what the lower targets should be.
prop(lower_blood_pressure_targets,evidence,limited).
% s209: A 2016 systematic review found potential harm to treating to targets lower than 140 mmHg, and a subsequent systematic review in 2019 found n
has_effect(blood_pressure_target_below_140_mmhg,potential_harm).
has_effect(blood_pressure_lowering_to_130_140_mmhg,no_additional_benefit).
has_effect(blood_pressure_lowering_to_130_140_mmhg,increased_adverse_events).
% s210: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommended_for(renin_angiotensin_system_inhibitor,diabetes_with_albuminuria).
prevents(renin_angiotensin_system_inhibitor,end_stage_renal_disease).
prevents(renin_angiotensin_system_inhibitor,cardiovascular_events).
prevents(renin_angiotensin_system_inhibitor,death).
discovered_by(renin_angiotensin_system_inhibitor_recommendation,american_diabetes_association_2015).
% s211: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
isa(ace_inhibitors,renin_angiotensin_system_inhibitor).
isa(angiotensin_receptor_blockers,renin_angiotensin_system_inhibitor).
isa(aliskiren,renin_angiotensin_system_inhibitor).
synonym(ace_inhibitors,angiotensin_converting_enzyme_inhibitors).
prevents(ace_inhibitors,cardiovascular_disease).
% s212: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
has_effect(angiotensin_receptor_blockers,similar_cardiovascular_and_renal_outcomes_to_ace_inhibitors).
% s213: There is no evidence that combining ACEIs and ARBs provides additional benefits.
has_effect(combining_ace_inhibitors_and_arbs,no_additional_benefit).
% s214: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
prop(aspirin_for_cardiovascular_prevention_in_diabetes,evidence_status,controversial).
% s215: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_for(aspirin,high_cardiovascular_risk_people).
has_effect(routine_aspirin,no_improved_outcomes_in_uncomplicated_diabetes).
% s216: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommended_for(low_dose_aspirin,adults_with_diabetes_at_intermediate_cardiovascular_risk).
measure(intermediate_cardiovascular_risk,ten_year_cardiovascular_disease_risk,"5-10%").
% s217: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
contraindicated_for(aspirin,diabetes_without_confirmed_cardiovascular_disease).
% s218: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
treats(weight_loss_surgery,type_2_diabetes).
recommended_for(weight_loss_surgery,obesity_with_type_2_diabetes).
% s219: Many are able to maintain normal blood sugar levels with little or no medications following surgery and long-term mortality is decreased.
has_effect(weight_loss_surgery,normal_blood_sugar_with_little_or_no_medication).
has_effect(weight_loss_surgery,decreased_long_term_mortality).
% s220: There is, however, a short-term mortality risk of less than 1% from the surgery.
has_effect(bariatric_surgery,short_term_mortality_risk).
measure(bariatric_surgery,short_term_mortality_risk,"less than 1%").
% s221: The body mass index cutoffs for when surgery is appropriate are not yet clear.
measure(bariatric_surgery,bmi_cutoff_for_appropriateness,"not_yet_clear").
% s222: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_for(bariatric_surgery,patients_unable_to_control_weight_and_blood_sugar).
% s223: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
treats(pancreas_transplant,type_1_diabetes).
recommended_for(pancreas_transplant,type_1_diabetes_with_severe_complications).
recommended_for(pancreas_transplant,end_stage_kidney_disease_requiring_kidney_transplantation).
% s224: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
isa(diabetic_peripheral_neuropathy,diabetic_neuropathy).
synonym(dpn,diabetic_peripheral_neuropathy).
measure(diabetic_peripheral_neuropathy,proportion_of_diabetes_patients_affected,"30%").
% s225: When DPN is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
treats(multiple_nerve_decompressions,dpn_with_nerve_compression).
% s226: The theory is that DPN predisposes peripheral nerves to compression at anatomical sites of narrowing, and that the majority of DPN symptoms 
cause_of(dpn,nerve_compression_susceptibility).
symptom_of(dpn_symptoms,nerve_compression).
% s227: The surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improvement), lower rate of ulcerati
has_effect(nerve_decompression_surgery,lower_pain_scores).
has_effect(nerve_decompression_surgery,higher_two_point_discrimination).
has_effect(nerve_decompression_surgery,lower_rate_of_ulcerations).
has_effect(nerve_decompression_surgery,fewer_falls).
has_effect(nerve_decompression_surgery,fewer_amputations).
% s228: In countries using a general practitioner system, such as the United Kingdom, care may take place mainly outside hospitals, with hospital-ba
occurs_in(care_mainly_outside_hospitals,general_practitioner_system_countries).
recommended_for(hospital_specialist_care,complications).
recommended_for(hospital_specialist_care,difficult_blood_sugar_control).
recommended_for(hospital_specialist_care,research_projects).
% s229: In other circumstances, general practitioners and specialists share care in a team approach.
used_for(team_approach_shared_care,general_practitioners_and_specialists_sharing_care).
% s230: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
treats(social_prescribing,type_2_diabetes).
has_effect(social_prescribing,slight_improvement_in_blood_sugar_control).
% s231: Home telehealth support can be an effective management technique.
treats(home_telehealth_support,diabetes_mellitus).
has_effect(home_telehealth_support,effective_management_technique).
% s232: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
used_for(computer_based_self_management_interventions,self_management_of_type_2_diabetes).
recommended_for(computer_based_self_management_interventions,adults).
% s233: There is no adequate evidence to support effects on cholesterol, blood pressure, behavioral change (such as physical activity levels and die
measure(technology_based_education,evidence_for_effects,"no_adequate_evidence_for_cholesterol_blood_pressure_behavior_depression_weight_quality_of_life").
% s234: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
measure(diabetes_mellitus,people_diagnosed_worldwide_2013,"382 million").
measure(diabetes_mellitus,people_diagnosed_worldwide_1980,"108 million").
% s235: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
measure(diabetes_mellitus,adult_prevalence,"8.8%").
measure(diabetes_mellitus,adult_prevalence_1980,"4.7%").
% s236: Type 2 makes up about 90% of the cases.
measure(type_2_diabetes,proportion_of_cases,"about 90%").
% s237: Some data indicate rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with higher type
more_common_in(diabetes_mellitus,men).
risk_factor_for(high_blood_pressure,diabetes_mellitus).
risk_factor_for(tobacco_smoking,diabetes_mellitus).
risk_factor_for(alcohol_intake,diabetes_mellitus).
risk_factor_for(obesity,diabetes_mellitus).
% s238: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making it the 8th leading cause of death.
measure(diabetes_mellitus,deaths_per_year_2012,"1.5 million").
measure(diabetes_mellitus,death_cause_rank,"8th").
% s239: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
measure(high_blood_glucose,additional_deaths_per_year,"2.2 million").
risk_factor_for(high_blood_glucose,cardiovascular_disease).
% s240: kidney failure), which often lead to premature death and are often listed as the underlying cause on death certificates rather than diabetes
complication_of(kidney_failure,diabetes_mellitus).
has_effect(kidney_failure,premature_death).
% s241: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
measure(diabetes_mellitus,deaths_worldwide_2017_idf_estimate,"4.0 million").
discovered_by(deaths_worldwide_2017_idf_estimate,international_diabetes_federation).
% s242: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,worldwide).
more_common_in(diabetes_mellitus,more_developed_countries).
more_common_in(type_2_diabetes,more_developed_countries).
% s243: The greatest increase in rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths occur.
measure(diabetic_deaths,proportion_in_low_middle_income_countries,"more than 80%").
more_common_in(greatest_rate_increase,low_middle_income_nations).
% s244: The fastest prevalence increase is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2030.
more_common_in(fastest_prevalence_increase,asia).
more_common_in(fastest_prevalence_increase,africa).
% s245: The increase in rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly sedentary life
cause_of(urbanization,increase_in_diabetes_rates_developing_countries).
cause_of(lifestyle_changes,increase_in_diabetes_rates_developing_countries).
cause_of(sedentary_lifestyle,increase_in_diabetes_rates_developing_countries).
cause_of(less_physically_demanding_work,increase_in_diabetes_rates_developing_countries).
cause_of(global_nutrition_transition,increase_in_diabetes_rates_developing_countries).
characterized_by(global_nutrition_transition,increased_intake_of_energy_dense_nutrient_poor_foods).
synonym(western_pattern_diet,western_style_diet).
% s246: The global number of diabetes cases might increase by 48% between 2017 and 2045.
measure(diabetes_mellitus,projected_case_increase_2017_2045,"48%").
% s247: As of 2020, 38% of all US adults had prediabetes.
measure(prediabetes,us_adult_proportion_2020,"38%").
% s248: Prediabetes is an early stage of diabetes.
isa(prediabetes,early_stage_of_diabetes).
% s249: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
discovered_by(diabetes_mellitus,egyptian_manuscript_c_1500_bce).
% s250: The Ebers papyrus includes a recommendation for a drink to take in such cases.
recommended_for(drink_in_ebers_papyrus,diabetes_mellitus).
% s251: The first described cases are believed to have been type 1 diabetes.
isa(first_described_cases,type_1_diabetes).
% s252: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
discovered_by(diabetes,apollonius_of_memphis).
synonym(diabetes,to_pass_through).
% s253: The disease was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
more_common_in(diabetes_mellitus,modern_era).
prop(diabetes_mellitus,rarity_in_roman_empire,rare).
% s254: This is possibly due to the diet and lifestyle of the people of that time, or because the clinical symptoms were only observed during the ad
prop(diabetes_mellitus,rarity_explanation,diet_and_lifestyle_or_advanced_stage_observation).
% s255: Galen named the disease "diarrhea of the urine" (diarrhea urinosa).
discovered_by(diarrhea_urinosa,galen).
synonym(diabetes_mellitus,diarrhea_urinosa).
% s256: Indian physicians around the sixth century CE identified the disease and classified it as madhumeha or "honey urine", noting the urine would
discovered_by(madhumeha,indian_physicians).
synonym(diabetes_mellitus,madhumeha).
synonym(madhumeha,honey_urine).
has_effect(diabetes_mellitus,urine_attracting_ants).
% s257: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
has_effect(diabetes_mellitus,sweet_smelling_urine).
% s262: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
discovered_by(diabetes_mellitus,aretaeus_of_cappadocia).
definition(aretaeus_of_cappadocia,"Author of the earliest surviving work with a detailed reference to diabetes, 2nd or early 3rd century CE.").
% s263: He described the symptoms and the course of the disease, which he attributed to moisture and coldness, reflecting his beliefs in the "Pneuma
symptom_of(excessive_thirst,diabetes_mellitus).
% s264: He hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakebite, which also prov
symptom_of(excessive_thirst,snakebite).
% s266: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
discovered_by(type_1_diabetes,sushruta).
discovered_by(type_1_diabetes,charaka).
discovered_by(type_2_diabetes,sushruta).
discovered_by(type_2_diabetes,charaka).
onset(type_1_diabetes,youth).
risk_factor_for(obesity,type_2_diabetes).
% s267: Effective treatment was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Best isolated an
treats(insulin,diabetes_mellitus).
discovered_by(insulin,frederick_banting).
discovered_by(insulin,charles_best).
measure(insulin,isolated_and_purified_year,"1921-1922").
% s268: This was followed by the development of the long-acting insulin NPH in the 1940s.
discovered_by(nph_insulin,nph_development_1940s).
isa(nph_insulin,insulin).
prop(nph_insulin,action_duration,long_acting).
% s270: Ancient Greek physician Aretaeus of Cappadocia (fl.
discovered_by(diabetes_mellitus,aretaeus_of_cappadocia).
% s271: 2nd century CE) used that word, with the intended meaning "excessive discharge of urine", as the name for the disease.
definition(diabetes,"Aretaeus used the word diabetes with the intended meaning excessive discharge of urine as the name for the disease.").
% s275: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
discovered_by(mellitus,thomas_willis).
measure(mellitus,year_added_to_diabetes,"1675").
symptom_of(glycosuria,diabetes_mellitus).
characterized_by(diabetes_mellitus,glycosuria).
% s280: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
definition(diabetes_stigma,"Negative attitudes, judgment, discrimination, or prejudice against people with diabetes.").
affects(diabetes_stigma,people_with_diabetes).
% s281: Often, the stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choices r
prop(diabetes_stigma,stems_from,belief_poor_lifestyle_causes_diabetes).
% s285: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
has_effect(self_stigma,higher_diabetes_specific_distress).
has_effect(self_stigma,lower_self_efficacy).
has_effect(self_stigma,higher_rates_of_depression).
has_effect(self_stigma,poorer_provider_patient_interactions).
% s287: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
more_common_in(rising_diabetes_prevalence_1990_2022,low_middle_income_nations).
% s288: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for it, and treatment coverage was lowest in low
measure(diabetes_mellitus,adults_30_plus_not_on_medication_2022,"more than 50%").
measure(diabetes_mellitus,lowest_treatment_coverage_setting,"low and middle income countries").
% s289: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
measure(diabetes_mellitus,treatment_coverage_gap_women_1990,"56 percentage points").
measure(diabetes_mellitus,treatment_coverage_gap_men_1990,"43 percentage points").
measure(diabetes_mellitus,treatment_coverage_gap_women_2022,"78 percentage points").
measure(diabetes_mellitus,treatment_coverage_gap_men_2022,"71 percentage points").
measure(essential_diabetes_medicines,facility_availability_low_lower_middle_income_2021,"about 50%").
measure(essential_diabetes_medicines,facility_availability_global_2021,"about 80%").
% s290: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
measure(diabetes_mellitus,undiagnosed_adults_aged_20_79_2024,"252 million").
discovered_by(undiagnosed_adults_aged_20_79_2024,international_diabetes_federation).
% s291: Risk also differs between ethnic groups.
more_common_in(diabetes_mellitus,some_ethnic_groups).
% s292: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
more_common_in(type_2_diabetes,south_asian_people).
onset(type_2_diabetes,earlier_in_life).
prop(type_2_diabetes,onset_bmi,normal_often).
% s293: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
measure(type_2_diabetes,diagnosis_age_difference_high_genetic_risk_british_south_asians,"about 8 years earlier").
measure(type_2_diabetes,bmi_difference_high_genetic_risk_british_south_asians,"about 3 kg/m2 lower").
risk_factor_for(high_genetic_risk_of_insulin_deficiency_and_unfavourable_fat_distribution,type_2_diabetes).
% s294: Disparities are also documented for Indigenous peoples.
more_common_in(diabetes_mellitus,indigenous_peoples).
% s295: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
more_common_in(diabetes_mellitus,first_nations_adults_australia).
measure(diabetes_mellitus,relative_likelihood_first_nations_vs_non_indigenous_australia_2018_19,"2.8 times").
measure(diabetes_mellitus,reported_prevalence_first_nations_adults_australia_2018_19,"17%").
measure(diabetes_mellitus,reported_prevalence_non_indigenous_adults_australia_2018_19,"6.1%").
more_common_in(diabetes_mellitus,remote_areas).
% s296: Socioeconomic disadvantage is associated with higher risk in many settings.
risk_factor_for(socioeconomic_disadvantage,diabetes_mellitus).
% s297: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
risk_factor_for(lower_education,type_2_diabetes).
risk_factor_for(lower_occupation,type_2_diabetes).
risk_factor_for(lower_income,type_2_diabetes).
measure(type_2_diabetes,relative_risk_lower_education_occupation_income,"1.3 to 1.4").
% s298: The relationship is less consistent elsewhere: a systematic review of studies in China found that lower education was probably associated wi
risk_factor_for(lower_education,type_2_diabetes_in_china).
measure(type_2_diabetes_in_china,association_lower_education,"probably higher prevalence").
exception(socioeconomic_disadvantage_risk_default,rapidly_developing_low_middle_income_countries).
% s299: Patterns also differ between men and women and by region.
prop(diabetes_mellitus,pattern_differs_by,sex_and_region).
% s300: In 2022, age-standardised prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-income weste
measure(diabetes_mellitus,age_standardised_prevalence_women_2022,"13.9%").
measure(diabetes_mellitus,age_standardised_prevalence_men_2022,"14.3%").
more_common_in(diabetes_mellitus,men) :- exception(prevalence_sex_default,high_income_western_countries).
exception(prevalence_sex_default,high_income_western_countries).
more_common_in(diabetes_mellitus,women_in_sub_saharan_africa).
more_common_in(diabetes_mellitus,women_in_latin_america_and_caribbean).
more_common_in(diabetes_mellitus,men_in_high_income_western_countries).
prop(treatment_coverage,higher_in,women_in_high_income_western_countries).
prop(treatment_coverage,higher_in,women_in_latin_america_and_caribbean).
prop(treatment_coverage,higher_in,men_in_sub_saharan_africa).
% s301: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with the condition hav
onset(type_2_diabetes,younger_age_and_lower_bmi_in_men).
more_common_in(cardiovascular_disease,women_with_type_2_diabetes).
prop(women_with_type_2_diabetes,cardiovascular_risk_reduction_receipt,less_likely).
% s302: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
more_common_in(diabetes_mellitus,racial_and_ethnic_minorities).
% s303: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults chance is more than 50%.
measure(type_2_diabetes,lifetime_risk_us_adults,"40%").
measure(type_2_diabetes,lifetime_risk_hispanic_latino_adults,"more than 50%").
% s304: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_common_in(diabetes_mellitus,african_americans).
% s305: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk_factor_for(asian_ethnicity,diabetes_mellitus).
mechanism_of(differences_in_visceral_fat,diabetes_at_lower_bmi_in_asians).
% s306: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
onset(diabetes_mellitus,younger_age_in_asians).
% s307: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
measure(diabetes_mellitus,undiagnosed_cases_asian_american,"1 in 3").
measure(diabetes_mellitus,undiagnosed_cases_us_average,"1 in 5").
% s308: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
has_effect(neuropathic_symptoms,twice_as_likely_unemployed).
% s309: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
measure(diabetes_mellitus,er_visit_rate_lowest_income_communities_2010,"526 per 10,000 population").
measure(diabetes_mellitus,er_visit_rate_highest_income_communities_2010,"236 per 10,000 population").
% s310: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
measure(diabetes_related_er_visits,proportion_uninsured,"9.4%").
% s311: Women also have worse experiences with diabetes and care for diabetes than men do.
more_common_in(worse_diabetes_care_experiences,women).
% s312: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_common_in(mental_health_issues_associated_with_diabetes,women).
isa(eating_disorders,mental_health_issues_associated_with_diabetes).
% s313: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
measure(housebound_because_of_diabetes_societal_pressure,relative_likelihood_women_vs_men,"three_times").
% s314: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
more_common_in(seeking_medical_help,women).
% s315: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
more_common_in(worse_diabetes_care_experiences,transgender_people).
% s316: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
synonym(type_1_diabetes,childhood_onset_diabetes).
synonym(type_1_diabetes,juvenile_diabetes).
synonym(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s317: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
synonym(type_2_diabetes,adult_onset_diabetes).
synonym(type_2_diabetes,obesity_related_diabetes).
synonym(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s318: Beyond these two types, there is no agreed-upon standard nomenclature.
prop(diabetes_mellitus,nomenclature_beyond_type_1_and_type_2,no_agreed_standard).
% s319: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate it from diabetes insipidus.
synonym(diabetes_mellitus,sugar_diabetes).
% s320: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
isa(diabetes_insipidus,disease).
symptom_of(mimic_of_diabetes_mellitus_symptoms,diabetes_insipidus).
% s321: Diabetes can occur in mammals or reptiles.
occurs_in(diabetes_mellitus,mammals).
occurs_in(diabetes_mellitus,reptiles).
% s322: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
exception(diabetes_occurrence,birds).
prop(birds,blood_glucose_tolerance,unusually_high).
% s323: There is some indication that amphibians have the ability to develop diabetes.
occurs_in(diabetes_mellitus,amphibians).
% s324: In animals, diabetes is most commonly encountered in dogs and cats.
more_common_in(diabetes_mellitus,dogs).
more_common_in(diabetes_mellitus,cats).
% s325: Middle-aged animals are most commonly affected.
more_common_in(diabetes_mellitus,middle_aged_animals).
% s326: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
more_common_in(diabetes_mellitus,female_dogs).
measure(female_dogs,relative_likelihood_vs_male_dogs,"2x").
more_common_in(diabetes_mellitus,male_cats).
% s327: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
occurs_in(diabetes_mellitus,all_dog_breeds).
occurs_in(diabetes_mellitus,all_cat_breeds).
more_common_in(diabetes_mellitus,miniature_poodles).
more_common_in(diabetes_mellitus,small_dog_breeds).
% s328: Feline diabetes is strikingly similar to human type 2 diabetes.
prop(feline_diabetes,similar_to,type_2_diabetes).
% s329: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk than other breeds.
risk_factor_for(burmese_cats,feline_diabetes).
risk_factor_for(russian_blue_cats,feline_diabetes).
risk_factor_for(abyssinian_cats,feline_diabetes).
risk_factor_for(norwegian_forest_cats,feline_diabetes).
% s330: Overweight cats are also at higher risk.
risk_factor_for(overweight,diabetes_mellitus).
occurs_in(diabetes_mellitus,cats).
% s331: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
symptom_of(fluid_loss,diabetes_mellitus).
symptom_of(polyuria,diabetes_mellitus).
onset(diabetes_mellitus,insidious).
% s332: Diabetic animals are more prone to infections.
more_common_in(infections,diabetic_animals).
% s333: The long-term complications recognized in humans are much rarer in animals.
more_common_in(long_term_complications,humans).
occurs_in(long_term_complications,animals).
% s334: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g.
treats(weight_loss,diabetes_mellitus).
treats(oral_antidiabetics,diabetes_mellitus).
treats(subcutaneous_insulin,diabetes_mellitus).
% s335: ketoacidosis) are similar to those in humans.
treats(insulin_replacement_therapy,ketoacidosis).
