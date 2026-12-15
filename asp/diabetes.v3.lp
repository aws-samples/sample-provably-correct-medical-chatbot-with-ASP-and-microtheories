% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
characterized_by(diabetes_mellitus,sustained_high_blood_sugar).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
due_to(diabetes_mellitus,reduced_insulin_production).
due_to(diabetes_mellitus,insulin_resistance).
produced_by(insulin,pancreas).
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
complication(diabetes_mellitus,cardiovascular_disease).
complication(diabetes_mellitus,eye_disease).
complication(diabetes_mellitus,kidney_disease).
complication(diabetes_mellitus,nerve_disease).
% s4: The major types of diabetes are type 1 and type 2.
subtype(type_1_diabetes,diabetes_mellitus).
subtype(type_2_diabetes,diabetes_mellitus).
% s5: The most common type is type 2.
most_common_type(diabetes_mellitus,type_2_diabetes).
% s6: The most common treatment for type 1 is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as metformin
treats(insulin_replacement_therapy,type_1_diabetes).
treats(metformin,type_2_diabetes).
treats(semaglutide,type_2_diabetes).
treats(tirzepatide,type_2_diabetes).
treats(lifestyle_modification,type_2_diabetes).
% s7: Gestational diabetes, a form that sometimes arises during pregnancy, normally resolves shortly after delivery.
subtype(gestational_diabetes,diabetes_mellitus).
occurs_during(gestational_diabetes,pregnancy).
resolves_after(gestational_diabetes,delivery) :- not exception(resolves_after,gestational_diabetes).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_disease).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(type_1_diabetes,insulin_production).
% s9: This condition typically is present from birth or develops early in life.
onset(type_1_diabetes,birth_or_early_life) :- not exception(onset,type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
due_to(type_2_diabetes,insulin_resistance).
causes(insulin_resistance,glucose_remaining_in_bloodstream).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
due_to(diabetes_mellitus,monogenic_diabetes_syndrome).
subtype(neonatal_diabetes,monogenic_diabetes_syndrome).
subtype(maturity_onset_diabetes_of_the_young,monogenic_diabetes_syndrome).
due_to(diabetes_mellitus,pancreatitis).
due_to(diabetes_mellitus,glucocorticoid).
due_to(diabetes_mellitus,organ_transplantation_drug).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
prevalence(diabetes_mellitus,"200 million in 1990").
prevalence(diabetes_mellitus,"828 million in 2024").
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected are unaware of their condition.
deaths_per_year(diabetes_mellitus,"2 million").
unaware_of_condition(diabetes_mellitus,"more than 50%").
% s14: It affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
prevalence_adults(diabetes_mellitus,"1 in 7").
share_of_cases(type_2_diabetes,"more than 95%").
% s15: These numbers have already risen beyond earlier projections of 783 million adults by 2045.
projected_adults(diabetes_mellitus,"783 million by 2045").
% s16: The prevalence of the disease continues to increase, most dramatically in low-middle income nations, where it is now the seventh leading cau
leading_cause_of_death(diabetes_mellitus,"seventh in low-middle income nations").
% s17: Rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_cost(diabetes_mellitus,"US$760 billion per year").
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(diabetes_mellitus,increased_thirst).
symptom(diabetes_mellitus,frequent_urination).
symptom(diabetes_mellitus,extreme_hunger).
symptom(diabetes_mellitus,unexplained_weight_loss).
% s20: Several other non-specific signs and symptoms may also occur, including fatigue, blurred vision, sweet smelling urine/semen and genital itch
symptom(diabetes_mellitus,fatigue).
symptom(diabetes_mellitus,sweet_smelling_urine).
symptom(diabetes_mellitus,genital_itchiness).
due_to(genital_itchiness,candida_infection).
% s21: About half of affected individuals may also be asymptomatic.
asymptomatic_share(diabetes_mellitus,"about 50%").
% s22: Type 1 presents abruptly following a pre-clinical phase, while type 2 has a more insidious onset; patients may remain asymptomatic for many 
onset(type_1_diabetes,abrupt).
onset(type_2_diabetes,insidious).
may_be_asymptomatic(type_2_diabetes,"many years").
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1, but may also occur in type 2 if it has been longstanding o
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes).
occurs_in(diabetic_ketoacidosis,type_2_diabetes) :- longstanding(type_2_diabetes).
occurs_in(diabetic_ketoacidosis,type_2_diabetes) :- significant_beta_cell_dysfunction(type_2_diabetes).
% s24: Excessive production of ketone bodies leads to signs and symptoms including nausea, vomiting, abdominal pain, the smell of acetone in the br
due_to(diabetic_ketoacidosis,excess_ketone_bodies).
symptom(diabetic_ketoacidosis,nausea).
symptom(diabetic_ketoacidosis,vomiting).
symptom(diabetic_ketoacidosis,abdominal_pain).
symptom(diabetic_ketoacidosis,acetone_breath).
symptom(diabetic_ketoacidosis,kussmaul_breathing).
symptom(diabetic_ketoacidosis,decreased_consciousness).
% s25: Hyperosmolar hyperglycemic state is another emergency characterized by dehydration secondary to severe hyperglycemia, with resultant hyperna
is_a(hyperosmolar_hyperglycemic_state,medical_emergency).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
due_to(dehydration,severe_hyperglycemia).
causes(hypernatremia,altered_mental_state).
causes(hypernatremia,coma).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(insulin_treatment,hypoglycemia).
% s27: An acute presentation can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects including impaired co
symptom(hypoglycemia,sweating).
symptom(hypoglycemia,trembling).
symptom(hypoglycemia,palpitations).
symptom(hypoglycemia,impaired_cognition).
symptom(hypoglycemia,confusion).
symptom(hypoglycemia,seizure).
symptom(hypoglycemia,coma).
symptom(hypoglycemia,death).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
lowers_threshold(recurrent_hypoglycemia,glycemic_symptom_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
sign_of(acanthosis_nigricans,insulin_resistance).
symptom(type_2_diabetes,insulin_resistance).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication(diabetes_mellitus,macrovascular_damage).
complication(diabetes_mellitus,microvascular_damage).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_increase(diabetes_mellitus,cardiovascular_disease,"2 times").
share_of_deaths(coronary_artery_disease,"about 75%").
% s32: Other macrovascular morbidities include stroke and peripheral artery disease.
complication(diabetes_mellitus,stroke).
complication(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness_in_working_age).
% s35: The eyes can also be affected in other ways, including development of cataract and glaucoma.
complication(diabetes_mellitus,cataract).
complication(diabetes_mellitus,glaucoma).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_mellitus,optometrist_or_ophthalmologist,"once a year").
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
cause_of(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,"over 50% in United States").
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
symptom(diabetic_neuropathy,sensory_loss).
symptom(diabetic_neuropathy,neuropathic_pain).
symptom(diabetic_neuropathy,autonomic_dysfunction).
symptom(autonomic_dysfunction,postural_hypotension).
symptom(autonomic_dysfunction,diarrhea).
symptom(autonomic_dysfunction,erectile_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes(loss_of_pain_sensation,trauma).
leads_to(trauma,diabetic_foot_problem).
example(diabetic_foot_problem,ulceration).
most_common_cause(diabetic_foot_problem,non_traumatic_lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
possible_causal_link(type_2_diabetes,gallstones).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_mellitus,gallstones).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
higher_risk(diabetes_mellitus,cognitive_decline).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
higher_risk(diabetes_mellitus,dementia).
higher_risk_if_earlier_diagnosis(diabetes_mellitus,dementia).
% s45: The condition also predisposes to falls in the elderly, especially those treated with insulin.
predisposes(diabetes_mellitus,falls_in_elderly).
higher_risk(insulin_treatment,falls_in_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,world_health_organization,"six categories").
% s48: Diabetes is a more variable disease than once thought, and individuals may have a combination of forms.
may_combine_forms(diabetes_mellitus).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
share_of_cases(type_1_diabetes,"5 to 10%").
most_common_type_in(type_1_diabetes,patients_under_20_years).
onset_possible(type_1_diabetes,adulthood).
% s50: The disease is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency, and
characterized_by(type_1_diabetes,beta_cell_loss).
causes(beta_cell_loss,severe_insulin_deficiency).
subtype(immune_mediated_type_1_diabetes,type_1_diabetes).
subtype(idiopathic_type_1_diabetes,type_1_diabetes).
% s51: The majority of cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus insulin deficienc
most_cases(type_1_diabetes,immune_mediated_type_1_diabetes).
due_to(immune_mediated_type_1_diabetes,t_cell_autoimmune_attack).
causes(t_cell_autoimmune_attack,beta_cell_loss).
% s52: Patients often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-response to hypoglycemia.
symptom(type_1_diabetes,irregular_blood_sugar).
due_to(irregular_blood_sugar,very_low_insulin).
due_to(irregular_blood_sugar,impaired_counter_response_to_hypoglycemia).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
inherited_partly(type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of diabetes can be triggered by one or more environmental factors, such as a viral infection or
triggered_by(diabetes_mellitus,viral_infection).
triggered_by(diabetes_mellitus,diet).
% s55: Several viruses have been implicated, but to date there is no stringent evidence to support this hypothesis in humans.
implicated_in(virus,diabetes_mellitus).
lacks_evidence(virus,diabetes_mellitus).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
related_to(diabetes_mellitus,beta_cell_insulin_production_gene_mutation).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.)
related_to(environmental_response_gene,metabolism).
related_to(environmental_response_gene,pregnancy_symptoms).
related_to(environmental_response_gene,autoimmune_disorder_development).
% s58: also contribute to a person's amount of genetic risk for diabetes.
contributes_genetic_risk(environmental_response_gene,diabetes_mellitus).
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
genetic_component(diabetes_mellitus,partial).
evidence_of_inherited_risk(diabetes_mellitus,twin_studies).
% s65: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
can_occur_at_age(type_1_diabetes,any_age).
diagnosed_during(type_1_diabetes,adulthood,"significant proportion").
% s66: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; it has a slower onset th
diagnostic_term_for(lada,type_1_diabetes_in_adults).
subtype(lada,type_1_diabetes).
onset_speed(lada,slower_than_childhood_type_1_diabetes).
% s67: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
% s68: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
frequently_misdiagnosed_as(lada,type_2_diabetes).
misdiagnosis_basis(lada,age).
% s69: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1_diabetes).
insulin_production_sufficient(lada,false).
% s70: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
may_involve(type_2_diabetes,reduced_insulin_secretion).
% s71: The defective responsiveness of body tissues to insulin is believed to involve the insulin receptor.
believed_involved_in(insulin_resistance,insulin_receptor).
% s72: However, the specific defects are not known.
specific_defects_known(insulin_resistance,false).
% s73: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_due_to_known_defect).
% s74: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
most_common_type(type_2_diabetes,diabetes_mellitus).
proportion_of_diabetes(type_2_diabetes,"95%").
% s75: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
precedes(prediabetes,type_2_diabetes).
component_of(impaired_fasting_glucose,prediabetes).
component_of(impaired_glucose_tolerance,prediabetes).
% s76: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
slows_progression(lifestyle_change,prediabetes,type_2_diabetes).
reverses_progression(lifestyle_change,prediabetes,type_2_diabetes).
slows_progression(insulin_sensitizing_drug,prediabetes,type_2_diabetes).
slows_progression(drug_reducing_liver_glucose_production,prediabetes,type_2_diabetes).
% s77: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primary_cause(type_2_diabetes,lifestyle_factors).
primary_cause(type_2_diabetes,genetics).
% s78: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
risk_factor(obesity,type_2_diabetes).
risk_factor(physical_inactivity,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
risk_factor(western_pattern_diet,type_2_diabetes).
risk_factor(stress,type_2_diabetes).
definition(obesity,"body mass index greater than 30").
% s79: Excess body fat is associated with 30% of cases in people of Chinese and Japanese descent, 60–80% of cases in those of European and African 
associated_with_proportion(excess_body_fat,type_2_diabetes,chinese_and_japanese_descent,"30%").
associated_with_proportion(excess_body_fat,type_2_diabetes,european_and_african_descent,"60-80%").
associated_with_proportion(excess_body_fat,type_2_diabetes,pima_indians_and_pacific_islanders,"100%").
% s80: Even those who are not obese may have a high waist–hip ratio.
may_have(non_obese_person,high_waist_hip_ratio).
% s81: Dietary factors such as sugar-sweetened drinks are associated with an increased risk.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s82: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s83: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
may_increase_risk(excessive_white_rice,diabetes_mellitus).
especially_in(excessive_white_rice,chinese_and_japanese_people).
% s84: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes).
risk_increase(adverse_childhood_experiences,type_2_diabetes,"32%").
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s85: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
risk_factor(antipsychotic_medication,type_2_diabetes).
risk_factor(ssri,type_2_diabetes).
risk_factor(snri,type_2_diabetes).
side_effect(antipsychotic_medication,metabolic_abnormality).
side_effect(antipsychotic_medication,dyslipidemia).
side_effect(antipsychotic_medication,weight_gain).
% s86: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
% s87: It occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,"2-10% of pregnancies").
may_resolve_after(gestational_diabetes,delivery).
% s88: It is recommended that all pregnant women get tested starting around 24–28 weeks gestation.
recommended_screening(gestational_diabetes,pregnant_women,"24-28 weeks gestation").
% s89: It is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels that occurs at this
usually_diagnosed_in(gestational_diabetes,second_trimester).
usually_diagnosed_in(gestational_diabetes,third_trimester).
caused_by(gestational_diabetes,increased_insulin_antagonist_hormones).
% s90: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_with_other_diabetes_after_pregnancy(gestational_diabetes,"5-10%").
most_common_subsequent_form(gestational_diabetes,type_2_diabetes).
% s91: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,medical_supervision).
% s92: Management may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
treats(dietary_change,gestational_diabetes).
treats(blood_glucose_monitoring,gestational_diabetes).
treats(insulin,gestational_diabetes).
% s93: Though it may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
can_damage(untreated_gestational_diabetes,fetus).
can_damage(untreated_gestational_diabetes,mother).
% s94: Risks to the baby include macrosomia (high birth weight), congenital heart and central nervous system abnormalities, and skeletal muscle mal
risk_to_baby(gestational_diabetes,macrosomia).
risk_to_baby(gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(gestational_diabetes,central_nervous_system_abnormality).
risk_to_baby(gestational_diabetes,skeletal_muscle_malformation).
synonym(macrosomia,high_birth_weight).
% s95: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
may_inhibit(fetal_hyperinsulinemia,fetal_surfactant_production).
may_cause(fetal_hyperinsulinemia,infant_respiratory_distress_syndrome).
% s96: A high blood bilirubin level may result from red blood cell destruction.
may_cause(red_blood_cell_destruction,high_blood_bilirubin).
% s97: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
may_cause(severe_gestational_diabetes,perinatal_death).
most_common_cause(poor_placental_perfusion,perinatal_death).
caused_by(poor_placental_perfusion,vascular_impairment).
% s98: Labor induction may be indicated with decreased placental function.
indication(labor_induction,decreased_placental_function).
% s99: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
indication(caesarean_section,marked_fetal_distress).
indication(caesarean_section,macrosomia_injury_risk).
example_of(shoulder_dystocia,macrosomia_injury_risk).
% s100: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
relative_risk(type_2_diabetes,history_of_gestational_diabetes,"10 times").
intervention(postpartum_screening,dietary_intervention).
intervention(postpartum_screening,lifestyle_intervention).
intervention(postpartum_screening,drug_intervention).
prevents_or_delays(postpartum_screening,type_2_diabetes).
% s101: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
subtype(mody,diabetes_mellitus).
rare(mody).
inheritance(mody,autosomal_dominant).
caused_by(mody,single_gene_mutation).
causes(single_gene_mutation,defective_insulin_production).
% s102: It is significantly less common than the three main types, constituting 1–2% of all cases.
proportion_of_diabetes(mody,"1-2%").
% s103: The name of this disease refers to early hypotheses as to its nature.
name_refers_to(mody,early_hypotheses).
% s104: Being due to a defective gene, this disease varies in age at presentation and in severity according to the specific gene defect; thus, there
age_at_presentation_varies_with(mody,gene_defect).
severity_varies_with(mody,gene_defect).
number_of_subtypes(mody,"at least 14").
% s105: People with MODY often can control it without using insulin.
controllable_without(mody,insulin) :- not exception(mody,insulin).
% s106: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
primary_cause(type_5_diabetes,malnutrition).
caused_by_autoimmune_damage(type_5_diabetes,false).
% s107: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
develops(type_1_diabetes,ketonuria).
develops(type_1_diabetes,ketosis).
not_develops(type_5_diabetes,ketonuria).
not_develops(type_5_diabetes,ketosis).
% s108: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd10_code(malnutrition_related_diabetes,"E12").
deprecated_by(malnutrition_related_diabetes,who).
deprecation_year(malnutrition_related_diabetes,"1999").
% s109: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
caused_by(receptor_unresponsiveness_diabetes,tissue_receptors_not_responding_to_insulin).
insulin_level(receptor_unresponsiveness_diabetes,normal).
differs_from(receptor_unresponsiveness_diabetes,type_2_diabetes).
very_uncommon(receptor_unresponsiveness_diabetes).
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
resolved(diabetes_mellitus,hormone_excess_removed) :- not exception(diabetes_mellitus,hormone_excess_removed).
% s114: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
impairs_insulin_secretion(drug,diabetes_mellitus).
damages_beta_cells(toxin,diabetes_mellitus).
increases_insulin_resistance(glucocorticoid,diabetes_mellitus).
causes(glucocorticoid,steroid_diabetes).
% s115: Yet another form of diabetes that people may develop is double diabetes.
form_of(double_diabetes,diabetes_mellitus).
% s116: This is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 diabetes.
definition(double_diabetes,type_1_diabetes_with_insulin_resistance).
definition(double_diabetes,type_1_diabetes_with_family_history_of_type_2_diabetes).
hallmark(insulin_resistance,type_2_diabetes).
% s117: It was first discovered in 1990 or 1991.
discovered_year(double_diabetes,"1990 or 1991").
% s119: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though this label is a
termed(alzheimers_insulin_resistance,type_3_diabetes).
cause(alzheimers_disease,brain_insulin_resistance).
% s120: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
describes(type_4_diabetes,age_related_insulin_resistance_in_lean_mice).
% s121: Neither of these terms are commonly used in human health care.
commonly_used_in_human_health_care(type_3_diabetes,false).
commonly_used_in_human_health_care(type_4_diabetes,false).
% s122: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
regulates(insulin,glucose_uptake_from_blood).
principal_hormone_for(insulin,glucose_uptake).
acts_on(insulin,liver).
acts_on(insulin,adipose_tissue).
acts_on(insulin,muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s123: Therefore, deficiency of insulin or the insensitivity of its receptors play a central role in all forms of diabetes mellitus.
plays_central_role_in(insulin_deficiency,diabetes_mellitus).
plays_central_role_in(insulin_receptor_insensitivity,diabetes_mellitus).
% s124: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(intestinal_absorption).
glucose_source(glycogenolysis).
glucose_source(gluconeogenesis).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,generation_of_glucose_from_non_carbohydrate_substrates).
% s125: Insulin plays a critical role in regulating glucose levels in the body.
regulates(insulin,blood_glucose_level).
% s126: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, it can stimulate the transport of glucose into fat and musc
inhibits(insulin,glycogenolysis).
inhibits(insulin,gluconeogenesis).
stimulates(insulin,glucose_transport_into_fat_cells).
stimulates(insulin,glucose_transport_into_muscle_cells).
stimulates(insulin,glycogen_storage).
% s127: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cell).
located_in(beta_cell,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
% s128: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
uses(body_cell,insulin).
absorbs_glucose_from_blood(body_cell,insulin).
insulin_cell_fraction("about two-thirds of the body's cells").
glucose_use(fuel).
glucose_use(conversion_to_other_molecules).
glucose_use(storage).
% s129: Lower glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
causes(low_glucose,decreased_insulin_release).
causes(low_glucose,glycogen_breakdown).
% s130: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controls(glucagon,glycogen_breakdown).
acts_opposite_to(glucagon,insulin).
% s131: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
causes(insufficient_insulin,impaired_glucose_absorption).
causes(insulin_resistance,impaired_glucose_absorption).
causes(defective_insulin,impaired_glucose_absorption).
causes(insufficient_insulin,impaired_glucose_storage).
causes(insulin_resistance,impaired_glucose_storage).
causes(defective_insulin,impaired_glucose_storage).
% s132: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
causes(impaired_glucose_absorption,persistent_hyperglycemia).
causes(impaired_glucose_absorption,poor_protein_synthesis).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s133: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
causes(prolonged_hyperglycemia,glycosuria).
causes(renal_reabsorption_threshold_exceeded,glycosuria).
% s134: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
causes(glycosuria,increased_urine_osmotic_pressure).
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
requires_confirmation(positive_diagnostic_test,repeat_test_on_different_day) :- not unequivocal_hyperglycemia.
% s139: It is preferable to measure a fasting glucose level because of the ease of measurement and the considerable time commitment of formal glucos
preferred_test(fasting_glucose).
duration(glucose_tolerance_test,"2 hours").
has_prognostic_advantage_over_fasting_test(glucose_tolerance_test,false).
% s140: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements,diabetes_mellitus).
threshold(fasting_glucose,"at or above 7.0 mmol/L (126 mg/dL)").
% s141: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
diagnostic_for(fasting_glucose_range,impaired_fasting_glucose).
threshold(impaired_fasting_glucose_who,"6.1 to 6.9 mmol/L (110 to 125 mg/dL)").
% s142: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
diagnostic_for(two_hour_glucose_range,impaired_glucose_tolerance).
threshold(impaired_glucose_tolerance,"7.8 to 11.1 mmol/L (140 to 200 mg/dL) two hours after 75 g oral glucose").
% s143: Of these two prediabetic states, the latter in particular is a major risk factor for progression to full-blown diabetes mellitus, as well as
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s144: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
threshold(impaired_fasting_glucose_ada,"5.6 to 6.9 mmol/L (100 to 125 mg/dL)").
% s145: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_predictor_than(glycated_hemoglobin,fasting_glucose).
predicts_risk_of(glycated_hemoglobin,cardiovascular_disease).
predicts_risk_of(glycated_hemoglobin,all_cause_death).
% s146: There is no known specific preventive measure for type 1 diabetes.
specific_prevention_known(type_1_diabetes,false).
% s147: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
predicts_onset(islet_autoimmunity,type_1_diabetes).
predicts_onset(multiple_antibodies,type_1_diabetes).
% s148: Type 2 diabetes—which accounts for 85–90% of all cases worldwide—can often be prevented or delayed by maintaining a normal body weight, enga
proportion_of_cases(type_2_diabetes,"85-90%").
prevents(normal_body_weight,type_2_diabetes) :- not exception(prevention,type_2_diabetes).
prevents(physical_activity,type_2_diabetes) :- not exception(prevention,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes) :- not exception(prevention,type_2_diabetes).
% s149: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity_over_90_minutes_per_day,diabetes_mellitus,"28%").
% s150: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
prevents(whole_grain_fiber_diet,diabetes_mellitus).
prevents(polyunsaturated_fats,diabetes_mellitus).
% s151: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
prevents(limiting_sugary_beverages,diabetes_mellitus).
prevents(less_red_meat,diabetes_mellitus).
prevents(less_saturated_fat,diabetes_mellitus).
% s152: Tobacco smoking is also associated with an increased risk of diabetes and its complications, so smoking cessation can be an important preven
risk_factor(tobacco_smoking,diabetes_mellitus).
risk_factor(tobacco_smoking,diabetes_complication).
prevents(smoking_cessation,diabetes_mellitus).
% s153: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
% s154: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
determinant_of(globalization,diabetes_mellitus).
determinant_of(urbanization,diabetes_mellitus).
determinant_of(population_aging,diabetes_mellitus).
determinant_of(health_policy_environment,diabetes_mellitus).
% s155: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
affects(comorbidity,medical_expense).
% s156: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
increases_risk(diabetes_mellitus,respiratory_infection).
increases_risk(diabetes_mellitus,urinary_tract_infection).
increases_risk(diabetes_mellitus,skin_infection).
increases_risk(diabetes_mellitus,atherosclerosis).
increases_risk(diabetes_mellitus,hypertension).
increases_risk(diabetes_mellitus,chronic_kidney_disease).
% s157: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
increases_risk(diabetes_mellitus,covid_19).
prevalence(covid_19,diabetes_mellitus,"5.3 to 35.5%").
% s158: Maintaining adequate glycemic control is the primary goal of diabetes management since it is critical to managing diabetes and preventing or
primary_goal(diabetes_management,glycemic_control).
prevents(glycemic_control,diabetes_complication).
% s159: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
increases_risk(type_1_diabetes,autoimmune_disorder).
% s160: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
prevalence(autoimmune_disorder,type_1_diabetes,"27% of 25,000 registry participants").
% s161: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,"2% to 16%").
% s162: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_management,near_normal_blood_glucose).
avoids(diabetes_management,hypoglycemia).
% s163: This can usually be accomplished with dietary changes, exercise, weight loss, and use of appropriate medications (insulin, oral medications)
treats(dietary_changes,diabetes_mellitus) :- not exception(treatment,diabetes_mellitus).
treats(exercise,diabetes_mellitus) :- not exception(treatment,diabetes_mellitus).
treats(weight_loss,diabetes_mellitus) :- not exception(treatment,diabetes_mellitus).
treats(insulin,diabetes_mellitus) :- not exception(treatment,diabetes_mellitus).
treats(oral_medication,diabetes_mellitus) :- not exception(treatment,diabetes_mellitus).
% s164: Learning about the disease and actively participating in the treatment is important, since complications are far less common and less severe
reduces_complications(well_managed_blood_glucose,diabetes_complication).
% s165: The goal of treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,"HbA1C below 7%").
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
recommended_frequency(foot_examination,diabetes_mellitus,"annually").
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s170: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
evidence_insufficient(self_management_intervention,type_2_diabetes_with_severe_mental_illness).
% s171: People with diabetes can benefit from education about the disease and treatment, dietary changes, and exercise, with the goal of keeping bot
benefits_from(diabetes_mellitus,patient_education).
benefits_from(diabetes_mellitus,dietary_changes).
benefits_from(diabetes_mellitus,exercise).
% s172: In addition, given the associated higher risks of cardiovascular disease, lifestyle modifications are recommended to control blood pressure.
recommended_for(lifestyle_modification,blood_pressure_control).
% s173: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
prevents(weight_loss,progression_prediabetes_to_type_2_diabetes).
reduces_risk(weight_loss,cardiovascular_disease,"decreased").
causes(weight_loss,partial_remission_of_diabetes).
% s174: No single dietary pattern is best for all people with diabetes.
best_for_all(dietary_pattern,false).
% s175: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended, although evidence does
recommended_for(mediterranean_diet,diabetes_mellitus).
recommended_for(low_carbohydrate_diet,diabetes_mellitus).
recommended_for(dash_diet,diabetes_mellitus).
evidence_favors_one_diet(false).
% s176: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
improves(reduced_carbohydrate_intake,glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes).
% s177: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective_for(weight_loss_diet,overweight_type_2_diabetes).
% s178: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
unclear_effect(non_nutritive_sweetener,hba1c).
unclear_effect(non_nutritive_sweetener,body_weight).
unclear_effect(non_nutritive_sweetener,adverse_events).
% s179: The studies included were mainly of very low-certainty and did not report on health-related quality of life, diabetes complications, all-cau
certainty_of_evidence(non_nutritive_sweetener_studies,very_low).
% s180: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_common_in(type_1_diabetes,pediatric_diabetes).
proportion_of_new_diagnoses(type_2_diabetes,"33%").
% s181: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(maternal_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
% s182: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
complication_of(insulin_resistance,type_2_diabetes_in_children).
complication_of(hyperglycemia,type_2_diabetes_in_children).
complication_of(polyuria,type_2_diabetes_in_children).
complication_of(ketosis,type_2_diabetes_in_children).
complication_of(dehydration,type_2_diabetes_in_children).
% s183: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term disease complications.
needed_to_prevent(early_recognition,long_term_complication).
needed_to_prevent(screening,long_term_complication).
needed_to_prevent(treatment,long_term_complication).
needed_to_prevent(education,long_term_complication).
% s184: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_start_age(type_2_diabetes,"10 years") :- not exception(screening_age,type_2_diabetes).
% s185: Diagnostic criteria include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood glucose above 126 mg per dl in ch
diagnostic_criterion(type_2_diabetes_in_children,"plasma glucose more than 200 mg/dL").
diagnostic_criterion(type_2_diabetes_in_children,"fasting glucose above 126 mg/dL").
% s186: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
differentiates(fasting_insulin,type_1_diabetes,type_2_diabetes).
differentiates(c_peptide,type_1_diabetes,type_2_diabetes).
differentiates(autoantibodies,type_1_diabetes,type_2_diabetes).
% s187: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments.
initial_treatment(healthy_lifestyle,type_2_diabetes_in_children).
initial_treatment(metformin,type_2_diabetes_in_children).
% s188: Lifestyle changes include daily exercise for at least 60 minutes, reduced screen time, and dietary education.
includes(lifestyle_change,daily_exercise_60_minutes).
includes(lifestyle_change,reduced_screen_time).
includes(lifestyle_change,dietary_education).
% s189: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,"500 mg per day").
% s190: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
treats(insulin,type_2_diabetes_in_children) :- blood_glucose_over("250 mg/dL"); hba1c_over("8.5%").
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
goal_of_care(pediatric_diabetes_care_team,empower_child_informed_health_decisions).
% s194: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
mechanism(antidiabetic_medication,lowering_blood_sugar).
% s195: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
reduces_risk(tight_glucose_control,kidney_problem).
reduces_risk(tight_glucose_control,eye_problem).
complication_of(kidney_problem,diabetes_mellitus).
complication_of(eye_problem,diabetes_mellitus).
% s196: There is, however, debate as to whether this is appropriate and cost effective for people later in life in whom the risk of hypoglycemia may
debated_appropriate(tight_glucose_control,older_adult_with_diabetes).
risk_more_significant_in(hypoglycemia,older_adult_with_diabetes).
% s198: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
regimen(basal_bolus,long_acting_insulin,basal_rate).
regimen(basal_bolus,short_acting_insulin,mealtime).
% s199: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g.
treated_with(type_2_diabetes,oral_medication) :- not exception(oral_medication,type_2_diabetes).
% s200: metformin) although some eventually require injectable treatment with insulin or GLP-1 agonists.
example_of(metformin,oral_medication).
treated_with(type_2_diabetes,insulin) :- requires_injectable(type_2_diabetes).
treated_with(type_2_diabetes,glp_1_agonist) :- requires_injectable(type_2_diabetes).
% s201: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that it decreases mortality.
first_line_treatment(metformin,type_2_diabetes).
decreases(metformin,mortality).
% s202: It works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
mechanism(metformin,decrease_liver_glucose_production).
mechanism(metformin,increase_glucose_storage_in_peripheral_tissue).
% s203: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
treats(oral_medication,type_2_diabetes).
% s204: These include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the intestines (acarbose),
drug_class(sulfonylurea,increase_insulin_release).
drug_class(acarbose,decrease_intestinal_sugar_absorption).
drug_class(sitagliptin,dpp_4_inhibitor).
inhibits(dpp_4_inhibitor,dipeptidyl_peptidase_4).
inactivates(dipeptidyl_peptidase_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
drug_class(thiazolidinedione,increase_insulin_sensitivity).
drug_class(sglt2_inhibitor,increase_urinary_glucose_excretion).
treats(sulfonylurea,type_2_diabetes).
treats(acarbose,type_2_diabetes).
treats(sitagliptin,type_2_diabetes).
treats(thiazolidinedione,type_2_diabetes).
treats(sglt2_inhibitor,type_2_diabetes).
% s205: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses_insulin(type_2_diabetes); not exception(long_acting_insulin,type_2_diabetes).
continued_with(oral_medication,long_acting_insulin).
% s206: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
treated_with(severe_type_2_diabetes,insulin).
% s207: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
recommended_blood_pressure_target(diabetes_mellitus,"below 140/90 mmHg").
% s208: However, there is only limited evidence regarding what the lower targets should be.
evidence_level(lower_blood_pressure_target,limited).
% s209: A 2016 systematic review found potential harm to treating to targets lower than 140 mmHg, and a subsequent systematic review in 2019 found n
finding(systematic_review_2016,"potential harm treating to targets below 140 mmHg").
finding(systematic_review_2019,"no additional benefit lowering blood pressure to 130-140 mmHg").
increases_risk(blood_pressure_lowering_130_140,adverse_event).
% s210: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommended_for(renin_angiotensin_system_inhibitor,diabetes_with_albuminuria).
reduces_risk(renin_angiotensin_system_inhibitor,end_stage_renal_disease).
reduces_risk(renin_angiotensin_system_inhibitor,cardiovascular_event).
reduces_risk(renin_angiotensin_system_inhibitor,death).
% s211: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_for_prevention(ace_inhibitor,arb,cardiovascular_disease).
superior_for_prevention(ace_inhibitor,aliskiren,cardiovascular_disease).
% s212: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
similar_effect(ace_inhibitor,arb,major_cardiovascular_and_renal_outcome).
% s213: There is no evidence that combining ACEIs and ARBs provides additional benefits.
no_additional_benefit(ace_inhibitor_arb_combination).
% s214: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin_for_cardiovascular_prevention,diabetes_mellitus).
% s215: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_for(aspirin,high_cardiovascular_risk).
no_improved_outcome(routine_aspirin,uncomplicated_diabetes).
% s216: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
reasonable_for(low_dose_aspirin,adult_with_diabetes_at_intermediate_cardiovascular_risk).
risk_threshold(intermediate_cardiovascular_risk,"5-10% 10-year risk").
% s217: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,diabetes_without_confirmed_cardiovascular_disease).
% s218: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective_treatment(weight_loss_surgery,obesity_with_type_2_diabetes).
% s219: Many are able to maintain normal blood sugar levels with little or no medications following surgery and long-term mortality is decreased.
outcome(weight_loss_surgery,normal_blood_sugar_with_little_or_no_medication).
decreases(weight_loss_surgery,long_term_mortality).
% s220: There is, however, a short-term mortality risk of less than 1% from the surgery.
short_term_mortality_risk(weight_loss_surgery,"less than 1%").
% s221: The body mass index cutoffs for when surgery is appropriate are not yet clear.
unclear(bmi_cutoff_for_surgery).
% s222: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_for(weight_loss_surgery,uncontrolled_weight_and_blood_sugar).
% s223: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
considered_for(pancreas_transplant,type_1_diabetes_with_severe_complication).
complication_of(end_stage_kidney_disease,type_1_diabetes).
treated_with(end_stage_kidney_disease,kidney_transplantation).
% s224: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,"30% of diabetes patients").
% s225: When DPN is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
treatable_with(diabetic_peripheral_neuropathy_with_nerve_compression,multiple_nerve_decompression).
% s226: The theory is that DPN predisposes peripheral nerves to compression at anatomical sites of narrowing, and that the majority of DPN symptoms 
predisposes_to(diabetic_peripheral_neuropathy,nerve_compression).
cause_of(nerve_compression,majority_of_dpn_symptoms).
% s227: The surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improvement), lower rate of ulcerati
associated_with(nerve_decompression_surgery,lower_pain_score).
associated_with(nerve_decompression_surgery,higher_two_point_discrimination).
associated_with(nerve_decompression_surgery,lower_ulceration_rate).
associated_with(nerve_decompression_surgery,fewer_falls).
associated_with(nerve_decompression_surgery,fewer_amputations).
% s228: In countries using a general practitioner system, such as the United Kingdom, care may take place mainly outside hospitals, with hospital-ba
care_setting(diabetes_mellitus,outside_hospital) :- general_practitioner_system; not complication_or_difficult_control_or_research.
% s229: In other circumstances, general practitioners and specialists share care in a team approach.
shared_care(general_practitioner,specialist).
% s230: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control_type_2_diabetes).
% s231: Home telehealth support can be an effective management technique.
effective_management(home_telehealth_support,diabetes_mellitus).
% s232: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_type_2_diabetes,computer_based_self_management_intervention).
% s233: There is no adequate evidence to support effects on cholesterol, blood pressure, behavioral change (such as physical activity levels and die
no_adequate_evidence(technology_education_type_2_diabetes,cholesterol).
no_adequate_evidence(technology_education_type_2_diabetes,blood_pressure).
no_adequate_evidence(technology_education_type_2_diabetes,behavioral_change).
no_adequate_evidence(technology_education_type_2_diabetes,depression).
no_adequate_evidence(technology_education_type_2_diabetes,weight).
no_adequate_evidence(technology_education_type_2_diabetes,health_related_quality_of_life).
% s234: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
prevalence_count(diabetes_mellitus,"382 million people in 2013").
prevalence_count(diabetes_mellitus,"108 million people in 1980").
% s235: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence_rate(diabetes_mellitus,"8.8% of adults").
prevalence_rate_1980(diabetes_mellitus,"4.7% of adults").
% s236: Type 2 makes up about 90% of the cases.
proportion_of_cases(type_2_diabetes,"90%").
% s237: Some data indicate rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with higher type
risk_factor(high_blood_pressure,type_2_diabetes).
risk_factor(tobacco_smoking,type_2_diabetes).
risk_factor(alcohol_intake,type_2_diabetes).
% s238: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making it the 8th leading cause of death.
cause_of_death(diabetes_mellitus,"1.5 million deaths in 2012").
leading_cause_of_death_rank(diabetes_mellitus,"8th").
% s239: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
attributable_deaths(high_blood_glucose,"2.2 million").
% s240: kidney failure), which often lead to premature death and are often listed as the underlying cause on death certificates rather than diabetes
complication_of(kidney_failure,diabetes_mellitus).
leads_to(kidney_failure,premature_death).
% s241: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
cause_of_death(diabetes_mellitus,"4.0 million deaths in 2017").
% s242: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
more_common_in(diabetes_mellitus,developed_country).
more_common_in(type_2_diabetes,developed_country).
% s243: The greatest increase in rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths occur.
greatest_increase_in(diabetes_mellitus,low_and_middle_income_country).
proportion_of_deaths_in(diabetes_mellitus,low_and_middle_income_country,"more than 80%").
% s244: The fastest prevalence increase is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2030.
fastest_increase_expected_in(diabetes_mellitus,asia).
fastest_increase_expected_in(diabetes_mellitus,africa).
% s245: The increase in rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly sedentary life
risk_factor(sedentary_lifestyle,diabetes_mellitus).
risk_factor(western_style_diet,diabetes_mellitus).
risk_factor(urbanization,diabetes_mellitus).
% s246: The global number of diabetes cases might increase by 48% between 2017 and 2045.
projected_increase(diabetes_mellitus,"48% between 2017 and 2045").
% s247: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,"38% of US adults in 2020").
% s248: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s249: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
described_in(diabetes_mellitus,"Egyptian manuscript c. 1500 BCE").
% s251: The first described cases are believed to have been type 1 diabetes.
believed_first_described_type(type_1_diabetes).
% s252: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
term_first_used(diabetes_mellitus,"230 BCE").
% s253: The disease was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
rare_in(diabetes_mellitus,roman_empire).
% s255: Galen named the disease "diarrhea of the urine" (diarrhea urinosa).
named_by(diarrhea_urinosa,galen).
% s256: Indian physicians around the sixth century CE identified the disease and classified it as madhumeha or "honey urine", noting the urine would
identified_by(diabetes_mellitus,indian_physicians).
classified_as(diabetes_mellitus,madhumeha).
classified_as(diabetes_mellitus,honey_urine).
sign(diabetes_mellitus,urine_attracts_ants).
% s257: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
symptom(diabetes_mellitus,sweet_urine).
% s258: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
explains(united_different_salts,absence_of_salty_taste_in_urine).
% s262: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
described_by(diabetes_mellitus,aretaeus_of_cappadocia).
% s264: He hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakebite, which also prov
differential_diagnosis(diabetes_mellitus,snakebite).
symptom(snakebite,excessive_thirst).
% s266: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
diabetes_type(type_1_diabetes).
diabetes_type(type_2_diabetes).
associated_with(type_1_diabetes,youth).
associated_with(type_2_diabetes,overweight).
% s267: Effective treatment was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Best isolated an
isolated_insulin(frederick_banting,"1921").
isolated_insulin(charles_best,"1921").
treats(insulin,diabetes_mellitus).
% s268: This was followed by the development of the long-acting insulin NPH in the 1940s.
long_acting_insulin(nph_insulin).
treats(nph_insulin,diabetes_mellitus).
% s271: 2nd century CE) used that word, with the intended meaning "excessive discharge of urine", as the name for the disease.
meaning(diabetes,excessive_discharge_of_urine).
% s275: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
symptom(diabetes_mellitus,glycosuria).
symptom(diabetes_mellitus,honey_sweet_urine).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
% s281: Often, the stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choices r
risk_factor(type_2_diabetes,poor_lifestyle).
risk_factor(type_2_diabetes,unhealthy_food_choices).
risk_factor(type_2_diabetes,genetics).
risk_factor(type_2_diabetes,social_determinants_of_health).
% s285: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,diabetes_specific_distress).
associated_with(self_stigma,lower_self_efficacy).
associated_with(self_stigma,depression).
associated_with(self_stigma,poorer_provider_patient_interaction).
% s287: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prevalence_trend(diabetes_mellitus,"faster_rise_1990_2022",low_and_middle_income_countries).
% s288: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for it, and treatment coverage was lowest in low
untreated_proportion(diabetes_mellitus,"more_than_half_of_adults_aged_30_plus_in_2022").
% s290: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
undiagnosed_adults(diabetes_mellitus,"252 million adults aged 20-79 in 2024").
% s292: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
earlier_onset(type_2_diabetes,south_asian_people).
occurs_at_normal_bmi(type_2_diabetes,south_asian_people).
% s293: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
risk_factor(type_2_diabetes,genetic_insulin_deficiency_risk).
risk_factor(type_2_diabetes,genetic_unfavourable_fat_distribution_risk).
% s297: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
risk_factor(type_2_diabetes,lower_education).
risk_factor(type_2_diabetes,lower_occupation).
risk_factor(type_2_diabetes,lower_income).
% s301: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with the condition hav
higher_relative_risk(cardiovascular_disease,women_with_type_2_diabetes).
higher_relative_risk(death,women_with_type_2_diabetes).
% s302: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(diabetes_mellitus,racial_and_ethnic_minorities).
% s303: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults chance is more than 50%.
lifetime_risk(type_2_diabetes,hispanic_latino_adults,"more than 50%").
% s304: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
higher_diagnosis_likelihood(diabetes_mellitus,african_americans).
% s305: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk_factor(diabetes_mellitus,visceral_fat_differences).
onset_at_lower_bmi(diabetes_mellitus,asians).
% s306: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
onset_at_younger_age(diabetes_mellitus,asians).
% s307: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
undiagnosed_proportion(diabetes_mellitus,asian_americans,"1 in 3").
% s308: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
associated_with(neuropathic_symptoms,unemployment).
% s312: Women experience more mental health issues, like eating disorders, associated with diabetes.
associated_with(diabetes_mellitus,eating_disorders).
% s316: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
former_name(type_1_diabetes,childhood_onset_diabetes).
former_name(type_1_diabetes,juvenile_diabetes).
former_name(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s317: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
former_name(type_2_diabetes,adult_onset_diabetes).
former_name(type_2_diabetes,obesity_related_diabetes).
former_name(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s319: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate it from diabetes insipidus.
also_known_as(diabetes_mellitus,sugar_diabetes).
% s320: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
unrelated_disease(diabetes_insipidus).
mimics_symptoms(diabetes_insipidus,diabetes_mellitus).
% s321: Diabetes can occur in mammals or reptiles.
can_occur_in(diabetes_mellitus,mammal).
can_occur_in(diabetes_mellitus,reptile).
% s322: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
not_develops(bird,diabetes_mellitus).
reason_not_develop(bird,diabetes_mellitus,high_tolerance_for_elevated_blood_glucose).
% s323: There is some indication that amphibians have the ability to develop diabetes.
possibly_can_develop(amphibian,diabetes_mellitus).
% s324: In animals, diabetes is most commonly encountered in dogs and cats.
most_commonly_affected(diabetes_mellitus,dog).
most_commonly_affected(diabetes_mellitus,cat).
% s325: Middle-aged animals are most commonly affected.
most_commonly_affected_age(diabetes_mellitus,middle_aged_animal).
% s326: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
relative_risk(female_dog,male_dog,diabetes_mellitus,"2x").
more_prone_according_to_some_sources(male_cat,female_cat,diabetes_mellitus).
% s327: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
may_be_affected(dog,diabetes_mellitus,all_breeds).
may_be_affected(cat,diabetes_mellitus,all_breeds).
particularly_likely_to_develop(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s328: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes_mellitus).
% s329: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk than other breeds.
higher_risk(burmese_cat,diabetes_mellitus).
higher_risk(russian_blue_cat,diabetes_mellitus).
higher_risk(abyssinian_cat,diabetes_mellitus).
higher_risk(norwegian_forest_cat,diabetes_mellitus).
% s330: Overweight cats are also at higher risk.
higher_risk(overweight_cat,diabetes_mellitus).
% s331: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
symptom_in_animal(diabetes_mellitus,fluid_loss).
symptom_in_animal(diabetes_mellitus,polyuria).
course(diabetes_mellitus,insidious).
% s332: Diabetic animals are more prone to infections.
more_prone_to(diabetic_animal,infection).
% s333: The long-term complications recognized in humans are much rarer in animals.
long_term_complication_rarer_in(diabetes_mellitus,animal).
% s334: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g.
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetic).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
% s335: ketoacidosis) are similar to those in humans.
similar_management_in_animals_and_humans(ketoacidosis).
