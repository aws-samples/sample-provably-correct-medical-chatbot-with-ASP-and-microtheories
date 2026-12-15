% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
known_as(diabetes_mellitus,diabetes) :- not -known_as(diabetes_mellitus,diabetes).
characterized_by(diabetes_mellitus,blood_sugar,sustained_high).
proportion(endocrine_disease,common,most).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
due_to(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
due_to(diabetes_mellitus,unresponsiveness_to_insulin,present).
unresponsive_to(bodily_cells,insulin).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
meaning(polydipsia,thirst,excessive).
meaning(polyuria,urination,excessive).
meaning(polyphagia,hunger,excessive).
classic_symptom_group(three_ps,diabetes_mellitus).
symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complications,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(health_complications,lead_from_untreated_diabetes,many).
{ complication(cardiovascular_disease,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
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
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves(gestational_diabetes,shortly_after_delivery) :- not -resolves(gestational_diabetes,shortly_after_delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell,type_1_diabetes).
located_in(beta_cell,pancreas).
prevents(type_1_diabetes,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
causes(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- causes(type_2_diabetes,insulin_resistance).
-absorbed_by(glucose,cells) :- causes(type_2_diabetes,insulin_resistance).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ causes(genetic_condition,diabetes_mellitus) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
example_of(monogenic_diabetes_syndrome,genetic_condition).
{ causes(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ causes(certain_medication,diabetes_mellitus) }.
{ causes(certain_chemical,diabetes_mellitus) }.
example_of(glucocorticoid,certain_medication).
{ causes(organ_transplant_drug,diabetes_mellitus) }.
used_after(organ_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people_worldwide(diabetes_mellitus,1990,200,million).
diagnosed_people_worldwide(diabetes_mellitus,2024,828,million).
trend(diagnosed_people_worldwide,diabetes_mellitus,increased_sharply).
higher_than(diagnosed_people_worldwide_2024,diagnosed_people_worldwide_1990).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patients,unaware_of_condition,majority).
unaware_of_condition(diabetes_patients,more_than,50,percent).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,more_than,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
exceeds(diagnosed_people_worldwide,projection_2045).
projection(diabetes_mellitus,2045,783,million_adults).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
increasing_most_dramatically(prevalence,low_middle_income_countries).
leading_cause_of_death(diabetes_mellitus,low_middle_income_countries,7).
% s17: Diabetes rates are similar in women and men.
similar(diabetes_rate,women,men).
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
due_to(genital_itchiness,candida_infection).
non_specific(fatigue).
non_specific(blurred_vision).
non_specific(sweet_smelling_urine).
non_specific(sweet_smelling_semen).
non_specific(genital_itchiness).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
{ asymptomatic(diabetes_patients) }.
proportion(diabetes_patients,asymptomatic,half).
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_onset,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic(type_2_diabetes_patient) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- dysfunction(beta_cell,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
causes(ketone_body_production_excessive,diabetic_ketoacidosis_symptoms).
symptom(nausea,diabetic_ketoacidosis).
symptom(vomiting,diabetic_ketoacidosis).
symptom(abdominal_pain,diabetic_ketoacidosis).
symptom(acetone_breath,diabetic_ketoacidosis).
symptom(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
symptom(decreased_consciousness,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency).
complication_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration,secondary_to_hyperglycemia).
severity(hyperglycemia,hyperosmolar_hyperglycemic_state,severe).
leads_to(hyperosmolar_hyperglycemic_state,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
recognized(complication(hypoglycemia,insulin_treatment)).
used_in(insulin_treatment,diabetes_mellitus).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(sweating,hypoglycemia,mild).
symptom(trembling,hypoglycemia,mild).
symptom(palpitations,hypoglycemia,mild).
symptom(impaired_cognition,hypoglycemia,serious).
symptom(confusion,hypoglycemia,serious).
symptom(seizures,hypoglycemia,serious).
symptom(coma,hypoglycemia,serious).
{ symptom(death,hypoglycemia,serious) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_threshold_for_symptoms) }.
{ precedes(cognitive_deterioration,mild_symptoms) } :- lowers(recurrent_hypoglycemia,glycemic_threshold_for_symptoms).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
cause_of_death_share(coronary_artery_disease,diabetes_patients,75,percent).
percentage_of_deaths(diabetes_patients,coronary_artery_disease,75).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
occurs_in(microvascular_disease,diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,eyes) }.
complication(cataract,diabetes_mellitus).
complication(glaucoma,diabetes_mellitus).
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patients,eye_specialist,1,per_year).
is_a(optometrist,eye_specialist).
is_a(ophthalmologist,eye_specialist).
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
% s39: Loss of pain sensation in diabetic neuropathy predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most c
predisposes_to(pain_sensation_loss,trauma).
occurs_in(pain_sensation_loss,diabetic_neuropathy).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,lower_limb_amputation,non_traumatic).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
evidence_basis(causal_link(type_2_diabetes,gallstones),extensive_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
risk(diabetes_patients,gallstones,higher).
higher_risk(diabetes_patients,gallstones,people_without_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
risk(diabetes_patients,cognitive_decline,greater).
rate_of_decline(diabetes_patients,cognitive_decline,greater).
shown_by(risk(diabetes_patients,cognitive_decline,greater),studies).
higher_risk(diabetes_patients,cognitive_decline,people_without_diabetes).
higher_rate(diabetes_patients,cognitive_decline,people_without_diabetes).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
risk_depends_on(dementia,earlier_diagnosis,higher).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
predisposes_to(insulin_treatment,falls,elderly) :- not -predisposes_to(insulin_treatment,falls,elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variability(diabetes_mellitus,more_variable_than_thought).
{ combination_of_forms(diabetes_patients) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of_cases(type_1_diabetes,diabetes_mellitus,5,10,percent).
most_common_type(type_1_diabetes,diabetes_patients_under_20).
-used(juvenile_onset_diabetes,current).
{ onset_in(type_1_diabetes,adulthood) }.
reason(-used(juvenile_onset_diabetes,current),adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss,pancreatic_islets).
leads_to(beta_cell_loss,insulin_deficiency,severe).
subtype(immune_mediated,type_1_diabetes).
subtype(idiopathic,type_1_diabetes).
cause_known(idiopathic,none).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_level(type_1_diabetes_patients,irregular) :- not -blood_sugar_level(type_1_diabetes_patients,irregular).
blood_sugar_level(type_1_diabetes_patients,unpredictable) :- not -blood_sugar_level(type_1_diabetes_patients,unpredictable).
due_to(irregular_blood_sugar,insulin,very_low).
due_to(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
inherited(type_1_diabetes,partly).
influences_risk(multiple_genes,type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes,diabetes_mellitus).
investigated(gene_mutation,beta_cell_insulin_production).
narrowed_down_by(genes,gene_mutation_investigation).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_genetic_risk(environmental_response_genes,diabetes_mellitus).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
informs(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate_type_2,sibling_rate_type_1).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_results,environmental_factor,type_2_diabetes,large).
indicates(twin_sibling_results,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,monozygotic_twins,50,percent).
approximate(concordance_rate).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
inherited_risk(type_1_diabetes,some).
supported_by(inherited_risk,twin_studies).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_patients,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
compared_to(lada,type_1_diabetes_in_children).
acronym_of(lada,latent_autoimmune_diabetes).
acronym_qualifier(lada,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
{ unofficial_term(lada,type_1_5_diabetes) }.
reason_for_term(type_1_5_diabetes,slower_onset_of_lada).
official_term(type_1_5_diabetes,false).
proportion(people,use_unofficial_term,some).
unofficial_term(lada,type_1_5_diabetes).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1_diabetes).
higher_than(insulin_production_lada,insulin_production_type_1_diabetes).
-sufficient(insulin_production_lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involves(insulin_responsiveness,insulin_receptor).
defective(insulin_responsiveness,body_tissues).
occurs_in(insulin_responsiveness,type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,insulin_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_cases,diabetes_mellitus).
causes(known_defect,known_defect_cases).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
precedes(prediabetes,type_2_diabetes).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
improves(insulin_sensitizing_medication,insulin_sensitivity).
reduces(glucose_production_reducing_medication,liver_glucose_production).
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ reversed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ slowed_by(prediabetes_progression,glucose_production_reducing_medication) }.
{ reversed_by(prediabetes_progression,glucose_production_reducing_medication) }.
progression(prediabetes,type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primary_cause(lifestyle_factors,type_2_diabetes).
primary_cause(genetics,type_2_diabetes).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
known(importance_of_lifestyle_factors,type_2_diabetes).
defined_by_bmi_above(obesity,30).
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_share(excess_body_fat,type_2_diabetes,chinese_and_japanese_descent,30,percent).
associated_share_range(excess_body_fat,type_2_diabetes,european_and_african_descent,60,80,percent).
associated_share(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_share(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
associated_with(dietary_factors,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important(fat_type_in_diet,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreased_risk(polyunsaturated_fats,type_2_diabetes).
decreased_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice_eating,diabetes_mellitus) }.
especially_in(increased_risk_white_rice,chinese_people) :- not -especially_in(increased_risk_white_rice,chinese_people).
especially_in(increased_risk_white_rice,japanese_people) :- not -especially_in(increased_risk_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increased_likelihood_percent(adverse_childhood_experiences,type_2_diabetes,32).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
timing(adverse_childhood_experiences,type_2_diabetes,later_in_life).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
side_effect_of(metabolic_abnormalities,antipsychotic_medication).
side_effect_of(dyslipidemia,antipsychotic_medication).
side_effect_of(weight_gain,antipsychotic_medication).
side_effect_of(metabolic_abnormalities,ssri).
side_effect_of(dyslipidemia,ssri).
side_effect_of(weight_gain,ssri).
side_effect_of(metabolic_abnormalities,snri).
side_effect_of(dyslipidemia,snri).
side_effect_of(weight_gain,snri).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
degree(inadequate_insulin_secretion,relative).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_test(pregnant_women,gestational_diabetes).
test_start_range(gestational_diabetes,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
because(diagnosed_in_trimester,insulin_antagonist_hormone_increase).
occurs_in(insulin_antagonist_hormone_increase,second_trimester).
occurs_in(insulin_antagonist_hormone_increase,third_trimester).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_range(gd_women,other_diabetes_postpartum,5,10,percent).
type_of(gd_other_diabetes,type_2_diabetes) :- not -type_of(gd_other_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision).
duration_of_supervision(gestational_diabetes,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
condition_for_insulin(gestational_diabetes,some_cases).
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
{ inhibits(high_fetal_insulin,fetal_surfactant_production) }.
{ causes(high_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_from(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
causes(poor_placental_perfusion,perinatal_death) :- not -causes(poor_placental_perfusion,perinatal_death).
causes(vascular_impairment,poor_placental_perfusion).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed_if(caesarean_section,macrosomia_injury_risk) }.
risk(macrosomia_injury,increased).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
ratio(gd_history_women,other_women,10,1).
risk_comparison(type_2_diabetes,gd_history_women,higher).
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
because(postpartum_interventions,type_2_higher_risk).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
causes(single_gene_mutations,mody).
proportion(mody_causes,single_gene_mutations,several).
causes(single_gene_mutations,insulin_production_defects).
acronym_of(mody,maturity_onset_diabetes).
acronym_qualifier(mody,young).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
share_of_cases_range(mody,diabetes_mellitus,1,2,percent).
less_common_than(mody,main_diabetes_types).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
causes(defective_gene,mody).
varies_by(mody,age_at_presentation,specific_gene_defect).
varies_by(mody,severity,specific_gene_defect).
subtype_count_at_least(mody,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without(mody,insulin) :- not -controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes_mellitus,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,beta_cell_autoimmunity).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patients,ketonuria).
-develops(type_5_diabetes_patients,ketosis).
develops(type_1_diabetes_patients,ketonuria).
develops(type_1_diabetes_patients,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(icd_10,malnutrition_related_diabetes_mellitus).
icd_code(malnutrition_related_diabetes_mellitus,e12).
icd_edition_year(icd_10,1992).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
{ causes(tissue_receptor_insulin_unresponsiveness,diabetes_mellitus) }.
proportion(diabetes_cases,tissue_receptor_insulin_unresponsiveness,some).
insulin_levels(tissue_receptor_insulin_unresponsiveness,normal).
separates_from(normal_insulin_levels,type_2_diabetes).
prevalence(tissue_receptor_insulin_unresponsiveness,very_uncommon).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutations,beta_cell_function_defects) }.
type_of(genetic_mutations,autosomal).
type_of(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action,diabetes_mellitus) }.
proportion(diabetes_cases,genetic_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreas_damage).
example_of(cystic_fibrosis,extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_when_removed(diabetes_from_hormone_excess,hormone_excess) :- not -resolved_when_removed(diabetes_from_hormone_excess,hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(drugs_and_toxins,increase_insulin_resistance,some).
increases(glucocorticoids,insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
hallmark(insulin_resistance,type_2_diabetes).
definition(double_diabetes,type_1_insulin_resistant).
definition(double_diabetes,type_1_type_2_family).
% s116: Double diabetes was first discovered in 1990 or 1991.
first_discovered_in_year(double_diabetes,1990).
first_discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
causes(brain_insulin_resistance,alzheimers_disease).
proportion(researchers,term_type_3_diabetes,some).
proportion(researchers,reject_type_3_diabetes_label,some).
termed_by_some(brain_insulin_resistance,type_3_diabetes).
reason_for_rejection(type_3_diabetes,type_3_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance).
applies_to(type_4_diabetes,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating_glucose_uptake(insulin).
regulates_uptake(insulin,glucose,most_cells).
regulates_uptake(insulin,glucose,liver).
regulates_uptake(insulin,glucose,adipose_tissue).
regulates_uptake(insulin,glucose,muscle).
-regulates_uptake_via_insulin(smooth_muscle,glucose).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
central_role(insulin_deficiency,diabetes_mellitus).
central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because(central_role_in_diabetes,insulin_regulates_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
source_of_glucose(body,intestinal_absorption_of_food).
source_of_glucose(body,glycogenolysis).
source_of_glucose(body,gluconeogenesis).
count_of_sources(glucose,3).
definition(glycogenolysis,breakdown_of_glycogen).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,glucose_from_noncarbohydrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,breakdown_of_glycogen) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ stimulates(insulin,glucose_transport_fat) }.
{ stimulates(insulin,glucose_transport_muscle) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
found_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
follows(rising_blood_glucose,eating) :- not -follows(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
ratio(body_cells,insulin_using_cells,2,3).
used_to(insulin,absorb_glucose_for_fuel).
used_to(insulin,absorb_glucose_for_conversion).
used_to(insulin,absorb_glucose_for_storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
decreases(lower_blood_glucose,insulin_release,beta_cells).
causes(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controls(glucagon,glycogen_breakdown).
type_of(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- insulin_resistance(cells).
-absorbed_properly(glucose,body_cells) :- insulin_defective(insulin).
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- insulin_resistance(cells).
-stored_appropriately(glucose,muscles) :- insulin_resistance(cells).
-stored_appropriately(glucose,liver) :- insulin_defective(insulin).
-stored_appropriately(glucose,muscles) :- insulin_defective(insulin).
synonym(insulin_resistance,poor_cell_response).
response_to(cells,insulin,poor).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
net_effect(abnormal_insulin,blood_glucose,persistently_high).
net_effect(abnormal_insulin,protein_synthesis,poor).
net_effect(abnormal_insulin,other_metabolic_derangements,present).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidneys,glucose) :- blood_glucose(excess,long_duration).
reached(kidneys,reabsorption_threshold) :- blood_glucose(excess,long_duration).
passed_out_in(glucose,urine) :- blood_glucose(excess,long_duration).
name_of(glycosuria,glucose_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
causes(glycosuria,polyuria).
causes(glycosuria,fluid_loss).
fluid_loss(glycosuria,increased).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_by(lost_blood_volume,body_cell_water,osmosis).
replaced_by(lost_blood_volume,body_compartment_water,osmosis).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
thirst(polydipsia,increased).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
causes(intracellular_glucose_deficiency,polyphagia).
food_intake(polyphagia,excessive).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -present(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable(fasting_glucose_test,diagnosing_diabetes_mellitus).
preferable_because(fasting_glucose_test,ease_of_measurement).
time_commitment(glucose_tolerance_test,considerable).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose_test).
preferable_because(fasting_glucose_test,time_commitment).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose_measurements,diabetes_mellitus,2,7,mmol_per_l).
diagnostic_for(fasting_glucose_measurements,diabetes_mellitus,2,126,mg_per_dl).
comparison(fasting_glucose_measurements,at_or_above).
source(definition,current).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose_range(who,"6.1","6.9",mmol_per_l).
impaired_fasting_glucose_range(who,110,125,mg_per_dl).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
glucose_load(oral,75,gram).
comparison(impaired_glucose_tolerance_lower,at_or_above).
comparison(impaired_glucose_tolerance_upper,not_over).
glucose_range(impaired_glucose_tolerance,two_hours_post_load,"7.8","11.1",mmol_per_l).
glucose_range(impaired_glucose_tolerance,two_hours_post_load,140,200,mg_per_dl).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
risk_factor(impaired_glucose_tolerance,diabetes_mellitus,major).
risk_factor(impaired_glucose_tolerance,cardiovascular_disease,major).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
impaired_fasting_glucose_range(ada,"5.6","6.9",mmol_per_l).
impaired_fasting_glucose_range(ada,100,125,mg_per_dl).
in_use_since_year(ada,impaired_fasting_glucose_range,2003).
different_from(ada_range,who_range).
difference(ada_range,who_range,slight).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,cardiovascular_risk_determination).
better_than(glycated_hemoglobin,fasting_glucose,all_cause_mortality_risk).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes) }.
{ predictor(multiple_antibodies,type_1_diabetes) }.
strength(predictor,strong).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_range(type_2_diabetes,diabetes_mellitus,85,90,percent).
prevented(type_2_diabetes,normal_body_weight) :- not -prevented(type_2_diabetes,normal_body_weight).
prevented(type_2_diabetes,physical_activity) :- not -prevented(type_2_diabetes,physical_activity).
prevented(type_2_diabetes,healthy_diet) :- not -prevented(type_2_diabetes,healthy_diet).
delayed(type_2_diabetes,normal_body_weight) :- not -delayed(type_2_diabetes,normal_body_weight).
delayed(type_2_diabetes,physical_activity) :- not -delayed(type_2_diabetes,physical_activity).
delayed(type_2_diabetes,healthy_diet) :- not -delayed(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
physical_activity(higher,90,minutes_per_day).
physical_activity_level(people,above,90,minutes_per_day).
reduces_risk(high_physical_activity,diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(diet_rich_in_fiber,diabetes_mellitus).
effective_for_prevention(choosing_good_fats,diabetes_mellitus).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
effective_for_prevention(whole_grain_diet,diabetes_mellitus).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
important(smoking_cessation).
recommended_because(smoking_cessation,smoking_increases_diabetes_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar(type_2_diabetes,modifiable_risk_factors,all_world_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
driving_force(globalization,social_economic_cultural_change).
driving_force(urbanization,social_economic_cultural_change).
driving_force(population_aging,social_economic_cultural_change).
driving_force(health_policy_environment,social_economic_cultural_change).
growing_evidence(diabetes_determinants,social_change_reflection).
growing_evidence(diabetes_determinants,economic_change_reflection).
growing_evidence(diabetes_determinants,cultural_change_reflection).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(diabetes_comorbidities,medical_expenses,significant).
impact(diabetes_comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely(diabetes_patients,respiratory_infection)).
demonstrated(more_likely(diabetes_patients,urinary_tract_infection)).
demonstrated(more_likely(diabetes_patients,skin_infection)).
demonstrated(more_likely(diabetes_patients,atherosclerosis)).
demonstrated(more_likely(diabetes_patients,hypertension)).
demonstrated(more_likely(diabetes_patients,chronic_kidney_disease)).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
prevalence_range(covid_19,diabetes_patients,"5.3","35.5",percent).
example_of(covid_19,certain_infections).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
reason(adequate_glycemic_control,critical_to_managing_diabetes).
reason(adequate_glycemic_control,prevents_or_postpones_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
proportion_percent(type_1_diabetes_registry,other_autoimmune_disorders,27).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
-causes(diabetes_management,hypoglycemia).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(blood_sugar_near_normal,dietary_changes) :- not -accomplished_with(blood_sugar_near_normal,dietary_changes).
accomplished_with(blood_sugar_near_normal,exercise) :- not -accomplished_with(blood_sugar_near_normal,exercise).
accomplished_with(blood_sugar_near_normal,weight_loss) :- not -accomplished_with(blood_sugar_near_normal,weight_loss).
accomplished_with(blood_sugar_near_normal,appropriate_medications) :- not -accomplished_with(blood_sugar_near_normal,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medication,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(active_participation_in_treatment).
complication_frequency(well_managed_blood_sugar,far_less_common).
complication_severity(well_managed_blood_sugar,less_severe).
important_because(learning_about_diabetes,fewer_complications).
complication_frequency(well_managed_glucose_people,less).
complication_severity(well_managed_glucose_people,less).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c_below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems).
{ accelerates(other_health_problems,diabetes_negative_effects) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(tobacco_smoking,diabetes_negative_effects) }.
{ accelerates(high_blood_pressure,diabetes_negative_effects) }.
{ accelerates(metabolic_syndrome,diabetes_negative_effects) }.
{ accelerates(obesity,diabetes_negative_effects) }.
{ accelerates(physical_inactivity,diabetes_negative_effects) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
reduces_risk(specialized_footwear,diabetic_foot_ulcer).
used_to(specialized_footwear,relieve_foot_pressure).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,type_2_diabetes_self_management,severe_mental_illness).
-sufficient_evidence(self_management_interventions,similar_results,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,treatment_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(diabetes_patients,short_term_glucose_controlled).
goal(diabetes_patients,long_term_glucose_controlled).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
{ prevents(weight_loss,prediabetes_progression) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports(evidence,single_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
states(ada,reducing_carbohydrate_intake,most_glycemia_evidence).
viable_approach(low_carbohydrate_diet,type_2_unmet_targets).
viable_approach(very_low_carbohydrate_diet,type_2_unmet_targets).
viable_approach(low_carbohydrate_diet,type_2_medication_reduction).
viable_approach(very_low_carbohydrate_diet,type_2_medication_reduction).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared_in_year(cochrane_review,2020).
compared(cochrane_review,non_nutritive_sweeteners,sugar).
compared(cochrane_review,non_nutritive_sweeteners,placebo).
compared(cochrane_review,non_nutritive_sweeteners,tagatose).
type_of(tagatose,nutritive_low_calorie_sweetener).
result_clarity(cochrane_review,hba1c,unclear).
result_clarity(cochrane_review,body_weight,unclear).
result_clarity(cochrane_review,adverse_events,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_studies,very_low).
proportion(cochrane_review_studies,very_low_certainty,majority).
-reported(cochrane_review_studies,quality_of_life).
-reported(cochrane_review_studies,diabetes_complications).
-reported(cochrane_review_studies,all_cause_mortality).
-reported(cochrane_review_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,pediatric_diabetes).
increasing_prevalence(type_2_diabetes,pediatric_diabetes).
proportion_percent(type_2_diabetes,new_pediatric_diagnoses,33).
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
needed_to_prevent(early_recognition,long_term_diabetes_complications).
needed_to_prevent(screening,long_term_diabetes_complications).
needed_to_prevent(treatment,long_term_diabetes_complications).
needed_to_prevent(education,long_term_diabetes_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts_at_age(type_2_diabetes,10,years) :- obese_child(C); not -screening_starts_at_age(type_2_diabetes,10,years).
screening_starts_at_age(type_2_diabetes,10,years) :- risk_factor_count(C,N); N >= 2; not -screening_starts_at_age(type_2_diabetes,10,years).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes_children,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes_children,fasting_glucose_above,126,mg_per_dl) :- overt_symptoms(children).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_blood_insulin,type_1_diabetes,type_2_diabetes) }.
{ differentiates(c_peptide,type_1_diabetes,type_2_diabetes) }.
{ differentiates(autoantibodies,type_1_diabetes,type_2_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2_diabetes,daily_exercise,60,minutes).
lifestyle_change(children_with_type_2_diabetes,reduced_screen_time).
lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg_per_day).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose_above(children,250,mg_per_dl); hba1c_above(children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(child_diabetes_management,family_integration).
requires(child_diabetes_management,health_care_team_integration).
commitment(child_diabetes_management,continuous).
used_to(integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ member_of(pediatric_endocrinologist,child_diabetes_care_team) }.
{ member_of(diabetes_specialist_nurse,child_diabetes_care_team) }.
{ member_of(registered_dietitian,child_diabetes_care_team) }.
{ member_of(psychologist,child_diabetes_care_team) }.
{ member_of(social_worker,child_diabetes_care_team) }.
{ member_of(child_life_specialist,child_diabetes_care_team) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
empowers(health_care_team,child,informed_decisions).
purpose(informed_decisions,health_promoting_lifestyle_choices).
goal(health_care_team,empower,child).
goal(child_family,empower,child).
purpose_of_empowerment(child,informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lower_blood_sugar,most).
mechanism_differs(diabetes_medication,lower_blood_sugar).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(diabetes_patients,tight_glucose_control).
definition(tight_glucose_control,glucose_within_normal_range).
complication(kidney_problems,diabetes_mellitus).
complication(eye_problems,diabetes_mellitus).
consensus(broad,tight_glucose_control,reduces_complications).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(older_people_with_diabetes,hypoglycemia,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(oral_medication,metformin).
proportion(type_2_diabetes_patient,eventually_require_injectable,some).
injectable_treatment(insulin).
injectable_treatment(glp_1_agonists).
eventually_requires(type_2_diabetes_patient,insulin).
eventually_requires(type_2_diabetes_patient,glp_1_agonists).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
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
drug_class(sulfonylureas,increase_insulin_release).
drug_class(acarbose,decrease_intestinal_sugar_absorption).
drug_class(sitagliptin,dpp_4_inhibitor).
inhibits(dpp_4_inhibitor,dipeptidyl_peptidase_4).
inactivates(dipeptidyl_peptidase_4,incretins).
example_of(incretins,glp_1).
example_of(incretins,gip).
drug_class(thiazolidinedione,increase_insulin_sensitivity).
drug_class(sglt2_inhibitors,increase_urinary_glucose_excretion).
other_drug_group_of(type_2_diabetes,sulfonylureas).
other_drug_group_of(type_2_diabetes,acarbose).
other_drug_group_of(type_2_diabetes,dpp_4_inhibitor).
other_drug_group_of(type_2_diabetes,thiazolidinedione).
other_drug_group_of(type_2_diabetes,sglt2_inhibitors).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(long_acting_insulin,oral_medication).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
proportion(severe_type_2_diabetes,treated_with_insulin,some).
{ treated_with(severe_type_2_diabetes,insulin) }.
dose_change(insulin,increased_gradually).
until(insulin_increase,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
proportion(international_guidelines,recommend_bp_target_below_140_90,many).
recommended_bp_target_below(diabetes_patients,140,90,mmHg).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence_level(blood_pressure_targets,diabetes_patients,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found_in_year(systematic_review_a,2016).
{ harm(bp_target_below_140,diabetes_patients) }.
found_in_year(systematic_review_b,2019).
-benefit(bp_lowering_130_to_140,additional_benefit).
range(bp_lowering,130,140,mmHg).
increased_risk(bp_lowering_130_to_140,adverse_events).
later_than(systematic_review_b,systematic_review_a).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
purpose(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
purpose(renin_angiotensin_inhibitor,reduce_death).
recommends(ada_2015,renin_angiotensin_inhibitor,albuminuria_diabetes_patient).
purpose(renin_angiotensin_inhibitor,reduce_progression,end_stage_renal_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
evidence_level(aceis,superior_to_arbs,some).
evidence_level(aceis,superior_to_aliskiren,some).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
more_recent(review_c,earlier_evidence).
similar_effect(aceis,arbs,major_cardiovascular_outcomes).
similar_effect(aceis,arbs,major_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-benefit(combining_aceis_arbs,diabetes_patients).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,cardiovascular_prevention_in_diabetes).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
proportion(clinicians,recommend_aspirin,some).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
basis(ada_2015_aspirin,expert_consensus).
basis(ada_2015_aspirin,clinical_experience).
cvd_risk_10_year_range(intermediate,5,10,percent).
recommends(ada_2015,low_dose_aspirin,intermediate_risk_adults).
reasonable(low_dose_aspirin,intermediate_risk_adults).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_to(nice,england_and_wales).
applies_to(nice_aspirin_recommendation,type_1_diabetes).
applies_to(nice_aspirin_recommendation,type_2_diabetes).
recommends_against(nice,aspirin,diabetes_without_cvd).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
requires_little_or_no_medication(after_weight_loss_surgery).
decreases(weight_loss_surgery,long_term_mortality).
proportion(obese_type_2_patient,normal_blood_sugar,many).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk_below(weight_loss_surgery,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consider(weight_loss_surgery,uncontrolled_weight_and_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
complication(end_stage_kidney_disease,type_1_diabetes).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
site(nerve_compression,anatomical_narrowing).
proportion(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
-attributable(dpn_symptoms,diabetic_peripheral_neuropathy_itself).
theory(diabetic_peripheral_neuropathy,predisposes_nerves,compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_scores,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- health_system(general_practitioner_system).
example_of(general_practitioner_system,united_kingdom).
specialist_care_used_only_for(complications).
specialist_care_used_only_for(difficult_blood_sugar_control).
specialist_care_used_only_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_care(general_practitioners,specialists,diabetes_care).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,slight).
evidence(social_prescribing,slight_improvement,blood_sugar_control).
applies_to(social_prescribing,type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_type_2_diabetes,computer_based_self_management).
purpose(computer_based_self_management,facilitate_self_management).
collects(computer_based_self_management,tailored_responses).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_self_management,cholesterol_effect).
-evidence(computer_based_self_management,blood_pressure_effect).
-evidence(computer_based_self_management,behavioral_change_effect).
-evidence(computer_based_self_management,depression_effect).
-evidence(computer_based_self_management,weight_effect).
-evidence(computer_based_self_management,quality_of_life_effect).
example_of(behavioral_change,physical_activity).
example_of(behavioral_change,diet).
-evidence(computer_based_self_management,other_biological_effect).
-evidence(computer_based_self_management,cognitive_effect).
-evidence(computer_based_self_management,emotional_effect).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,382000000,2013).
estimated_cases(diabetes_mellitus,worldwide,108000000,1980).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence(diabetes_mellitus,adults_1980,"4.7",percent).
age_standardized(prevalence,true).
nearly_double(prevalence_now,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_cases,90).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rate,women,men).
male_excess(diabetes,populations_high_type_2_incidence).
proportion(populations,male_excess,many).
{ causes(sex_differences_insulin_sensitivity,male_excess) }.
{ causes(obesity_consequences,male_excess) }.
{ causes(regional_body_fat_deposition,male_excess) }.
{ causes(high_blood_pressure,male_excess) }.
{ causes(tobacco_smoking,male_excess) }.
{ causes(alcohol_intake,male_excess) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,diabetes_deaths,1500000,2012).
rank(diabetes_mellitus,cause_of_death,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
increased_risk(high_blood_glucose,cardiovascular_disease).
example_of(complication,kidney_failure).
lead_to(complications,premature_death) :- not -lead_to(complications,premature_death).
listed_as_underlying_cause(complications,death_certificates) :- not -listed_as_underlying_cause(complications,death_certificates).
-listed_as_underlying_cause(diabetes_mellitus,death_certificates).
attributable_deaths(high_blood_glucose,2200000,worldwide).
attributable_deaths(cardiovascular_complications,2200000,worldwide).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,diabetes_deaths,4000000,2017).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,more_developed_countries).
more_common(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,low_income_countries).
greatest_increase(diabetes_rates,middle_income_countries).
proportion_percent_above(diabetic_deaths,low_income_countries,80).
proportion_percent_above(diabetic_deaths,middle_income_countries,80).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected(diabetes_prevalence,asia).
fastest_increase_expected(diabetes_prevalence,africa).
probably(most_people_with_diabetes_live_in(asia_and_africa,2030)).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
high_in(energy_dense_foods,sugar) :- not -high_in(energy_dense_foods,sugar).
high_in(energy_dense_foods,saturated_fats) :- not -high_in(energy_dense_foods,saturated_fats).
also_called(western_style_diet,nutrition_transition_diet).
marked_by(global_nutrition_transition,energy_dense_foods).
marked_by(global_nutrition_transition,nutrient_poor_foods).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_percent(diabetes_cases_global,48,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
year(prevalence_prediabetes,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
date_year_bce(egyptian_manuscript,1500).
mentions(egyptian_manuscript,excessive_urine_emptying).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,recommended_drink,excessive_urine_emptying).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(apollonius_of_memphis,diabetes,230,bce).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
cases_seen(galen,2).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ reason(rare_in_roman_empire,diet_and_lifestyle) }.
{ reason(rare_in_roman_empire,symptoms_observed_late) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_of_the_urine).
latin_name(diarrhea_of_the_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified(indian_physicians,diabetes_mellitus,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(urine_sweet_taste,honey_like).
expected(urine_saltish,hypothesis_salts).
hypothesis(author,blood_dissolution,causes_urine_flow).
hypothesis(author,salt_combination,causes_blood_dissolution).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-salt_taste(urine,present).
reason(urine_lacks_salt_taste,different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
different_kind(salts,fixed).
different_kind(salts,volatile).
reduces(mingling_salts_with_acid,sharpness_of_both).
-salty(urine,diabetes_mellitus).
evident_from(experiments,chymists).
effect(mingling_salts_with_acid,sharpness,rebated).
effect(mingling_salts_with_acid,sharpness,lost).
-reason_to_wonder(urine_in_diabetes,not_salty).
-salty(urine_in_diabetes).
explained_by(not_salty,sharpness_rebated).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweet(urine,diabetes_mellitus,wonderfully).
similar_to(urine_in_diabetes,sugar).
similar_to(urine_in_diabetes,honey).
difficulty(cause_of_urine_sweetness,hard_to_untie).
stated_by(urine_sweetness_difficulty,thomas_willis).
stated_in_year(thomas_willis,1684).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_with_detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
lived_in_period(aretaeus_of_cappadocia,second_century_ce).
lived_in_period(aretaeus_of_cappadocia,early_third_century_ce).
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief_in(aretaeus_of_cappadocia,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_work,west).
unknown_until_year(aretaeus_work,1552).
published(first_latin_edition,venice,1552).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_types(sushruta,diabetes_mellitus).
identified_as_separate_types(charaka,diabetes_mellitus).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_period(two_diabetes_types,400,500,ce).
first_time_identified(two_diabetes_types).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before_early_20th_century).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
isolated(frederick_banting,insulin,1921).
isolated(charles_best,insulin,1921).
purified(frederick_banting,insulin,1922).
purified(charles_best,insulin,1922).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_of_insulin,development_of_nph).
developed_in_decade(nph,1940).
type_of(nph,long_acting_insulin).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
comes_from(diabetes,latin_diabetes).
comes_from(latin_diabetes,greek_diabetes).
literal_meaning(greek_diabetes,passer_through).
literal_meaning(greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,second_century_ce).
intended_meaning(diabetes,excessive_discharge_of_urine).
name_of(diabetes,diabetes_mellitus).
nationality(aretaeus_of_cappadocia,ancient_greek).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimately_comes_from(diabetes,diabainein).
meaning(diabainein,pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
form_of(diabetes,diabete).
recorded_in_year(diabetes,1425).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
comes_from(mellitus,mellitus_latin).
meaning(mellitus_latin,sweetened_with_honey).
meaning(mellitus_latin,honey_sweet).
root_of(mel,mellitus_latin).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffix_of(itus,mellitus_latin).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation_for(mellitus,diabetes_mellitus).
noticed(thomas_willis,honey_sweet_taste,urine_in_diabetes_mellitus).
taste(urine,diabetes_mellitus,honey_sweet).
name_of(honey_sweet_taste,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
taste(urine,diabetes_insipidus,tasteless).
noticed_earlier(sweet_urine_taste,ancient_greeks).
noticed_earlier(sweet_urine_taste,chinese).
noticed_earlier(sweet_urine_taste,egyptians).
noticed_earlier(sweet_urine_taste,indians).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
results_from(st_vincent_declaration,international_efforts).
improves(international_efforts,care,diabetes_mellitus).
declared_in_year(st_vincent_declaration,1989).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_care,quality_of_life).
important(improving_care,life_expectancy).
important(improving_care,economy).
drain(expenses,diabetes_mellitus,health,major).
drain(expenses,diabetes_mellitus,productivity_resources,major).
affects_resources(diabetes_mellitus,healthcare_systems).
affects_resources(diabetes_mellitus,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_national_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
used_to(national_diabetes_programmes,improve_treatment).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
directed_against(diabetes_stigma,diabetes_patients).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_of_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_of_poor_lifestyle).
applies_particularly(diabetes_stigma,type_2_diabetes).
other_causes(diabetes_mellitus,genetics).
other_causes(diabetes_mellitus,social_determinants_of_health).
stems_from(diabetes_stigma,unhealthy_food_idea) :- not -stems_from(diabetes_stigma,unhealthy_food_idea).
about(unhealthy_food_idea,unhealthy_food_choices).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs(diabetes_patients,themselves) }.
% s279: Often these cases of diabetes self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depres
associated_with(diabetes_self_stigma,diabetes_distress,higher) :- not -associated_with(diabetes_self_stigma,diabetes_distress,higher).
associated_with(diabetes_self_stigma,self_efficacy,lower) :- not -associated_with(diabetes_self_stigma,self_efficacy,lower).
associated_with(diabetes_self_stigma,depression_rate,higher) :- not -associated_with(diabetes_self_stigma,depression_rate,higher).
associated_with(diabetes_self_stigma,provider_patient_interaction,poorer) :- not -associated_with(diabetes_self_stigma,provider_patient_interaction,poorer).
% s280: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,between_countries,widely).
varies(diabetes_burden,within_countries,widely).
varies(access_to_care,between_countries,widely).
varies(access_to_care,within_countries,widely).
% s281: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
period(diabetes_prevalence_rise,1990,2022).
faster_rise(diabetes_prevalence,low_middle_income_countries,high_income_countries).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_30_plus_with_diabetes,not_taking_medication,majority).
year(not_taking_medication_finding,2022).
lowest(treatment_coverage,low_middle_income_countries).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
pooled_analysis_studies(1108).
especially(low_middle_income_countries).
gap_widened(treatment_coverage,women,56,78,percentage_points,1990,2022).
gap_widened(treatment_coverage,men,43,71,percentage_points,1990,2022).
proportion(countries,treatment_lagging_prevalence,most).
proportion(low_middle_income_countries,treatment_lagging_prevalence,most).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,2021).
availability(essential_diabetes_medicines,global,facilities,80,percent).
availability(essential_diabetes_medicines,low_income_countries,facilities,50,percent).
availability(essential_diabetes_medicines,lower_middle_countries,facilities,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,2024).
unaware_of_diabetes(adults_20_79,252000000,2024).
% s286: Diabetes risk also differs between ethnic groups.
risk_differs(diabetes_mellitus,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_development(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_development(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_of(british_pakistani_participants).
study_of(british_bangladeshi_participants).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
bmi_lower(high_genetic_risk_group,3,kg_per_m2).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
compared_with(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
disparity_documented(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_period(australia,2018,2019).
higher_rate(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,reported_diabetes,"2.8").
likelihood_ratio(first_nations_adults,non_indigenous_adults,high_blood_sugar,"2.8").
prevalence(first_nations_adults,reported_diabetes,17,percent).
prevalence(first_nations_adults,high_blood_sugar,17,percent).
prevalence(non_indigenous_adults,reported_diabetes,"6.1",percent).
prevalence(non_indigenous_adults,high_blood_sugar,"6.1",percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
risk(socioeconomic_disadvantage,diabetes_mellitus,higher).
proportion(settings,socioeconomic_disadvantage_higher_risk,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23).
associated_with(lower_education,type_2_diabetes,higher_incidence).
associated_with(lower_occupation,type_2_diabetes,higher_incidence).
associated_with(lower_income,type_2_diabetes,higher_incidence).
relative_risk_range(socioeconomic_disadvantage,type_2_diabetes,"1.3","1.4").
limited(data,low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
less_consistent(socioeconomic_disadvantage,type_2_diabetes,elsewhere).
systematic_review(china).
probably(associated_with(lower_education,higher_prevalence_type_2_diabetes)).
unclear(income,type_2_diabetes,china).
unclear(occupation,type_2_diabetes,china).
proportion(rapidly_developing_countries,opposite_pattern,some).
{ opposite_pattern(developing_countries) }.
rapidly_developing(developing_countries).
income_level(developing_countries,low_and_middle).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,diabetes_mellitus,"13.9",percent,2022).
prevalence(men,diabetes_mellitus,"14.3",percent,2022).
similar(prevalence_women,prevalence_men).
higher_in(prevalence,men,high_income_western_countries).
higher_in(prevalence,women,sub_saharan_africa).
higher_in(prevalence,women,latin_america_caribbean).
higher_in(treatment_coverage,women,high_income_western_countries).
higher_in(treatment_coverage,women,latin_america_caribbean).
higher_in(treatment_coverage,men,sub_saharan_africa).
proportion(regions,prevalence_pattern,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
relative_risk(women_with_type_2_diabetes,cardiovascular_disease,higher).
relative_risk(women_with_type_2_diabetes,death,higher).
absolute_cardiovascular_mortality(men,higher).
less_likely(women_with_type_2_diabetes,guideline_recommended_risk_reduction).
particularly(younger_women).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_ethnic_minorities,diabetes_mellitus).
prevalence(minorities,diabetes_mellitus,higher).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance_more_than(hispanic_latino_adults,type_2_diabetes,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk(asians,diabetes_mellitus,increased).
develops_at(asians,diabetes_mellitus,lower_bmi).
causes(lower_bmi_development,differences_in_visceral_fat).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at(asians,diabetes_mellitus,younger_age).
develops_at(asians,diabetes_mellitus,lower_body_fat).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
undiagnosed_ratio(asian_american_people,1,3).
undiagnosed_ratio(nation_average,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(neuropathic_symptom_patients,patients_without_symptoms,unemployed,2).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
location(neuropathic_symptoms,feet).
location(neuropathic_symptoms,hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(united_states,lowest_income_communities,526,per_10000,2010).
er_visit_rate(united_states,highest_income_communities,236,per_10000,2010).
higher_than(er_visit_lowest_income,er_visit_highest_income).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_er_visits(united_states,uninsured,"9.4",percent,2010).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example_of(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women_with_diabetes,men_with_diabetes,housebound,3).
causes(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seek_more_help(women_with_diabetes).
receive_less_help(women_with_diabetes,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with_care(transgender_people,diabetes_mellitus).
less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_1,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
proportion(former_terms,replaced_by_type_2,several).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(diabetes_types_beyond_two).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
used_to(sugar_diabetes,differentiate_from_insipidus).
differentiates(sugar_diabetes,diabetes_mellitus,diabetes_insipidus).
% s315: Diabetes insipidus is an unrelated disease with symptoms that can mimic diabetes mellitus.
-related(diabetes_insipidus,diabetes_mellitus).
{ mimics(diabetes_insipidus,diabetes_mellitus) }.
% s316: Diabetes can occur in mammals or reptiles.
{ occurs_in(diabetes_mellitus,mammals) }.
{ occurs_in(diabetes_mellitus,reptiles) }.
% s317: Birds do not develop diabetes because of their unusually high tolerance for elevated blood glucose levels.
-develops(birds,diabetes_mellitus).
tolerance(birds,elevated_blood_glucose,unusually_high).
-develops(birds,diabetes_mellitus) :- tolerance(birds,elevated_blood_glucose,unusually_high).
% s318: There is some indication that amphibians have the ability to develop diabetes.
indication(amphibians,ability_to_develop_diabetes,some).
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_affected_age(diabetes_mellitus,middle_aged_animals) :- not -most_affected_age(diabetes_mellitus,middle_aged_animals).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
more_prone(male_cats,female_cats,diabetes_mellitus) :- not -more_prone(male_cats,female_cats,diabetes_mellitus).
source_qualifier(more_prone(male_cats,female_cats,diabetes_mellitus),some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(all_breeds,diabetes_mellitus) }.
applies_to_species(affected_by_all_breeds,dogs).
applies_to_species(affected_by_all_breeds,cats).
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
proportion(small_dog_breeds,develop_diabetes,some).
likelihood(small_dog_breeds,develop_diabetes,particularly_high).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similarity(feline_diabetes,type_2_diabetes,striking).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other breeds.
risk(burmese,diabetes_mellitus,higher).
risk(russian_blue,diabetes_mellitus,higher).
risk(abyssinian,diabetes_mellitus,higher).
risk(norwegian_forest_cat,diabetes_mellitus,higher).
comparison_group(higher_risk_breeds,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
risk(overweight_cats,diabetes_mellitus,higher).
% s326: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_relates_to(diabetes_mellitus,fluid_loss) }.
{ symptom_relates_to(diabetes_mellitus,polyuria) }.
{ course(diabetes_mellitus,insidious) }.
% s327: Diabetic animals are more prone to infections.
proneness(diabetic_animals,infections,higher).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complication(long_term_complications,diabetes_mellitus).
recognized_in(long_term_complications,humans).
frequency(long_term_complications,animals,much_rarer).
higher_than(frequency_in_humans,frequency_in_animals).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
emergency_example(diabetes_mellitus,ketoacidosis).
similar(treatment_principles_animals,treatment_principles_humans).
similar(emergency_management_animals,emergency_management_humans).
