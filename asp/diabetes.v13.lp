% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease_group,common,most).
characterized_by(diabetes_mellitus,blood_sugar,high_sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
due_to(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
due_to(diabetes_mellitus,cell_response_to_insulin,unresponsive).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(diabetes_complications,health_complications,many).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
administered_by(insulin_replacement_therapy,injection).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
{ manages(lifestyle_modification,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
form_of(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(resolves_after_delivery,shortly).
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
{ causes(genetic_condition,diabetes_mellitus) }.
example_of(neonatal_diabetes,monogenic_diabetes).
example_of(mody,monogenic_diabetes).
example_of(monogenic_diabetes,genetic_condition).
{ causes(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ causes(certain_medication,diabetes_mellitus) }.
{ causes(certain_chemical,diabetes_mellitus) }.
example_of(glucocorticoid,certain_medication).
example_of(post_transplant_drug,certain_medication).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
estimated_cases(diabetes_mellitus,worldwide,200000000,1990).
estimated_cases(diabetes_mellitus,worldwide,828000000,2024).
trend(diagnosed_count,diabetes_mellitus,increased_sharply).
period(trend,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
more_than(unaware_of_condition,50,percent).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,more_than,95,percent).
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
higher_than(diagnosed_count_2024,projection_2045).
projection(diabetes_mellitus,adults,783000000,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
prevalence_trend(diabetes_mellitus,increasing).
trend_magnitude(diabetes_mellitus,low_middle_income_nations,most_dramatic).
rank_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure_per_year(diabetes_healthcare,global,760,billion_usd).
estimated(expenditure_per_year).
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
because_of(genital_itchiness,candida_infection).
non_specific(fatigue).
non_specific(blurred_vision).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_onset,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(diabetes_patient,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(type_2_diabetes,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
causes(ketone_body_production,diabetic_ketoacidosis_signs).
ketone_body_production(diabetic_ketoacidosis,excessive).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
{ symptom(decreased_consciousness,diabetic_ketoacidosis) } :- severe_case(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
leads_to(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
recognized(complication_of(hypoglycemia,insulin_treatment)).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(sweating,hypoglycemia).
symptom(trembling,hypoglycemia).
symptom(palpitations,hypoglycemia).
severity(sweating,mild).
severity(trembling,mild).
severity(palpitations,mild).
{ effect(impaired_cognition,hypoglycemia) }.
{ effect(confusion,hypoglycemia) }.
{ effect(seizures,hypoglycemia) }.
{ effect(coma,hypoglycemia) }.
{ effect(death,hypoglycemia) }.
rarity(death,hypoglycemia,rare).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ -appears_before(mild_symptoms,cognitive_deterioration) } :- lowered(glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
major(long_term_complication,diabetes_mellitus).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(coronary_artery_disease,diabetes_patient,75,percent).
approximate(share_of_deaths).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retina_damage,diabetic_retinopathy).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ complication(cataract,diabetes_mellitus) }.
{ complication(glaucoma,diabetes_mellitus) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,eye_specialist,1,per_year).
example_of(optometrist,eye_specialist).
example_of(ophthalmologist,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,united_states,more_than,50,percent).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(sensory_loss,diabetic_neuropathy).
manifestation(neuropathic_pain,diabetic_neuropathy).
manifestation(autonomic_dysfunction,diabetic_neuropathy).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,lower_limb_amputation).
non_traumatic(lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,extensive_data).
based_on(causal_link_hypothesis,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patient,gallstones).
compared_to(higher_risk,non_diabetic_people).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
higher_risk(diabetes_patient,cognitive_decline).
greater_rate(diabetes_patient,cognitive_decline).
compared_to(greater_risk,non_diabetic_people).
compared_to(greater_rate,non_diabetic_people).
shown_by(greater_risk,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increased_risk(diabetes_mellitus,dementia).
risk_higher_if(dementia,earlier_diagnosis).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
more_so(insulin_treated_patient,falls_in_elderly) :- not -more_so(insulin_treated_patient,falls_in_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
more_variable_than_thought(diabetes_mellitus).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
share_of_cases(type_1_diabetes,diabetes_mellitus,5,10,percent).
most_common_type(type_1_diabetes,patients_under_20).
-used(juvenile_onset_diabetes).
{ adult_onset(type_1_diabetes) }.
reason(-used(juvenile_onset_diabetes),adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subtype(immune_mediated,type_1_diabetes).
subtype(idiopathic,type_1_diabetes).
cause_known(idiopathic,no).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_pattern(type_1_diabetes,irregular_unpredictable) :- not -blood_sugar_pattern(type_1_diabetes,irregular_unpredictable).
due_to(irregular_blood_sugar,insulin,very_low).
due_to(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(P).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-stringent_evidence(viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes,diabetes_mellitus).
narrowed_by(genes,gene_mutation_investigation).
investigates(scientists,gene_mutation).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_gene,genetic_risk).
example_of(metabolism,environmental_response_gene).
example_of(pregnancy_symptoms,environmental_response_gene).
example_of(autoimmune_disorder_development,environmental_response_gene).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rate,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate_type_2,sibling_rate_type_1).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,environmental_factor,type_2_diabetes,large).
indicates(twin_sibling_data,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,monozygotic_twins,50,percent).
approximate(concordance_rate).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
inherited_risk(type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes_in_adults).
onset(lada,slower).
slower_onset_than(lada,type_1_diabetes_in_children).
full_name(lada,latent_autoimmune_diabetes).
full_name_qualifier(lada,of_adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_by(type_1_5_diabetes,some).
reason_for_term(type_1_5_diabetes,lada_onset_slower).
onset_speed(lada,slower).
compared_with(lada,type_1_diabetes_children).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada,type_2_diabetes) :- not -misdiagnosed_as(lada,type_2_diabetes).
basis_of_misdiagnosis(lada,type_2_diabetes,age).
-basis_of_misdiagnosis(lada,type_2_diabetes,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1).
-sufficient(insulin_production,lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion,type_2_diabetes) }.
degree(reduced_insulin_secretion,relatively).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involved(insulin_receptor,tissue_insulin_responsiveness,type_2_diabetes).
responsiveness(body_tissues,insulin,defective).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,tissue_insulin_responsiveness).
specific_defects(insulin_receptor,tissue_insulin_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(D) :- cause_known_defect(D).
classified_separately(known_defect_diabetes).
cause(known_defect_diabetes,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
percentage_of(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
precedes(prediabetes,type_2_diabetes).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ reversed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ slowed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ slowed_by(progression_prediabetes_to_type_2,liver_glucose_reducing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,liver_glucose_reducing_medication) }.
mechanism(insulin_sensitizing_medication,improve_insulin_sensitivity).
mechanism(liver_glucose_reducing_medication,reduce_liver_glucose_production).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primary_cause(type_2_diabetes,lifestyle_factors).
primary_cause(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
defined_as(obesity,body_mass_index_above,30).
example_of(western_pattern_diet,poor_diet).
proportion(lifestyle_factors,important_for_type_2_diabetes,number).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
percentage_cases_with_excess_body_fat(type_2_diabetes,chinese_and_japanese_descent,30,percent).
percentage_cases_with_excess_body_fat_range(type_2_diabetes,european_and_african_descent,60,80,percent).
percentage_cases_with_excess_body_fat(type_2_diabetes,pima_indians,100,percent).
percentage_cases_with_excess_body_fat(type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice,diabetes_mellitus) }.
stronger_effect_in(excessive_white_rice,chinese_people) :- not -stronger_effect_in(excessive_white_rice,chinese_people).
stronger_effect_in(excessive_white_rice,japanese_people) :- not -stronger_effect_in(excessive_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increased_likelihood(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
timing(adverse_childhood_experiences,type_2_diabetes,later_in_life).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_medication_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect(antipsychotic_medication,metabolic_abnormalities).
side_effect(antipsychotic_medication,dyslipidemia).
side_effect(antipsychotic_medication,weight_gain).
side_effect(ssri,metabolic_abnormalities).
side_effect(ssri,dyslipidemia).
side_effect(ssri,weight_gain).
side_effect(snri,metabolic_abnormalities).
side_effect(snri,dyslipidemia).
side_effect(snri,weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
degree(inadequate_insulin_secretion,relatively).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
percentage_range_of(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after(gestational_diabetes,delivery) }.
{ disappears_after(gestational_diabetes,delivery) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_test(pregnant_women,gestational_diabetes).
recommended_test_start_range(pregnant_women,gestational_diabetes,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
because_of(diagnosed_in_late_pregnancy,insulin_antagonist_hormone_increase).
level(insulin_antagonist_hormones,increased).
occurs_in(insulin_antagonist_hormone_increase,second_trimester).
occurs_in(insulin_antagonist_hormone_increase,third_trimester).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
percentage_range_of(gd_women,other_diabetes_postpartum,5,10,percent).
group(gd_women).
history_of(gd_women,gestational_diabetes).
other_form(gd_women,type_2_diabetes) :- not -other_form(gd_women,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision,careful).
duration(medical_supervision,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
proportion(gestational_diabetes_patient,requires_insulin,some).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
definition(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_in(red_blood_cell_destruction,high_blood_bilirubin) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_gestational_diabetes) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
because_of(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed(caesarean_section,fetal_distress) }.
{ performed(caesarean_section,macrosomia_injury_risk) }.
severity(fetal_distress,marked).
risk(macrosomia_injury,increased).
example_of(shoulder_dystocia,macrosomia_injury_risk).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes_progression).
risk_ratio(type_2_diabetes,gd_history_women,10).
group(gd_history_women).
history_of(gd_history_women,gestational_diabetes).
{ involves(postpartum_screening,dietary_intervention) }.
{ involves(postpartum_screening,lifestyle_intervention) }.
{ involves(postpartum_screening,drug_intervention) }.
because(postpartum_interventions,type_2_risk_higher).
used_to(postpartum_interventions,delay_type_2_progression).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rarity(mody,rare).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
because_of(mody,single_gene_mutations).
proportion(mody_mutations,several_genes,several).
causes(single_gene_mutations,defective_insulin_production).
full_name(mody,maturity_onset_diabetes).
full_name_qualifier(mody,of_the_young).
proportion(mody,rarity,rare).
cause(mody,single_gene_mutation).
proportion(mody_mutations,causing_insulin_defects,several).
effect(single_gene_mutation,insulin_production,defective).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types).
percentage_range_of(mody,diabetes_cases,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
because_of(mody,defective_gene).
varies_with(mody,age_at_presentation,specific_gene_defect).
varies_with(mody,severity,specific_gene_defect).
subtypes_at_least(mody,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without(mody,insulin) :- not -controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
develops(type_1_diabetes_patient,ketosis).
develops(type_1_diabetes_patient,ketonuria).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_entity(malnutrition_related_diabetes_mellitus,e12).
icd_10_year(1992).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
taxonomy_introduced_year(current_taxonomy,1999).
deprecated_at_year(malnutrition_related_diabetes_mellitus,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
normal(insulin_levels,receptor_nonresponse_diabetes).
distinguishes(normal_insulin_levels,receptor_nonresponse_diabetes,type_2_diabetes).
rarity(receptor_nonresponse_diabetes,very_uncommon).
proportion(diabetes_cases,receptor_nonresponse,some).
cause(receptor_nonresponse,tissue_receptors_not_responding).
insulin_level(receptor_nonresponse,normal).
separates_from(normal_insulin_levels,type_2_diabetes).
proportion(receptor_nonresponse_form,commonness,very_uncommon).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,beta_cell_function_defects) }.
type_of(genetic_mutations,autosomal).
type_of(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreas_damage).
example_of(cystic_fibrosis,extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonist_hormones,diabetes_mellitus) }.
resolved_when(diabetes_mellitus,hormone_excess_removed) :- not -resolved_when(diabetes_mellitus,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
{ increases_insulin_resistance(glucocorticoids) }.
{ provokes(glucocorticoids,steroid_diabetes) }.
increases_insulin_resistance(other_toxins).
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
hallmark(insulin_resistance,type_2_diabetes).
definition(double_diabetes,type_1_insulin_resistant).
definition(double_diabetes,type_1_family_history_t2).
history_of(type_1_family_history_t2,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
caused_by(brain_insulin_resistance,alzheimers_disease).
proportion(researchers,use_term_type_3_diabetes,some).
proportion(researchers,reject_term_type_3_diabetes,some).
termed(brain_insulin_resistance,type_3_diabetes).
cause(brain_insulin_resistance,alzheimers_disease).
proportion(researchers,term_brain_insulin_resistance,some).
rejected_by(type_3_diabetes,some_researchers).
reason_for_rejection(type_3_diabetes,confusion_with_type_3).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance).
subject(type_4_diabetes,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone(insulin,glucose_uptake_regulation).
regulates_uptake(insulin,glucose,liver).
regulates_uptake(insulin,glucose,adipose_tissue).
regulates_uptake(insulin,glucose,muscle).
-regulates_uptake_via_insulin(smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
direction(glucose_uptake,blood_to_cells).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
because(central_role,insulin_regulates_glucose_uptake).
central_role(insulin_deficiency,diabetes_mellitus_forms).
central_role(receptor_insensitivity,diabetes_mellitus_forms).
scope(diabetes_mellitus_forms,all).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
source_of_glucose(body,intestinal_absorption_of_food).
source_of_glucose(body,glycogenolysis).
source_of_glucose(body,gluconeogenesis).
definition(glycogenolysis,breakdown_of_glycogen).
storage_form(glycogen,glucose).
found_in(glycogen,liver).
number_of_sources(glucose,3).
main_source(body,glucose,intestinal_absorption).
main_source(body,glucose,glycogenolysis).
main_source(body,glucose,gluconeogenesis).
definition(glycogenolysis,glycogen_breakdown).
definition(gluconeogenesis,glucose_generation).
substrate(gluconeogenesis,non_carbohydrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
role(insulin,regulating_glucose_levels,critical).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogenolysis) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ inhibits(insulin,glycogen_breakdown) }.
{ stimulates(insulin,glucose_transport_fat) }.
{ stimulates(insulin,glucose_transport_muscle) }.
{ stimulates(insulin,glycogen_storage) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
response_to(insulin_release,rising_blood_glucose).
follows(rising_blood_glucose,eating) :- not -follows(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_for(glucose_absorbed,fuel).
used_for(glucose_absorbed,conversion_to_other_molecules).
used_for(glucose_absorbed,storage).
ratio(body_cells,insulin_glucose_users,2,3).
used_to(insulin,absorb_glucose_from_blood).
used_to(insulin,fuel_use).
used_to(insulin,molecule_conversion).
used_to(insulin,glucose_storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
decreases(lower_blood_glucose,insulin_release,beta_cells).
causes(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controls(glucagon,glycogen_breakdown).
hormone(glucagon).
opposite_action(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
not_absorbed_properly(glucose,body_cells) :- insufficient_amount(insulin).
not_absorbed_properly(glucose,body_cells) :- poor_response(cells,insulin).
not_absorbed_properly(glucose,body_cells) :- defective(insulin).
not_stored_appropriately(glucose,liver_and_muscles) :- insufficient_amount(insulin).
not_stored_appropriately(glucose,liver_and_muscles) :- poor_response(cells,insulin).
not_stored_appropriately(glucose,liver_and_muscles) :- defective(insulin).
synonym(poor_response(cells,insulin),insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insulin_deficiency,blood_glucose,persistently_high).
net_effect(insulin_deficiency,protein_synthesis,poor).
net_effect(insulin_deficiency,metabolic_derangements,other).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
cannot_absorb_all(kidneys,glucose) :- blood_glucose(too_high,long_time).
reached(kidneys,reabsorption_threshold) :- blood_glucose(too_high,long_time).
passed_out(extra_glucose,urine) :- blood_glucose(too_high,long_time).
name_of(glycosuria,glucose_in_urine).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_urinary_glucose,urine_osmotic_pressure).
inhibits(extra_urinary_glucose,water_reabsorption).
results_in(extra_urinary_glucose,polyuria).
results_in(extra_urinary_glucose,fluid_loss_increase).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,body_cell_water,osmotically).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
intake(food,excessive) :- polyphagia.
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_confirm(positive_result,repeat_test_different_day) :- -unequivocal_hyperglycemia.
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable(fasting_glucose,diagnosing_diabetes_mellitus).
preferable_because(fasting_glucose,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_test).
preferable(fasting_glucose_test,diagnosing_diabetes_mellitus).
preferable_because(fasting_glucose_test,easy_to_measure).
time_commitment(glucose_tolerance_test,considerable).
preferable_because(fasting_glucose_test,time_commitment_of_gtt).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(two_fasting_glucose_measurements,diabetes_mellitus).
fasting_glucose_at_or_above(diabetes_mellitus,7,mmol_per_l).
fasting_glucose_at_or_above(diabetes_mellitus,126,mg_per_dl).
measurements_required(fasting_glucose,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose_range(who,6,9,"6.1","6.9",mmol_per_l).
fasting_glucose_range(impaired_fasting_glucose,"6.1","6.9",mmol_per_l,who).
fasting_glucose_range(impaired_fasting_glucose,110,125,mg_per_dl,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
plasma_glucose_at_or_above(impaired_glucose_tolerance,"7.8",mmol_per_l).
plasma_glucose_at_or_above(impaired_glucose_tolerance,140,mg_per_dl).
plasma_glucose_not_over(impaired_glucose_tolerance,"11.1",mmol_per_l).
plasma_glucose_not_over(impaired_glucose_tolerance,200,mg_per_dl).
measured_after(impaired_glucose_tolerance,2,hours).
glucose_load(impaired_glucose_tolerance,75,grams).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
fasting_glucose_range(impaired_fasting_glucose,"5.6","6.9",mmol_per_l,ada).
fasting_glucose_range(impaired_fasting_glucose,100,125,mg_per_dl,ada).
uses_since_year(ada,2003).
differs_slightly(ada_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,cardiovascular_disease_risk).
better_than(glycated_hemoglobin,fasting_glucose,all_cause_death_risk).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes) }.
{ predictor(multiple_antibodies,type_1_diabetes) }.
strength(predictor,strong).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
percent_range(type_2_diabetes,all_diabetes_cases,85,90).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity,diabetes_mellitus,28,percent).
activity_level(physical_activity,high).
minutes_per_day_above(physical_activity,90).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_prevention(diet_rich_in_fiber,diabetes_mellitus).
effective_prevention(good_fats,diabetes_mellitus).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
effective_prevention(choosing_good_fats,diabetes_mellitus).
example_of(polyunsaturated_fat,good_fats).
found_in(polyunsaturated_fat,nuts).
found_in(polyunsaturated_fat,vegetable_oils).
found_in(polyunsaturated_fat,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
increased_risk(tobacco_smoking,diabetes_mellitus).
increased_risk(tobacco_smoking,diabetes_complications).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,increased_risk_from_smoking).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar(modifiable_risk_factors,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(diabetes_determinants,reflect_social_change_forces).
driving_force(globalization,social_economic_cultural_change).
driving_force(urbanization,social_economic_cultural_change).
driving_force(population_aging,social_economic_cultural_change).
driving_force(health_policy_environment,social_economic_cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(comorbidities,medical_expenses,significant).
impact(comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(diabetes_patients,more_likely,respiratory_infection).
demonstrated(diabetes_patients,more_likely,urinary_tract_infection).
demonstrated(diabetes_patients,more_likely,skin_infection).
demonstrated(diabetes_patients,more_likely,atherosclerosis).
demonstrated(diabetes_patients,more_likely,hypertension).
demonstrated(diabetes_patients,more_likely,chronic_kidney_disease).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
prevalence_range(diabetes_patients,covid_19,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,glycemic_control).
recommended_because(glycemic_control,critical_to_managing_diabetes).
prevents_or_postpones(glycemic_control,diabetes_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes_patients,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes,autoimmune_disorders,27,percent).
registry_participants(type_1_diabetes,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(type_1_diabetes_patients,celiac_disease,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
avoids(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(blood_sugar_near_normal,dietary_changes) :- not -accomplished_with(blood_sugar_near_normal,dietary_changes).
accomplished_with(blood_sugar_near_normal,exercise) :- not -accomplished_with(blood_sugar_near_normal,exercise).
accomplished_with(blood_sugar_near_normal,weight_loss) :- not -accomplished_with(blood_sugar_near_normal,weight_loss).
accomplished_with(blood_sugar_near_normal,appropriate_medications) :- not -accomplished_with(blood_sugar_near_normal,appropriate_medications).
medication(insulin).
medication(oral_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(diabetes_education,diabetes_treatment).
important(active_participation,diabetes_treatment).
frequency(complications,well_managed_patients,far_less_common).
severity(complications,well_managed_patients,less_severe).
important(diabetes_education).
important(participation_in_treatment).
important_because(diabetes_education,well_managed_blood_sugar).
frequency(complications,less_common,well_managed_blood_sugar).
severity(complications,less_severe,well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c_below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems).
{ accelerates(other_health_problems,diabetes_negative_effects) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,diabetes_negative_effects) }.
{ accelerates(high_blood_pressure,diabetes_negative_effects) }.
{ accelerates(metabolic_syndrome,diabetes_negative_effects) }.
{ accelerates(obesity,diabetes_negative_effects) }.
{ accelerates(lack_of_exercise,diabetes_negative_effects) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
mechanism(specialized_footwear,relieves_foot_pressure).
used_to(specialized_footwear,reduce_foot_ulcer_risk).
used_to(specialized_footwear,relieve_foot_pressure).
used_for(specialized_footwear,diabetic_foot_ulcer) :- not -used_for(specialized_footwear,diabetic_foot_ulcer).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
evidence(self_management_interventions,severe_mental_illness_type_2,poorly_explored).
evidence_sufficiency(self_management_interventions,severe_mental_illness,insufficient).
unknown_whether_similar(self_management_interventions,severe_mental_illness,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
{ benefits_from(people_with_diabetes,diabetes_education) }.
{ benefits_from(people_with_diabetes,dietary_changes) }.
{ benefits_from(people_with_diabetes,exercise) }.
goal(diabetes_education,glucose_within_bounds).
goal(dietary_changes,glucose_within_bounds).
goal(exercise,glucose_within_bounds).
applies_to(glucose_within_bounds,short_term_glucose).
applies_to(glucose_within_bounds,long_term_glucose).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ prevents_progression(weight_loss,prediabetes,type_2_diabetes) }.
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
recommended_for(mediterranean_diet,people_with_diabetes) :- not -recommended_for(mediterranean_diet,people_with_diabetes).
recommended_for(low_carbohydrate_diet,people_with_diabetes) :- not -recommended_for(low_carbohydrate_diet,people_with_diabetes).
recommended_for(dash_diet,people_with_diabetes) :- not -recommended_for(dash_diet,people_with_diabetes).
example_of(mediterranean_diet,healthy_dietary_pattern).
example_of(low_carbohydrate_diet,healthy_dietary_pattern).
example_of(dash_diet,healthy_dietary_pattern).
-supports(evidence,preferred_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
viable_approach(low_carbohydrate_diet,type_2_diabetes_patients) :- cannot_meet(glycemic_targets).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patients) :- cannot_meet(glycemic_targets).
viable_approach(low_carbohydrate_diet,type_2_diabetes_patients) :- priority(reducing_antiglycemic_medications).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patients) :- priority(reducing_antiglycemic_medications).
states(ada,carbohydrate_reduction_evidence).
evidence_level(reducing_carbohydrate_intake,most,improving_glycemia).
applies_to(reducing_carbohydrate_intake,individuals_with_diabetes).
viable_approach(low_carbohydrate_diet,type_2_diabetes_patient).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patient).
condition_for(cannot_meet_glycemic_targets,viable_approach).
condition_for(reducing_medications_priority,viable_approach).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_patients).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
nutritive_low_calorie_sweetener(tagatose).
results(cochrane_review_2020,hba1c,unclear).
results(cochrane_review_2020,body_weight,unclear).
results(cochrane_review_2020,adverse_events,unclear).
year(cochrane_review_2020,2020).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,quality_of_life).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,type_2_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
share_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(type_2_diabetes,ethnicity).
risk_factor(type_2_diabetes,family_history).
risk_factor(type_2_diabetes,sedentary_lifestyle).
risk_factor(type_2_diabetes,unhealthy_diet).
risk_factor(type_2_diabetes,maternal_gestational_diabetes).
risk_factor(type_2_diabetes,female_gender).
risk_factor(type_2_diabetes,obesity).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk(children_with_type_2_diabetes,complications).
complication(children_with_type_2_diabetes,insulin_resistance).
complication(children_with_type_2_diabetes,hyperglycemia).
complication(children_with_type_2_diabetes,polyuria).
complication(children_with_type_2_diabetes,ketosis).
complication(children_with_type_2_diabetes,dehydration).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_complications,diabetic_children).
needed_to_prevent(screening,long_term_complications,diabetic_children).
needed_to_prevent(treatment,long_term_complications,diabetic_children).
needed_to_prevent(education,long_term_complications,diabetic_children).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,10,years) :- obese_children; not -screening_starts(type_2_diabetes,10,years).
screening_starts(type_2_diabetes,10,years) :- children_with_risk_factors_at_least(2); not -screening_starts(type_2_diabetes,10,years).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes_children,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes_children,fasting_glucose_above,126,mg_per_dl).
condition(fasting_criterion,overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_insulin_assessment,type_1_from_type_2) }.
{ differentiates(c_peptide_assessment,type_1_from_type_2) }.
{ differentiates(autoantibody_determination,type_1_from_type_2) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(healthy_lifestyle,children_with_type_2_diabetes).
recommended_initial_treatment(metformin,children_with_type_2_diabetes).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(lifestyle_changes_children,daily_exercise).
duration_at_least(daily_exercise,60,minutes).
includes(lifestyle_changes_children,reduced_screen_time).
includes(lifestyle_changes_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg_per_day).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose_above(children,250,mg_per_dl); hba1c_above(children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(child_diabetes_management,family_integration).
requires(child_diabetes_management,health_care_team_integration).
required_property(child_diabetes_management,committed_and_continuous).
used_to(child_diabetes_management,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(child_diabetes_team,pediatric_endocrinologist) }.
{ team_member(child_diabetes_team,diabetes_specialist_nurse) }.
{ team_member(child_diabetes_team,registered_dietitian) }.
{ team_member(child_diabetes_team,psychologist) }.
{ team_member(child_diabetes_team,social_worker) }.
{ team_member(child_diabetes_team,child_life_specialist) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal(health_care_team,empower(child)).
goal(child_family,empower(child)).
empower_to(child,make_informed_decisions).
decisions_about(informed_decisions,health_promoting_lifestyle_choices).
goal_of(health_care_team,empower_child).
goal_of(child_family,empower_child).
decisions_for(make_informed_decisions,health_promoting_lifestyle).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lower_blood_sugar,most).
mechanism(diabetes_medication,lower_blood_sugar,different).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control,fewer_complications,broad).
definition(tight_glucose_control,glucose_in_blood,within_normal_range).
fewer_complications(P,kidney_problems) :- diabetes_patient(P); tight_glucose_control(P).
fewer_complications(P,eye_problems) :- diabetes_patient(P); tight_glucose_control(P).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,later_life_diabetes).
debate(tight_glucose_control,cost_effective,later_life_diabetes).
{ risk(later_life_diabetes,hypoglycemia,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideally_regimen(type_1_diabetes,basal_bolus).
most_closely_matches(basal_bolus,normal_insulin_release).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable,some).
requires_injectable(type_2_diabetes_patient,insulin).
requires_injectable(type_2_diabetes_patient,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,evidence_decreases_mortality).
decreases(metformin,mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
proportion(other_drug_groups,several,several).
mainly(other_drug_groups,oral_medication).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
includes(other_drug_groups,sulfonylurea).
mechanism(sulfonylurea,increase_insulin_release).
includes(other_drug_groups,acarbose).
mechanism(acarbose,decrease_sugar_absorption_intestine).
includes(other_drug_groups,sitagliptin).
mechanism(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
includes(other_drug_groups,thiazolidinedione).
mechanism(thiazolidinedione,increase_insulin_sensitivity).
includes(other_drug_groups,sglt2_inhibitor).
mechanism(sglt2_inhibitor,increase_urine_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(long_acting_insulin,oral_medication).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,some).
dose_change(insulin,increased_gradually,until_glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus,serious).
proportion(international_guidelines,recommend_bp_target_below_140_90,many).
recommended_bp_target_below(diabetes_patient,140,90,mmhg).
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence(lower_bp_targets,diabetes_patient,limited).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
range_bp(systematic_review_2019,130,140,mmhg).
increased_risk(bp_lowering_130_to_140,adverse_events).
found_in_year(systematic_review,2016,potential_harm).
target_of(potential_harm,blood_pressure_below,140,mmhg).
found_in_year(systematic_review,2019,no_additional_benefit).
blood_pressure_range(no_additional_benefit,130,140,mmhg).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada,renin_angiotensin_inhibitor,diabetes_albuminuria_patient,2015).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
used_to(renin_angiotensin_inhibitor,reduce_progression_esrd).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_to(aceis,arbs,preventing_cardiovascular_disease).
superior_to(aceis,aliskiren,preventing_cardiovascular_disease).
evidence(aceis_superiority,preventing_cardiovascular_disease,some).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
found_similar(recent_review,aceis_arbs,cardiovascular_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-evidence(combining_aceis_arbs,additional_benefits).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,cardiovascular_prevention_diabetes).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,high_cardiovascular_risk_patient).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada,low_dose_aspirin,adults_diabetes_intermediate_risk,2015).
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
risk_range(intermediate_cardiovascular_risk,5,10,percent).
risk_horizon(intermediate_cardiovascular_risk,10,years).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,diabetes_without_confirmed_cvd).
applies_to(nice,england_and_wales).
applies_to_type(nice_aspirin_recommendation,type_1_diabetes).
applies_to_type(nice_aspirin_recommendation,type_2_diabetes).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
required_medication_after_surgery(obesity_type_2_diabetes_patient,little_or_none).
decreases(weight_loss_surgery,long_term_mortality).
proportion(obesity_type_2_patient,normal_blood_sugar_postsurgery,many).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
mortality_risk(weight_loss_surgery,short_term,1,percent,less_than).
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,weight_loss_surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended(weight_loss_surgery,weight_uncontrolled).
recommended(weight_loss_surgery,blood_sugar_uncontrolled).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
includes(severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(dpn,diabetes_patient,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(dpn_with_nerve_compression,multiple_nerve_decompression) }.
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn,predisposes_nerve_compression).
theory(majority_dpn_symptoms,attributable_to_nerve_compression).
treatable(nerve_compression).
-attributable(majority_dpn_symptoms,dpn_itself).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals,gp_system_countries) }.
example_of(united_kingdom,gp_system_countries).
used_only_for(hospital_specialist_care,complications).
used_only_for(hospital_specialist_care,difficult_blood_sugar_control).
used_only_for(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,type_2_diabetes,slight).
evidence(social_prescribing,improves_blood_sugar_control,shown).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_type_2_diabetes,computer_based_self_management).
purpose(computer_based_self_management,collect_tailored_responses).
used_to(computer_based_self_management,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_self_management,effect_on_cholesterol).
-evidence(computer_based_self_management,effect_on_blood_pressure).
-evidence(computer_based_self_management,effect_on_behavioral_change).
-evidence(computer_based_self_management,effect_on_depression).
-evidence(computer_based_self_management,effect_on_weight).
-evidence(computer_based_self_management,effect_on_other_outcomes).
-evidence(computer_based_self_management,quality_of_life).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,382000000,2013).
estimated_cases(diabetes_mellitus,worldwide,108000000,1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_year(diabetes_mellitus,adults,"4.7",percent,1980).
age_standardized(prevalence_of_diabetes).
nearly_double(prevalence_now,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_cases,90,about).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
equal_rates(diabetes,women,men,roughly).
proportion(populations_high_type_2_incidence,male_excess_diabetes,many).
{ because_of(male_excess_diabetes,sex_differences_insulin_sensitivity) }.
{ because_of(male_excess_diabetes,obesity_consequences) }.
{ because_of(male_excess_diabetes,regional_body_fat_deposition) }.
{ because_of(male_excess_diabetes,high_blood_pressure) }.
{ because_of(male_excess_diabetes,tobacco_smoking) }.
{ because_of(male_excess_diabetes,alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,deaths_from_diabetes,1500000,2012).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
example_of(kidney_failure,associated_complications).
leads_to(associated_complications,premature_death) :- not -leads_to(associated_complications,premature_death).
listed_as_cause(associated_complications,death_certificates) :- not -listed_as_cause(associated_complications,death_certificates).
-listed_as_cause(diabetes_mellitus,death_certificates).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,deaths_from_diabetes,4000000,2017).
method(idf_estimate,modeling).
scope(idf_estimate,direct_or_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,throughout_world).
more_common(diabetes_mellitus,developed_countries).
especially(type_2_diabetes,developed_countries).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase(diabetes_prevalence,asia).
expected_fastest_increase(diabetes_prevalence,africa).
probably(most_people_with_diabetes_live_in(asia_africa,2030)).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(diabetes_increase_developing_countries,urbanization).
follows_trend(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,nutrition_transition).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_percent(diabetes_cases_global,48,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
date_bce(egyptian_manuscript,1500).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,drink_recommendation).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(diabetes,apollonius_of_memphis).
date_bce(term_diabetes_first_use,230).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
cases_seen(galen,2,career).
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ because_of(diabetes_rare_in_rome,diet_and_lifestyle) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_urinosa).
meaning(diarrhea_urinosa,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes_mellitus).
date_ce(indian_identification,6).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(urine_sweet_taste,diabetes_mellitus).
expected(urine_in_diabetes,saltish,more_than_sweet).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-taste(urine,salt).
reason(urine_no_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(salt_acid_neutralization,chymists_experiments).
{ -sharp(salts,mingled_with_acid) }.
rebated_or_lost(sharpness,salts_and_acid_mixture).
mingled_with(different_kind_salts,acid).
sharpness_lost(salts_and_acid,mingled).
-salt(urine,diabetes_patient).
reason(no_wonder,urine_not_salt,salts_mingled_with_acid).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
sweet(urine,diabetes_patient,wonderfully).
like(urine_sweetness,sugar).
like(urine_sweetness,honey).
-easy_to_explain(urine_sweetness,diabetes_patient).
% s258: "—Thomas Willis (1684).
author(quote_256_257,thomas_willis).
year_of_work(thomas_willis,1684).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(diabetes_mellitus,aretaeus_of_cappadocia).
period(aretaeus_of_cappadocia,second_century_ce).
period(aretaeus_of_cappadocia,early_third_century_ce).
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_work,west,until_year,1552).
first_latin_edition_published(aretaeus_work,venice,1552).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_types(sushruta,diabetes_mellitus).
identified_separate_types(charaka,diabetes_mellitus).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_period(diabetes_types,400,500,ce).
first_time(identified_separate_types,diabetes_types).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-effective_treatment_developed(diabetes_mellitus,before_early_20th_century).
isolated_and_purified(frederick_banting,insulin,1921).
isolated_and_purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,nph_development).
developed_in_decade(nph,1940).
long_acting(nph,insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
word_origin(diabetes,latin_diabetes).
word_origin(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes).
intended_meaning(diabetes,excessive_discharge_of_urine).
name_of(diabetes,disease).
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
word_origin(diabetes,greek_diabainein).
meaning(greek_diabainein,to_pass_through).
composed_of(greek_diabainein,dia).
composed_of(greek_diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,diabete,1425).
recorded_in(diabete,medical_text).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
word_origin(mellitus,classical_latin_mellitus).
meaning(classical_latin_mellitus,sweetened_with_honey).
meaning(classical_latin_mellitus,honey_sweet).
root(classical_latin_mellitus,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation_for(mellitus,diabetes_mellitus).
reason_added(mellitus,honey_sweet_urine_noticed).
noticed(thomas_willis,honey_sweet_taste,urine_of_diabetes_mellitus).
symptom(glycosuria,diabetes_mellitus).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_earlier(ancient_greeks,sweet_urine_taste).
noticed_earlier(chinese,sweet_urine_taste).
noticed_earlier(egyptians,sweet_urine_taste).
noticed_earlier(indians,sweet_urine_taste).
noticed_millennia_prior(sweet_urine_taste).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
declaration_year(st_vincent_declaration,1989).
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care_for_diabetes).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economics).
shown(diabetes_expenses,major_drain,health).
drain_on(diabetes,productivity_resources).
drain_on(diabetes,healthcare_systems).
drain_on(diabetes,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_programmes,several).
purpose(national_diabetes_programmes,improve_treatment).
success_level(national_diabetes_programmes,mixed).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
defined_as(diabetes_stigma,negative_attitudes).
defined_as(diabetes_stigma,judgment).
defined_as(diabetes_stigma,discrimination).
defined_as(diabetes_stigma,prejudice).
directed_at(diabetes_stigma,people_with_diabetes).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,poor_lifestyle_idea) :- not -stems_from(diabetes_stigma,poor_lifestyle_idea).
stems_from(diabetes_stigma,unhealthy_food_choices_idea).
particularly(diabetes_stigma,type_2_diabetes).
other_causes(diabetes,genetics).
other_causes(diabetes,social_determinants).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
internal(diabetes_stigma,self_stigma).
{ negative_beliefs(people_with_diabetes,themselves) }.
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,diabetes_distress,higher) :- not -associated_with(self_stigma,diabetes_distress,higher).
associated_with(self_stigma,self_efficacy,lower) :- not -associated_with(self_stigma,self_efficacy,lower).
associated_with(self_stigma,depression_rate,higher) :- not -associated_with(self_stigma,depression_rate,higher).
associated_with(self_stigma,provider_patient_interaction,poorer) :- not -associated_with(self_stigma,provider_patient_interaction,poorer).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,between_countries,widely).
varies(diabetes_burden,within_countries,widely).
varies(access_to_care,between_countries,widely).
varies(access_to_care,within_countries,widely).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
prevalence_rise_period(diabetes_mellitus,1990,2022).
faster_rise(prevalence_low_middle_income,prevalence_high_income).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_30_plus_with_diabetes,not_taking_medication_2022,majority).
age_minimum(adults_30_plus_with_diabetes,30).
treatment_coverage(low_middle_income_countries,lowest).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
pooled_analysis_studies(1108).
especially(low_middle_income_countries,treatment_not_keeping_pace).
coverage_gap(women,1990,56,percentage_points).
coverage_gap(men,1990,43,percentage_points).
coverage_gap(women,2022,78,percentage_points).
coverage_gap(men,2022,71,percentage_points).
widened(coverage_gap).
reported_by(who,2021,essential_medicines_availability).
availability_facilities(global,80,percent).
estimated(pooled_analysis,treatment_lagging_prevalence,most_countries).
-keeps_pace(treatment,rising_prevalence).
proportion(countries,treatment_lagging_prevalence,most).
especially_in(treatment_lagging_prevalence,low_income_countries).
especially_in(treatment_lagging_prevalence,middle_income_countries).
studies_analyzed(pooled_analysis,1108,population_based_studies).
estimated(pooled_analysis,treatment_coverage_gap_widened,between_countries).
reported_in_year(who,2021).
availability(essential_diabetes_medicines,low_income_countries,facilities,50,percent).
availability(essential_diabetes_medicines,lower_middle_income_countries,facilities,50,percent).
availability(essential_diabetes_medicines,global,facilities,80,percent).
higher_than(availability_global,availability_low_income).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults,2024).
unaware_count(adults_20_79,252000000,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi(south_asian_people,type_2_diabetes) :- not -normal_bmi(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani_and_bangladeshi).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
bmi_lower(high_genetic_risk_group,3,kg_per_m2).
genetic_risk(high_genetic_risk_group,insulin_deficiency).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution).
compared_to(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented_disparity(indigenous_peoples,type_2_diabetes).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_period(australia,2018,2019).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",reported_diabetes).
prevalence(first_nations_adults,diabetes,17,percent).
prevalence(non_indigenous_adults,diabetes,"6.1",percent).
higher_rates(remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,association_found,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23).
associated_with(lower_education,higher_incidence_type_2_diabetes).
associated_with(lower_occupation,higher_incidence_type_2_diabetes).
associated_with(lower_income,higher_incidence_type_2_diabetes).
relative_risk_range(socioeconomic_disadvantage,"1.3","1.4").
data_limited(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
less_consistent(socioeconomic_disadvantage_relationship,outside_main_settings).
{ associated_with(lower_education,higher_prevalence_china) }.
unclear(income,prevalence_china).
unclear(occupation,prevalence_china).
found_opposite_pattern(some_rapidly_developing_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,sex).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence_2022(women,"13.9",percent).
prevalence_2022(men,"14.3",percent).
similar(prevalence_women,prevalence_men).
higher_in(men,prevalence,high_income_western_countries).
higher_in(women,prevalence,sub_saharan_africa).
higher_in(women,prevalence,latin_america_caribbean).
higher_in(women,treatment_coverage,high_income_western_countries).
higher_in(women,treatment_coverage,latin_america_caribbean).
higher_in(men,treatment_coverage,sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
lower_bmi_at_diagnosis(men,type_2_diabetes) :- not -lower_bmi_at_diagnosis(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease).
higher_relative_risk(women_with_type_2_diabetes,death).
higher_absolute_cardiovascular_mortality(men).
less_likely(women,guideline_cardiovascular_risk_reduction).
particularly(younger_women,less_likely_guideline_care).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(minorities,diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance(us_adults,type_2_diabetes,40,percent).
chance_more_than(hispanic_latino_adults,type_2_diabetes,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
reason(develops_at_lower_bmi,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_americans,highly).
undiagnosed_ratio(asian_americans,1,3).
undiagnosed_ratio(nation_average,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_ratio(neuropathic_symptoms,unemployment,2).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,2010,526,per_10000).
er_visit_rate(highest_income_communities,2010,236,per_10000).
in_year(er_visit_rate,2010).
er_visit_rate(lowest_income_communities,diabetes_related,526,per_10000_population).
er_visit_rate(highest_income_communities,diabetes_related,236,per_10000_population).
higher_than(lowest_income_communities,highest_income_communities).
location(er_visit_rate,united_states).
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
er_visits_uninsured(diabetes_mellitus,"9.4",percent).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,housebound,3).
reason(housebound,societal_pressures).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_more_help(women).
receive_less_help(women,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
less_preferential_treatment(transgender_people,non_transgender_people).
struggle_with(transgender_people,diabetes_care).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(diabetes_mellitus,beyond_two_types).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
purpose(sugar_diabetes,differentiate_from_diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of birds' unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
tolerance(birds,elevated_blood_glucose,unusually_high).
-develops(birds,diabetes_mellitus) :- tolerance(birds,elevated_blood_glucose,unusually_high).
% s318: There is some indication that amphibians have the ability to develop diabetes.
proportion(amphibians,ability_to_develop_diabetes,some).
indication(amphibians,develop_diabetes,some).
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
occurs_in(diabetes_mellitus,dogs) :- not -occurs_in(diabetes_mellitus,dogs).
occurs_in(diabetes_mellitus,cats) :- not -occurs_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_affected_age(animals,middle_aged,diabetes_mellitus) :- not -most_affected_age(animals,middle_aged,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
ratio_risk(female_dogs,male_dogs,diabetes_mellitus,2,1).
higher_risk(female_dogs,male_dogs,diabetes_mellitus).
according_to(some_sources,more_prone(male_cats,female_cats,diabetes_mellitus)).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
proportion(small_dog_breeds,likelihood_of_diabetes,some).
likelihood(small_dog_breeds,diabetes_mellitus,particularly_high).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes,strikingly).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,other_cat_breeds,diabetes_mellitus).
higher_risk(russian_blue,other_cat_breeds,diabetes_mellitus).
higher_risk(abyssinian,other_cat_breeds,diabetes_mellitus).
higher_risk(norwegian_forest_cat,other_cat_breeds,diabetes_mellitus).
% s325: Overweight cats are also at higher risk of diabetes.
risk(overweight_cats,diabetes_mellitus,higher).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_relates_to(cats,fluid_loss,diabetes_mellitus) }.
{ symptom_relates_to(cats,polyuria,diabetes_mellitus) }.
{ course(diabetes_mellitus,cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
prone_to(diabetic_animals,infections,more).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complications_recognized_in(humans,long_term_complications,diabetes_mellitus).
rarity(long_term_complications,animals,much_rarer).
rarer_than(long_term_complications,long_term_complications,animals,humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_animals,treatment_principles_humans,diabetes_mellitus).
similar_to(emergency_management_animals,emergency_management_humans,diabetes_mellitus).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
emergency_example(diabetes_mellitus,ketoacidosis).
