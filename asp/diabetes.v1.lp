% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
isa(diabetes_mellitus,endocrine_disease).
synonym(diabetes_mellitus,diabetes).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
prop(diabetes_mellitus,commonness,"common").
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
prop(diabetes_mellitus,progression,"tends to progress in severity").
cause_of(reduced_insulin_production_by_pancreas,diabetes_mellitus).
cause_of(insulin_unresponsiveness_of_cells,diabetes_mellitus).
part_of(pancreas,human_body).
prop(insulin,type,hormone).
prop(insulin,produced_by,pancreas).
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
complication_of(cardiovascular_disorder,diabetes_mellitus).
complication_of(eye_disorder,diabetes_mellitus).
complication_of(kidney_disorder,diabetes_mellitus).
complication_of(nerve_disorder,diabetes_mellitus).
prop(diabetes_mellitus,complications_condition,"if left untreated").
% s4: The major types of diabetes are type 1 and type 2.
isa(type_1_diabetes,diabetes_mellitus).
isa(type_2_diabetes,diabetes_mellitus).
prop(type_1_diabetes,importance,"major type").
prop(type_2_diabetes,importance,"major type").
% s5: The most common type is type 2.
prop(type_2_diabetes,commonness,"most common type").
% s6: The most common treatment for type 1 is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as metformin
treats(insulin_replacement_therapy,type_1_diabetes).
prop(type_1_diabetes,most_common_treatment,insulin_replacement_therapy).
synonym(insulin_replacement_therapy,insulin_injections).
treats(anti_diabetic_medication,type_2_diabetes).
treats(lifestyle_modification,type_2_diabetes).
isa(metformin,anti_diabetic_medication).
isa(semaglutide,anti_diabetic_medication).
isa(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form that sometimes arises during pregnancy, normally resolves shortly after delivery.
isa(gestational_diabetes,diabetes_mellitus).
prop(gestational_diabetes,occurs_during,pregnancy).
prop(gestational_diabetes,occurrence,"sometimes arises during pregnancy").
prop(gestational_diabetes,course,"normally resolves shortly after delivery").
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
isa(type_1_diabetes,autoimmune_condition).
cause_of(immune_attack_on_beta_cells,type_1_diabetes).
part_of(beta_cell,pancreas).
prop(type_1_diabetes,mechanism,"immune system attacks beta cells in the pancreas, preventing insulin production").
% s9: This condition typically is present from birth or develops early in life.
prop(type_1_diabetes,onset,"typically present from birth or develops early in life").
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
isa(type_2_diabetes,diabetes_mellitus).
characterized_by(type_2_diabetes,insulin_resistance).
cause_of(insulin_resistance,type_2_diabetes).
prop(type_2_diabetes,mechanism,"body becomes resistant to insulin so glucose remains in the bloodstream instead of being absorbed by the cells").
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
cause_of(genetic_conditions,diabetes_mellitus).
isa(monogenic_diabetes_syndrome,genetic_conditions).
isa(neonatal_diabetes,monogenic_diabetes_syndrome).
isa(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
cause_of(pancreas_disease,diabetes_mellitus).
isa(pancreatitis,pancreas_disease).
cause_of(certain_medications_and_chemicals,diabetes_mellitus).
isa(glucocorticoids,certain_medications_and_chemicals).
prop(certain_medications_and_chemicals,includes,"drugs used after organ transplantation").
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
prop(diabetes_mellitus,diagnosed_people_worldwide_1990,"200 million").
prop(diabetes_mellitus,diagnosed_people_worldwide_2024,"828 million").
prop(diabetes_mellitus,diagnosed_trend,"increased sharply in recent decades").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected are unaware of their condition.
prop(diabetes_mellitus,deaths_per_year,"2 million").
prop(diabetes_mellitus,unaware_of_condition_percent,"more than 50").
% s14: It affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prop(diabetes_mellitus,prevalence,"one in seven adults").
prop(type_2_diabetes,share_of_cases_percent,"more than 95").
% s15: These numbers have already risen beyond earlier projections of 783 million adults by 2045.
prop(diabetes_mellitus,projected_adults_2045_earlier,"783 million").
prop(diabetes_mellitus,current_numbers_vs_projection,"already exceed earlier projections").
% s16: The prevalence of the disease continues to increase, most dramatically in low-middle income nations, where it is now the seventh leading cau
prop(diabetes_mellitus,prevalence_trend,"continues to increase, most dramatically in low-middle income nations").
prop(diabetes_mellitus,death_rank_low_middle_income_nations,"seventh leading cause of death").
% s17: Rates are similar in women and men.
prop(diabetes_mellitus,sex_difference,"rates similar in women and men").
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
prop(diabetes_mellitus,global_healthcare_expenditure_per_year,"US$760 billion").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom_of(excessive_thirst,diabetes_mellitus).
symptom_of(excessive_urination,diabetes_mellitus).
symptom_of(excessive_hunger,diabetes_mellitus).
symptom_of(weight_loss,diabetes_mellitus).
synonym(excessive_thirst,polydipsia).
synonym(excessive_urination,polyuria).
synonym(excessive_hunger,polyphagia).
% s20: Several other non-specific signs and symptoms may also occur, including fatigue, blurred vision, sweet smelling urine/semen and genital itch
symptom_of(fatigue,diabetes_mellitus).
symptom_of(blurred_vision,diabetes_mellitus).
symptom_of(sweet_smelling_urine,diabetes_mellitus).
symptom_of(sweet_smelling_semen,diabetes_mellitus).
symptom_of(genital_itchiness,diabetes_mellitus).
cause_of(candida_infection,genital_itchiness).
% s21: About half of affected individuals may also be asymptomatic.
prop(diabetes_mellitus,asymptomatic_share,"about half of affected individuals").
% s22: Type 1 presents abruptly following a pre-clinical phase, while type 2 has a more insidious onset; patients may remain asymptomatic for many 
prop(type_1_diabetes,onset,"abrupt following a pre-clinical phase").
prop(type_2_diabetes,onset,"insidious").
prop(type_2_diabetes,asymptomatic_duration,"may remain asymptomatic for many years").
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1, but may also occur in type 2 if it has been longstanding o
isa(diabetic_ketoacidosis,medical_emergency).
complication_of(diabetic_ketoacidosis,diabetes_mellitus).
prop(diabetic_ketoacidosis,most_common_in,type_1_diabetes).
prop(diabetic_ketoacidosis,may_occur_in,type_2_diabetes).
prop(diabetic_ketoacidosis,type_2_condition,"longstanding disease or significant beta cell dysfunction").
% s24: Excessive production of ketone bodies leads to signs and symptoms including nausea, vomiting, abdominal pain, the smell of acetone in the br
cause_of(excessive_ketone_body_production,nausea).
cause_of(excessive_ketone_body_production,vomiting).
cause_of(excessive_ketone_body_production,abdominal_pain).
cause_of(excessive_ketone_body_production,acetone_breath_smell).
cause_of(excessive_ketone_body_production,kussmaul_breathing).
cause_of(excessive_ketone_body_production,decreased_level_of_consciousness).
symptom_of(nausea,diabetic_ketoacidosis).
symptom_of(vomiting,diabetic_ketoacidosis).
symptom_of(abdominal_pain,diabetic_ketoacidosis).
symptom_of(acetone_breath_smell,diabetic_ketoacidosis).
symptom_of(kussmaul_breathing,diabetic_ketoacidosis).
symptom_of(decreased_level_of_consciousness,diabetic_ketoacidosis).
prop(decreased_level_of_consciousness,occurs_in,"severe cases").
prop(kussmaul_breathing,description,"deep breathing").
% s25: Hyperosmolar hyperglycemic state is another emergency characterized by dehydration secondary to severe hyperglycemia, with resultant hyperna
isa(hyperosmolar_hyperglycemic_state,medical_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
cause_of(severe_hyperglycemia,dehydration).
cause_of(dehydration,hypernatremia).
cause_of(hypernatremia,altered_mental_state).
cause_of(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_replacement_therapy).
prop(hypoglycemia,recognized_complication_of,"insulin treatment used in diabetes").
% s27: An acute presentation can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects including impaired co
symptom_of(sweating,hypoglycemia).
symptom_of(trembling,hypoglycemia).
symptom_of(palpitations,hypoglycemia).
symptom_of(impaired_cognition,hypoglycemia).
symptom_of(confusion,hypoglycemia).
symptom_of(seizures,hypoglycemia).
symptom_of(coma,hypoglycemia).
symptom_of(death,hypoglycemia).
prop(death,frequency_in_hypoglycemia,"rare").
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
cause_of(recurrent_hypoglycemic_episodes,lowered_glycemic_symptom_threshold).
prop(recurrent_hypoglycemic_episodes,effect,"mild symptoms may not appear before cognitive deterioration begins").
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
symptom_of(acanthosis_nigricans,insulin_resistance).
symptom_of(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication_of(macrovascular_damage,diabetes_mellitus).
complication_of(microvascular_damage,diabetes_mellitus).
prop(macrovascular_damage,affects,"blood_vessels").
prop(microvascular_damage,affects,"blood_vessels").
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_factor_for(diabetes_mellitus,cardiovascular_disease).
prop(diabetes_mellitus,cardiovascular_disease_risk_multiplier,"2").
prop(diabetes_mellitus,deaths_due_to_coronary_artery_disease_percent,"75").
cause_of(coronary_artery_disease,death).
% s32: Other macrovascular morbidities include stroke and peripheral artery disease.
isa(stroke,macrovascular_morbidity).
isa(peripheral_artery_disease,macrovascular_morbidity).
complication_of(stroke,diabetes_mellitus).
complication_of(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease affects the eyes, kidneys, and nerves.
complication_of(microvascular_disease,diabetes_mellitus).
prop(microvascular_disease,affects,"eyes, kidneys, nerves").
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
synonym(diabetic_retinopathy,retinal_damage).
complication_of(diabetic_retinopathy,diabetes_mellitus).
cause_of(diabetic_retinopathy,blindness).
prop(diabetic_retinopathy,rank_as_cause_of_blindness_in_working_age,"most_common").
% s35: The eyes can also be affected in other ways, including development of cataract and glaucoma.
complication_of(cataract,diabetes_mellitus).
complication_of(glaucoma,diabetes_mellitus).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
prop(diabetes_mellitus,recommended_eye_exam_frequency,"once a year").
prop(diabetes_mellitus,recommended_eye_examiner,"optometrist or ophthalmologist").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
complication_of(diabetic_nephropathy,diabetes_mellitus).
cause_of(diabetic_nephropathy,chronic_kidney_disease).
prop(diabetic_nephropathy,share_of_us_dialysis_patients_percent,"over 50").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
synonym(diabetic_neuropathy,nerve_damage).
complication_of(diabetic_neuropathy,diabetes_mellitus).
characterized_by(diabetic_neuropathy,sensory_loss).
characterized_by(diabetic_neuropathy,neuropathic_pain).
characterized_by(diabetic_neuropathy,autonomic_dysfunction).
isa(postural_hypotension,autonomic_dysfunction).
isa(diarrhea,autonomic_dysfunction).
isa(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
risk_factor_for(loss_of_pain_sensation,trauma).
cause_of(trauma,diabetic_foot_problem).
isa(ulceration,diabetic_foot_problem).
cause_of(diabetic_foot_problem,non_traumatic_lower_limb_amputation).
prop(diabetic_foot_problem,rank_as_cause_of_non_traumatic_lower_limb_amputation,"most_common").
% s40: Hearing loss is another long-term complication associated with diabetes.
complication_of(hearing_loss,diabetes_mellitus).
prop(hearing_loss,duration,"long_term").
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
prop(type_2_diabetes,possible_causal_link_with,gallstones).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
risk_factor_for(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
prop(diabetes_mellitus,linked_to,cognitive_deficit).
risk_factor_for(diabetes_mellitus,cognitive_decline).
prop(cognitive_decline,rate_in_diabetes,"greater_than_in_people_without_diabetes").
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
risk_factor_for(diabetes_mellitus,dementia).
prop(dementia,risk_in_diabetes,"higher_with_earlier_diabetes_diagnosis").
% s45: The condition also predisposes to falls in the elderly, especially those treated with insulin.
risk_factor_for(diabetes_mellitus,falls_in_elderly).
prop(falls_in_elderly,especially_in,"people_treated_with_insulin").
% s47: Diabetes is classified by the World Health Organization into six categories:
prop(diabetes_mellitus,who_classification_categories,"6").
% s48: Diabetes is a more variable disease than once thought, and individuals may have a combination of forms.
prop(diabetes_mellitus,variability,"more_variable_than_once_thought").
prop(diabetes_mellitus,forms_combination_possible,"true").
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
prop(type_1_diabetes,share_of_cases_percent,"5 to 10").
prop(type_1_diabetes,most_common_type_diagnosed_under_age,"20").
prop(juvenile_onset_diabetes,usage,"no_longer_used").
synonym(juvenile_onset_diabetes,type_1_diabetes).
prop(type_1_diabetes,adult_onset_possible,"true").
% s50: The disease is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency, and
characterized_by(type_1_diabetes,loss_of_beta_cells).
part_of(beta_cell,pancreatic_islets).
prop(beta_cell,function,"insulin_producing").
cause_of(loss_of_beta_cells,severe_insulin_deficiency).
characterized_by(type_1_diabetes,severe_insulin_deficiency).
isa(immune_mediated_type_1_diabetes,type_1_diabetes).
isa(idiopathic_type_1_diabetes,type_1_diabetes).
prop(idiopathic_type_1_diabetes,cause,"unknown").
% s51: The majority of cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus insulin deficienc
prop(immune_mediated_type_1_diabetes,share_of_cases,"majority").
cause_of(t_cell_mediated_autoimmune_attack,loss_of_beta_cells).
cause_of(loss_of_beta_cells,insulin_deficiency).
characterized_by(immune_mediated_type_1_diabetes,t_cell_mediated_autoimmune_attack).
% s52: Patients often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-response to hypoglycemia.
prop(type_1_diabetes,blood_sugar_pattern,"irregular and unpredictable").
cause_of(very_low_insulin,irregular_blood_sugar).
cause_of(impaired_counter_response_to_hypoglycemia,irregular_blood_sugar).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
prop(type_1_diabetes,heritability,"partly inherited").
risk_factor_for(multiple_genes,diabetes_mellitus).
risk_factor_for(hla_genotypes,diabetes_mellitus).
isa(hla_genotypes,multiple_genes).
% s54: In genetically susceptible people, the onset of diabetes can be triggered by one or more environmental factors, such as a viral infection or
cause_of(environmental_factors,onset_of_diabetes).
prop(environmental_factors,applies_to,"genetically susceptible people").
isa(viral_infection,environmental_factors).
isa(diet,environmental_factors).
% s55: Several viruses have been implicated, but to date there is no stringent evidence to support this hypothesis in humans.
risk_factor_for(virus,diabetes_mellitus).
prop(virus,evidence_in_humans,"no stringent evidence").
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
prop(diabetes_genes,research_status,"still being researched").
prop(diabetes_genes,identification_method,"gene mutations related to beta cell insulin production").
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.)
prop(environmental_response_genes,examples,"metabolism, pregnancy symptoms, autoimmune disorder development").
% s58: also contribute to a person's amount of genetic risk for diabetes.
risk_factor_for(environmental_response_genes,diabetes_mellitus).
% s59: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and these rates can give insight into the genetic component o
prop(diabetes_mellitus,twin_studies,"occurrence tested in monozygotic and dizygotic twins").
prop(twin_studies,purpose,"insight into genetic component of diabetes").
% s60: In type 1 diabetes, the chance of monozygotic twins both developing the disease was greater than the risk for dizygotic twins.
prop(type_1_diabetes,monozygotic_twin_concordance_vs_dizygotic,"greater").
% s61: However, the rate of any siblings contracting the disease was much greater with type 2 diabetes.
prop(type_2_diabetes,sibling_disease_rate,"much greater than type 1 diabetes").
% s62: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
prop(type_2_diabetes,environmental_factor,"large").
prop(type_1_diabetes,genetic_factor,"some").
% s63: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
prop(type_1_diabetes,twin_concordance_rate_percent,"50").
% s64: Thus, it is not fully genetic, but the results from the twin studies point to some inherited risk.
prop(type_1_diabetes,fully_genetic,"false").
prop(type_1_diabetes,inherited_risk,"some, indicated by twin studies").
% s65: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
prop(type_1_diabetes,onset_age,"any age").
prop(type_1_diabetes,adult_diagnosis_proportion,"significant").
% s66: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; it has a slower onset th
isa(latent_autoimmune_diabetes_of_adults,type_1_diabetes).
prop(latent_autoimmune_diabetes_of_adults,applies_to,"type 1 diabetes developing in adults").
prop(latent_autoimmune_diabetes_of_adults,onset,"slower than type 1 diabetes in children").
% s67: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
synonym(latent_autoimmune_diabetes_of_adults,type_1_5_diabetes).
prop(type_1_5_diabetes,usage,"unofficial term").
% s68: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
prop(latent_autoimmune_diabetes_of_adults,initial_misdiagnosis,"frequently as type 2 diabetes, based on age rather than cause").
% s69: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
prop(latent_autoimmune_diabetes_of_adults,insulin_production,"higher than type 1 diabetes but not enough for healthy blood sugar levels").
% s70: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
characterized_by(type_2_diabetes,relatively_reduced_insulin_secretion).
% s71: The defective responsiveness of body tissues to insulin is believed to involve the insulin receptor.
prop(body_tissues,defective_responsiveness_to_insulin_involves,insulin_receptor).
% s72: However, the specific defects are not known.
prop(type_2_diabetes,specific_defects,"not known").
% s73: Diabetes mellitus cases due to a known defect are classified separately.
prop(diabetes_mellitus,known_defect_cases,"classified separately").
% s74: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
isa(type_2_diabetes,diabetes_mellitus).
prop(type_2_diabetes,most_common_type,"true").
prop(type_2_diabetes,share_of_cases_percent,"95").
% s75: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
prop(type_2_diabetes,prediabetes_before_diagnosis,"many people").
isa(prediabetes,risk_state).
characterized_by(prediabetes,impaired_fasting_glucose).
characterized_by(prediabetes,impaired_glucose_tolerance).
risk_factor_for(prediabetes,type_2_diabetes).
% s76: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
prevents(lifestyle_modification,type_2_diabetes).
prevents(insulin_sensitizing_medication,type_2_diabetes).
prevents(medication_reducing_liver_glucose_production,type_2_diabetes).
prop(prediabetes,progression_to_type_2_diabetes,"can be slowed or reversed by lifestyle changes or medications").
% s77: Type 2 diabetes is primarily due to lifestyle factors and genetics.
cause_of(lifestyle_factors,type_2_diabetes).
cause_of(genetics,type_2_diabetes).
% s78: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor_for(obesity,type_2_diabetes).
risk_factor_for(lack_of_physical_activity,type_2_diabetes).
risk_factor_for(poor_diet,type_2_diabetes).
risk_factor_for(western_pattern_diet,type_2_diabetes).
risk_factor_for(stress,type_2_diabetes).
isa(western_pattern_diet,poor_diet).
characterized_by(obesity,body_mass_index_greater_than_30).
% s79: Excess body fat is associated with 30% of cases in people of Chinese and Japanese descent, 60–80% of cases in those of European and African 
prop(excess_body_fat,associated_cases_percent_chinese_japanese,"30").
prop(excess_body_fat,associated_cases_percent_european_african,"60-80").
prop(excess_body_fat,associated_cases_percent_pima_indians_pacific_islanders,"100").
% s80: Even those who are not obese may have a high waist–hip ratio.
prop(type_2_diabetes,high_waist_hip_ratio_in_non_obese,"may occur").
% s81: Dietary factors such as sugar-sweetened drinks are associated with an increased risk.
risk_factor_for(sugar_sweetened_drinks,diabetes_mellitus).
% s82: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
risk_factor_for(saturated_fat,diabetes_mellitus).
risk_factor_for(trans_fat,diabetes_mellitus).
prevents(polyunsaturated_fat,diabetes_mellitus).
prevents(monounsaturated_fat,diabetes_mellitus).
% s83: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
risk_factor_for(excessive_white_rice_eating,diabetes_mellitus).
prop(excessive_white_rice_eating,especially_in,"chinese and japanese people").
% s84: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
risk_factor_for(adverse_childhood_experiences,type_2_diabetes).
prop(adverse_childhood_experiences,likelihood_increase_percent,"32").
prop(adverse_childhood_experiences,strongest_effect,neglect).
isa(abuse,adverse_childhood_experiences).
isa(neglect,adverse_childhood_experiences).
isa(household_difficulties,adverse_childhood_experiences).
% s85: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
risk_factor_for(antipsychotic_medication,diabetes_mellitus).
risk_factor_for(ssri,diabetes_mellitus).
risk_factor_for(snri,diabetes_mellitus).
prop(antipsychotic_medication,risk_mediated_by,"metabolic abnormalities, dyslipidemia and weight gain").
% s86: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
prop(gestational_diabetes,resembles,type_2_diabetes).
characterized_by(gestational_diabetes,relatively_reduced_insulin_secretion).
characterized_by(gestational_diabetes,defective_responsiveness_to_insulin).
% s87: It occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prop(gestational_diabetes,pregnancy_occurrence_percent,"2-10").
prop(gestational_diabetes,course_after_delivery,"may improve or disappear").
% s88: It is recommended that all pregnant women get tested starting around 24–28 weeks gestation.
diagnoses(glucose_testing,gestational_diabetes).
prop(gestational_diabetes,recommended_testing_start_weeks_gestation,"24-28").
% s89: It is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels that occurs at this
prop(gestational_diabetes,most_often_diagnosed,"second or third trimester").
cause_of(increased_insulin_antagonist_hormone_levels,gestational_diabetes).
% s90: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
prop(gestational_diabetes,course_after_delivery,"approximately 5-10% of women with gestational diabetes are found to have another form of diabetes after pregnancy").
prop(gestational_diabetes,share_of_cases_percent,"5-10").
prop(gestational_diabetes,most_common_type,type_2_diabetes).
% s91: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treats(careful_medical_supervision,gestational_diabetes).
prop(gestational_diabetes,treatable,"fully treatable").
prop(gestational_diabetes,requires,"careful medical supervision throughout the pregnancy").
% s92: Management may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
treats(dietary_changes,gestational_diabetes).
treats(blood_glucose_monitoring,gestational_diabetes).
treats(insulin,gestational_diabetes).
prop(insulin,usage,"required in some cases of gestational diabetes").
% s93: Though it may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
prop(gestational_diabetes,course,"may be transient").
complication_of(fetal_health_damage,gestational_diabetes).
complication_of(maternal_health_damage,gestational_diabetes).
% s94: Risks to the baby include macrosomia (high birth weight), congenital heart and central nervous system abnormalities, and skeletal muscle mal
complication_of(macrosomia,gestational_diabetes).
synonym(macrosomia,high_birth_weight).
complication_of(congenital_heart_abnormality,gestational_diabetes).
complication_of(central_nervous_system_abnormality,gestational_diabetes).
complication_of(skeletal_muscle_malformation,gestational_diabetes).
% s95: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
cause_of(increased_fetal_insulin,infant_respiratory_distress_syndrome).
prop(increased_fetal_insulin,effect,"may inhibit fetal surfactant production").
% s96: A high blood bilirubin level may result from red blood cell destruction.
cause_of(red_blood_cell_destruction,high_blood_bilirubin).
% s97: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
complication_of(perinatal_death,gestational_diabetes).
cause_of(poor_placental_perfusion,perinatal_death).
cause_of(vascular_impairment,poor_placental_perfusion).
prop(perinatal_death,occurrence,"in severe cases").
% s98: Labor induction may be indicated with decreased placental function.
treats(labor_induction,decreased_placental_function).
% s99: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
treats(caesarean_section,fetal_distress).
treats(caesarean_section,macrosomia).
prop(shoulder_dystocia,example_of,"injury risk associated with macrosomia").
% s100: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_factor_for(history_of_gestational_diabetes,type_2_diabetes).
prop(history_of_gestational_diabetes,risk_multiplier_for_type_2_diabetes,"10").
prevents(dietary_changes,progression_to_type_2_diabetes).
prevents(lifestyle_modification,progression_to_type_2_diabetes).
prevents(drug_interventions,progression_to_type_2_diabetes).
prop(postpartum_screening,may_involve,"dietary, lifestyle, and drug interventions").
% s101: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
isa(maturity_onset_diabetes_of_the_young,diabetes_mellitus).
synonym(maturity_onset_diabetes_of_the_young,mody).
prop(maturity_onset_diabetes_of_the_young,commonness,"rare").
prop(maturity_onset_diabetes_of_the_young,inheritance,"autosomal dominant").
cause_of(single_gene_mutation,maturity_onset_diabetes_of_the_young).
characterized_by(maturity_onset_diabetes_of_the_young,defective_insulin_production).
% s102: It is significantly less common than the three main types, constituting 1–2% of all cases.
prop(maturity_onset_diabetes_of_the_young,share_of_cases_percent,"1-2").
% s103: The name of this disease refers to early hypotheses as to its nature.
prop(maturity_onset_diabetes_of_the_young,name_origin,"refers to early hypotheses as to its nature").
% s104: Being due to a defective gene, this disease varies in age at presentation and in severity according to the specific gene defect; thus, there
cause_of(defective_gene,maturity_onset_diabetes_of_the_young).
prop(maturity_onset_diabetes_of_the_young,variability,"age at presentation and severity vary with the specific gene defect").
prop(maturity_onset_diabetes_of_the_young,subtype_count,"at least 14").
% s105: People with MODY often can control it without using insulin.
treats(lifestyle_modification,maturity_onset_diabetes_of_the_young) :- not exception(mody_no_insulin_default,maturity_onset_diabetes_of_the_young).
prop(maturity_onset_diabetes_of_the_young,insulin_free_control,"often possible").
% s106: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
isa(malnutrition_related_diabetes,diabetes_mellitus).
synonym(malnutrition_related_diabetes,type_5_diabetes).
characterized_by(type_5_diabetes,decreased_insulin_production).
cause_of(malnutrition,type_5_diabetes).
prop(type_5_diabetes,resembles,"type_1_diabetes").
prop(type_5_diabetes,not_primarily_caused_by,"autoimmune damage of pancreas beta cells").
% s107: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
prop(type_5_diabetes,ketonuria,"absent").
prop(type_5_diabetes,ketosis,"absent").
% s108: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
synonym(malnutrition_related_diabetes_mellitus,malnutrition_related_diabetes).
prop(malnutrition_related_diabetes_mellitus,icd_10_code,"E12").
prop(malnutrition_related_diabetes_mellitus,icd_10_year,"1992").
prop(malnutrition_related_diabetes_mellitus,who_status,"deprecated when current taxonomy was introduced in 1999").
% s109: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
isa(tissue_receptor_unresponsiveness_diabetes,diabetes_mellitus).
cause_of(tissue_receptor_unresponsiveness_to_insulin,tissue_receptor_unresponsiveness_diabetes).
prop(tissue_receptor_unresponsiveness_diabetes,insulin_levels,"normal").
prop(tissue_receptor_unresponsiveness_diabetes,commonness,"very uncommon").
% s110: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
cause_of(genetic_mutation,defective_beta_cell_function).
prop(genetic_mutation,inheritance_types,"autosomal or mitochondrial").
% s111: Abnormal insulin action may also have been genetically determined in some cases.
cause_of(genetic_determination,abnormal_insulin_action).
prop(abnormal_insulin_action,genetically_determined,"in some cases").
% s112: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
cause_of(extensive_pancreas_damage,diabetes_mellitus).
cause_of(D,diabetes_mellitus) :- isa_t(D,extensive_pancreas_damage_disease).
isa(chronic_pancreatitis,extensive_pancreas_damage_disease).
isa(cystic_fibrosis,extensive_pancreas_damage_disease).
% s113: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
cause_of(excessive_insulin_antagonistic_hormone_secretion,diabetes_mellitus).
prop(excessive_insulin_antagonistic_hormone_secretion,resolution,"typically resolved once the hormone excess is removed").
% s114: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
cause_of(certain_drugs,impaired_insulin_secretion).
cause_of(certain_toxins,beta_cell_damage).
cause_of(certain_medications_and_chemicals,insulin_resistance).
cause_of(glucocorticoids,insulin_resistance).
cause_of(glucocorticoids,steroid_diabetes).
synonym(steroid_diabetes,glucocorticoid_induced_diabetes).
% s115: Yet another form of diabetes that people may develop is double diabetes.
isa(double_diabetes,diabetes_mellitus).
% s116: This is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 diabetes.
characterized_by(double_diabetes,type_1_diabetic_becoming_insulin_resistant).
prop(double_diabetes,alternative_feature,"family history of type 2 diabetes").
prop(insulin_resistance,hallmark_of,type_2_diabetes).
% s117: It was first discovered in 1990 or 1991.
prop(double_diabetes,first_discovered,"1990 or 1991").
% s118: The following is a list of disorders that may increase the risk of diabetes:
prop(diabetes_mellitus,risk_increasing_disorders,"list of disorders").
% s119: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though this label is a
cause_of(alzheimers_disease,brain_insulin_resistance).
synonym(brain_insulin_resistance,type_3_diabetes).
prop(type_3_diabetes,label_status,"rejected by some to avoid confusion with other types classified as type 3").
% s120: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
prop(type_4_diabetes,description,"age-related insulin resistance in lean mice").
% s121: Neither of these terms are commonly used in human health care.
prop(type_4_diabetes,commonly_used_in_human_health_care,"false").
prop(type_3_diabetes,commonly_used_in_human_health_care,"false").
% s122: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
isa(insulin,hormone).
prop(insulin,function,"principal hormone regulating uptake of glucose from blood into most cells").
prop(insulin,target_tissues,"liver, adipose tissue and muscle").
prop(insulin,smooth_muscle_action,"acts via IGF-1").
exception(insulin_glucose_uptake_default,smooth_muscle).
% s123: Therefore, deficiency of insulin or the insensitivity of its receptors play a central role in all forms of diabetes mellitus.
cause_of(insulin_deficiency,diabetes_mellitus).
cause_of(insulin_resistance,diabetes_mellitus).
prop(diabetes_mellitus,central_role,"deficiency of insulin or insensitivity of its receptors in all forms").
% s124: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
prop(human_body,glucose_sources,"intestinal absorption of food, glycogenolysis, gluconeogenesis").
prop(glycogenolysis,description,"breakdown of glycogen").
prop(glycogen,description,"storage form of glucose found in the liver").
prop(gluconeogenesis,description,"generation of glucose from non-carbohydrate substrates in the body").
% s125: Insulin plays a critical role in regulating glucose levels in the body.
prop(insulin,function,"critical role in regulating glucose levels in the body").
% s126: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, it can stimulate the transport of glucose into fat and musc
prop(insulin,effect,"can inhibit the breakdown of glycogen or gluconeogenesis").
prop(insulin,effect,"can stimulate transport of glucose into fat and muscle cells").
prop(insulin,effect,"can stimulate storage of glucose as glycogen").
% s127: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
prop(insulin,produced_by,beta_cell).
part_of(beta_cell,pancreatic_islets).
part_of(pancreatic_islets,pancreas).
prop(insulin,release_trigger,"rising blood glucose, typically after eating").
% s128: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
prop(insulin,share_of_body_cells_using_percent,"about two-thirds").
prop(insulin,function,"absorb glucose from blood for fuel, conversion to other molecules, or storage").
% s129: Lower glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
prop(lower_glucose_levels,effect,"decreased insulin release from beta cells and breakdown of glycogen to glucose").
% s130: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
prop(glucagon,type,hormone).
prop(glucagon,action_relative_to_insulin,"opposite").
prop(glucagon,controls,"glucose_regulation_process").
% s131: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
cause_of(insufficient_insulin,impaired_glucose_absorption).
cause_of(insulin_resistance,impaired_glucose_absorption).
cause_of(defective_insulin,impaired_glucose_absorption).
cause_of(insufficient_insulin,impaired_glucose_storage_in_liver_and_muscle).
cause_of(insulin_resistance,impaired_glucose_storage_in_liver_and_muscle).
cause_of(defective_insulin,impaired_glucose_storage_in_liver_and_muscle).
synonym(insulin_unresponsiveness_of_cells,insulin_resistance).
% s132: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
cause_of(insufficient_insulin,persistent_hyperglycemia).
cause_of(insufficient_insulin,poor_protein_synthesis).
cause_of(insufficient_insulin,metabolic_derangement).
cause_of(complete_insulin_deficiency,metabolic_acidosis).
isa(metabolic_acidosis,metabolic_derangement).
% s133: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cause_of(sustained_high_blood_sugar,glycosuria).
prop(glycosuria,mechanism,"kidneys cannot reabsorb all glucose once reabsorption threshold is reached, so excess glucose passes out in urine").
% s134: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
cause_of(glycosuria,increased_urine_osmotic_pressure).
cause_of(glycosuria,inhibited_water_reabsorption_by_kidney).
cause_of(inhibited_water_reabsorption_by_kidney,polyuria).
cause_of(inhibited_water_reabsorption_by_kidney,increased_fluid_loss).
synonym(polyuria,increased_urine_production).
% s135: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
cause_of(lost_blood_volume,dehydration).
cause_of(lost_blood_volume,polydipsia).
prop(lost_blood_volume,replaced_by,"water osmotically drawn from body cells and other body compartments").
synonym(polydipsia,increased_thirst).
% s136: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
cause_of(intracellular_glucose_deficiency,polyphagia).
prop(intracellular_glucose_deficiency,effect,"stimulates appetite leading to excessive food intake").
% s137: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnoses(blood_glucose_test,diabetes_mellitus).
prop(diabetes_mellitus,diagnosis_requirement,"any one of the listed criteria").
% s138: A positive result, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above methods on a differen
prop(positive_diagnostic_result,confirmation_rule,"in absence of unequivocal high blood sugar, repeat any of the methods on a different day").
% s139: It is preferable to measure a fasting glucose level because of the ease of measurement and the considerable time commitment of formal glucos
prop(fasting_glucose_test,preferred_over,glucose_tolerance_test).
prop(fasting_glucose_test,advantage,"ease of measurement").
prop(glucose_tolerance_test,duration,"two hours").
prop(glucose_tolerance_test,disadvantage,"considerable time commitment").
prop(glucose_tolerance_test,prognostic_advantage_over_fasting_test,"none").
diagnoses(fasting_glucose_test,diabetes_mellitus).
diagnoses(glucose_tolerance_test,diabetes_mellitus).
% s140: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnoses(fasting_glucose_test,diabetes_mellitus).
prop(fasting_glucose_test,diagnostic_threshold,"7.0 mmol/L (126 mg/dL)").
prop(fasting_glucose_test,diagnosis_requirement,"two measurements at or above threshold").
% s141: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
prop(impaired_fasting_glucose,who_fasting_glucose_range,"6.1 to 6.9 mmol/L (110 to 125 mg/dL)").
isa(impaired_fasting_glucose,prediabetes).
% s142: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
prop(impaired_glucose_tolerance,plasma_glucose_two_hours_after_75g_load,"at or above 7.8 mmol/L (140 mg/dL) but not over 11.1 mmol/L (200 mg/dL)").
isa(impaired_glucose_tolerance,prediabetes).
% s143: Of these two prediabetic states, the latter in particular is a major risk factor for progression to full-blown diabetes mellitus, as well as
risk_factor_for(impaired_glucose_tolerance,diabetes_mellitus).
risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease).
prop(impaired_glucose_tolerance,risk_level,"major").
% s144: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
prop(impaired_fasting_glucose,ada_fasting_glucose_range,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
prop(impaired_fasting_glucose,ada_range_in_use_since,"2003").
% s145: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
prop(glycated_hemoglobin,prognostic_advantage_over_fasting_test,"better for determining risk of cardiovascular disease and death from any cause").
diagnoses(glycated_hemoglobin,diabetes_mellitus).
% s146: There is no known specific preventive measure for type 1 diabetes.
prop(type_1_diabetes,specific_preventive_measure,"none known").
% s147: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
prop(islet_autoimmunity,predictor_of,"onset of type 1 diabetes").
prop(multiple_antibodies,predictor_of,"onset of type 1 diabetes").
prop(islet_autoimmunity,predictor_strength,"strong").
% s148: Type 2 diabetes—which accounts for 85–90% of all cases worldwide—can often be prevented or delayed by maintaining a normal body weight, enga
prop(type_2_diabetes,share_of_cases_percent,"85-90").
prevents(maintaining_normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s149: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
prevents(high_physical_activity,diabetes_mellitus).
prop(high_physical_activity,amount,"more than 90 minutes per day").
prop(high_physical_activity,risk_reduction_percent,"28").
% s150: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
prevents(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
prevents(good_fats_diet,diabetes_mellitus).
isa(polyunsaturated_fat,good_fats_diet).
prop(polyunsaturated_fat,found_in,"nuts, vegetable oils, and fish").
% s151: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
prevents(limiting_sugary_beverages,diabetes_mellitus).
prevents(eating_less_red_meat,diabetes_mellitus).
prevents(eating_less_saturated_fat,diabetes_mellitus).
% s152: Tobacco smoking is also associated with an increased risk of diabetes and its complications, so smoking cessation can be an important preven
risk_factor_for(tobacco_smoking,diabetes_mellitus).
risk_factor_for(tobacco_smoking,complications_condition).
prevents(smoking_cessation,diabetes_mellitus).
% s153: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
risk_factor_for(obesity,type_2_diabetes).
risk_factor_for(poor_diet,type_2_diabetes).
risk_factor_for(lack_of_physical_activity,type_2_diabetes).
risk_factor_for(tobacco_smoking,type_2_diabetes).
prop(type_2_diabetes,risk_factor_relationship_regional_variation,"similar in all regions of the world").
% s154: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
prop(diabetes_mellitus,underlying_determinants,"globalization, urbanization, population aging, and the general health policy environment").
% s155: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
prop(diabetes_mellitus,comorbidity_impact_on_medical_expenses,"significant").
% s156: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
complication_of(respiratory_infection,diabetes_mellitus).
complication_of(urinary_tract_infection,diabetes_mellitus).
complication_of(skin_infection,diabetes_mellitus).
risk_factor_for(diabetes_mellitus,atherosclerosis).
risk_factor_for(diabetes_mellitus,hypertension).
risk_factor_for(diabetes_mellitus,chronic_kidney_disease).
% s157: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
risk_factor_for(diabetes_mellitus,covid_19).
prop(covid_19,prevalence_percent_in_diabetes,"5.3 to 35.5").
% s158: Maintaining adequate glycemic control is the primary goal of diabetes management since it is critical to managing diabetes and preventing or
treats(glycemic_control,diabetes_mellitus).
prevents(glycemic_control,complications_condition).
prop(glycemic_control,role,"primary goal of diabetes management").
% s159: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
risk_factor_for(type_1_diabetes,autoimmune_condition).
prop(type_1_diabetes,autoimmune_disorder_rate,"higher than general population").
% s160: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
prop(type_1_diabetes,other_autoimmune_disorder_share_percent,"27").
prop(type_1_diabetes,registry_analysis_participants,"25000").
% s161: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prop(type_1_diabetes,celiac_disease_co_occurrence_percent,"2 to 16").
complication_of(celiac_disease,type_1_diabetes).
% s162: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
characterized_by(diabetes_management,keeping_blood_sugar_close_to_normal).
prop(diabetes_management,avoids,"low blood sugar").
% s163: This can usually be accomplished with dietary changes, exercise, weight loss, and use of appropriate medications (insulin, oral medications)
treats(dietary_changes,diabetes_mellitus).
treats(exercise,diabetes_mellitus).
treats(weight_loss,diabetes_mellitus).
treats(insulin,diabetes_mellitus).
treats(oral_medications,diabetes_mellitus).
treats(appropriate_medications,diabetes_mellitus).
% s164: Learning about the disease and actively participating in the treatment is important, since complications are far less common and less severe
prop(diabetes_mellitus,patient_education_importance,"important since complications are far less common and less severe with well-managed blood sugar").
prevents(well_managed_blood_sugar,complications_condition).
% s165: The goal of treatment is an HbA1C level below 7%.
prop(diabetes_mellitus,treatment_goal_hba1c,"below 7%").
% s166: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
prop(diabetes_mellitus,management_attention,"other health problems that may accelerate negative effects").
% s167: These include smoking, high blood pressure, metabolic syndrome, obesity, and lack of regular exercise.
risk_factor_for(smoking,complications_condition).
risk_factor_for(high_blood_pressure,complications_condition).
risk_factor_for(metabolic_syndrome,complications_condition).
risk_factor_for(obesity,complications_condition).
risk_factor_for(lack_of_physical_activity,complications_condition).
% s168: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
prevents(specialized_footwear,diabetic_foot_problem).
prop(specialized_footwear,mechanism,"relieves pressure on the foot").
% s169: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
diagnoses(foot_examination,diabetic_foot_problem).
prop(foot_examination,recommended_frequency,"annually").
prop(foot_examination,includes,"sensation testing, foot biomechanics, vascular integrity and foot structure").
% s170: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
prop(type_2_diabetes_self_management_intervention,efficacy_in_severe_mental_illness,"poorly explored").
prop(type_2_diabetes_self_management_intervention,scientific_evidence_in_severe_mental_illness,"insufficient").
% s171: People with diabetes can benefit from education about the disease and treatment, dietary changes, and exercise, with the goal of keeping bot
treats(education,diabetes_mellitus).
treats(dietary_changes,diabetes_mellitus).
treats(exercise,diabetes_mellitus).
prop(diabetes_mellitus,management_goal,"keep short-term and long-term blood glucose levels within acceptable bounds").
% s172: In addition, given the associated higher risks of cardiovascular disease, lifestyle modifications are recommended to control blood pressure.
treats(lifestyle_modification,high_blood_pressure).
risk_factor_for(diabetes_mellitus,cardiovascular_disease).
% s173: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
prevents(weight_loss,type_2_diabetes) :- prediabetes.
prevents(weight_loss,cardiovascular_disease).
treats(weight_loss,diabetes_mellitus).
prop(weight_loss,effect_in_diabetes,"partial remission").
% s174: No single dietary pattern is best for all people with diabetes.
prop(diabetes_mellitus,best_single_dietary_pattern,"none").
% s175: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended, although evidence does
treats(mediterranean_diet,diabetes_mellitus).
treats(low_carbohydrate_diet,diabetes_mellitus).
treats(dash_diet,diabetes_mellitus).
prop(healthy_dietary_patterns,evidence_preference,"evidence does not support one over the others").
% s176: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
prop(reduced_carbohydrate_intake,ada_statement,"most evidence for improving glycemia").
treats(low_carbohydrate_diet,type_2_diabetes) :- prop(type_2_diabetes,unmet_glycemic_targets,"true").
treats(very_low_carbohydrate_diet,type_2_diabetes) :- prop(type_2_diabetes,unmet_glycemic_targets,"true").
% s177: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
treats(weight_loss_diet,type_2_diabetes) :- prop(type_2_diabetes,patient_status,"overweight").
% s178: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
prop(non_nutritive_sweeteners,cochrane_review_2020_results,"unclear effects on hba1c, body weight and adverse events").
% s179: The studies included were mainly of very low-certainty and did not report on health-related quality of life, diabetes complications, all-cau
prop(non_nutritive_sweeteners,cochrane_review_2020_certainty,"mainly very low").
% s180: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
prop(type_1_diabetes,prevalence_in_pediatric_diabetes,"more_prevalent").
prop(type_2_diabetes,prevalence_trend,"increasing").
prop(type_2_diabetes,share_of_new_pediatric_diagnoses_percent,"33").
% s181: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor_for(ethnicity,type_2_diabetes).
risk_factor_for(family_history,type_2_diabetes).
risk_factor_for(sedentary_lifestyle,type_2_diabetes).
risk_factor_for(unhealthy_diet,type_2_diabetes).
risk_factor_for(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor_for(female_gender,type_2_diabetes).
risk_factor_for(obesity,type_2_diabetes).
% s182: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
prop(type_2_diabetes,pediatric_complication_risk,"increased").
complication_of(insulin_resistance,type_2_diabetes).
complication_of(severe_hyperglycemia,type_2_diabetes).
complication_of(polyuria,type_2_diabetes).
complication_of(ketosis,type_2_diabetes).
complication_of(dehydration,type_2_diabetes).
% s183: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term disease complications.
prevents(early_recognition,long_term_diabetes_complications).
prevents(screening,long_term_diabetes_complications).
prevents(treatment,long_term_diabetes_complications).
prevents(education,long_term_diabetes_complications).
% s184: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
prop(type_2_diabetes,screening_start_age_years,"10").
prop(type_2_diabetes,screening_population,"obese children and those with at least two risk factors").
% s185: Diagnostic criteria include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood glucose above 126 mg per dl in ch
diagnoses(plasma_blood_glucose_above_200_mg_per_dl,type_2_diabetes).
diagnoses(fasting_blood_glucose_above_126_mg_per_dl,type_2_diabetes).
prop(type_2_diabetes,pediatric_diagnostic_condition,"children with overt symptoms").
% s186: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
diagnoses(fasting_blood_insulin,type_2_diabetes).
diagnoses(c_peptide,type_2_diabetes).
diagnoses(autoantibody_determination,type_1_diabetes).
% s187: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments.
treats(healthy_lifestyle_practices,type_2_diabetes).
treats(metformin,type_2_diabetes).
prop(type_2_diabetes,initial_treatment_pediatric,"healthy lifestyle practices and metformin").
% s188: Lifestyle changes include daily exercise for at least 60 minutes, reduced screen time, and dietary education.
part_of(daily_exercise_60_minutes,lifestyle_modification).
part_of(reduced_screen_time,lifestyle_modification).
part_of(dietary_education,lifestyle_modification).
% s189: Metformin at 500 mg per day is used upon diagnosis.
prop(metformin,pediatric_dose_per_day,"500 mg").
prop(metformin,timing,"upon diagnosis").
% s190: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
treats(insulin,diabetes_mellitus).
prop(insulin,used_for,"children with blood glucose above 250 mg per dl and HbA1C greater than 8.5 percent").
% s191: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
prop(diabetes_mellitus,child_management_requirement,"integration of the family and health care team, committed and continuous, to promote self-management").
% s192: A health care team may include a pediatric endocrinologist or physician trained in pediatric diabetes, a diabetes specialist nurse, a regist
prop(health_care_team,may_include,"pediatric endocrinologist or physician trained in pediatric diabetes, diabetes specialist nurse, registered dietitian, psychologist, social worker, child life specialist").
% s193: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
prop(health_care_team,goal,"empower the child to make informed decisions for health-promoting lifestyle choices").
% s194: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
prop(anti_diabetic_medication,mechanism,"most lower blood sugar levels through different mechanisms").
% s195: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
prevents(tight_glucose_control,complications_condition).
prevents(tight_glucose_control,kidney_disorder).
prevents(tight_glucose_control,eye_disorder).
prop(tight_glucose_control,definition,"keeping blood glucose levels within normal ranges").
% s196: There is, however, debate as to whether this is appropriate and cost effective for people later in life in whom the risk of hypoglycemia may
prop(tight_glucose_control,debate,"appropriateness and cost effectiveness in people later in life, in whom risk of hypoglycemia may be more significant").
% s197: There are a number of different classes of anti-diabetic medications.
prop(anti_diabetic_medication,class_count,"a number of different classes").
% s198: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
treats(insulin,type_1_diabetes).
prop(type_1_diabetes,ideal_insulin_regimen,"basal bolus").
prop(basal_bolus_regimen,description,"long-acting insulin for the basal rate and short-acting insulin with meals, most closely matches normal insulin release").
% s199: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g.
treats(anti_diabetic_medication,type_2_diabetes).
prop(type_2_diabetes,usual_treatment,"medication taken by mouth").
% s200: metformin) although some eventually require injectable treatment with insulin or GLP-1 agonists.
treats(insulin,type_2_diabetes).
treats(glp_1_agonists,type_2_diabetes).
prop(type_2_diabetes,injectable_treatment_requirement,"some eventually require insulin or GLP-1 agonists").
% s201: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that it decreases mortality.
treats(metformin,type_2_diabetes).
prop(metformin,recommended_line,"first-line treatment for type 2 diabetes").
prop(metformin,evidence,"good evidence that it decreases mortality").
% s202: It works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
prop(metformin,mechanism,"decreases liver production of glucose and increases glucose stored in peripheral tissue").
% s203: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
treats(oral_medication,type_2_diabetes).
prop(oral_medication,effect,"decrease blood sugar in type 2 diabetes").
% s204: These include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the intestines (acarbose),
isa(sulfonylureas,oral_medication).
isa(acarbose,oral_medication).
isa(sitagliptin,oral_medication).
isa(thiazolidinedione,oral_medication).
isa(sglt2_inhibitors,oral_medication).
prop(sulfonylureas,mechanism,"increase insulin release").
prop(acarbose,mechanism,"decrease absorption of sugar from the intestines").
prop(sitagliptin,mechanism,"inhibits dipeptidyl peptidase-4 enzyme that inactivates incretins such as GLP-1 and GIP").
prop(thiazolidinedione,mechanism,"make the body more sensitive to insulin").
prop(sglt2_inhibitors,mechanism,"increase excretion of glucose in the urine").
% s205: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
prop(insulin,use_in_type_2_diabetes,"a long-acting formulation is usually added initially while continuing oral medications").
% s206: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
treats(insulin,severe_type_2_diabetes).
isa(severe_type_2_diabetes,type_2_diabetes).
prop(insulin,dosing_in_severe_type_2_diabetes,"increased gradually until glucose targets are reached").
% s207: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
prop(diabetes_mellitus,blood_pressure_target_guideline,"many international guidelines recommend targets lower than 140/90 mmHg").
% s208: However, there is only limited evidence regarding what the lower targets should be.
prop(diabetes_mellitus,blood_pressure_target_evidence,"only limited evidence regarding what the lower targets should be").
% s209: A 2016 systematic review found potential harm to treating to targets lower than 140 mmHg, and a subsequent systematic review in 2019 found n
prop(diabetes_mellitus,systematic_review_2016,"found potential harm to treating to targets lower than 140 mmHg").
prop(diabetes_mellitus,systematic_review_2019,"found no evidence of additional benefit from blood pressure lowering to between 130-140 mmHg and an increased risk of adverse events").
% s210: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
treats(renin_angiotensin_system_inhibitor,diabetes_mellitus).
prop(renin_angiotensin_system_inhibitor,recommended_for,"people with diabetes and albuminuria").
prevents(renin_angiotensin_system_inhibitor,end_stage_renal_disease).
prevents(renin_angiotensin_system_inhibitor,cardiovascular_event).
prevents(renin_angiotensin_system_inhibitor,death).
prop(renin_angiotensin_system_inhibitor,recommended_by,"2015 American Diabetes Association").
% s211: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
isa(angiotensin_converting_enzyme_inhibitor,renin_angiotensin_system_inhibitor).
isa(angiotensin_receptor_blocker,renin_angiotensin_system_inhibitor).
isa(aliskiren,renin_angiotensin_system_inhibitor).
synonym(angiotensin_converting_enzyme_inhibitor,aceis).
synonym(angiotensin_receptor_blocker,arbs).
prevents(angiotensin_converting_enzyme_inhibitor,cardiovascular_disease).
prop(angiotensin_converting_enzyme_inhibitor,evidence_vs_other_renin_angiotensin_inhibitors,"some evidence of superiority in preventing cardiovascular disease").
% s212: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
prop(angiotensin_converting_enzyme_inhibitor,recent_review_finding,"similar effects to ARBs on major cardiovascular and renal outcomes").
% s213: There is no evidence that combining ACEIs and ARBs provides additional benefits.
prop(combined_aceis_and_arbs,additional_benefit_evidence,"no evidence of additional benefits").
% s214: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
prop(aspirin,use_to_prevent_cardiovascular_disease_in_diabetes,"controversial").
% s215: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
prop(aspirin,recommended_for,"people at high risk of cardiovascular disease, recommended by some").
prop(aspirin,routine_use_outcome_in_uncomplicated_diabetes,"not found to improve outcomes").
% s216: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
prop(aspirin,ada_2015_recommendation,"low-dose aspirin reasonable in adults with diabetes at intermediate cardiovascular disease risk").
prop(aspirin,ada_2015_evidence_basis,"expert consensus or clinical experience").
prop(aspirin,intermediate_cardiovascular_disease_risk_10_year,"5-10 percent").
% s217: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
prop(aspirin,nice_recommendation,"against use in type 1 or type 2 diabetes without confirmed cardiovascular disease").
% s218: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
treats(weight_loss_surgery,type_2_diabetes).
prop(weight_loss_surgery,applies_to,"people with obesity and type 2 diabetes").
prop(weight_loss_surgery,effectiveness,"often effective").
% s219: Many are able to maintain normal blood sugar levels with little or no medications following surgery and long-term mortality is decreased.
prop(weight_loss_surgery,post_surgery_outcome,"many maintain normal blood sugar with little or no medication").
prop(weight_loss_surgery,long_term_mortality,"decreased").
% s220: There is, however, a short-term mortality risk of less than 1% from the surgery.
prop(bariatric_surgery,short_term_mortality_risk,"less than 1%").
% s221: The body mass index cutoffs for when surgery is appropriate are not yet clear.
prop(bariatric_surgery,body_mass_index_cutoffs,"not yet clear").
% s222: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
treats(bariatric_surgery,diabetes_mellitus).
prop(bariatric_surgery,recommended_for,"those unable to control both weight and blood sugar").
% s223: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
treats(pancreas_transplant,type_1_diabetes).
prop(pancreas_transplant,considered_for,"type 1 diabetes with severe complications including end stage kidney disease requiring kidney transplantation").
% s224: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
isa(diabetic_peripheral_neuropathy,diabetic_neuropathy).
synonym(diabetic_peripheral_neuropathy,dpn).
prop(diabetic_peripheral_neuropathy,share_of_diabetes_patients_affected_percent,"30").
% s225: When DPN is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
treats(multiple_nerve_decompressions,diabetic_peripheral_neuropathy).
prop(multiple_nerve_decompressions,applies_when,"dpn superimposed with nerve compression").
% s226: The theory is that DPN predisposes peripheral nerves to compression at anatomical sites of narrowing, and that the majority of DPN symptoms 
risk_factor_for(diabetic_peripheral_neuropathy,nerve_compression).
prop(diabetic_peripheral_neuropathy,theory,"predisposes peripheral nerves to compression at anatomical sites of narrowing").
prop(nerve_compression,theory,"majority of dpn symptoms attributable to nerve compression, a treatable condition").
% s227: The surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improvement), lower rate of ulcerati
prop(nerve_decompression_surgery,associated_outcomes,"lower pain scores, higher two-point discrimination, lower rate of ulcerations, fewer falls, fewer amputations").
% s228: In countries using a general practitioner system, such as the United Kingdom, care may take place mainly outside hospitals, with hospital-ba
prop(general_practitioner_system,care_location,"mainly outside hospitals").
prop(hospital_specialist_care,used_for,"complications, difficult blood sugar control, or research projects").
% s229: In other circumstances, general practitioners and specialists share care in a team approach.
prop(diabetes_care,care_model,"general practitioners and specialists share care in a team approach").
% s230: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
treats(social_prescribing,type_2_diabetes).
prop(social_prescribing,effect_on_type_2_diabetes,"slight improvement in blood sugar control").
% s231: Home telehealth support can be an effective management technique.
treats(home_telehealth_support,diabetes_mellitus).
prop(home_telehealth_support,effectiveness,"can be an effective management technique").
% s232: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
prop(technology_based_education,target_population,"adults with type 2 diabetes").
prop(technology_based_education,includes,computer_based_self_management_intervention).
prop(computer_based_self_management_intervention,purpose,"collect data for tailored responses to facilitate self-management").
% s233: There is no adequate evidence to support effects on cholesterol, blood pressure, behavioral change (such as physical activity levels and die
prop(technology_based_education,evidence_on_cholesterol,"no adequate evidence").
prop(technology_based_education,evidence_on_blood_pressure,"no adequate evidence").
prop(technology_based_education,evidence_on_behavioral_change,"no adequate evidence").
prop(technology_based_education,evidence_on_depression,"no adequate evidence").
prop(technology_based_education,evidence_on_weight,"no adequate evidence").
prop(technology_based_education,evidence_on_quality_of_life,"no adequate evidence").
% s234: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
prop(diabetes_mellitus,diagnosed_people_worldwide_2013,"382 million").
prop(diabetes_mellitus,diagnosed_people_worldwide_1980,"108 million").
% s235: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prop(diabetes_mellitus,prevalence_percent_adults_age_adjusted,"8.8").
prop(diabetes_mellitus,prevalence_percent_adults_1980,"4.7").
% s236: Type 2 makes up about 90% of the cases.
prop(type_2_diabetes,share_of_cases_percent,"90").
% s237: Some data indicate rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with higher type
prop(diabetes_mellitus,sex_difference,"rates roughly equal in some data; male excess found in many populations with higher type 2 incidence").
prop(diabetes_mellitus,possible_reason_for_male_excess,"sex-related differences in insulin sensitivity, consequences of obesity, regional body fat deposition").
prop(diabetes_mellitus,other_contributing_factors,"high blood pressure, tobacco smoking, alcohol intake").
% s238: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making it the 8th leading cause of death.
prop(diabetes_mellitus,deaths_2012_who_estimate,"1.5 million").
prop(diabetes_mellitus,death_rank_2012,"8").
% s239: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
prop(high_blood_glucose,deaths_attributable_worldwide,"2.2 million").
% s240: kidney failure), which often lead to premature death and are often listed as the underlying cause on death certificates rather than diabetes
prop(diabetes_mellitus,complications_listed_as_underlying_cause_on_death_certificates,"often rather than diabetes").
prop(kidney_disorder,outcome,"often lead to premature death").
% s241: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
prop(diabetes_mellitus,deaths_worldwide_2017_idf_estimate,"4.0 million").
prop(diabetes_mellitus,death_estimate_method,"modeling of deaths directly or indirectly attributed to diabetes").
% s242: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
prop(diabetes_mellitus,geographic_distribution,"occurs throughout the world").
prop(diabetes_mellitus,more_common_in,"more developed countries").
prop(type_2_diabetes,more_common_in,"more developed countries").
% s243: The greatest increase in rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths occur.
prop(diabetes_mellitus,greatest_rate_increase_in,"low- and middle-income countries").
prop(diabetes_mellitus,diabetic_deaths_in_low_middle_income_countries_percent,"more than 80").
% s244: The fastest prevalence increase is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2030.
prop(diabetes_mellitus,fastest_prevalence_increase_expected_in,"Asia and Africa").
prop(diabetes_mellitus,most_people_with_diabetes_in_2030,"probably in Asia and Africa").
% s245: The increase in rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly sedentary life
prop(diabetes_mellitus,developing_countries_increase_follows,"urbanization and lifestyle changes").
risk_factor_for(sedentary_lifestyle,diabetes_mellitus).
risk_factor_for(less_physically_demanding_work,diabetes_mellitus).
risk_factor_for(global_nutrition_transition,diabetes_mellitus).
characterized_by(global_nutrition_transition,increased_intake_of_energy_dense_nutrient_poor_foods).
synonym(western_pattern_diet,western_style_diet).
prop(western_pattern_diet,typical_content,"often high in sugar and saturated fats").
% s246: The global number of diabetes cases might increase by 48% between 2017 and 2045.
prop(diabetes_mellitus,projected_case_increase_2017_2045_percent,"48").
% s247: As of 2020, 38% of all US adults had prediabetes.
prop(prediabetes,us_adults_percent_2020,"38").
% s248: Prediabetes is an early stage of diabetes.
isa(prediabetes,risk_state).
prop(prediabetes,description,"early stage of diabetes").
% s249: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
prop(diabetes_mellitus,history,"one of the first diseases described").
prop(diabetes_mellitus,earliest_description,"Egyptian manuscript c. 1500 BCE mentioning too great emptying of the urine").
% s250: The Ebers papyrus includes a recommendation for a drink to take in such cases.
prop(ebers_papyrus,includes,"a recommendation for a drink to take in such cases").
% s251: The first described cases are believed to have been type 1 diabetes.
prop(first_described_cases,believed_to_be,type_1_diabetes).
% s252: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
prop(diabetes,term_first_used,"230 BCE").
prop(diabetes,term_meaning,"to pass through").
prop(diabetes,term_first_used_by,apollonius_of_memphis).
% s253: The disease was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
prop(diabetes_mellitus,rarity_in_roman_empire,"considered rare").
prop(galen,cases_seen_in_career,"2").
% s254: This is possibly due to the diet and lifestyle of the people of that time, or because the clinical symptoms were only observed during the ad
prop(diabetes_mellitus,possible_reason_for_rarity_in_antiquity,"diet and lifestyle of the people of that time, or symptoms observed only during the advanced stage of the disease").
% s255: Galen named the disease "diarrhea of the urine" (diarrhea urinosa).
synonym(diabetes_mellitus,diarrhea_urinosa).
prop(diabetes_mellitus,galen_name,"diarrhea of the urine").
% s256: Indian physicians around the sixth century CE identified the disease and classified it as madhumeha or "honey urine", noting the urine would
synonym(diabetes_mellitus,madhumeha).
prop(madhumeha,meaning,"honey urine").
prop(madhumeha,named_by,"Indian physicians around the sixth century CE").
prop(diabetes_mellitus,urine_attracts,ants).
% s257: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
symptom_of(sweet_smelling_urine,diabetes_mellitus).
prop(diabetes_mellitus,urine_taste,"sweet like honey").
% s258: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
prop(urine_in_diabetes,salt_taste,"absent because several salts of different nature are united in it").
% s259: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
prop(urine_in_diabetes,salt_taste,"not at all salt").
% s260: But why it should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
prop(diabetes_mellitus,urine_sweetness_explanation,"difficult to explain why urine is sweet like sugar or honey").
% s262: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
prop(aretaeus_of_cappadocia,work_status,"earliest surviving work with detailed reference to diabetes").
prop(aretaeus_of_cappadocia,period,"2nd or early 3rd century CE").
% s263: He described the symptoms and the course of the disease, which he attributed to moisture and coldness, reflecting his beliefs in the "Pneuma
prop(aretaeus_of_cappadocia,described,"symptoms and course of diabetes").
prop(aretaeus_of_cappadocia,attributed_cause_of_diabetes,"moisture and coldness").
% s264: He hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakebite, which also prov
prop(aretaeus_of_cappadocia,hypothesized,"correlation between diabetes and other diseases").
prop(aretaeus_of_cappadocia,discussed_differential_diagnosis,"snakebite, which also provoked excessive thirst").
% s265: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
prop(aretaeus_of_cappadocia,latin_edition_year,"1552").
% s266: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
prop(diabetes_mellitus,two_types_first_identified_by,"Sushruta and Charaka in 400-500 CE").
prop(diabetes_mellitus,type_association_one,"youth").
prop(diabetes_mellitus,type_association_other,"being overweight").
% s267: Effective treatment was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Best isolated an
prop(insulin,isolated_and_purified_by,"Frederick Banting and Charles Best in 1921 and 1922").
prop(diabetes_mellitus,effective_treatment_developed,"early 20th century").
% s268: This was followed by the development of the long-acting insulin NPH in the 1940s.
prop(npH_insulin,development_decade,"1940s").
isa(npH_insulin,insulin).
% s270: Ancient Greek physician Aretaeus of Cappadocia (fl.
prop(diabetes_mellitus,named_by,"aretaeus_of_cappadocia").
% s271: 2nd century CE) used that word, with the intended meaning "excessive discharge of urine", as the name for the disease.
prop(diabetes_mellitus,name_origin_meaning,"excessive discharge of urine").
prop(diabetes_mellitus,name_first_used_century,"2nd century CE").
% s272: Ultimately, the word comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning "through
prop(diabetes_mellitus,word_origin,"Greek diabainein, to pass through").
% s273: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
prop(diabetes_mellitus,first_recorded_in_english,"circa 1425").
% s275: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
prop(diabetes_mellitus,mellitus_added_by,"thomas_willis").
prop(diabetes_mellitus,mellitus_added_year,"1675").
prop(diabetes_mellitus,mellitus_name_reason,"honey-sweet taste of urine").
symptom_of(glycosuria,diabetes_mellitus).
% s277: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
prop(st_vincent_declaration,year,"1989").
prop(st_vincent_declaration,purpose,"improve care of people with diabetes").
% s278: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
prop(diabetes_mellitus,economic_impact,"expenses due to diabetes are a major drain on health and productivity-related resources").
% s279: Several countries established more and less successful national diabetes programmes to improve treatment of the disease.
prop(diabetes_mellitus,national_programmes,"several countries established national diabetes programmes with varying success").
% s280: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
synonym(diabetes_stigma,stigma_of_diabetes).
prop(diabetes_stigma,description,"negative attitudes, judgment, discrimination, or prejudice against people with diabetes").
% s281: Often, the stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choices r
prop(diabetes_stigma,common_origin,"idea that diabetes, particularly type 2 diabetes, resulted from poor lifestyle and unhealthy food choices rather than genetics and social determinants of health").
% s282: Manifestation of stigma can be seen throughout different cultures and contexts.
prop(diabetes_stigma,occurrence,"seen throughout different cultures and contexts").
% s283: Scenarios include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communities.
prop(diabetes_stigma,example_scenarios,"diabetes status affecting marriage proposals, workplace employment, and social standing in communities").
% s284: Stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
prop(diabetes_stigma,internal_form,"people with diabetes can have negative beliefs about themselves").
% s285: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
prop(self_stigma,associated_with,"higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and poorer provider-patient interactions during diabetes care").
% s286: Diabetes burden and access to care vary widely between and within countries.
prop(diabetes_mellitus,burden_and_access_to_care_variability,"vary widely between and within countries").
% s287: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prop(diabetes_mellitus,prevalence_trend_1990_2022,"rose faster in low and middle income countries than in high-income countries").
% s288: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for it, and treatment coverage was lowest in low
prop(diabetes_mellitus,untreated_adults_30_plus_percent_2022,"more than 50").
prop(diabetes_mellitus,treatment_coverage_lowest_in,"low and middle income countries").
% s289: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
prop(diabetes_mellitus,pooled_analysis_study_count,"1108").
prop(diabetes_mellitus,treatment_vs_prevalence,"in most countries, especially low and middle income ones, treatment had not increased enough to keep pace with rising prevalence").
prop(diabetes_mellitus,treatment_coverage_gap_women_1990_percentage_points,"56").
prop(diabetes_mellitus,treatment_coverage_gap_men_1990_percentage_points,"43").
prop(diabetes_mellitus,treatment_coverage_gap_women_2022_percentage_points,"78").
prop(diabetes_mellitus,treatment_coverage_gap_men_2022_percentage_points,"71").
prop(diabetes_mellitus,essential_medicine_availability_low_and_lower_middle_income_facilities_percent_2021,"50").
prop(diabetes_mellitus,essential_medicine_availability_global_facilities_percent_2021,"80").
% s290: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
prop(diabetes_mellitus,unaware_of_condition_adults_2024_million,"252").
prop(diabetes_mellitus,unaware_of_condition_age_range,"20-79").
prop(diabetes_mellitus,unaware_of_condition_source,international_diabetes_federation).
% s292: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
prop(type_2_diabetes,onset_age,"earlier in life in south asian people").
prop(type_2_diabetes,body_mass_index_at_diagnosis,"often normal in south asian people").
% s293: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
prop(type_2_diabetes,diagnosis_age_difference_years_high_genetic_risk_british_pakistani_bangladeshi,"8").
prop(type_2_diabetes,bmi_difference_high_genetic_risk_british_pakistani_bangladeshi,"3").
% s295: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
prop(diabetes_mellitus,first_nations_australia_self_reported_percent_2018_19,"17").
prop(diabetes_mellitus,non_indigenous_australia_self_reported_percent_2018_19,"6.1").
prop(diabetes_mellitus,first_nations_australia_likelihood_ratio,"2.8").
prop(diabetes_mellitus,first_nations_australia_rates_in_remote_areas,higher).
% s296: Socioeconomic disadvantage is associated with higher risk in many settings.
risk_factor_for(socioeconomic_disadvantage,diabetes_mellitus).
% s297: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
risk_factor_for(lower_education,type_2_diabetes).
risk_factor_for(lower_occupation,type_2_diabetes).
risk_factor_for(lower_income,type_2_diabetes).
prop(type_2_diabetes,socioeconomic_relative_risk_range,"1.3-1.4").
% s298: The relationship is less consistent elsewhere: a systematic review of studies in China found that lower education was probably associated wi
prop(diabetes_mellitus,socioeconomic_risk_relationship_in_china,"lower education probably associated with higher prevalence; income and occupation unclear").
% s300: In 2022, age-standardised prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-income weste
prop(diabetes_mellitus,age_standardised_prevalence_women_2022_percent,"13.9").
prop(diabetes_mellitus,age_standardised_prevalence_men_2022_percent,"14.3").
prop(diabetes_mellitus,sex_difference,"worldwide prevalence similar in women and men in 2022; higher in men in most high-income western countries; higher in women in most of sub-Saharan Africa and Latin America and the Caribbean").
prop(diabetes_mellitus,treatment_coverage_sex_difference,"higher in women in most high-income western countries and Latin America and the Caribbean; higher in men in most of sub-Saharan Africa").
% s301: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with the condition hav
prop(type_2_diabetes,onset_age_in_men,"men tend to be diagnosed at a younger age and lower BMI").
prop(type_2_diabetes,cardiovascular_disease_and_death_relative_risk_in_women,"higher than in men").
prop(type_2_diabetes,absolute_cardiovascular_mortality,"remains higher in men").
prop(type_2_diabetes,cardiovascular_risk_reduction_care_in_women,"women, particularly younger women, are less likely to receive guideline-recommended cardiovascular risk reduction").
% s302: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
prop(diabetes_mellitus,prevalence_in_racial_and_ethnic_minorities,"disproportionately higher than in non-minority individuals").
% s303: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults chance is more than 50%.
prop(type_2_diabetes,lifetime_chance_us_adults_percent,"40").
prop(type_2_diabetes,lifetime_chance_hispanic_latino_adults_percent,"more than 50").
% s304: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
prop(diabetes_mellitus,diagnosis_likelihood_african_americans,"much more likely than White Americans").
% s305: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
prop(diabetes_mellitus,risk_in_asians,"increased").
prop(diabetes_mellitus,development_at_lower_bmi_in_asians_reason,"differences in visceral fat compared to other races").
% s306: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
prop(diabetes_mellitus,onset_in_asians,"can develop at a younger age and lower body fat compared to other groups").
% s307: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
prop(diabetes_mellitus,underreporting_in_asian_americans,"highly underreported").
prop(diabetes_mellitus,undiagnosed_share_asian_americans,"1 in 3").
prop(diabetes_mellitus,undiagnosed_share_us_average,"1 in 5").
% s308: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
prop(diabetic_neuropathy,unemployment_likelihood,"twice as likely in people with neuropathic symptoms such as numbness or tingling in feet or hands as in those without").
% s309: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
prop(diabetes_mellitus,er_visit_rate_2010_lowest_income_per_10000,"526").
prop(diabetes_mellitus,er_visit_rate_2010_highest_income_per_10000,"236").
% s310: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
prop(diabetes_mellitus,uninsured_share_of_er_visits_percent,"9.4").
% s311: Women also have worse experiences with diabetes and care for diabetes than men do.
prop(women_with_diabetes,experience_with_diabetes_care,"worse than men").
% s312: Women experience more mental health issues, like eating disorders, associated with diabetes.
prop(women_with_diabetes,mental_health_issues,"more than men, such as eating disorders").
% s313: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
prop(women_with_diabetes,housebound_likelihood_multiplier,"3").
% s314: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
prop(women_with_diabetes,medical_help,"seek more help but receive less help than men of same race and economic class").
% s315: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
prop(transgender_people,diabetes_care_treatment,"less preferential treatment than non-transgender people").
% s316: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
synonym(type_1_diabetes,childhood_onset_diabetes).
synonym(type_1_diabetes,juvenile_diabetes).
synonym(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s317: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
synonym(type_2_diabetes,adult_onset_diabetes).
synonym(type_2_diabetes,obesity_related_diabetes).
synonym(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s318: Beyond these two types, there is no agreed-upon standard nomenclature.
prop(diabetes_mellitus,nomenclature_beyond_type_1_and_2,"no agreed-upon standard").
% s319: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate it from diabetes insipidus.
synonym(diabetes_mellitus,sugar_diabetes).
prop(sugar_diabetes,purpose,"differentiate from diabetes insipidus").
% s320: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
isa(diabetes_insipidus,disease).
prop(diabetes_insipidus,relation_to_diabetes_mellitus,"unrelated").
prop(diabetes_insipidus,symptoms_can_mimic,diabetes_mellitus).
% s321: Diabetes can occur in mammals or reptiles.
prop(diabetes_mellitus,occurs_in_animal_class,mammals).
prop(diabetes_mellitus,occurs_in_animal_class,reptiles).
% s322: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
prop(birds,develops_diabetes,"no").
prop(birds,blood_glucose_tolerance,"unusually high").
% s323: There is some indication that amphibians have the ability to develop diabetes.
prop(amphibians,ability_to_develop_diabetes,"some indication").
% s324: In animals, diabetes is most commonly encountered in dogs and cats.
prop(diabetes_mellitus,most_commonly_encountered_in_animals,dogs).
prop(diabetes_mellitus,most_commonly_encountered_in_animals,cats).
% s325: Middle-aged animals are most commonly affected.
prop(diabetes_mellitus,most_commonly_affected_animal_age,"middle-aged").
% s326: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
prop(female_dogs,diabetes_likelihood_vs_male_dogs,"twice").
prop(male_cats,diabetes_proneness_vs_female_cats,"more prone according to some sources").
% s327: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
prop(dogs,breeds_affected,"all").
prop(cats,breeds_affected,"all").
prop(miniature_poodle,diabetes_risk,"particularly likely").
isa(miniature_poodle,small_dog_breed).
% s328: Feline diabetes is strikingly similar to human type 2 diabetes.
prop(feline_diabetes,similarity,"strikingly similar to human type 2 diabetes").
isa(feline_diabetes,diabetes_mellitus).
% s329: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk than other breeds.
risk_factor_for(burmese_breed,feline_diabetes).
risk_factor_for(russian_blue_breed,feline_diabetes).
risk_factor_for(abyssinian_breed,feline_diabetes).
risk_factor_for(norwegian_forest_cat_breed,feline_diabetes).
% s330: Overweight cats are also at higher risk.
risk_factor_for(overweight,diabetes_in_cats).
% s331: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
symptom_of(fluid_loss,diabetes_in_animals).
symptom_of(polyuria,diabetes_in_animals).
prop(diabetes_in_animals,course,"may be insidious").
% s332: Diabetic animals are more prone to infections.
prop(diabetes_in_animals,infection_proneness,"more prone to infections").
% s333: The long-term complications recognized in humans are much rarer in animals.
prop(diabetes_in_animals,long_term_complications_rarity,"much rarer than in humans").
% s334: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g.
treats(weight_loss,diabetes_in_animals).
treats(oral_antidiabetics,diabetes_in_animals).
treats(subcutaneous_insulin,diabetes_in_animals).
% s335: ketoacidosis) are similar to those in humans.
treats(management_of_ketoacidosis,diabetic_ketoacidosis).
prop(diabetes_in_animals,treatment_principles,"similar to those in humans").
