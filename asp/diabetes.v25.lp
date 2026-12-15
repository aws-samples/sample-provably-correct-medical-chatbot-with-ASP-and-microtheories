% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,common).
characterized_by(diabetes_mellitus,blood_sugar_level(sustained,high)).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,insulin_production(pancreas,reduced)).
caused_by(diabetes_mellitus,cell_response_to_insulin(bodily_cells,unresponsive)).
produces(pancreas,insulin).
is_a(insulin,hormone).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus).
classic_symptom(polydipsia,diabetes_mellitus).
classic_symptom(polyuria,diabetes_mellitus).
classic_symptom(polyphagia,diabetes_mellitus).
classic_symptom(weight_loss,diabetes_mellitus).
classic_symptom(blurred_vision,diabetes_mellitus).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
three_ps(polydipsia).
three_ps(polyuria).
three_ps(polyphagia).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complication,diabetes_mellitus) } :- untreated(diabetes_mellitus).
has_many(diabetes_mellitus,health_complication,many).
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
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
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(resolves_after,shortly).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(beta_cell_attack,insulin_production).
caused_by(type_1_diabetes,beta_cell_attack).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_early_in_life(type_1_diabetes) :- not -develops_early_in_life(type_1_diabetes).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
caused_by(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- insulin_resistance(body).
-absorbed_by(glucose,bodily_cells) :- insulin_resistance(body).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ caused_by(diabetes_mellitus,genetic_condition) }.
{ caused_by(diabetes_mellitus,pancreatic_disease) }.
{ caused_by(diabetes_mellitus,medication) }.
{ caused_by(diabetes_mellitus,chemical) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(pancreatitis,pancreatic_disease).
example_of(glucocorticoid,medication).
example_of(organ_transplant_drug,medication).
used_after(organ_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people(diabetes_mellitus,worldwide,200,million,1990).
diagnosed_people(diabetes_mellitus,worldwide,828,million,2024).
trend(diagnosed_people,diabetes_mellitus,increased,sharply).
period(trend,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(people_with_diabetes,unaware_of_condition,majority).
ratio_above(people_with_diabetes,unaware_of_condition,1,2).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adult_population,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
higher_than(diagnosed_people(diabetes_mellitus,worldwide),projection(diabetes_mellitus,adults,783,million,2045)).
projection(diabetes_mellitus,adults,783,million,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing,continuing).
increase_most_dramatic_in(prevalence,low_middle_income_countries).
leading_cause_of_death(diabetes_mellitus,low_middle_income_countries,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_mellitus,global,760,billion_us_dollars,yearly).
estimated(expenditure).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(polydipsia,diabetes_mellitus).
common_symptom(frequent_urination,diabetes_mellitus).
common_symptom(extreme_hunger,diabetes_mellitus).
common_symptom(unexplained_weight_loss,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue).
non_specific(blurred_vision).
non_specific(sweet_smelling_urine).
non_specific(sweet_smelling_semen).
non_specific(genital_itchiness).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(people_with_diabetes,asymptomatic,half).
{ asymptomatic(people_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(onset_of_type_1_diabetes,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(type_2_patient,many,years) }.
{ asymptomatic_for(type_1_patient,many,years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- significant_dysfunction(beta_cell).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
leads_to(excessive_ketone_body_production,diabetic_ketoacidosis_sign).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_breath_smell,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
sign(consciousness_level_decrease,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
caused_by(diabetic_ketoacidosis,ketone_body_production(excessive)).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency).
complication_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
leads_to(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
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
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_symptom_threshold) }.
{ -appear_before(mild_symptom,cognitive_deterioration) } :- lowered(glycemic_symptom_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
located_on(acanthosis_nigricans,skin).
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
major(long_term_complication,vascular_damage).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
multiplies_risk(diabetes_mellitus,cardiovascular_disorder,2).
share_of_deaths_due_to(people_with_diabetes,coronary_artery_disease,75,percent).
approximate(share_deaths,coronary_artery_disease).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
occurs_in(microvascular_disease,diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retina_damage,diabetic_retinopathy).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,eye) }.
{ causes(diabetes_mellitus,cataract) }.
{ causes(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(people_with_diabetes,optometrist,1,yearly).
recommended_visit(people_with_diabetes,ophthalmologist,1,yearly).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_patients(diabetic_nephropathy,dialysis,united_states,above,50,percent).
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
cause_rank(diabetic_foot_problem,amputation,most_common).
amputation_site(amputation,lower_limb).
-traumatic(amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstone) }.
based_on(causal_link_hypothesis,extensive_data).
based_on(causal_link_hypothesis,gallstone_case).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(people_with_diabetes,gallstone,people_without_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
higher_risk(people_with_diabetes,cognitive_decline,people_without_diabetes).
greater_rate(people_with_diabetes,cognitive_decline,people_without_diabetes).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk(earlier_diagnosis,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
predisposes_to(insulin_treatment,falls,elderly) :- not -predisposes_to(insulin_treatment,falls,elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus,more_than_thought).
{ combination_of_forms(people_with_diabetes) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type(type_1_diabetes,diabetes_mellitus,age(below,20,years)).
-used(juvenile_onset_diabetes).
older_term(juvenile_onset_diabetes,type_1_diabetes).
{ onset_in(type_1_diabetes,adulthood) }.
no_longer_used_because(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islet).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subtype(immune_mediated,type_1_diabetes).
subtype(idiopathic,type_1_diabetes).
cause(idiopathic,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
mechanism(immune_mediated,t_cell_autoimmune_attack).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_level(type_1_patient,irregular) :- not -blood_sugar_level(type_1_patient,irregular).
blood_sugar_level(type_1_patient,unpredictable) :- not -blood_sugar_level(type_1_patient,unpredictable).
caused_by(irregular_blood_sugar,insulin(very_low)).
caused_by(irregular_blood_sugar,counter_response_to_hypoglycemia(impaired)).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
inherited(type_1_diabetes,partly).
influences_risk(multiple_genes,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggered_by(type_1_diabetes,environmental_factor) } :- genetically_susceptible(P).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,virus_trigger_hypothesis,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
research_status(diabetes_gene,ongoing).
investigated(gene_mutation,beta_cell_insulin_production).
narrowed_down(diabetes_gene,scientists).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_gene,genetic_risk).
example_of(metabolism,environmental_response_gene).
example_of(pregnancy_symptom,environmental_response_gene).
example_of(autoimmune_disorder_development,environmental_response_gene).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
informs(twin_diabetes_rate,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance(monozygotic_twins,type_1_diabetes),concordance(dizygotic_twins,type_1_diabetes)).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate(type_2_diabetes),sibling_rate(type_1_diabetes)).
degree(sibling_rate,much_greater).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_data,environmental_factor_in_type_2,large).
indicates(twin_data,genetic_factor_in_type_1,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,50,percent).
approximate(concordance_rate).
measures(concordance_rate,monozygotic_twins,both_affected).
unit_of(concordance_rate,percent).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-genetic(type_1_diabetes,fully).
indicates(twin_studies,inherited_risk,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
compared_with(onset_speed(lada),onset_speed(type_1_diabetes_in_children)).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
proportion(people,use_term_type_1_5_diabetes,some).
used_because(type_1_5_diabetes,lada_onset_differs).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,adults,higher_than_type_1_diabetes).
-sufficient_for(insulin_production(lada),healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
insulin_secretion(type_2_diabetes,relatively_reduced).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(insulin_resistance,insulin_receptor).
occurs_in(insulin_resistance,type_2_diabetes).
affects(insulin_resistance,body_tissue).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defect,specific).
involved_in(insulin_receptor_defect,insulin_resistance).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_cases,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_evidence_before_criteria,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
{ alternative_forms(impaired_fasting_glucose,impaired_glucose_tolerance) }.
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_change) }.
{ reversed_by(prediabetes_progression,lifestyle_change) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_drug) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_drug) }.
{ slowed_by(prediabetes_progression,liver_glucose_reducing_drug) }.
{ reversed_by(prediabetes_progression,liver_glucose_reducing_drug) }.
progression(prediabetes,type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
defined_as(obesity,bmi(above,30,kg_per_m2)).
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with_share(excess_body_fat,type_2_diabetes,chinese_and_japanese_people,30,percent).
associated_with_share(excess_body_fat,type_2_diabetes,european_and_african_people,between,60,80,percent).
associated_with_share(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_with_share(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreased_risk(polyunsaturated_fat,type_2_diabetes).
decreased_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice,diabetes_mellitus) }.
especially_in(excessive_white_rice,chinese_people).
especially_in(excessive_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increased_risk(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
includes(side_effects,metabolic_abnormalities).
includes(side_effects,dyslipidemia).
includes(side_effects,weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,insulin_secretion,relatively_inadequate).
involves(gestational_diabetes,insulin_responsiveness,relatively_inadequate).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,pregnancies,between,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(pregnant_women,gestational_diabetes,between,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,hormone_increase).
increase(insulin_antagonist_hormone,pregnancy).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_after_pregnancy(women_with_gestational_diabetes,other_diabetes_form,between,5,10,percent).
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,careful_medical_supervision,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
untreated_can_damage(gestational_diabetes,fetus).
untreated_can_damage(gestational_diabetes,mother).
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormality).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformation).
defined_as_description(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(high_fetal_insulin,fetal_surfactant_production) }.
{ causes(high_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_from(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_when(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_when(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed_when(caesarean_section,macrosomia_injury_risk) }.
risk(macrosomia,injury,increased).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_intervention) }.
{ involves(postpartum_screening,lifestyle_intervention) }.
{ involves(postpartum_screening,drug_intervention) }.
recommended_because(postpartum_interventions,higher_type_2_diabetes_risk).
risk_ratio(type_2_diabetes,gd_history_women,10,times).
history_of(gd_history_women,gestational_diabetes).
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
due_to(mody,single_gene_mutation).
has_many(mody,gene_mutation_cause,several).
causes(single_gene_mutation,insulin_production_defect).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types).
share_of_cases(mody,diabetes_mellitus,between,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_with(mody,age_at_presentation,gene_defect).
varies_with(mody,severity,gene_defect).
subtype_count(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
alias(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,insulin_production,decreased).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes,ketonuria).
-develops(type_5_diabetes,ketosis).
develops(type_1_diabetes,ketonuria).
develops(type_1_diabetes,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_entity(malnutrition_related_diabetes,e12).
deprecated_by(malnutrition_related_diabetes,who).
deprecated_in_year(malnutrition_related_diabetes,1999).
previously_deprecated(malnutrition_related_diabetes).
icd_10_published_in_year(1992).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
proportion(diabetes_cases,caused_by_receptor_nonresponse,some).
-differs_in(insulin_levels,receptor_resistance_diabetes,normal).
separates_from_type_2(receptor_resistance_diabetes,normal_insulin_levels).
frequency(receptor_resistance_diabetes,very_uncommon).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutation,beta_cell_dysfunction) }.
types_of(genetic_mutation,autosomal).
types_of(genetic_mutation,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action) }.
proportion(diabetes_cases,genetic_abnormal_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ causes(extensive_pancreatic_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage).
example_of(cystic_fibrosis,extensive_pancreatic_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonist_hormones,diabetes_mellitus) }.
resolves_when_removed(diabetes_mellitus,hormone_excess) :- not -resolves_when_removed(diabetes_mellitus,hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(drugs_and_toxins,increase_insulin_resistance,some).
especially(glucocorticoids,increase_insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
hallmark(insulin_resistance,type_2_diabetes).
defined_as(double_diabetes,type_1_patient).
defined_as_condition(double_diabetes,insulin_resistance).
defined_as_condition(double_diabetes,type_2_family_history).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
termed(insulin_resistance_in_brain,type_3_diabetes).
caused_by(insulin_resistance_in_brain,alzheimers_disease).
proportion(researchers,use_term_type_3_diabetes,some).
rejected_because(type_3_diabetes,confusion_with_other_type_3).
has_many(researchers,label_rejecter,some).
rejects(label_rejecter,type_3_diabetes).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood).
uptake_into(glucose,most_cells).
especially(liver,glucose_uptake).
especially(adipose_tissue,glucose_uptake).
especially(muscle,glucose_uptake).
exception(smooth_muscle,insulin_regulation).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because(central_role,insulin_regulates_glucose_uptake).
applies_to(central_role,diabetes_mellitus).
applies_to(central_role,all_forms).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption).
glucose_source(body,glycogen_breakdown).
glucose_source(body,gluconeogenesis).
has_many(body,glucose_source,three).
defined_as_description(glycogenolysis,glycogen_breakdown).
storage_form(glycogen,glucose).
found_in(glycogen,liver).
defined_as_description(gluconeogenesis,glucose_generation).
source_substrate(gluconeogenesis,non_carbohydrate).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glycogen_storage) }.
{ stimulates(insulin,fat_cell_glucose_transport) }.
{ stimulates(insulin,muscle_cell_glucose_transport) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
found_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
follows(rising_blood_glucose,eating) :- not -follows(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
proportion_of_cells(insulin_using_cells,body,2,3).
used_to(insulin,absorb_glucose_from_blood).
used_for(glucose,fuel).
used_for(glucose,conversion_to_other_molecules).
used_for(glucose,storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
result_in(lower_blood_glucose,decreased_insulin_release).
source_of(beta_cell,insulin_release).
decreased(insulin_release,beta_cell).
result_in(lower_blood_glucose,glycogen_breakdown).
breakdown_product(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
is_a(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
degree(glycogen_breakdown,controlled_by_glucagon,mainly).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells_requiring_glucose) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscle) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells_requiring_glucose) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,liver) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,muscle) :- cell_response_to_insulin(poor).
-absorbed_properly(glucose,body_cells_requiring_glucose) :- insulin_quality(defective).
-stored_appropriately(glucose,liver) :- insulin_quality(defective).
-stored_appropriately(glucose,muscle) :- insulin_quality(defective).
synonym(insulin_resistance,poor_insulin_response).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
net_effect(insufficient_insulin,blood_glucose_level,persistently_high).
net_effect(poorly_effective_insulin,blood_glucose_level,persistently_high).
net_effect(defective_insulin,blood_glucose_level,persistently_high).
net_effect(insufficient_insulin,protein_synthesis,poor).
net_effect(poorly_effective_insulin,protein_synthesis,poor).
net_effect(defective_insulin,protein_synthesis,poor).
net_effect(insufficient_insulin,metabolic_derangement,other).
net_effect(complete_insulin_deficiency,metabolic_acidosis,present).
net_effect(complete_insulin_deficiency,metabolic_acidosis,present) :- not -net_effect(complete_insulin_deficiency,metabolic_acidosis,present).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidney,glucose) :- blood_glucose(too_much); duration(long).
reaches(kidney,reabsorption_threshold) :- blood_glucose(too_much); duration(long).
passed_out_via(extra_glucose,urine) :- blood_glucose(too_much); duration(long).
name_of(glycosuria,glucose_passed_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
results_in(glycosuria,urine_production,increased).
name_of(polyuria,increased_urine_production).
results_in(glycosuria,fluid_loss,increased).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(blood_volume,body_cell_water).
replaced_from(blood_volume,body_compartment_water).
mechanism(blood_volume_replacement,osmosis).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
name_of(polydipsia,thirst_increased).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,food_intake,excessive).
name_of(polyphagia,food_intake_excessive).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one,listed_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_of_method,different_day) :- absent(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose,diabetes_mellitus).
reason_for(fasting_glucose,ease_of_measurement).
reason_for(fasting_glucose,time_commitment_of_gtt).
time_commitment(glucose_tolerance_test,considerable).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
defined_as(diagnostic_for_diabetes_mellitus,two_fasting_glucose_measurements(at_least,70,tenth_mmol_per_l)).
defined_as(diagnostic_for_diabetes_mellitus,two_fasting_glucose_measurements(at_least,126,mg_per_dl)).
according_to(current_definition,diagnostic_for_diabetes_mellitus).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
defined_as(impaired_fasting_glucose,fasting_glucose(between,61,69,tenth_mmol_per_l)).
defined_as(impaired_fasting_glucose,fasting_glucose(between,110,125,mg_per_dl)).
according_to(who,impaired_fasting_glucose).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
defined_as(impaired_glucose_tolerance,plasma_glucose_2h_after_75g_load(between,78,111,tenth_mmol_per_l)).
defined_as(impaired_glucose_tolerance,plasma_glucose_2h_after_75g_load(between,140,200,mg_per_dl)).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
defined_as(impaired_fasting_glucose_ada,fasting_glucose(between,56,69,tenth_mmol_per_l)).
defined_as(impaired_fasting_glucose_ada,fasting_glucose(between,100,125,mg_per_dl)).
uses_since_year(ada,impaired_fasting_glucose_ada,2003).
differs_slightly_from(impaired_fasting_glucose_ada,impaired_fasting_glucose).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,risk_determination_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,death_risk_determination).
applies_to(death_risk_determination,any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known(specific_preventive_measure,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes,strong) }.
{ predictor(multiple_antibodies,type_1_diabetes,strong) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
accounts_for(type_2_diabetes,diabetes_mellitus,between,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevented_by(type_2_diabetes,normal_body_weight).
prevented_by(type_2_diabetes,physical_activity).
prevented_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity(above,90,minutes_per_day),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_dietary_change(diet_rich_in_fiber).
effective_dietary_change(choosing_good_fats).
example_of(polyunsaturated_fat,good_fat).
found_in(polyunsaturated_fat,nut).
found_in(polyunsaturated_fat,vegetable_oil).
found_in(polyunsaturated_fat,fish).
effective_dietary_change(whole_grain_diet).
rich_in(whole_grain_diet,whole_grain).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complication).
{ important_preventive_measure(smoking_cessation) }.
reason_for(smoking_cessation,tobacco_association_with_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar(type_2_diabetes,modifiable_risk_factor,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
determinant_reflects(diabetes_mellitus,globalization).
determinant_reflects(diabetes_mellitus,urbanization).
determinant_reflects(diabetes_mellitus,population_aging).
determinant_reflects(diabetes_mellitus,health_policy_environment).
evidence(growing,determinant_reflection).
determinant_of(determinant_reflection,diabetes_mellitus).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(comorbidity,medical_expense,significant).
impact(comorbidity,related_cost,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely,diabetes_patients,respiratory_infection).
demonstrated(more_likely,diabetes_patients,urinary_tract_infection).
demonstrated(more_likely,diabetes_patients,skin_infection).
demonstrated(more_likely,diabetes_patients,atherosclerosis).
demonstrated(more_likely,diabetes_patients,hypertension).
demonstrated(more_likely,diabetes_patients,chronic_kidney_disease).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complication_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,infection).
more_likely(diabetes_patients,covid_19).
prevalence(covid_19,diabetes_patients,between,53,355,tenth_percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
reason_for(adequate_glycemic_control,critical_to_managing_diabetes).
used_to(adequate_glycemic_control,prevent_complication).
used_to(adequate_glycemic_control,postpone_complication).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorder,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes,autoimmune_disorder,27,percent).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_patient,between,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar,close_to_normal).
-causes(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
example_of(insulin,appropriate_medication).
example_of(oral_medication,appropriate_medication).
accomplished_with(near_normal_glycemia,dietary_change) :- not -accomplished_with(near_normal_glycemia,dietary_change).
accomplished_with(near_normal_glycemia,exercise) :- not -accomplished_with(near_normal_glycemia,exercise).
accomplished_with(near_normal_glycemia,weight_loss) :- not -accomplished_with(near_normal_glycemia,weight_loss).
accomplished_with(near_normal_glycemia,appropriate_medication) :- not -accomplished_with(near_normal_glycemia,appropriate_medication).
blood_sugar(near_normal_glycemia,close_to_normal).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
reason_for(learning_about_diabetes,fewer_complications).
frequency(complication,well_managed_blood_sugar,less_common).
severity(complication,well_managed_blood_sugar,less_severe).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problem).
{ accelerates(other_health_problem,negative_effect_of_diabetes) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,negative_effect_of_diabetes) }.
{ accelerates(high_blood_pressure,negative_effect_of_diabetes) }.
{ accelerates(metabolic_syndrome,negative_effect_of_diabetes) }.
{ accelerates(obesity,negative_effect_of_diabetes) }.
{ accelerates(lack_of_regular_exercise,negative_effect_of_diabetes) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
used_to(specialized_footwear,relieve_foot_pressure).
used_to(specialized_footwear,reduce_risk).
risk_of(diabetic_foot_ulcer,specialized_footwear).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,type_2_diabetes_self_management,severe_mental_illness).
insufficient_evidence(similar_results,type_2_diabetes_self_management,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,treatment_education) }.
{ benefits_from(diabetes_patients,dietary_change) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(education,short_term_blood_glucose,within_acceptable_bounds).
goal(education,long_term_blood_glucose,within_acceptable_bounds).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases(weight_loss,cardiovascular_disease_risk) }.
{ results_in(weight_loss,partial_remission) }.
{ prevents(weight_loss,prediabetes_progression) }.
progression(prediabetes_progression,prediabetes,type_2_diabetes).
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended_for(mediterranean_diet,diabetes_patients) :- not -recommended_for(mediterranean_diet,diabetes_patients).
recommended_for(low_carbohydrate_diet,diabetes_patients) :- not -recommended_for(low_carbohydrate_diet,diabetes_patients).
recommended_for(dash_diet,diabetes_patients) :- not -recommended_for(dash_diet,diabetes_patients).
-supports_evidence(dietary_pattern_over_others).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
viable_approach(low_carbohydrate_diet,type_2_diabetes_patient).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_patient).
condition_for(cannot_meet_glycemic_targets,low_carbohydrate_diet).
condition_for(reducing_antiglycemic_medication_priority,low_carbohydrate_diet).
according_to(ada,reducing_carbohydrate_intake,strongest_evidence).
evidence_for(strongest_evidence,glycemia_improvement).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patient).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweetener,sugar).
compared(cochrane_review_2020,non_nutritive_sweetener,placebo).
compared(cochrane_review_2020,non_nutritive_sweetener,tagatose).
is_a(tagatose,nutritive_low_calorie_sweetener).
result_clarity(cochrane_review_2020,hba1c,unclear).
result_clarity(cochrane_review_2020,body_weight,unclear).
result_clarity(cochrane_review_2020,adverse_event,unclear).
identified_in_year(cochrane_review_2020,2020).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,diabetes_complication).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effect).
-reported(cochrane_review_2020_studies,quality_of_life).
kind_of(quality_of_life,health_related).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent_in(type_1_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
share_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(type_2_diabetes,ethnicity).
risk_factor(type_2_diabetes,family_history).
risk_factor(type_2_diabetes,sedentary_lifestyle).
risk_factor(type_2_diabetes,unhealthy_diet).
risk_factor(type_2_diabetes,mother_with_gestational_diabetes).
risk_factor(type_2_diabetes,female_gender).
risk_factor(type_2_diabetes,obesity).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk(children_with_type_2_diabetes,complication).
complication_type(insulin_resistance,children_with_type_2_diabetes).
complication_type(hyperglycemia,children_with_type_2_diabetes).
complication_type(polyuria,children_with_type_2_diabetes).
complication_type(ketosis,children_with_type_2_diabetes).
complication_type(dehydration,children_with_type_2_diabetes).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_diabetes_complication).
needed_to_prevent(screening,long_term_diabetes_complication).
needed_to_prevent(treatment,long_term_diabetes_complication).
needed_to_prevent(education,long_term_diabetes_complication).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)).
screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)).
screening_condition(children_with_risk_factors,risk_factor_count(at_least,2)).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_blood_glucose(above,200,mg_per_dl)).
diagnostic_criterion(type_2_diabetes,children_with_overt_symptoms,fasting_blood_glucose(above,126,mg_per_dl)).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates_by(type_1_from_type_2,fasting_blood_insulin) }.
{ differentiates_by(type_1_from_type_2,c_peptide) }.
{ differentiates_by(type_1_from_type_2,autoantibodies) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2_diabetes,exercise(at_least,60,minutes_daily)).
lifestyle_change(children_with_type_2_diabetes,screen_time,reduced).
lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
used_upon_diagnosis(metformin,dose(500,mg_per_day)).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_when(insulin,children,blood_glucose(above,250,mg_per_dl),hba1c(above,85,tenth_percent)).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
required_property(diabetes_management_children,committed).
required_property(diabetes_management_children,continuous).
used_to(integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(children_diabetes_team,pediatric_endocrinologist) }.
{ team_member(children_diabetes_team,diabetes_specialist_nurse) }.
{ team_member(children_diabetes_team,registered_dietitian) }.
{ team_member(children_diabetes_team,psychologist) }.
{ team_member(children_diabetes_team,social_worker) }.
{ team_member(children_diabetes_team,child_life_specialist) }.
{ team_member(children_diabetes_team,pediatric_diabetes_physician) }.
trained_in(pediatric_diabetes_physician,pediatric_diabetes).
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
goal(health_care_team,empower(child,informed_decisions)).
goal(child_family,empower(child,informed_decisions)).
aims_to(health_care_team,empower_child_informed_decisions).
aims_to(child_family,empower_child_informed_decisions).
purpose(informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowering_blood_sugar,most).
acts_by(diabetes_medication,lowering_blood_sugar).
has_many(diabetes_medication,mechanism,many).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(people_with_diabetes,tight_glucose_control).
complication_example(kidney_problems,diabetes_mellitus).
complication_example(eye_problems,diabetes_mellitus).
consensus(broad,tight_glucose_control).
defined_as(tight_glucose_control,glucose_within_normal_range).
keeps_within(tight_glucose_control,blood_glucose,normal_range).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(hypoglycemia,older_people_with_diabetes,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
has_many(anti_diabetic_medication,class,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
injectable_treatment(insulin).
injectable_treatment(glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
evidence(metformin,decreases_mortality,good).
recommended_because(metformin,decreases_mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
mechanism(metformin,decrease_liver_glucose_production).
mechanism(metformin,increase_peripheral_glucose_storage).
increases(metformin,glucose_stored,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_group,type_2_diabetes) }.
proportion(other_drug_group,decreases_blood_sugar,several).
mainly_oral(other_drug_group).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
includes(other_drug_group,insulin_release_increaser).
example(sulfonylurea,insulin_release_increaser).
includes(other_drug_group,sugar_absorption_decreaser).
example(acarbose,sugar_absorption_decreaser).
includes(other_drug_group,dpp_4_inhibitor).
example(sitagliptin,dpp_4_inhibitor).
inhibits(dpp_4_inhibitor,dpp_4).
inactivates(dpp_4,incretin).
example(glp_1,incretin).
example(gip,incretin).
includes(other_drug_group,insulin_sensitizer).
example(thiazolidinedione,insulin_sensitizer).
includes(other_drug_group,glucose_excretion_increaser).
example(sglt2_inhibitor,glucose_excretion_increaser).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses(type_2_diabetes,insulin); not -added_initially(long_acting_insulin,type_2_diabetes).
continues(oral_medication,type_2_diabetes) :- uses(type_2_diabetes,insulin).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(severe_type_2_diabetes,treated_with_insulin,some).
increased_gradually(insulin,severe_type_2_diabetes).
continues_until(insulin_increase,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus,serious).
proportion(international_guidelines,recommend_lower_bp_target,many).
recommends_target(international_guidelines,people_with_diabetes,blood_pressure(below,140,90,mmhg)).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence(lower_blood_pressure_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,blood_pressure_target(below,140,mmhg)).
identified_in_year(systematic_review_2016,2016).
found(systematic_review_2019,no_additional_benefit,blood_pressure_target(between,130,140,mmhg)).
identified_in_year(systematic_review_2019,2019).
found(systematic_review_2019,increased_risk_adverse_events,blood_pressure_target(between,130,140,mmhg)).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada_2015,renin_angiotensin_inhibitor,people_with_diabetes_albuminuria).
purpose(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
purpose(renin_angiotensin_inhibitor,reduce_death).
purpose(renin_angiotensin_inhibitor,reduce_esrd_progression).
reduces_risk_of(renin_angiotensin_inhibitor,esrd_progression).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
evidence(some,superior_to,aceis,arbs,preventing_cardiovascular_disease).
evidence(some,superior_to,aceis,aliskiren,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
found(recent_review,similar_effects_aceis_arbs,major_cardiovascular_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-provides(combining_aceis_arbs,additional_benefit,people_with_diabetes).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,cardiovascular_prevention).
prevents(aspirin,cardiovascular_disease).
applies_in(aspirin,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
proportion(clinicians,recommend_aspirin,some).
recommends_for(aspirin,high_risk_patients,cardiovascular_disease).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
basis(ada_2015_aspirin,expert_consensus).
basis(ada_2015_aspirin,clinical_experience).
risk(cardiovascular_disease,10,years,between,5,10,percent).
recommends(ada_2015,low_dose_aspirin,adults).
reasonable(low_dose_aspirin,adults).
has_condition(adults,diabetes_mellitus).
risk_level(adults,cardiovascular_disease,intermediate).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_to(nice,england).
applies_to(nice,wales).
recommends_against(nice,aspirin,diabetic_patients).
has_condition(diabetic_patients,type_1_diabetes).
has_condition(diabetic_patients,type_2_diabetes).
-has_condition(diabetic_patients,confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
medication_need(obesity_type_2_diabetes_patient,after_weight_loss_surgery,little_or_none).
decreases(weight_loss_surgery,long_term_mortality).
proportion(obesity_type_2_diabetes_patient,normal_blood_sugar,many).
after(normal_blood_sugar,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
mortality_risk(weight_loss_surgery,short_term,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoff_for_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended(weight_loss_surgery,unresponsive_patients).
unable_to_control(unresponsive_patients,weight).
unable_to_control(unresponsive_patients,blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
example_of(end_stage_kidney_disease,severe_complication).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(diabetic_peripheral_neuropathy,predisposes_nerves_to_compression).
location(nerve_compression,anatomical_narrowing_sites).
theory(majority_dpn_symptoms,attributable_to_nerve_compression).
treatable(nerve_compression).
-attributable(majority_dpn_symptoms,diabetic_peripheral_neuropathy).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_score,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
measures(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- country_system(general_practitioner).
example(united_kingdom,general_practitioner_system_country).
used_only_for(hospital_specialist_care,complications).
used_only_for(hospital_specialist_care,difficult_blood_sugar_control).
used_only_for(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
evidence(social_prescribing,improvement,blood_sugar_control,type_2_diabetes).
degree(improvement,slight).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
target_group(technology_education_programs,adults_with_type_2_diabetes).
includes(technology_education_programs,self_management_software).
purpose(self_management_software,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(self_management_software,effect_on,cholesterol).
-evidence(self_management_software,effect_on,blood_pressure).
-evidence(self_management_software,effect_on,behavioral_change).
-evidence(self_management_software,effect_on,depression).
-evidence(self_management_software,effect_on,weight).
-evidence(self_management_software,effect_on,quality_of_life).
-evidence(self_management_software,effect_on,biological_outcomes).
-evidence(self_management_software,effect_on,cognitive_outcomes).
-evidence(self_management_software,effect_on,emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
cases_worldwide(diabetes_mellitus,2013,382,million).
cases_worldwide(diabetes_mellitus,1980,108,million).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,88,tenth_percent).
prevalence_in_year(diabetes_mellitus,adults,1980,47,tenth_percent).
age_adjusted(prevalence_estimate).
nearly_double(prevalence_now,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
equal_rate(diabetes_mellitus,women,men) :- not -equal_rate(diabetes_mellitus,women,men).
proportion(populations_higher_type_2,male_excess_diabetes,many).
{ cause(sex_differences_insulin_sensitivity,male_excess_diabetes) }.
{ cause(obesity_consequences,male_excess_diabetes) }.
{ cause(regional_body_fat_deposition,male_excess_diabetes) }.
{ cause(high_blood_pressure,male_excess_diabetes) }.
{ cause(tobacco_smoking,male_excess_diabetes) }.
{ cause(alcohol_intake,male_excess_diabetes) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,deaths(diabetes_mellitus,2012,15,tenth_million)).
leading_cause_rank(diabetes_mellitus,death,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
lead_to(cardiovascular_disease,premature_death) :- not -lead_to(cardiovascular_disease,premature_death).
listed_as_underlying_cause(cardiovascular_disease,death_certificate) :- not -listed_as_underlying_cause(cardiovascular_disease,death_certificate).
-listed_as_underlying_cause(diabetes_mellitus,death_certificate).
deaths_attributable(high_blood_glucose,2012,22,tenth_million).
deaths_attributable(cardiovascular_complications,2012,22,tenth_million).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,deaths(diabetes_mellitus,2017,40,tenth_million)).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_throughout(diabetes_mellitus,world).
more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,low_income_countries).
greatest_increase(diabetes_rates,middle_income_countries).
share_of_deaths(diabetic_deaths,low_income_countries,above,80,percent).
share_of_deaths(diabetic_deaths,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase(diabetes_prevalence,asia) :- not -fastest_increase(diabetes_prevalence,asia).
fastest_increase(diabetes_prevalence,africa) :- not -fastest_increase(diabetes_prevalence,africa).
proportion(people_with_diabetes_2030,live_in_asia_africa,most).
expected_in_year(fastest_increase,2030).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
alias(western_style_diet,global_nutrition_transition_diet).
marked_by(global_nutrition_transition,energy_dense_food).
marked_by(global_nutrition_transition,nutrient_poor_food).
high_in(energy_dense_food,sugar) :- not -high_in(energy_dense_food,sugar).
high_in(energy_dense_food,saturated_fat) :- not -high_in(energy_dense_food,saturated_fat).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases_global,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence_in_year(prediabetes,us_adults,2020,38,percent).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
described_early(diabetes_mellitus).
date(egyptian_manuscript,1500,bce).
mentioned_in(egyptian_manuscript,excessive_urination).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
recommended_for(drink,excessive_urination).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(apollonius_of_memphis,diabetes,230,bce).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
cases_seen(galen,2,career).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ cause(roman_diet,diabetes_rarity) }.
{ cause(roman_lifestyle,diabetes_rarity) }.
{ cause(late_symptom_observation,diabetes_rarity) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_of_the_urine).
latin_name(diarrhea_of_the_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes_mellitus).
period(indian_physicians,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(urine_sweetness_in_diabetes).
expected(urine_in_diabetes,saltish,more_than_sweet).
hypothesis(author,blood_dissolution).
causes(blood_dissolution,urine_flow).
through(blood_dissolution,salt_combination).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-has_salt_taste(urine,diabetes_mellitus).
reason(urine_lacks_salt_taste,different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
different_kind(salts,fixed,volatile).
mingled_with(salts,acid).
rebated_or_lost(sharpness,salts) :- mingled_with(salts,acid).
rebated_or_lost(sharpness,acid) :- mingled_with(salts,acid).
no_reason_to_wonder(urine,diabetes_mellitus,not_salt).
taste(urine,diabetes_mellitus_patient,salt,none).
-salty(urine,diabetes_mellitus_patient).
stated_by(thomas_willis,1684).
evident_from(experiments_of_chymists,rebated_sharpness).
rebated_when_mingled(sharpness,salts,acid).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
taste(urine,diabetes_mellitus_patient,sweet,wonderfully).
similar_taste(urine,sugar).
similar_taste(urine,honey).
difficult_to_explain(sweetness_of_urine,diabetes_mellitus).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(aretaeus_of_cappadocia,diabetes_mellitus).
lived_in(aretaeus_of_cappadocia,second_century_ce).
lived_in(aretaeus_of_cappadocia,early_third_century_ce).
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_work,west,until_year,1552).
published_in_year(first_latin_edition,1552).
published_in(first_latin_edition,venice).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate(type_1_diabetes,sushruta).
identified_as_separate(type_2_diabetes,sushruta).
identified_as_separate(type_1_diabetes,charaka).
identified_as_separate(type_2_diabetes,charaka).
first_identification_period(two_types_of_diabetes,between,400,500,ce).
nationality(sushruta,indian).
nationality(charaka,indian).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
effective_treatment_developed(diabetes_mellitus,early_20th_century).
isolated_and_purified(insulin,frederick_banting,charles_best).
identified_in_year(insulin_isolation,1921).
identified_in_year(insulin_purification,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation_and_purification,development_of_nph).
type_of(nph,long_acting_insulin).
developed_in_decade(nph,1940).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
comes_from(diabetes,latin_diabetes).
comes_from(latin_diabetes,ancient_greek_diabetes).
meaning(ancient_greek_diabetes,passer_through).
meaning(ancient_greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,name_of_disease).
meaning(diabetes,excessive_discharge_of_urine).
nationality(aretaeus_of_cappadocia,ancient_greek).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
comes_from(diabetes,diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
recorded_form(diabetes,diabete).
recorded_in_year(diabetes,1425).
source_type(diabetes,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
comes_from(mellitus,classical_latin_mellitus).
meaning(classical_latin_mellitus,sweetened_with_honey).
meaning(classical_latin_mellitus,honey_sweet).
root_of(mel,classical_latin_mellitus).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes).
identified_in_year(addition_of_mellitus,1675).
designation_of(diabetes_mellitus,disease).
noticed(thomas_willis,honey_sweet_taste,urine_of_diabetes_mellitus).
synonym(honey_sweet_taste,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_earlier(sweet_urine_taste,ancient_greeks).
noticed_earlier(sweet_urine_taste,chinese).
noticed_earlier(sweet_urine_taste,egyptians).
noticed_earlier(sweet_urine_taste,indians).
noticed_earlier_period(sweet_urine_taste,millennia_prior).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
identified_in_year(st_vincent_declaration,1989).
aimed_at(st_vincent_declaration,improve,care).
applies_to(care,diabetes_mellitus).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economics).
shown(diabetes_expenses,major_drain,health_resources).
shown(diabetes_expenses,major_drain,productivity_resources).
drain_on(diabetes_expenses,healthcare_systems).
drain_on(diabetes_expenses,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(countries,national_diabetes_programmes).
proportion(countries,established_national_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
aimed_at(national_diabetes_programmes,improve,treatment).
applies_to(treatment,diabetes_mellitus).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
directed_at(diabetes_stigma,people_with_diabetes).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_of_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_of_poor_lifestyle).
particularly_applies(diabetes_stigma,type_2_diabetes).
-attributed_to_stigma(diabetes_mellitus,genetics).
-attributed_to_stigma(diabetes_mellitus,social_determinants_of_health).
stems_from(diabetes_stigma,unhealthy_food_choices) :- not -stems_from(diabetes_stigma,unhealthy_food_choices).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario_of(diabetes_stigma,marriage_proposals).
scenario_of(diabetes_stigma,workplace_employment).
scenario_of(diabetes_stigma,social_standing).
affected_by(marriage_proposals,diabetes_status).
affected_by(workplace_employment,diabetes_status).
affected_by(social_standing,diabetes_status).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs_about_self(people_with_diabetes) }.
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
rose_faster(diabetes_prevalence,low_middle_income_countries,high_income_countries).
period(diabetes_prevalence_rise,between,1990,2022,year).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_with_diabetes,not_taking_medication_finding,majority).
applies_to(adults_with_diabetes,age(at_least,30,years)).
identified_in_year(not_taking_medication_finding,2022).
lowest(treatment_coverage,low_middle_income_countries).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
estimated_by(pooled_analysis,1108,studies).
especially(low_middle_income_countries,treatment_not_keeping_pace).
widened_gap(treatment_coverage,low_middle_income_countries,high_income_countries,women,56,78,percentage_points).
widened_gap(treatment_coverage,low_middle_income_countries,high_income_countries,men,43,71,percentage_points).
period(gap_widening,1990,2022).
proportion(countries,treatment_lagging,most).
lagging_behind(diabetes_treatment,diabetes_prevalence).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,2021).
availability(essential_diabetes_medicines,global,facilities,80,percent).
availability(essential_diabetes_medicines,low_income_countries,facilities,50,percent).
availability(essential_diabetes_medicines,lower_middle_income_countries,facilities,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults,252,million).
applies_to(unaware_adults,age(between,20,79,years)).
identified_in_year(unaware_estimate,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_development(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_development(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani,british_bangladeshi).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
lower_bmi_at_diagnosis(high_genetic_risk_group,3,kg_per_m2).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
compared_with(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
documented_disparity(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_year(australia,2018,2019).
higher_rate(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,diabetes_mellitus,28,tenths).
likelihood_ratio(first_nations_adults,non_indigenous_adults,high_blood_sugar,28,tenths).
prevalence(diabetes_mellitus,first_nations_adults,17,percent).
prevalence(high_blood_sugar,first_nations_adults,17,percent).
prevalence(diabetes_mellitus,non_indigenous_adults,61,tenth_percent).
prevalence(high_blood_sugar,non_indigenous_adults,61,tenth_percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,association_present,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23,studies).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk(socioeconomic_disadvantage,type_2_diabetes,between,13,14,tenths).
limited_data(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
less_consistent(socioeconomic_disadvantage,type_2_diabetes,elsewhere).
{ associated_with(lower_education,higher_prevalence,china) }.
unclear(income,prevalence,china).
unclear(occupation,prevalence,china).
noted_by(authors,opposite_pattern,rapidly_developing_countries).
income_level(developing_countries,low_middle).
development_pace(developing_countries,rapid).
setting(study,rapidly_developing_countries).
proportion(rapidly_developing_countries,opposite_pattern_found,some).
found_in(opposite_pattern,rapidly_developing_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men,women).
differs(diabetes_patterns,regions).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(diabetes_mellitus,women,139,tenth_percent).
prevalence(diabetes_mellitus,men,143,tenth_percent).
similar(prevalence,women,men).
identified_in_year(prevalence_data,2022).
higher_in(prevalence,men,high_income_western_countries,most).
higher_in(prevalence,women,sub_saharan_africa,most).
higher_in(prevalence,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,women,high_income_western_countries,most).
higher_in(treatment_coverage,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,men,sub_saharan_africa,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(type_2_diabetes_sex_review,2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women,type_2_diabetes,cardiovascular_disease).
higher_relative_risk(women,type_2_diabetes,death).
higher_absolute_mortality(men,cardiovascular_disease).
less_likely(women,type_2_diabetes,guideline_cardiovascular_risk_reduction).
particularly(younger_women,less_likely).
less_likely_for(younger_women,type_2_diabetes,guideline_cardiovascular_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_ethnic_minorities,diabetes_mellitus).
higher_prevalence(racial_ethnic_minorities,diabetes_mellitus,non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans).
likelihood_degree(african_americans,much).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
caused_by(develops_at_lower_bmi,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
ratio(undiagnosed_cases,asian_american_people,1,3).
ratio(undiagnosed_cases,national_average,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(people_with_neuropathic_symptoms,people_without_symptoms,unemployment,2,times).
symptom(neuropathy,numbness).
symptom(neuropathy,tingling).
symptom_location(neuropathy,feet).
symptom_location(neuropathy,hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(diabetes_mellitus,lowest_income_communities,526,per_10000).
er_visit_rate(diabetes_mellitus,highest_income_communities,236,per_10000).
identified_in_year(er_visit_data,2010).
location(er_visit_data,united_states).
higher_than(er_visit_rate,lowest_income_communities,highest_income_communities).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_of_visits(diabetes_er_visits,uninsured,94,tenth_percent).
identified_in_year(er_visit_insured_data,2010).
location(er_visit_insured_data,united_states).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_mellitus,men).
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_issues(women,mental_health,diabetes_mellitus).
example_of(eating_disorders,mental_health_issue).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,housebound,3,times).
caused_by(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seek_more_help(women_with_diabetes,medical_help).
receive_less_help(women_with_diabetes,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with(transgender_people,diabetes_care).
reports_less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced(type_1_diabetes,childhood_onset_diabetes).
replaced(type_1_diabetes,juvenile_diabetes).
replaced(type_1_diabetes,insulin_dependent_diabetes).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced(type_2_diabetes,adult_onset_diabetes).
replaced(type_2_diabetes,obesity_related_diabetes).
replaced(type_2_diabetes,noninsulin_dependent_diabetes).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(diabetes_types,beyond_two_types).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
used_to(sugar_diabetes,differentiate_from_diabetes_insipidus).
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
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
most_common_in(diabetes_mellitus,dogs) :- not -most_common_in(diabetes_mellitus,dogs).
most_common_in(diabetes_mellitus,cats) :- not -most_common_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_affected_age(diabetes_mellitus,animals,middle_aged) :- not -most_affected_age(diabetes_mellitus,animals,middle_aged).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
{ more_prone(male_cats,female_cats,diabetes_mellitus) }.
source_basis(more_prone(male_cats,female_cats,diabetes_mellitus),some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breed,diabetes_mellitus) }.
{ affected_by(cat_breed,diabetes_mellitus) }.
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
proportion(small_dog_breed,develops_diabetes,some).
likelihood(small_dog_breed,diabetes_mellitus,particularly_high).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar(feline_diabetes,type_2_diabetes,strikingly).
affects(type_2_diabetes,humans).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other breeds.
higher_risk(burmese,other_cat_breeds,diabetes_mellitus).
higher_risk(russian_blue,other_cat_breeds,diabetes_mellitus).
higher_risk(abyssinian,other_cat_breeds,diabetes_mellitus).
higher_risk(norwegian_forest_cat,other_cat_breeds,diabetes_mellitus).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,other_cats,diabetes_mellitus).
% s326: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_relates_to(diabetes_mellitus,fluid_loss) }.
{ symptom_relates_to(diabetes_mellitus,polyuria) }.
{ course(diabetes_mellitus,animals,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infection).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
recognized_in(long_term_complication,diabetes_mellitus,humans).
rarity(long_term_complication,animals,much_rarer_than_humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
treatment_principle(diabetes_mellitus,animals,weight_loss).
treatment_principle(diabetes_mellitus,animals,oral_antidiabetic).
treatment_principle(diabetes_mellitus,animals,subcutaneous_insulin).
emergency_example(diabetes_mellitus,ketoacidosis).
similar(treatment_principle_animals,treatment_principle_humans,diabetes_mellitus).
similar(emergency_management_animals,emergency_management_humans,diabetes_mellitus).
