% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production_by_pancreas).
caused_by(diabetes_mellitus,insulin_unresponsiveness_of_cells).
% s2: Classic symptoms include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive hunger), tog
symptom(diabetes_mellitus,polydipsia).
symptom(diabetes_mellitus,polyuria).
symptom(diabetes_mellitus,polyphagia).
symptom(diabetes_mellitus,weight_loss).
symptom(diabetes_mellitus,blurred_vision).
synonym(polydipsia,excessive_thirst).
synonym(polyuria,excessive_urination).
synonym(polyphagia,excessive_hunger).
% s3: If left untreated, the disease can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and ner
complication(diabetes_mellitus,cardiovascular_disorder).
complication(diabetes_mellitus,eye_disorder).
complication(diabetes_mellitus,kidney_disorder).
complication(diabetes_mellitus,nerve_disorder).
% s4: The major types of diabetes are type 1 and type 2.
type_of(type_1_diabetes,diabetes_mellitus).
type_of(type_2_diabetes,diabetes_mellitus).
% s5: The most common type is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as metformin
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
treats(metformin,type_2_diabetes).
treats(semaglutide,type_2_diabetes).
treats(tirzepatide,type_2_diabetes).
treats(lifestyle_modification,type_2_diabetes).
% s7: Gestational diabetes, a form that sometimes arises during pregnancy, normally resolves shortly after delivery.
type_of(gestational_diabetes,diabetes_mellitus).
arises_during(gestational_diabetes,pregnancy).
resolves_after_delivery(gestational_diabetes) :- not exception_resolves(gestational_diabetes).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
prevents(beta_cell_destruction,insulin_production).
% s9: This condition typically is present from birth or develops early in life.
present_from_birth_or_early_life(type_1_diabetes) :- not exception_early_onset(type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
caused_by(type_2_diabetes,insulin_resistance).
results_in(insulin_resistance,glucose_remaining_in_bloodstream).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
caused_by(diabetes_mellitus,monogenic_diabetes_syndrome).
type_of(neonatal_diabetes,monogenic_diabetes_syndrome).
type_of(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
caused_by(diabetes_mellitus,pancreatitis).
caused_by(diabetes_mellitus,glucocorticoid).
caused_by(diabetes_mellitus,drug_used_after_organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_count(diabetes_mellitus,"200 million",1990).
diagnosed_count(diabetes_mellitus,"828 million",2024).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected are unaware of their condition.
deaths_per_year(diabetes_mellitus,"2 million").
unaware_of_condition(diabetes_mellitus,"more than 50%").
% s14: It affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence_adults(diabetes_mellitus,"1 in 7").
proportion_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers have already risen beyond earlier projections of 783 million adults by 2045.
projected_adults(diabetes_mellitus,"783 million",2045).
% s16: The prevalence of the disease continues to increase, most dramatically in low-middle income nations, where it is now the seventh leading cau
leading_cause_of_death_rank(diabetes_mellitus,"7th",low_middle_income_nations).
% s17: Rates are similar in women and men.
similar_rate_in(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_healthcare_expenditure(diabetes_mellitus,"US$760 billion per year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(diabetes_mellitus,increased_thirst).
symptom(diabetes_mellitus,frequent_urination).
symptom(diabetes_mellitus,extreme_hunger).
symptom(diabetes_mellitus,unexplained_weight_loss).
% s20: Several other non-specific signs and symptoms may also occur, including fatigue, blurred vision, sweet smelling urine/semen and genital itch
symptom(diabetes_mellitus,fatigue).
symptom(diabetes_mellitus,sweet_smelling_urine).
symptom(diabetes_mellitus,genital_itchiness_due_to_candida_infection).
% s21: About half of affected individuals may also be asymptomatic.
asymptomatic_share(diabetes_mellitus,"about 50%").
% s22: Type 1 presents abruptly following a pre-clinical phase, while type 2 has a more insidious onset; patients may remain asymptomatic for many 
onset(type_1_diabetes,abrupt).
onset(type_2_diabetes,insidious).
may_be_asymptomatic_for_years(type_2_diabetes).
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1, but may also occur in type 2 if it has been longstanding o
is_a(diabetic_ketoacidosis,medical_emergency).
most_common_in(diabetic_ketoacidosis,type_1_diabetes).
may_occur_in(diabetic_ketoacidosis,type_2_diabetes).
risk_factor(diabetic_ketoacidosis,longstanding_type_2_diabetes).
risk_factor(diabetic_ketoacidosis,significant_beta_cell_dysfunction).
% s24: Excessive production of ketone bodies leads to signs and symptoms including nausea, vomiting, abdominal pain, the smell of acetone in the br
caused_by(diabetic_ketoacidosis,excessive_ketone_body_production).
symptom(diabetic_ketoacidosis,nausea).
symptom(diabetic_ketoacidosis,vomiting).
symptom(diabetic_ketoacidosis,abdominal_pain).
symptom(diabetic_ketoacidosis,acetone_breath).
symptom(diabetic_ketoacidosis,kussmaul_breathing).
symptom(diabetic_ketoacidosis,decreased_consciousness).
% s25: Hyperosmolar hyperglycemic state is another emergency characterized by dehydration secondary to severe hyperglycemia, with resultant hyperna
is_a(hyperosmolar_hyperglycemic_state,medical_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
caused_by(dehydration,severe_hyperglycemia).
causes(hypernatremia,altered_mental_state).
may_cause(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(insulin_treatment,hypoglycemia).
% s27: An acute presentation can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects including impaired co
symptom(hypoglycemia,sweating).
symptom(hypoglycemia,trembling).
symptom(hypoglycemia,palpitations).
symptom(hypoglycemia,impaired_cognition).
symptom(hypoglycemia,confusion).
symptom(hypoglycemia,seizures).
symptom(hypoglycemia,coma).
symptom(hypoglycemia,death).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
lowers_symptom_threshold(recurrent_hypoglycemia,glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
sign_of(acanthosis_nigricans,insulin_resistance).
symptom(type_2_diabetes,insulin_resistance).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication(diabetes_mellitus,macrovascular_damage).
complication(diabetes_mellitus,microvascular_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
increases_risk(diabetes_mellitus,cardiovascular_disease,"2 times").
cause_of_death_share(coronary_artery_disease,diabetes_mellitus,"about 75%").
% s32: Other macrovascular morbidities include stroke and peripheral artery disease.
complication(diabetes_mellitus,stroke).
complication(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause_of_blindness(diabetic_retinopathy,working_age_adults).
% s35: The eyes can also be affected in other ways, including development of cataract and glaucoma.
complication(diabetes_mellitus,cataract).
complication(diabetes_mellitus,glaucoma).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_eye_exam_frequency(diabetes_mellitus,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
causes(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,"over 50%",united_states).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
symptom(diabetic_neuropathy,sensory_loss).
symptom(diabetic_neuropathy,neuropathic_pain).
symptom(diabetic_neuropathy,autonomic_dysfunction).
symptom(autonomic_dysfunction,postural_hypotension).
symptom(autonomic_dysfunction,diarrhea).
symptom(autonomic_dysfunction,erectile_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
leads_to(loss_of_pain_sensation,diabetic_foot_problem).
most_common_cause_of_non_traumatic_amputation(diabetic_foot_problem,lower_limb).
example_of(ulceration,diabetic_foot_problem).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
possible_causal_link(type_2_diabetes,gallstones).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
increases_risk(diabetes_mellitus,gallstones,"higher").
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
increases_risk(diabetes_mellitus,cognitive_decline,"greater").
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia,"higher").
earlier_diagnosis_increases_risk(diabetes_mellitus,dementia).
% s45: The condition also predisposes to falls in the elderly, especially those treated with insulin.
increases_risk(diabetes_mellitus,falls_in_elderly,"higher").
risk_higher_with(falls_in_elderly,insulin_treatment).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_into_categories(diabetes_mellitus,"6",world_health_organization).
% s48: Diabetes is a more variable disease than once thought, and individuals may have a combination of forms.
may_have_combination_of_forms(diabetes_mellitus).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
proportion_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_in_under_20(type_1_diabetes).
-used_term(juvenile_onset_diabetes).
possible_adult_onset(type_1_diabetes).
% s50: The disease is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency, and
caused_by(type_1_diabetes,loss_of_beta_cells).
causes(loss_of_beta_cells,severe_insulin_deficiency).
classified_as(type_1_diabetes,immune_mediated).
classified_as(type_1_diabetes,idiopathic).
% s51: The majority of cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus insulin deficienc
majority_of_cases(type_1_diabetes,immune_mediated).
caused_by(immune_mediated_type_1_diabetes,t_cell_mediated_autoimmune_attack).
% s52: Patients often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-response to hypoglycemia.
symptom(type_1_diabetes,irregular_blood_sugar).
caused_by(irregular_blood_sugar,very_low_insulin).
caused_by(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
inherited_partly(type_1_diabetes).
risk_gene(type_1_diabetes,hla_genotype).
% s54: In genetically susceptible people, the onset of diabetes can be triggered by one or more environmental factors, such as a viral infection or
triggered_by(diabetes_mellitus,viral_infection).
triggered_by(diabetes_mellitus,diet).
% s55: Several viruses have been implicated, but to date there is no stringent evidence to support this hypothesis in humans.
-evidence_supports(viral_infection,type_1_diabetes_trigger).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
genes_under_research(diabetes_mellitus).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.)
contributes_to_genetic_risk(environmental_response_genes,diabetes_mellitus).
% s59: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and these rates can give insight into the genetic component o
tested_in(diabetes_mellitus,monozygotic_twins).
tested_in(diabetes_mellitus,dizygotic_twins).
% s60: In type 1 diabetes, the chance of monozygotic twins both developing the disease was greater than the risk for dizygotic twins.
higher_concordance(type_1_diabetes,monozygotic_twins,dizygotic_twins).
% s61: However, the rate of any siblings contracting the disease was much greater with type 2 diabetes.
higher_sibling_rate(type_2_diabetes).
% s62: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
has_factor(type_2_diabetes,environmental_factor).
has_factor(type_1_diabetes,genetic_factor).
% s63: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,"50%").
% s64: Thus, it is not fully genetic, but the results from the twin studies point to some inherited risk.
-caused_by(diabetes_mellitus,genetics_only).
inherited_risk(diabetes_mellitus,"some").
% s65: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
can_occur_at_any_age(type_1_diabetes).
diagnosed_in_adulthood(type_1_diabetes,"significant proportion").
% s66: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; it has a slower onset th
diagnostic_term_for(lada,type_1_diabetes_in_adults).
has_slower_onset_than(lada,type_1_diabetes_in_children).
% s67: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
% s68: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada,type_2_diabetes).
misdiagnosis_basis(lada,age).
% s69: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_insulin_production_than(lada,type_1_diabetes).
-sufficient_insulin_production(lada,healthy_blood_sugar).
% s70: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
may_combine_with(type_2_diabetes,reduced_insulin_secretion).
% s71: The defective responsiveness of body tissues to insulin is believed to involve the insulin receptor.
involves(tissue_insulin_unresponsiveness,insulin_receptor).
% s72: However, the specific defects are not known.
-known(specific_defects_of_insulin_unresponsiveness).
% s73: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_due_to_known_defect).
% s74: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
proportion_of_diabetes(type_2_diabetes,"95%").
% s75: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
precedes(prediabetes,type_2_diabetes).
has_component(prediabetes,impaired_fasting_glucose).
has_component(prediabetes,impaired_glucose_tolerance).
% s76: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
slows_or_reverses_progression(lifestyle_changes,prediabetes).
slows_or_reverses_progression(insulin_sensitizing_medication,prediabetes).
slows_or_reverses_progression(medication_reducing_liver_glucose_production,prediabetes).
% s77: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_caused_by(type_2_diabetes,lifestyle_factors).
primarily_caused_by(type_2_diabetes,genetics).
% s78: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor(obesity,type_2_diabetes).
risk_factor(lack_of_physical_activity,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
risk_factor(western_pattern_diet,type_2_diabetes).
risk_factor(stress,type_2_diabetes).
defined_as(obesity,"body mass index greater than 30").
% s79: Excess body fat is associated with 30% of cases in people of Chinese and Japanese descent, 60–80% of cases in those of European and African 
associated_with(excess_body_fat,type_2_diabetes_in_chinese_and_japanese,"30%").
associated_with(excess_body_fat,type_2_diabetes_in_european_and_african,"60-80%").
associated_with(excess_body_fat,type_2_diabetes_in_pima_indians_and_pacific_islanders,"100%").
% s80: Even those who are not obese may have a high waist–hip ratio.
may_have(non_obese_people,high_waist_hip_ratio).
% s81: Dietary factors such as sugar-sweetened drinks are associated with an increased risk.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s82: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases(polyunsaturated_fat,type_2_diabetes).
decreases(monounsaturated_fat,type_2_diabetes).
% s83: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
increases_risk(excessive_white_rice_eating,diabetes_mellitus).
% s84: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes).
risk_increase(adverse_childhood_experiences,type_2_diabetes,"32%").
strongest_effect(neglect,adverse_childhood_experiences).
% s85: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
risk_factor(antipsychotic_medication_side_effects,type_2_diabetes).
risk_factor(ssri_side_effects,type_2_diabetes).
risk_factor(snri_side_effects,type_2_diabetes).
% s86: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
% s87: It occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
occurs_in_pregnancies(gestational_diabetes,"2-10%").
may_resolve_after(gestational_diabetes,delivery).
% s88: It is recommended that all pregnant women get tested starting around 24–28 weeks gestation.
recommended_testing(pregnant_women,"24-28 weeks gestation").
% s89: It is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels that occurs at this
most_often_diagnosed_in(gestational_diabetes,second_or_third_trimester).
caused_by(gestational_diabetes_timing,increased_insulin_antagonist_hormones).
% s90: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
other_diabetes_after_pregnancy(gestational_diabetes,"5-10%").
most_common_other_form(gestational_diabetes,type_2_diabetes).
% s91: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision).
% s92: Management may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
management_includes(gestational_diabetes,dietary_changes).
management_includes(gestational_diabetes,blood_glucose_monitoring).
may_require(gestational_diabetes,insulin).
% s93: Though it may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
can_damage(untreated_gestational_diabetes,fetus_health).
can_damage(untreated_gestational_diabetes,maternal_health).
% s94: Risks to the baby include macrosomia (high birth weight), congenital heart and central nervous system abnormalities, and skeletal muscle mal
risk_to_baby(gestational_diabetes,macrosomia).
risk_to_baby(gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(gestational_diabetes,central_nervous_system_abnormality).
risk_to_baby(gestational_diabetes,skeletal_muscle_malformation).
synonym(macrosomia,high_birth_weight).
% s95: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
may_cause(fetal_hyperinsulinemia,infant_respiratory_distress_syndrome).
may_inhibit(fetal_hyperinsulinemia,fetal_surfactant_production).
% s96: A high blood bilirubin level may result from red blood cell destruction.
may_result_from(high_blood_bilirubin,red_blood_cell_destruction).
% s97: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
may_cause(severe_gestational_diabetes,perinatal_death).
caused_by(perinatal_death,poor_placental_perfusion).
caused_by(poor_placental_perfusion,vascular_impairment).
% s98: Labor induction may be indicated with decreased placental function.
indicated_for(labor_induction,decreased_placental_function).
% s99: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
indicated_for(caesarean_section,marked_fetal_distress).
indicated_for(caesarean_section,macrosomia_injury_risk).
example_of(shoulder_dystocia,macrosomia_injury_risk).
% s100: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_multiplier(gestational_diabetes_history,type_2_diabetes,"10 times").
may_involve(postpartum_screening,dietary_interventions).
may_involve(postpartum_screening,lifestyle_interventions).
may_involve(postpartum_screening,drug_interventions).
% s101: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
caused_by(mody,single_gene_mutation).
causes(single_gene_mutation,defective_insulin_production).
% s102: It is significantly less common than the three main types, constituting 1–2% of all cases.
proportion_of_diabetes(mody,"1-2%").
% s103: The name of this disease refers to early hypotheses as to its nature.
name_refers_to(mody,early_hypotheses).
% s104: Being due to a defective gene, this disease varies in age at presentation and in severity according to the specific gene defect; thus, there
varies_by(mody,age_at_presentation).
varies_by(mody,severity).
subtype_count(mody,"at least 14").
% s105: People with MODY often can control it without using insulin.
controllable_without(mody,insulin).
% s106: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
primarily_related_to(type_5_diabetes,malnutrition).
-caused_by(type_5_diabetes,autoimmune_beta_cell_damage).
% s107: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
% s108: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd10_code(malnutrition_related_diabetes,"E12").
deprecated_by(malnutrition_related_diabetes,who).
deprecation_year(malnutrition_related_diabetes,"1999").
% s109: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
caused_by(receptor_unresponsive_diabetes,tissue_receptors_not_responding_to_insulin).
-differs_by_insulin_level(receptor_unresponsive_diabetes,type_2_diabetes).
very_uncommon(receptor_unresponsive_diabetes).
% s110: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
causes(genetic_mutation,beta_cell_dysfunction).
% s111: Abnormal insulin action may also have been genetically determined in some cases.
may_be_genetically_determined(abnormal_insulin_action).
% s112: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
may_cause(extensive_pancreatic_damage,diabetes_mellitus).
may_cause(chronic_pancreatitis,diabetes_mellitus).
may_cause(cystic_fibrosis,diabetes_mellitus).
% s113: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
causes(excess_insulin_antagonistic_hormones,diabetes_mellitus).
resolves_after(diabetes_mellitus,hormone_excess_removed) :- causes(excess_insulin_antagonistic_hormones,diabetes_mellitus); not exception(resolves_after,excess_insulin_antagonistic_hormones).
% s114: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
impairs(many_drugs,insulin_secretion).
damages(some_toxins,pancreatic_beta_cells).
increases(some_toxins,insulin_resistance).
increases(glucocorticoids,insulin_resistance).
may_provoke(glucocorticoids,steroid_diabetes).
% s115: Yet another form of diabetes that people may develop is double diabetes.
form_of(double_diabetes,diabetes_mellitus).
% s116: This is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 diabetes.
definition(double_diabetes,type_1_diabetic_with_insulin_resistance).
definition(double_diabetes,type_1_diabetic_with_family_history_of_type_2_diabetes).
hallmark(insulin_resistance,type_2_diabetes).
% s117: It was first discovered in 1990 or 1991.
discovered_in(double_diabetes,"1990 or 1991").
% s119: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though this label is a
termed(alzheimers_brain_insulin_resistance,type_3_diabetes).
rejected_by_some(type_3_diabetes).
% s120: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
describes(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s121: Neither of these terms are commonly used in human health care.
-commonly_used_in_human_health_care(type_3_diabetes).
-commonly_used_in_human_health_care(type_4_diabetes).
% s122: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
regulates_glucose_uptake(insulin,liver).
regulates_glucose_uptake(insulin,adipose_tissue).
regulates_glucose_uptake(insulin,muscle).
acts_via(insulin,igf_1) :- tissue(smooth_muscle).
% s123: Therefore, deficiency of insulin or the insensitivity of its receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,diabetes_mellitus).
% s124: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(intestinal_absorption_of_food).
glucose_source(glycogenolysis).
glucose_source(gluconeogenesis).
stored_in(glycogen,liver).
generates(gluconeogenesis,glucose).
% s125: Insulin plays a critical role in regulating glucose levels in the body.
regulates(insulin,glucose_levels).
% s126: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, it can stimulate the transport of glucose into fat and musc
inhibits(insulin,glycogenolysis).
inhibits(insulin,gluconeogenesis).
stimulates(insulin,glucose_transport_into_fat_cells).
stimulates(insulin,glucose_transport_into_muscle_cells).
stimulates(insulin,glycogen_storage).
% s127: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
releases(beta_cell,insulin).
located_in(beta_cell,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
stimulates(rising_blood_glucose,insulin_release).
% s128: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by(insulin,body_cells).
enables(insulin,glucose_absorption_from_blood).
purpose_of_glucose_absorption(fuel).
purpose_of_glucose_absorption(conversion_to_other_molecules).
purpose_of_glucose_absorption(storage).
% s129: Lower glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
causes(low_glucose_level,decreased_insulin_release).
causes(low_glucose_level,glycogen_breakdown_to_glucose).
released_by(insulin,beta_cell).
% s130: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controls(glucagon,glycogen_breakdown_to_glucose).
acts_opposite_to(glucagon,insulin).
is_a(glucagon,hormone).
% s131: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insulin_deficiency,impaired_glucose_absorption).
causes(insulin_resistance,impaired_glucose_absorption).
causes(defective_insulin,impaired_glucose_absorption).
causes(insulin_deficiency,impaired_glucose_storage_in_liver_and_muscle).
causes(insulin_resistance,impaired_glucose_storage_in_liver_and_muscle).
causes(defective_insulin,impaired_glucose_storage_in_liver_and_muscle).
% s132: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
causes(impaired_glucose_absorption,hyperglycemia).
causes(impaired_glucose_absorption,poor_protein_synthesis).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s133: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
causes(prolonged_hyperglycemia,glycosuria).
causes(prolonged_hyperglycemia,renal_reabsorption_threshold_exceeded).
% s134: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
causes(glycosuria,increased_urine_osmotic_pressure).
causes(glycosuria,inhibited_renal_water_reabsorption).
causes(glycosuria,polyuria).
causes(glycosuria,increased_fluid_loss).
% s135: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
causes(lost_blood_volume,dehydration).
causes(lost_blood_volume,polydipsia).
% s136: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
causes(intracellular_glucose_deficiency,polyphagia).
% s137: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
% s138: A positive result, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above methods on a differen
requires_confirmation_by_repeat_test_on_different_day(positive_result).
% s139: It is preferable to measure a fasting glucose level because of the ease of measurement and the considerable time commitment of formal glucos
preferred_over(fasting_glucose_test,glucose_tolerance_test).
duration(glucose_tolerance_test,"2 hours").
-has_prognostic_advantage_over(glucose_tolerance_test,fasting_glucose_test).
% s140: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements_at_or_above_7_0_mmol_per_l,diabetes_mellitus).
% s141: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
diagnostic_for(fasting_glucose_6_1_to_6_9_mmol_per_l,impaired_fasting_glucose).
% s142: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
diagnostic_for(plasma_glucose_7_8_to_11_1_mmol_per_l_two_hours_after_75_g_glucose,impaired_glucose_tolerance).
% s143: Of these two prediabetic states, the latter in particular is a major risk factor for progression to full-blown diabetes mellitus, as well as
risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s144: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
diagnostic_for(ada_fasting_glucose_5_6_to_6_9_mmol_per_l,impaired_fasting_glucose).
% s145: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_predictor_of_risk(glycated_hemoglobin,fasting_glucose,cardiovascular_disease).
better_predictor_of_risk(glycated_hemoglobin,fasting_glucose,death_from_any_cause).
% s146: There is no known specific preventive measure for type 1 diabetes.
-has_preventive_measure(type_1_diabetes).
% s147: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
predicts_onset(islet_autoimmunity,type_1_diabetes).
predicts_onset(multiple_antibodies,type_1_diabetes).
% s148: Type 2 diabetes—which accounts for 85–90% of all cases worldwide—can often be prevented or delayed by maintaining a normal body weight, enga
proportion_of_cases(type_2_diabetes,"85-90%").
prevents(normal_body_weight,type_2_diabetes) :- not exception(prevents(normal_body_weight),type_2_diabetes).
prevents(physical_activity,type_2_diabetes) :- not exception(prevents(physical_activity),type_2_diabetes).
prevents(healthy_diet,type_2_diabetes) :- not exception(prevents(healthy_diet),type_2_diabetes).
% s149: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_over_90_minutes_per_day,diabetes_mellitus,"28%").
% s150: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
prevents(diet_rich_in_whole_grains_and_fiber,diabetes_mellitus).
prevents(good_fats_polyunsaturated,diabetes_mellitus).
% s151: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
prevents(limiting_sugary_beverages,diabetes_mellitus).
prevents(less_red_meat_and_saturated_fat,diabetes_mellitus).
% s152: Tobacco smoking is also associated with an increased risk of diabetes and its complications, so smoking cessation can be an important preven
risk_factor(tobacco_smoking,diabetes_mellitus).
risk_factor(tobacco_smoking,diabetes_complication).
prevents(smoking_cessation,diabetes_mellitus).
% s153: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
risk_factor(excess_weight,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(physical_inactivity,type_2_diabetes).
risk_factor(tobacco_use,type_2_diabetes).
% s154: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
determinant_of(globalization,diabetes_mellitus).
determinant_of(urbanization,diabetes_mellitus).
determinant_of(population_aging,diabetes_mellitus).
determinant_of(health_policy_environment,diabetes_mellitus).
% s155: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
increases(diabetes_comorbidity,medical_expense).
% s156: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
increases_risk(diabetes_mellitus,respiratory_infection).
increases_risk(diabetes_mellitus,urinary_tract_infection).
increases_risk(diabetes_mellitus,skin_infection).
increases_risk(diabetes_mellitus,atherosclerosis).
increases_risk(diabetes_mellitus,hypertension).
increases_risk(diabetes_mellitus,chronic_kidney_disease).
% s157: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
increases_risk(diabetes_mellitus,covid_19).
prevalence(covid_19,diabetes_mellitus,"5.3-35.5%").
% s158: Maintaining adequate glycemic control is the primary goal of diabetes management since it is critical to managing diabetes and preventing or
primary_goal(glycemic_control,diabetes_management).
prevents(glycemic_control,diabetes_complication).
% s159: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
increases_risk(type_1_diabetes,autoimmune_disorder).
% s160: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
prevalence(autoimmune_disorder,type_1_diabetes,"27%").
% s161: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,"2-16%").
% s162: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_management,near_normal_blood_sugar).
goal(diabetes_management,avoid_hypoglycemia).
% s163: This can usually be accomplished with dietary changes, exercise, weight loss, and use of appropriate medications (insulin, oral medications)
treats(dietary_changes,diabetes_mellitus) :- not exception(treats(dietary_changes),diabetes_mellitus).
treats(exercise,diabetes_mellitus) :- not exception(treats(exercise),diabetes_mellitus).
treats(weight_loss,diabetes_mellitus) :- not exception(treats(weight_loss),diabetes_mellitus).
treats(insulin,diabetes_mellitus) :- not exception(treats(insulin),diabetes_mellitus).
treats(oral_medication,diabetes_mellitus) :- not exception(treats(oral_medication),diabetes_mellitus).
% s164: Learning about the disease and actively participating in the treatment is important, since complications are far less common and less severe
reduces(well_managed_blood_sugar,diabetes_complication).
% s165: The goal of treatment is an HbA1C level below 7%.
treatment_goal(hba1c,"below 7%").
% s166: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
accelerates_effects_of(other_health_problem,diabetes_mellitus).
% s167: These include smoking, high blood pressure, metabolic syndrome, obesity, and lack of regular exercise.
accelerates_effects_of(smoking,diabetes_mellitus).
accelerates_effects_of(high_blood_pressure,diabetes_mellitus).
accelerates_effects_of(metabolic_syndrome,diabetes_mellitus).
accelerates_effects_of(obesity,diabetes_mellitus).
accelerates_effects_of(lack_of_regular_exercise,diabetes_mellitus).
% s168: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
prevents(specialized_footwear,diabetic_foot_ulcer).
% s169: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,"annually").
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s170: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
-has_sufficient_evidence(type_2_diabetes_self_management_in_severe_mental_illness).
% s171: People with diabetes can benefit from education about the disease and treatment, dietary changes, and exercise, with the goal of keeping bot
benefits(education,diabetes_mellitus).
benefits(dietary_changes,diabetes_mellitus).
benefits(exercise,diabetes_mellitus).
% s172: In addition, given the associated higher risks of cardiovascular disease, lifestyle modifications are recommended to control blood pressure.
recommended_for(lifestyle_modification,blood_pressure_control).
% s173: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
prevents(weight_loss,progression_prediabetes_to_type_2_diabetes).
reduces_risk(weight_loss,cardiovascular_disease).
causes(weight_loss,partial_remission_of_diabetes_mellitus).
% s174: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_mellitus).
% s175: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended, although evidence does
recommended_for(mediterranean_diet,diabetes_mellitus).
recommended_for(low_carbohydrate_diet,diabetes_mellitus).
recommended_for(dash_diet,diabetes_mellitus).
-supports_over_others(evidence,healthy_dietary_patterns).
% s176: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
improves(reduced_carbohydrate_intake,glycemia).
viable_for(low_carbohydrate_diet,type_2_diabetes_not_meeting_glycemic_targets).
% s177: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective_for(weight_loss_diet,overweight_type_2_diabetes).
% s178: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
unclear_effect(non_nutritive_sweetener,hba1c).
unclear_effect(non_nutritive_sweetener,body_weight).
unclear_effect(non_nutritive_sweetener,adverse_events).
% s180: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
prevalence(type_2_diabetes,pediatric_diabetes,"33% of new diagnoses").
% s181: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(maternal_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
% s182: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
complication(insulin_resistance,pediatric_type_2_diabetes).
complication(hyperglycemia,pediatric_type_2_diabetes).
complication(polyuria,pediatric_type_2_diabetes).
complication(ketosis,pediatric_type_2_diabetes).
complication(dehydration,pediatric_type_2_diabetes).
% s183: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term disease complications.
prevents(early_recognition_screening_treatment_education,diabetes_complication).
% s184: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_start_age(type_2_diabetes,"10 years").
% s185: Diagnostic criteria include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood glucose above 126 mg per dl in ch
diagnostic_for(plasma_glucose_over_200_mg_per_dl,pediatric_diabetes).
diagnostic_for(fasting_glucose_over_126_mg_per_dl,pediatric_diabetes).
% s186: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
differentiates_by(type_1_diabetes,c_peptide).
differentiates_by(type_1_diabetes,fasting_insulin).
differentiates_by(type_1_diabetes,autoantibodies).
% s187: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments.
initial_treatment(pediatric_type_2_diabetes,healthy_lifestyle).
initial_treatment(pediatric_type_2_diabetes,metformin).
% s188: Lifestyle changes include daily exercise for at least 60 minutes, reduced screen time, and dietary education.
includes(pediatric_lifestyle_change,"daily exercise at least 60 minutes").
includes(pediatric_lifestyle_change,reduced_screen_time).
includes(pediatric_lifestyle_change,dietary_education).
% s189: Metformin at 500 mg per day is used upon diagnosis.
dose_on_diagnosis(metformin,"500 mg per day").
% s190: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
indicated_for(insulin,"blood glucose over 250 mg per dl and hba1c over 8.5%").
% s191: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(pediatric_diabetes_management,family_and_health_care_team_integration).
% s192: A health care team may include a pediatric endocrinologist or physician trained in pediatric diabetes, a diabetes specialist nurse, a regist
care_team_member(pediatric_diabetes_care_team,pediatric_endocrinologist).
care_team_member(pediatric_diabetes_care_team,diabetes_specialist_nurse).
care_team_member(pediatric_diabetes_care_team,registered_dietitian).
care_team_member(pediatric_diabetes_care_team,psychologist).
care_team_member(pediatric_diabetes_care_team,social_worker).
care_team_member(pediatric_diabetes_care_team,child_life_specialist).
% s193: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal(health_care_team_and_family,empower_child_to_make_informed_health_decisions).
% s194: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
acts_by(antidiabetic_medication,lowering_blood_sugar).
% s195: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
reduces(tight_glucose_control,complications_of_diabetes).
reduces(tight_glucose_control,kidney_problems).
reduces(tight_glucose_control,eye_problems).
% s196: There is, however, debate as to whether this is appropriate and cost effective for people later in life in whom the risk of hypoglycemia may
debated_appropriate(tight_glucose_control,older_people_with_diabetes).
increased_risk(older_people_with_diabetes,hypoglycemia).
% s197: There are a number of different classes of anti-diabetic medications.
has_multiple_classes(antidiabetic_medication).
% s198: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus_insulin).
component(basal_bolus_insulin,long_acting_insulin).
component(basal_bolus_insulin,short_acting_insulin).
% s199: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g.
treatment(type_2_diabetes,oral_medication).
% s200: metformin) although some eventually require injectable treatment with insulin or GLP-1 agonists.
example_of(metformin,oral_medication).
treatment(type_2_diabetes,insulin) :- requires_injectable_treatment(type_2_diabetes).
treatment(type_2_diabetes,glp_1_agonist) :- requires_injectable_treatment(type_2_diabetes).
% s201: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that it decreases mortality.
first_line_treatment(metformin,type_2_diabetes).
decreases(metformin,mortality).
% s202: It works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_storage_in_peripheral_tissue).
% s203: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
decreases_blood_sugar(oral_antidiabetic_drugs,type_2_diabetes).
% s204: These include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the intestines (acarbose),
drug_class_mechanism(sulfonylurea,increase_insulin_release).
drug_class_mechanism(acarbose,decrease_intestinal_sugar_absorption).
drug_class_mechanism(dpp_4_inhibitor,inhibit_dpp_4).
example_of(sitagliptin,dpp_4_inhibitor).
drug_class_mechanism(thiazolidinedione,increase_insulin_sensitivity).
drug_class_mechanism(sglt2_inhibitor,increase_urinary_glucose_excretion).
inactivates(dpp_4,glp_1).
inactivates(dpp_4,gip).
% s205: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses_insulin(type_2_diabetes); not exception(long_acting_insulin,type_2_diabetes).
continued_with(oral_medication,insulin_in_type_2_diabetes).
% s206: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
treatment(severe_type_2_diabetes,insulin).
% s207: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
recommended_blood_pressure_target(diabetes_mellitus,"below 140/90 mmHg").
% s208: However, there is only limited evidence regarding what the lower targets should be.
limited_evidence(lower_blood_pressure_targets_in_diabetes).
% s209: A 2016 systematic review found potential harm to treating to targets lower than 140 mmHg, and a subsequent systematic review in 2019 found n
potential_harm(blood_pressure_target_below_140_mmHg,diabetes_mellitus).
-additional_benefit(blood_pressure_lowering_to_130_140_mmHg,diabetes_mellitus).
increases_risk(blood_pressure_lowering_to_130_140_mmHg,adverse_events).
% s210: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommended(renin_angiotensin_system_inhibitor,diabetes_with_albuminuria).
reduces(renin_angiotensin_system_inhibitor,end_stage_renal_disease).
reduces(renin_angiotensin_system_inhibitor,cardiovascular_events).
reduces(renin_angiotensin_system_inhibitor,death).
% s211: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_for_preventing_cardiovascular_disease(ace_inhibitor,arb).
superior_for_preventing_cardiovascular_disease(ace_inhibitor,aliskiren).
% s212: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
similar_effect(ace_inhibitor,arb).
% s213: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-additional_benefit(ace_inhibitor_arb_combination,diabetes_mellitus).
% s214: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_for_cardiovascular_prevention,diabetes_mellitus).
% s215: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended(aspirin,high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s216: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
reasonable(low_dose_aspirin,adults_with_diabetes_at_intermediate_cardiovascular_risk).
cardiovascular_risk_range(intermediate,"5-10% 10-year").
% s217: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
-recommended(aspirin,type_1_diabetes_without_cardiovascular_disease).
-recommended(aspirin,type_2_diabetes_without_cardiovascular_disease).
% s218: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,type_2_diabetes_with_obesity).
% s219: Many are able to maintain normal blood sugar levels with little or no medications following surgery and long-term mortality is decreased.
allows_normal_blood_sugar(weight_loss_surgery,type_2_diabetes).
decreases(weight_loss_surgery,long_term_mortality).
% s220: There is, however, a short-term mortality risk of less than 1% from the surgery.
short_term_mortality_risk(weight_loss_surgery,"less than 1%").
% s221: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs_for_weight_loss_surgery).
% s222: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended(weight_loss_surgery,uncontrolled_weight_and_blood_sugar).
% s223: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
considered_for(pancreas_transplant,type_1_diabetes_with_severe_complications).
% s224: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30% of diabetes patients").
% s225: When DPN is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
treatable_with(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompressions).
% s226: The theory is that DPN predisposes peripheral nerves to compression at anatomical sites of narrowing, and that the majority of DPN symptoms 
predisposes_to(diabetic_peripheral_neuropathy,nerve_compression).
causes(nerve_compression,majority_of_dpn_symptoms).
% s227: The surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improvement), lower rate of ulcerati
associated_with(nerve_decompression_surgery,lower_pain_scores).
associated_with(nerve_decompression_surgery,higher_two_point_discrimination).
associated_with(nerve_decompression_surgery,lower_ulceration_rate).
associated_with(nerve_decompression_surgery,fewer_falls).
associated_with(nerve_decompression_surgery,fewer_amputations).
% s228: In countries using a general practitioner system, such as the United Kingdom, care may take place mainly outside hospitals, with hospital-ba
care_setting(diabetes_mellitus,outside_hospital_in_gp_system_countries).
% s229: In other circumstances, general practitioners and specialists share care in a team approach.
shared_care(general_practitioner,specialist).
% s230: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control_in_type_2_diabetes).
% s231: Home telehealth support can be an effective management technique.
effective(home_telehealth_support,diabetes_management).
% s233: There is no adequate evidence to support effects on cholesterol, blood pressure, behavioral change (such as physical activity levels and die
-evidence_of_effect(technology_education_for_type_2_diabetes,cholesterol).
-evidence_of_effect(technology_education_for_type_2_diabetes,blood_pressure).
-evidence_of_effect(technology_education_for_type_2_diabetes,behavioral_change).
-evidence_of_effect(technology_education_for_type_2_diabetes,depression).
-evidence_of_effect(technology_education_for_type_2_diabetes,weight).
-evidence_of_effect(technology_education_for_type_2_diabetes,health_related_quality_of_life).
% s234: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
prevalence_count(diabetes_mellitus,"382 million people in 2013").
prevalence_count(diabetes_mellitus,"108 million people in 1980").
% s235: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence_rate(diabetes_mellitus,"8.8% of adults").
prevalence_rate(diabetes_mellitus,"4.7% in 1980").
% s236: Type 2 makes up about 90% of the cases.
proportion_of_cases(type_2_diabetes,"90%").
% s237: Some data indicate rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with higher type
possible_cause_of_male_excess(sex_related_insulin_sensitivity_differences,type_2_diabetes).
possible_cause_of_male_excess(obesity_consequences,type_2_diabetes).
possible_cause_of_male_excess(regional_body_fat_deposition,type_2_diabetes).
possible_cause_of_male_excess(high_blood_pressure,type_2_diabetes).
possible_cause_of_male_excess(tobacco_smoking,type_2_diabetes).
possible_cause_of_male_excess(alcohol_intake,type_2_diabetes).
% s238: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making it the 8th leading cause of death.
deaths_caused_by(diabetes_mellitus,"1.5 million in 2012").
leading_cause_of_death_rank(diabetes_mellitus,"8th").
% s239: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable_to(high_blood_glucose,"2.2 million").
% s241: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
deaths_caused_by(diabetes_mellitus,"4.0 million in 2017").
% s242: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
more_common_in(diabetes_mellitus,more_developed_countries).
more_common_in(type_2_diabetes,more_developed_countries).
% s243: The greatest increase in rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths occur.
greatest_increase_in(diabetes_mellitus,low_and_middle_income_countries).
share_of_diabetic_deaths(low_and_middle_income_countries,"more than 80%").
% s244: The fastest prevalence increase is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2030.
fastest_prevalence_increase(diabetes_mellitus,asia).
fastest_prevalence_increase(diabetes_mellitus,africa).
% s245: The increase in rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly sedentary life
contributes_to_increase(urbanization,diabetes_mellitus).
contributes_to_increase(sedentary_lifestyle,diabetes_mellitus).
contributes_to_increase(less_physically_demanding_work,diabetes_mellitus).
contributes_to_increase(western_style_diet,diabetes_mellitus).
% s246: The global number of diabetes cases might increase by 48% between 2017 and 2045.
projected_increase(diabetes_mellitus,"48% between 2017 and 2045").
% s247: As of 2020, 38% of all US adults had prediabetes.
prevalence_rate(prediabetes,"38% of US adults in 2020").
% s248: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s256: Indian physicians around the sixth century CE identified the disease and classified it as madhumeha or "honey urine", noting the urine would
identified_by(diabetes_mellitus,indian_physicians).
identification_period(diabetes_mellitus,"6th century CE").
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,"honey urine").
observed_feature(diabetes_mellitus,urine_attracts_ants).
% s257: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
symptom(diabetes_mellitus,sweet_urine).
% s258: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-symptom(diabetes_mellitus,salty_urine).
% s262: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
described_by(diabetes_mellitus,aretaeus_of_cappadocia).
description_period(aretaeus_of_cappadocia,"2nd or early 3rd century CE").
% s263: He described the symptoms and the course of the disease, which he attributed to moisture and coldness, reflecting his beliefs in the "Pneuma
attributed_cause(diabetes_mellitus,moisture_and_coldness,aretaeus_of_cappadocia).
% s264: He hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakebite, which also prov
correlated_with(diabetes_mellitus,other_diseases).
differential_diagnosis(diabetes_mellitus,snakebite).
symptom(snakebite,excessive_thirst).
% s266: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_type(diabetes_type_associated_with_youth,sushruta_and_charaka).
identified_as_separate_type(diabetes_type_associated_with_overweight,sushruta_and_charaka).
associated_with(diabetes_type_associated_with_youth,youth).
associated_with(diabetes_type_associated_with_overweight,overweight).
% s267: Effective treatment was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Best isolated an
isolated_and_purified(insulin,frederick_banting_and_charles_best,"1921-1922").
-effective_treatment_available(diabetes_mellitus,"before early 20th century").
% s268: This was followed by the development of the long-acting insulin NPH in the 1940s.
long_acting_insulin(nph).
developed_in(nph,"1940s").
% s271: 2nd century CE) used that word, with the intended meaning "excessive discharge of urine", as the name for the disease.
meaning(diabetes,"excessive discharge of urine").
% s275: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
designated_mellitus_by(diabetes_mellitus,thomas_willis).
symptom(diabetes_mellitus,glycosuria).
symptom(diabetes_mellitus,honey_sweet_urine).
-symptom(diabetes_insipidus,honey_sweet_urine).
% s277: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
aimed_to_improve_care(st_vincent_declaration,diabetes_mellitus).
% s278: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
economic_burden(diabetes_mellitus,major).
% s281: Often, the stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choices r
-caused_by(type_2_diabetes,poor_lifestyle_only).
cause(type_2_diabetes,genetics).
cause(type_2_diabetes,social_determinants_of_health).
% s285: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,higher_diabetes_distress).
associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,depression).
associated_with(self_stigma,poorer_provider_patient_interaction).
% s287: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prevalence_trend(diabetes_mellitus,low_and_middle_income_countries,"rose faster than high-income countries 1990-2022").
% s288: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for it, and treatment coverage was lowest in low
-taking_medication(adults_30_plus_with_diabetes,"more than half in 2022").
treatment_coverage_lowest_in(diabetes_mellitus,low_and_middle_income_countries).
% s290: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
undiagnosed_count(diabetes_mellitus,"252 million adults aged 20-79 in 2024").
% s292: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(type_2_diabetes,south_asian_people).
develops_at_normal_bmi(type_2_diabetes,south_asian_people).
% s293: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
risk_factor(type_2_diabetes,high_genetic_risk_insulin_deficiency_and_fat_distribution).
diagnosed_earlier_by(high_genetic_risk_group,"8 years").
diagnosed_at_lower_bmi_by(high_genetic_risk_group,"3 kg/m2").
% s295: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
prevalence_ratio(first_nations_adults_australia,"2.8 times non-indigenous adults").
% s297: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
risk_factor(type_2_diabetes,lower_education).
risk_factor(type_2_diabetes,lower_occupation).
risk_factor(type_2_diabetes,lower_income).
% s301: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with the condition hav
diagnosed_at_younger_age(type_2_diabetes,men).
higher_relative_risk_cardiovascular_disease(type_2_diabetes,women).
% s302: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(diabetes_mellitus,racial_and_ethnic_minorities).
% s303: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults chance is more than 50%.
chance_of_developing(type_2_diabetes,hispanic_latino_adults,"more than 50%").
chance_of_developing(type_2_diabetes,us_adults,"40%").
% s305: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk_factor(diabetes_mellitus,asian_ethnicity).
% s308: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
associated_with(neuropathic_symptoms,unemployment).
% s316: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s317: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s319: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate it from diabetes insipidus.
also_known_as(diabetes_mellitus,sugar_diabetes).
% s320: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
unrelated_disease(diabetes_insipidus,diabetes_mellitus).
mimics(diabetes_insipidus,diabetes_mellitus).
% s321: Diabetes can occur in mammals or reptiles.
can_occur_in(diabetes_mellitus,mammals).
can_occur_in(diabetes_mellitus,reptiles).
% s322: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
-can_occur_in(diabetes_mellitus,birds).
has_high_tolerance_for(birds,elevated_blood_glucose).
% s323: There is some indication that amphibians have the ability to develop diabetes.
possibly_can_occur_in(diabetes_mellitus,amphibians).
% s324: In animals, diabetes is most commonly encountered in dogs and cats.
most_commonly_encountered_in(diabetes_mellitus,dogs).
most_commonly_encountered_in(diabetes_mellitus,cats).
% s325: Middle-aged animals are most commonly affected.
most_commonly_affected(diabetes_mellitus,middle_aged_animals).
% s326: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
more_likely_affected(female_dogs,male_dogs,"twice").
possibly_more_prone(male_cats,female_cats).
% s327: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
can_be_affected(diabetes_mellitus,all_dog_breeds).
can_be_affected(diabetes_mellitus,all_cat_breeds).
particularly_likely_to_develop(miniature_poodle,diabetes_mellitus).
particularly_likely_to_develop(small_dog_breeds,diabetes_mellitus).
% s328: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes).
% s329: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk than other breeds.
higher_risk(burmese,diabetes_mellitus).
higher_risk(russian_blue,diabetes_mellitus).
higher_risk(abyssinian,diabetes_mellitus).
higher_risk(norwegian_forest_cat,diabetes_mellitus).
% s330: Overweight cats are also at higher risk.
higher_risk(overweight_cats,diabetes_mellitus).
% s331: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
symptom(fluid_loss,diabetes_mellitus_in_animals).
symptom(polyuria,diabetes_mellitus_in_animals).
may_have_course(diabetes_mellitus_in_animals,insidious).
% s332: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animals,infections).
% s333: The long-term complications recognized in humans are much rarer in animals.
rarer_in_animals(long_term_complications,diabetes_mellitus).
% s334: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g.
treatment(diabetes_mellitus_in_animals,weight_loss).
treatment(diabetes_mellitus_in_animals,oral_antidiabetics).
treatment(diabetes_mellitus_in_animals,subcutaneous_insulin).
similar_to(animal_diabetes_treatment_principles,human_diabetes_treatment_principles).
% s335: ketoacidosis) are similar to those in humans.
similar_to(animal_emergency_management,human_emergency_management).
emergency(ketoacidosis,diabetes_mellitus).
