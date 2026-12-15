% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
common_name(diabetes_mellitus,diabetes).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
tends_to_progress(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production_by_pancreas).
caused_by(diabetes_mellitus,insulin_unresponsiveness_of_cells).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus).
synonym(polydipsia,excessive_thirst).
synonym(polyuria,excessive_urination).
synonym(polyphagia,excessive_hunger).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
complication(cardiovascular_disorder,diabetes_mellitus).
complication(eye_disorder,diabetes_mellitus).
complication(kidney_disorder,diabetes_mellitus).
complication(nerve_disorder,diabetes_mellitus).
% s4: The major types of diabetes are type 1 and type 2.
subtype(type_1_diabetes,diabetes_mellitus).
subtype(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
treats(metformin,type_2_diabetes).
treats(semaglutide,type_2_diabetes).
treats(tirzepatide,type_2_diabetes).
treats(lifestyle_modification,type_2_diabetes).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
subtype(gestational_diabetes,diabetes_mellitus).
arises_during(gestational_diabetes,pregnancy).
resolves_after_delivery(gestational_diabetes) :- not exception(resolves_after_delivery,gestational_diabetes).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
prevents(type_1_diabetes,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from_birth_or_early_life(type_1_diabetes) :- not exception(early_onset,type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
caused_by(type_2_diabetes,insulin_resistance).
result(type_2_diabetes,glucose_remains_in_bloodstream).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
caused_by(diabetes_mellitus,monogenic_diabetes_syndrome).
caused_by(diabetes_mellitus,pancreatitis).
caused_by(diabetes_mellitus,glucocorticoid).
caused_by(diabetes_mellitus,post_transplant_medication).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
affects(pancreatitis,pancreas).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
number_with_diabetes(diabetes_mellitus,"200 million","1990").
number_with_diabetes(diabetes_mellitus,"828 million","2024").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,"2 million").
unaware_of_condition(diabetes_mellitus,"more than 50%").
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence(diabetes_mellitus,"one in seven adults").
proportion_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds_projection(diabetes_mellitus,"783 million adults by 2045").
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
prevalence_increasing(diabetes_mellitus).
leading_cause_of_death(diabetes_mellitus,"seventh","low_middle_income_nations").
% s17: Diabetes rates are similar in women and men.
similar_rate_in(diabetes_mellitus,women_and_men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_mellitus,"US$760 billion per year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(increased_thirst,diabetes_mellitus).
symptom(frequent_urination,diabetes_mellitus).
symptom(extreme_hunger,diabetes_mellitus).
symptom(unexplained_weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
symptom(fatigue,diabetes_mellitus).
symptom(sweet_smelling_urine,diabetes_mellitus).
symptom(genital_itchiness_due_to_candida,diabetes_mellitus).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
asymptomatic_proportion(diabetes_mellitus,"about 50%").
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
onset(type_2_diabetes,insidious).
may_be_asymptomatic(type_2_diabetes).
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
most_common_in(diabetic_ketoacidosis,type_1_diabetes).
may_occur_in(diabetic_ketoacidosis,type_2_diabetes).
risk_factor(longstanding_type_2_diabetes,diabetic_ketoacidosis).
risk_factor(significant_beta_cell_dysfunction,diabetic_ketoacidosis).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
caused_by(diabetic_ketoacidosis,excessive_ketone_body_production).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
symptom(decreased_consciousness,diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
caused_by(dehydration,severe_hyperglycemia).
causes(hypernatremia,altered_mental_state).
causes(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(sweating,hypoglycemia).
symptom(trembling,hypoglycemia).
symptom(palpitations,hypoglycemia).
symptom(impaired_cognition,hypoglycemia).
symptom(confusion,hypoglycemia).
symptom(seizures,hypoglycemia).
symptom(coma,hypoglycemia).
symptom(death,hypoglycemia).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
lowers_symptom_threshold(recurrent_hypoglycemia,hypoglycemia).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
sign_of(acanthosis_nigricans,insulin_resistance).
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication(macrovascular_damage,diabetes_mellitus).
complication(microvascular_damage,diabetes_mellitus).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
increases_risk(diabetes_mellitus,cardiovascular_disease).
cause_of_death_proportion(coronary_artery_disease,diabetes_mellitus,"about 75%").
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
complication(stroke,diabetes_mellitus).
complication(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
complication(microvascular_eye_disease,diabetes_mellitus).
complication(microvascular_kidney_disease,diabetes_mellitus).
complication(microvascular_nerve_disease,diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,damage_to_retina).
complication(diabetic_retinopathy,diabetes_mellitus).
most_common_cause_of_blindness(diabetic_retinopathy,working_age_adults).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
complication(cataract,diabetes_mellitus).
complication(glaucoma,diabetes_mellitus).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_eye_exam(diabetes_mellitus,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
complication(diabetic_nephropathy,diabetes_mellitus).
major_cause_of(diabetic_nephropathy,chronic_kidney_disease).
proportion_of_dialysis_patients(diabetic_nephropathy,"over 50%","united_states").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
complication(diabetic_neuropathy,diabetes_mellitus).
manifestation(sensory_loss,diabetic_neuropathy).
manifestation(neuropathic_pain,diabetic_neuropathy).
manifestation(autonomic_dysfunction,diabetic_neuropathy).
manifestation(postural_hypotension,autonomic_dysfunction).
manifestation(diarrhea,autonomic_dysfunction).
manifestation(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(loss_of_pain_sensation,trauma).
leads_to(trauma,diabetic_foot_problem).
most_common_cause_of(diabetic_foot_problem,non_traumatic_lower_limb_amputation).
example_of(ulceration,diabetic_foot_problem).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
possible_causal_link(type_2_diabetes,gallstones).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk_of(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked_with(cognitive_deficit,diabetes_mellitus).
higher_risk_of(diabetes_mellitus,cognitive_decline).
faster_rate_of(diabetes_mellitus,cognitive_decline).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
earlier_diagnosis_increases_risk(diabetes_mellitus,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
higher_risk_with(insulin_treatment,falls_in_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_into_categories(diabetes_mellitus,"six","world_health_organization").
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus).
may_have_combination_of_forms(diabetes_mellitus).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
proportion_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_in_patients_under_20(type_1_diabetes).
-onset_only_in_childhood(type_1_diabetes).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
causes(beta_cell_loss,severe_insulin_deficiency).
subtype(immune_mediated_type_1_diabetes,type_1_diabetes).
subtype(idiopathic_type_1_diabetes,type_1_diabetes).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
majority_of_cases(immune_mediated_type_1_diabetes,type_1_diabetes).
caused_by(beta_cell_loss,t_cell_mediated_autoimmune_attack).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
symptom(irregular_blood_sugar,type_1_diabetes).
caused_by(irregular_blood_sugar,very_low_insulin).
caused_by(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
risk_factor(hla_genotype,type_1_diabetes).
risk_factor(multiple_genes,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
triggers(viral_infection,type_1_diabetes).
triggers(diet,type_1_diabetes).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
-proven_trigger(virus,type_1_diabetes).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes_responsible_for_diabetes,diabetes_mellitus).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_genetic_risk(environmental_response_genes,diabetes_mellitus).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_concordance(monozygotic_twins,dizygotic_twins,type_1_diabetes).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_sibling_rate(type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
involves_factor(type_2_diabetes,large_environmental_factor).
involves_factor(type_1_diabetes,genetic_factor).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,"about 50%").
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
inherited_risk(type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
can_occur_at_any_age(type_1_diabetes).
diagnosed_in_adulthood(type_1_diabetes,"significant proportion").
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_in_adults).
onset_slower_than(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
frequently_misdiagnosed_as(lada,type_2_diabetes).
misdiagnosis_basis(lada,age).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production_higher_than(lada,type_1_diabetes).
-sufficient_insulin_production_for_healthy_blood_sugar(lada).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
may_combine_with(type_2_diabetes,relatively_reduced_insulin_secretion).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(defective_tissue_responsiveness_to_insulin,insulin_receptor).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_insulin_receptor_defects_in_defective_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_due_to_known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
proportion_of_diabetes(type_2_diabetes,"95%").
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
precedes(prediabetes,type_2_diabetes).
has_component(prediabetes,impaired_fasting_glucose).
has_component(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
slows_or_reverses_progression(lifestyle_changes,prediabetes_to_type_2_diabetes).
slows_or_reverses_progression(insulin_sensitivity_improving_medication,prediabetes_to_type_2_diabetes).
slows_or_reverses_progression(liver_glucose_production_reducing_medication,prediabetes_to_type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor(obesity,type_2_diabetes).
risk_factor(lack_of_physical_activity,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
risk_factor(western_pattern_diet,type_2_diabetes).
risk_factor(stress,type_2_diabetes).
defined_as(obesity,"body mass index greater than 30").
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
proportion_of_cases_with_excess_body_fat(type_2_diabetes,chinese_and_japanese_descent,"30%").
proportion_of_cases_with_excess_body_fat(type_2_diabetes,european_and_african_descent,"60-80%").
proportion_of_cases_with_excess_body_fat(type_2_diabetes,pima_indians_and_pacific_islanders,"100%").
% s79: Even those who are not obese may have a high waist–hip ratio.
may_have(non_obese_people,high_waist_hip_ratio).
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
may_increase_risk(excessive_white_rice_consumption,diabetes_mellitus).
especially_in(excessive_white_rice_consumption,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes).
risk_increase(adverse_childhood_experiences,type_2_diabetes,"32%").
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
risk_factor(antipsychotic_medication_side_effects,type_2_diabetes).
risk_factor(ssri_side_effects,type_2_diabetes).
risk_factor(snri_side_effects,type_2_diabetes).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,relatively_inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_in_pregnancies(gestational_diabetes,"2-10%").
may_improve_or_disappear_after(gestational_diabetes,delivery).
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(gestational_diabetes,all_pregnant_women,"24-28 weeks gestation").
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
most_often_diagnosed_in(gestational_diabetes,second_trimester).
most_often_diagnosed_in(gestational_diabetes,third_trimester).
caused_by(gestational_diabetes_diagnosis_timing,increased_insulin_antagonist_hormone_levels).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
found_after_pregnancy(gestational_diabetes,another_form_of_diabetes,"5-10%").
most_common_form_after(type_2_diabetes,gestational_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
management_includes(gestational_diabetes,dietary_changes).
management_includes(gestational_diabetes,blood_glucose_monitoring).
may_require(gestational_diabetes,insulin).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
may_be_transient(gestational_diabetes).
can_damage_health_of(untreated_gestational_diabetes,fetus).
can_damage_health_of(untreated_gestational_diabetes,mother).
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormality).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformation).
synonym(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
can_cause(increased_fetal_insulin,infant_respiratory_distress_syndrome).
may_inhibit(increased_fetal_insulin,fetal_surfactant_production).
% s95: A high blood bilirubin level may result from red blood cell destruction.
may_result_from(high_blood_bilirubin,red_blood_cell_destruction).
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
may_occur_in_severe_cases(perinatal_death).
most_commonly_due_to(perinatal_death,poor_placental_perfusion).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
may_be_indicated_with(labor_induction,decreased_placental_function).
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
may_be_performed_for(caesarean_section,marked_fetal_distress).
may_be_performed_for(caesarean_section,increased_risk_of_injury_from_macrosomia).
example_of(shoulder_dystocia,injury_from_macrosomia).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_multiplier(history_of_gestational_diabetes,type_2_diabetes,"10 times").
may_involve(postpartum_screening,dietary_interventions).
may_involve(postpartum_screening,lifestyle_interventions).
may_involve(postpartum_screening,drug_interventions).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
due_to(mody,single_gene_mutations).
causes(single_gene_mutations,defects_in_insulin_production).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
proportion_of_diabetes(mody,"1-2%").
less_common_than(mody,main_three_types_of_diabetes).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_by(mody,age_at_presentation).
varies_by(mody,severity).
number_of_subtypes(mody,"at least 14").
% s104: People with MODY often can control MODY without using insulin.
often_controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_damage_of_pancreas_beta_cells).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
develops(type_1_diabetes,ketonuria).
develops(type_1_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_code(malnutrition_related_diabetes_mellitus,"E12").
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecation_year(malnutrition_related_diabetes_mellitus,"1999").
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
caused_by(insulin_receptor_unresponsiveness_diabetes,tissue_receptors_not_responding_to_insulin).
normal_insulin_levels(insulin_receptor_unresponsiveness_diabetes).
distinguishes_from(normal_insulin_levels,type_2_diabetes).
very_uncommon(insulin_receptor_unresponsiveness_diabetes).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
can_lead_to(genetic_mutations,beta_cell_function_defects).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
may_be_genetically_determined(abnormal_insulin_action).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
can_lead_to(extensive_pancreatic_damage,diabetes_mellitus).
example_of(chronic_pancreatitis,extensive_pancreatic_damage).
example_of(cystic_fibrosis,extensive_pancreatic_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
can_cause(excess_insulin_antagonistic_hormone_secretion,diabetes_mellitus).
resolved_once_removed(diabetes_mellitus,hormone_excess) :- can_cause(excess_insulin_antagonistic_hormone_secretion,diabetes_mellitus); not exception(resolution,hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
impairs(many_drugs,insulin_secretion).
damages(some_toxins,pancreatic_beta_cells).
increases(other_toxins,insulin_resistance).
increases(glucocorticoids,insulin_resistance).
can_provoke(glucocorticoids,steroid_diabetes).
% s114: Yet another form of diabetes that people may develop is double diabetes.
form_of(double_diabetes,diabetes_mellitus).
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
definition(double_diabetes,type_1_diabetic_becomes_insulin_resistant).
definition(double_diabetes,type_1_diabetic_with_family_history_of_type_2_diabetes).
hallmark_of(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_year(double_diabetes,"1990 or 1991").
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed(insulin_resistance_in_brain_caused_by_alzheimers_disease,type_3_diabetes).
rejected_by_some(type_3_diabetes_label).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used_in(type_3_diabetes,human_health_care).
-commonly_used_in(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
regulates_glucose_uptake(insulin,liver).
regulates_glucose_uptake(insulin,adipose_tissue).
regulates_glucose_uptake(insulin,muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,diabetes_mellitus).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(intestinal_absorption_of_food).
glucose_source(glycogenolysis).
glucose_source(gluconeogenesis).
stored_in(glycogen,liver).
generates_glucose_from(gluconeogenesis,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
regulates(insulin,glucose_levels).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
inhibits(insulin,glycogenolysis).
inhibits(insulin,gluconeogenesis).
stimulates(insulin,glucose_transport_into_fat_cells).
stimulates(insulin,glucose_transport_into_muscle_cells).
stimulates(insulin,glycogen_storage).
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
located_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by(insulin,"two-thirds of body cells").
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
decreases(lower_blood_glucose,insulin_release_from_beta_cells).
increases(lower_blood_glucose,glycogen_breakdown_to_glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controls(glucagon,glucose_counterregulation).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insufficient_insulin,impaired_glucose_absorption).
causes(insulin_resistance,impaired_glucose_absorption).
causes(defective_insulin,impaired_glucose_absorption).
causes(insufficient_insulin,impaired_glucose_storage_in_liver_and_muscle).
causes(insulin_resistance,impaired_glucose_storage_in_liver_and_muscle).
causes(defective_insulin,impaired_glucose_storage_in_liver_and_muscle).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
causes(impaired_glucose_absorption,persistent_hyperglycemia).
causes(impaired_glucose_absorption,poor_protein_synthesis).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
causes(prolonged_hyperglycemia,glycosuria).
causes(renal_reabsorption_threshold_exceeded,glycosuria).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
causes(glycosuria,increased_urine_osmotic_pressure).
inhibits(glycosuria,renal_water_reabsorption).
causes(glycosuria,polyuria).
causes(glycosuria,increased_fluid_loss).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
causes(blood_volume_loss,dehydration).
causes(blood_volume_loss,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
causes(intracellular_glucose_deficiency,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
requires_confirmation_by_repeat_test(diabetes_mellitus,positive_result) :- not unequivocal_hyperglycemia(diabetes_mellitus).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferred_diagnostic_test(diabetes_mellitus,fasting_glucose).
-offers_prognostic_advantage(glucose_tolerance_test,fasting_glucose).
duration(glucose_tolerance_test,"2 hours").
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_at_or_above_7_0_mmol_l,diabetes_mellitus).
diagnostic_threshold(fasting_glucose,"7.0 mmol/L").
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
defined_as(impaired_fasting_glucose,"fasting glucose 6.1 to 6.9 mmol/L").
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
defined_as(impaired_glucose_tolerance,"2 hour plasma glucose 7.8 to 11.1 mmol/L after 75 g oral glucose").
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
defined_as_by_ada(impaired_fasting_glucose,"fasting glucose 5.6 to 6.9 mmol/L").
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_predictor_of(glycated_hemoglobin,cardiovascular_disease).
better_predictor_of(glycated_hemoglobin,all_cause_death).
% s145: There is no known specific preventive measure for type 1 diabetes.
-preventive_measure(specific_measure,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
predicts_onset_of(islet_autoimmunity,type_1_diabetes).
predicts_onset_of(multiple_antibodies,type_1_diabetes).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_of_cases(type_2_diabetes,"85-90%").
prevents(normal_body_weight,type_2_diabetes) :- not exception(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes) :- not exception(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes) :- not exception(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(high_physical_activity,diabetes_mellitus).
risk_reduction(high_physical_activity,"28%").
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
prevents(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
prevents(good_fats,diabetes_mellitus).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
prevents(limiting_sugary_beverages,diabetes_mellitus).
prevents(less_red_meat,diabetes_mellitus).
prevents(less_saturated_fat,diabetes_mellitus).
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
increases_risk(tobacco_smoking,diabetes_mellitus).
increases_risk(tobacco_smoking,diabetes_complication).
prevents(smoking_cessation,diabetes_complication).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor_for(excess_weight,type_2_diabetes).
modifiable_risk_factor_for(unhealthy_diet,type_2_diabetes).
modifiable_risk_factor_for(physical_inactivity,type_2_diabetes).
modifiable_risk_factor_for(tobacco_use,type_2_diabetes).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
determinant_of(globalization,diabetes_mellitus).
determinant_of(urbanization,diabetes_mellitus).
determinant_of(population_aging,diabetes_mellitus).
determinant_of(health_policy_environment,diabetes_mellitus).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
increases(diabetes_comorbidity,medical_expense).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
increases_risk(diabetes_mellitus,respiratory_infection).
increases_risk(diabetes_mellitus,urinary_tract_infection).
increases_risk(diabetes_mellitus,skin_infection).
increases_risk(diabetes_mellitus,atherosclerosis).
increases_risk(diabetes_mellitus,hypertension).
increases_risk(diabetes_mellitus,chronic_kidney_disease).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
increases_risk(diabetes_mellitus,covid_19).
prevalence(covid_19,diabetes_mellitus,"5.3-35.5%").
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_mellitus,adequate_glycemic_control).
prevents(adequate_glycemic_control,diabetes_complication).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
increases_risk(type_1_diabetes,autoimmune_disorder).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
prevalence(autoimmune_disorder,type_1_diabetes,"27%").
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,"2-16%").
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_mellitus,near_normal_blood_sugar_without_hypoglycemia).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
achieves(dietary_changes,near_normal_blood_sugar) :- not exception(dietary_changes,near_normal_blood_sugar).
achieves(exercise,near_normal_blood_sugar) :- not exception(exercise,near_normal_blood_sugar).
achieves(weight_loss,near_normal_blood_sugar) :- not exception(weight_loss,near_normal_blood_sugar).
achieves(insulin,near_normal_blood_sugar) :- not exception(insulin,near_normal_blood_sugar).
achieves(oral_medication,near_normal_blood_sugar) :- not exception(oral_medication,near_normal_blood_sugar).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
reduces(well_managed_blood_sugar,diabetes_complication).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,"HbA1c below 7%").
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
accelerates_effects_of(smoking,diabetes_mellitus).
accelerates_effects_of(high_blood_pressure,diabetes_mellitus).
accelerates_effects_of(metabolic_syndrome,diabetes_mellitus).
accelerates_effects_of(obesity,diabetes_mellitus).
accelerates_effects_of(lack_of_regular_exercise,diabetes_mellitus).
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
reduces_risk(specialized_footwear,diabetic_foot_ulcer).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,"annual").
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
-sufficient_evidence(self_management_intervention,type_2_diabetes_with_severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
benefits_from(diabetes_mellitus,diabetes_education).
benefits_from(diabetes_mellitus,dietary_changes).
benefits_from(diabetes_mellitus,exercise).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_for(lifestyle_modification,blood_pressure_control_in_diabetes).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
prevents(weight_loss,progression_prediabetes_to_type_2_diabetes).
reduces_risk(weight_loss,cardiovascular_disease).
causes(weight_loss,partial_remission_of_diabetes).
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_mellitus).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended_for(mediterranean_diet,diabetes_mellitus).
recommended_for(low_carbohydrate_diet,diabetes_mellitus).
recommended_for(dash_diet,diabetes_mellitus).
-supports_evidence_superiority(evidence,one_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
improves(reduced_carbohydrate_intake,glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective_for(weight_loss_diet,overweight_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
unclear_effect(non_nutritive_sweetener,hba1c).
unclear_effect(non_nutritive_sweetener,body_weight).
unclear_effect(non_nutritive_sweetener,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty_of_evidence(cochrane_review_2020,"very low").
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
proportion_of_new_diagnoses(type_2_diabetes,"33%").
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(maternal_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
complication_of(insulin_resistance,type_2_diabetes_in_children).
complication_of(hyperglycemia,type_2_diabetes_in_children).
complication_of(polyuria,type_2_diabetes_in_children).
complication_of(ketosis,type_2_diabetes_in_children).
complication_of(dehydration,type_2_diabetes_in_children).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
prevents(early_recognition_and_treatment,long_term_diabetes_complication).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts_at(type_2_diabetes,"10 years") :- not exception(screening,type_2_diabetes).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes_in_children,"plasma glucose above 200 mg/dL").
diagnostic_criterion(type_2_diabetes_in_children,"fasting glucose above 126 mg/dL").
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
differentiates_by(type_1_diabetes,autoantibodies).
differentiates_by(type_2_diabetes,fasting_insulin).
differentiates_by(type_2_diabetes,c_peptide).
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
initial_treatment(type_2_diabetes_in_children,healthy_lifestyle).
initial_treatment(type_2_diabetes_in_children,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(type_2_diabetes_in_children,"daily exercise at least 60 minutes").
lifestyle_change(type_2_diabetes_in_children,reduced_screen_time).
lifestyle_change(type_2_diabetes_in_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,"500 mg per day").
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_when(insulin,"blood glucose above 250 mg/dL and HbA1c above 8.5%").
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(child_diabetes_management,family_and_health_care_team_integration).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
team_member(child_diabetes_management,pediatric_endocrinologist).
team_member(child_diabetes_management,diabetes_specialist_nurse).
team_member(child_diabetes_management,registered_dietitian).
team_member(child_diabetes_management,psychologist).
team_member(child_diabetes_management,social_worker).
team_member(child_diabetes_management,child_life_specialist).
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal_of(health_care_team,empower_child_to_make_informed_decisions_for_health_promoting_lifestyle_choices).
goal_of(childs_family,empower_child_to_make_informed_decisions_for_health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
mechanism(most_diabetes_medications,lowering_blood_sugar_levels).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus_reduces(tight_glucose_control,complications_in_diabetes).
reduces_risk(tight_glucose_control,kidney_problems).
reduces_risk(tight_glucose_control,eye_problems).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(tight_glucose_control_appropriate_and_cost_effective_in_later_life_diabetes).
risk_higher(hypoglycemia,later_life_diabetes).
% s196: There are a number of different classes of anti-diabetic medications.
has_many_classes(anti_diabetic_medication).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus_insulin).
component(basal_bolus_insulin,long_acting_insulin_for_basal_rate).
component(basal_bolus_insulin,short_acting_insulin_with_meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treats(oral_medication,type_2_diabetes) :- not exception(oral_medication,type_2_diabetes).
example_of(metformin,oral_medication).
requires_eventually(some_type_2_diabetes_patients,insulin).
requires_eventually(some_type_2_diabetes_patients,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
first_line_treatment(metformin,type_2_diabetes) :- not exception(metformin,type_2_diabetes).
decreases(metformin,mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored_in_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
decreases(other_oral_drug_groups,blood_sugar_in_type_2_diabetes).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
increases(sulfonylurea,insulin_release).
decreases(acarbose,sugar_absorption_from_intestines).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
increases(thiazolidinedione,insulin_sensitivity).
increases(sglt2_inhibitor,urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
initial_addition(long_acting_insulin,type_2_diabetes) :- not exception(long_acting_insulin,type_2_diabetes).
continued_with(long_acting_insulin,oral_medication).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
treats(insulin,severe_type_2_diabetes).
dose_increased_gradually_until(insulin,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
recommends(international_guidelines,"blood pressure target below 140/90 mmHg").
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence_limited(lower_blood_pressure_targets_in_diabetes).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
found_potential_harm(systematic_review_2016,"blood pressure target below 140 mmHg").
-found_benefit(systematic_review_2019,"blood pressure lowering to 130-140 mmHg").
increases_risk(blood_pressure_lowering_to_130_140,adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada_2015,renin_angiotensin_inhibitor_for_diabetes_with_albuminuria).
reduces_risk(renin_angiotensin_inhibitor,end_stage_renal_disease).
reduces_risk(renin_angiotensin_inhibitor,cardiovascular_events).
reduces_risk(renin_angiotensin_inhibitor,death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_for_preventing_cardiovascular_disease(acei,arb).
superior_for_preventing_cardiovascular_disease(acei,aliskiren).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
similar_effect(acei,arb).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-provides_additional_benefit(combined_acei_and_arb).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_for_cardiovascular_prevention_in_diabetes).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by_some(aspirin,high_cardiovascular_risk_people).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada_2015,low_dose_aspirin_in_diabetes_with_intermediate_cardiovascular_risk).
defines_intermediate_risk("10-year cardiovascular disease risk 5-10%").
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin_in_diabetes_without_confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not exception(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
maintains_normal_blood_sugar(many_patients,weight_loss_surgery).
decreases(weight_loss_surgery,long_term_mortality).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,"less than 1%").
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
unclear(bmi_cutoffs_for_weight_loss_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consideration(weight_loss_surgery,unable_to_control_weight_and_blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
considered_occasionally(pancreas_transplant,type_1_diabetes_with_severe_complications).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30% of diabetes patients").
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
treatable_with(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
predisposes_to(diabetic_peripheral_neuropathy,nerve_compression).
cause_of(nerve_compression,most_dpn_symptoms).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(multiple_nerve_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
care_setting(diabetes_care_in_gp_system_countries,outside_hospitals).
specialist_care_used_for(complications).
specialist_care_used_for(difficult_blood_sugar_control).
specialist_care_used_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_care(general_practitioner,specialist).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control_in_type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
effective_for(home_telehealth_support,diabetes_management).
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_based_education,computer_based_self_management_interventions).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-supports_effect(evidence,computer_based_self_management_interventions_on_cholesterol).
-supports_effect(evidence,computer_based_self_management_interventions_on_blood_pressure).
-supports_effect(evidence,computer_based_self_management_interventions_on_behavioral_change).
-supports_effect(evidence,computer_based_self_management_interventions_on_depression).
-supports_effect(evidence,computer_based_self_management_interventions_on_weight).
-supports_effect(evidence,computer_based_self_management_interventions_on_quality_of_life).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
number_with_diabetes("382 million",worldwide,"2013").
number_with_diabetes("108 million",worldwide,"1980").
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence_in_adults(diabetes_mellitus,"8.8%","2014").
prevalence_in_adults(diabetes_mellitus,"4.7%","1980").
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,"about 90%").
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
male_excess_in(diabetes_mellitus,populations_with_higher_type_2_incidence).
possible_cause(sex_related_differences_in_insulin_sensitivity,male_excess_in_diabetes).
possible_cause(high_blood_pressure,male_excess_in_diabetes).
possible_cause(tobacco_smoking,male_excess_in_diabetes).
possible_cause(alcohol_intake,male_excess_in_diabetes).
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_caused_by(diabetes_mellitus,"1.5 million","2012").
leading_cause_of_death_rank(diabetes_mellitus,"8th").
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable_to(high_blood_glucose,"2.2 million").
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths_attributable_to_estimate(idf,diabetes_mellitus,"4.0 million","2017").
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
more_common_in(diabetes_mellitus,more_developed_countries).
more_common_in(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase_in(diabetes_mellitus,low_and_middle_income_countries).
share_of_diabetic_deaths(low_and_middle_income_countries,"more than 80%").
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected_in(diabetes_mellitus,asia).
fastest_increase_expected_in(diabetes_mellitus,africa).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
risk_factor(urbanization,diabetes_mellitus).
risk_factor(sedentary_lifestyle,diabetes_mellitus).
risk_factor(western_style_diet,diabetes_mellitus).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
projected_increase(diabetes_mellitus,"48%","2017-2045").
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,"38% of US adults","2020").
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed_first_described_type(type_1_diabetes).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
-has_symptom(diabetes_mellitus,salty_urine).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
has_symptom(diabetes_mellitus,sweet_urine).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
first_detailed_description(diabetes_mellitus,aretaeus_of_cappadocia).
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described_symptoms_of(aretaeus_of_cappadocia,diabetes_mellitus).
attributed_cause(aretaeus_of_cappadocia,diabetes_mellitus,moisture_and_coldness).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
differential_diagnosis(diabetes_mellitus,snakebite).
symptom(snakebite,excessive_thirst).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_type(diabetes_type_associated_with_youth,sushruta_and_charaka).
identified_as_separate_type(diabetes_type_associated_with_overweight,sushruta_and_charaka).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-effective_treatment_available(diabetes_mellitus,before_20th_century).
isolated_and_purified(frederick_banting_and_charles_best,insulin,"1921-1922").
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,npressure_insulin_nph,"1940s").
long_acting(nph_insulin).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
named_by(diabetes_mellitus,aretaeus_of_cappadocia).
meaning_of_name(diabetes_mellitus,"excessive discharge of urine").
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
named_mellitus_by(diabetes_mellitus,thomas_willis).
has_symptom(diabetes_mellitus,glycosuria).
has_symptom(diabetes_mellitus,honey_sweet_urine).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
-has_symptom(diabetes_insipidus,sweet_urine).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
stigma_against(diabetes_stigma,people_with_diabetes).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
cause_of_stigma(diabetes_stigma,belief_poor_lifestyle_causes_type_2_diabetes).
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,diabetes_specific_distress).
associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,depression).
associated_with(self_stigma,poor_provider_patient_interaction).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
faster_prevalence_rise(low_and_middle_income_countries,high_income_countries).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
untreated_proportion(diabetes_mellitus,"more than half of adults aged 30 and over in 2022").
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
risk_factor(south_asian_ethnicity,early_onset_type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
earlier_diagnosis(high_genetic_risk_insulin_deficiency_and_fat_distribution,type_2_diabetes,"8 years").
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
prevalence(first_nations_adults_australia,diabetes_mellitus,"17%").
prevalence(non_indigenous_adults_australia,diabetes_mellitus,"6.1%").
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
risk_factor(low_socioeconomic_status,type_2_diabetes).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(racial_and_ethnic_minorities,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk_factor(asian_ethnicity,diabetes_mellitus).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
associated_with(neuropathy,unemployment).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
former_term(type_1_diabetes,childhood_onset_diabetes).
former_term(type_1_diabetes,juvenile_diabetes).
former_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
former_term(type_2_diabetes,adult_onset_diabetes).
former_term(type_2_diabetes,obesity_related_diabetes).
former_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
alias(diabetes_mellitus,sugar_diabetes).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
mimics(diabetes_insipidus,diabetes_mellitus).
% s316: Diabetes can occur in mammals or reptiles.
occurs_in(diabetes_mellitus,mammals).
occurs_in(diabetes_mellitus,reptiles).
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-occurs_in(diabetes_mellitus,birds).
% s318: There is some indication that amphibians have the ability to develop diabetes.
occurs_in(diabetes_mellitus,amphibians).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
most_common_in(diabetes_mellitus,dogs).
most_common_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_commonly_affected_by(middle_aged_animal,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
more_likely_affected(female_dog,male_dog,diabetes_mellitus,"twice").
more_prone_to(male_cat,female_cat,diabetes_mellitus).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
may_be_affected_by(all_dog_breeds,diabetes_mellitus).
may_be_affected_by(all_cat_breeds,diabetes_mellitus).
particularly_likely_to_develop(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk_of(burmese_cat,diabetes_mellitus).
higher_risk_of(russian_blue_cat,diabetes_mellitus).
higher_risk_of(abyssinian_cat,diabetes_mellitus).
higher_risk_of(norwegian_forest_cat,diabetes_mellitus).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk_of(overweight_cat,diabetes_mellitus).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
symptom_of(fluid_loss,feline_diabetes).
symptom_of(polyuria,feline_diabetes).
may_have_course(feline_diabetes,insidious_course).
% s327: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animal,infection).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
much_rarer_in(long_term_complications_of_diabetes,animal).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_in_animals,treatment_principles_in_humans).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar_to(emergency_management_in_animals,emergency_management_in_humans).
emergency_of(ketoacidosis,diabetes_mellitus).
