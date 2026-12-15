% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_diseases,includes_diabetes_mellitus,common).
characterized_by(diabetes_mellitus,blood_sugar,high).
duration(blood_sugar_elevation,sustained,diabetes_mellitus).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
due_to(diabetes_mellitus,cell_unresponsiveness_to_insulin).
production(insulin,pancreas,reduced).
responsiveness(bodily_cells,insulin,reduced).
due_to(diabetes_mellitus,reduced_production,insulin,pancreas).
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
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication_of(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication_of(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication_of(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication_of(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(diabetes_complications,untreated_diabetes,many).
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
timing(resolution,gestational_diabetes,shortly_after_delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(beta_cell_attack,insulin_production).
abbreviation(beta_cell,b_cell).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- insulin_resistance.
-absorbed_by(glucose,cells) :- insulin_resistance.
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ cause_of(genetic_condition,diabetes_mellitus) }.
{ cause_of(pancreatic_disease,diabetes_mellitus) }.
{ cause_of(medication_use,diabetes_mellitus) }.
{ cause_of(chemical_use,diabetes_mellitus) }.
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
example_of(pancreatitis,pancreatic_disease).
example_of(glucocorticoid,causative_medication).
example_of(post_transplant_drug,causative_medication).
used_after(post_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people_worldwide(diabetes_mellitus,1990,200,million).
diagnosed_people_worldwide(diabetes_mellitus,2024,828,million).
trend(diagnosed_people_worldwide,increased,sharply).
period(trend,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(people_with_diabetes,unaware_of_condition,majority).
more_than(people_with_diabetes_unaware,half).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,more_than,95,percent).
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
exceeds(diagnosed_people_worldwide,projection_2045).
projection(diabetes_mellitus,adults,2045,783,million).
already_exceeded(diagnosed_people_worldwide,projection_2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
prevalence_trend(diabetes_mellitus,increasing).
increase_rate(prevalence_trend,low_middle_income_nations,most_dramatic).
leading_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar_rates(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
global_expenditure(diabetes_healthcare,760,billion_us_dollars,per_year).
estimated(global_expenditure).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(increased_thirst,diabetes_mellitus).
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
non_specific(fatigue,diabetes_mellitus).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(people_with_diabetes,asymptomatic,half).
{ asymptomatic(people_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(onset_type_1_diabetes,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_duration(type_2_diabetes_patient,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
production(ketone_bodies,diabetic_ketoacidosis,excessive).
causes(ketone_body_excess,nausea).
causes(ketone_body_excess,vomiting).
causes(ketone_body_excess,abdominal_pain).
causes(ketone_body_excess,acetone_breath_smell).
causes(ketone_body_excess,kussmaul_breathing).
causes(ketone_body_excess,decreased_consciousness) :- severe(diabetic_ketoacidosis).
breathing(kussmaul_breathing,deep).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency).
complication_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
causes(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
recognized(complication_of(hypoglycemia,insulin_treatment)).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
mild_symptom(sweating,hypoglycemia).
mild_symptom(trembling,hypoglycemia).
mild_symptom(palpitations,hypoglycemia).
serious_effect(impaired_cognition,hypoglycemia).
serious_effect(confusion,hypoglycemia).
serious_effect(seizures,hypoglycemia).
serious_effect(coma,hypoglycemia).
{ serious_effect(death,hypoglycemia) }.
presentation(hypoglycemia,acute).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ -appear_before(mild_symptoms,cognitive_deterioration) } :- lowered(glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
located_on(acanthosis_nigricans,skin).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
major_long_term_complication(blood_vessel_damage,diabetes_mellitus).
level(blood_vessel_damage,macrovascular).
level(blood_vessel_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(people_with_diabetes,coronary_artery_disease,75,percent).
cause_of_death(coronary_artery_disease,people_with_diabetes) :- not -cause_of_death(coronary_artery_disease,people_with_diabetes).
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
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(people_with_diabetes,eye_specialist,1,per_year).
eye_specialist_type(optometrist).
eye_specialist_type(ophthalmologist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,united_states,over,50,percent).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(diabetic_neuropathy,sensory_loss).
manifestation(diabetic_neuropathy,neuropathic_pain).
manifestation(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most common cause of non-trau
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,lower_limb_amputation,non_traumatic).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
basis(causal_link,extensive_data).
basis(causal_link,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(people_with_diabetes,gallstones).
higher_than(risk_gallstones_diabetes,risk_gallstones_nondiabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetic_individuals,cognitive_decline).
greater_rate(diabetic_individuals,cognitive_decline).
shown_by(greater_risk,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increased_risk(diabetes_mellitus,dementia).
higher_risk(dementia,earlier_diagnosis) :- earlier_diagnosed(diabetes_mellitus).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
especially(predisposes_to_falls,insulin_treated_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_classification,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
{ combination_of_forms(individuals_with_diabetes) }.
variability(diabetes_mellitus,more_variable,than_once_thought).
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
share_of_cases(type_1_diabetes,diabetes_mellitus,5,10,percent).
most_common_type(type_1_diabetes,diabetes_mellitus_under_20).
-used(juvenile_onset_diabetes).
{ onset_in_adulthood(type_1_diabetes) }.
older_term(juvenile_onset_diabetes,type_1_diabetes).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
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
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_levels(type_1_diabetes_patient,irregular) :- not -blood_sugar_levels(type_1_diabetes_patient,irregular).
blood_sugar_levels(type_1_diabetes_patient,unpredictable) :- not -blood_sugar_levels(type_1_diabetes_patient,unpredictable).
due_to(irregular_blood_sugar,insulin_level_low).
insulin_level(type_1_diabetes_patient,very_low).
counter_response(type_1_diabetes_patient,hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,trigger(viruses,diabetes_mellitus,humans)).
-triggers(viruses,diabetes_mellitus,humans).
-evidence(stringent,viruses_trigger_hypothesis).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
status(diabetes_genes,still_researched).
narrowed_by(diabetes_genes,gene_mutation_investigation).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_genes,genetic_risk).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in twins can give insight into the 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate_type_2,sibling_rate_type_1).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,large_environmental_factor_type_2).
indicates(twin_sibling_data,some_genetic_factor_type_1).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,50,percent).
definition(concordance_rate,percentage,identical_twins,both_have_condition).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk_type_1).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_patient,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
higher_than(onset_duration_lada,onset_duration_childhood_type_1).
compared_with(lada,type_1_diabetes_in_children).
full_name(lada,latent_autoimmune_diabetes,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
proportion(people,use_term_type_1_5_diabetes,some).
reason_for_term(type_1_5_diabetes,slower_onset_difference).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1).
-sufficient(insulin_production,lada,healthy_blood_glucose).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion,relatively) }.
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(tissue_responsiveness_to_insulin,insulin_receptor,type_2_diabetes).
responsiveness(body_tissues,insulin,defective).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_insulin_receptor_defects,type_2_diabetes).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_cases,diabetes_mellitus).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ reversed_by(progression_prediabetes_to_type_2,lifestyle_changes) }.
{ slowed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,insulin_sensitizing_medication) }.
{ slowed_by(progression_prediabetes_to_type_2,liver_glucose_reducing_medication) }.
{ reversed_by(progression_prediabetes_to_type_2,liver_glucose_reducing_medication) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
defined_by_bmi_above(obesity,30).
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
excess_body_fat_share(type_2_diabetes,chinese_and_japanese_descent,30,percent).
excess_body_fat_share(type_2_diabetes,european_and_african_descent,60,80,percent).
excess_body_fat_share(type_2_diabetes,pima_indians,100,percent).
excess_body_fat_share(type_2_diabetes,pacific_islanders,100,percent).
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
especially_in(excessive_white_rice,chinese_people).
especially_in(excessive_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_medication,type_2_diabetes) }.
{ risk_factor(ssri,type_2_diabetes) }.
{ risk_factor(snri,type_2_diabetes) }.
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
involves(gestational_diabetes,inadequate_insulin_secretion,relatively).
involves(gestational_diabetes,inadequate_insulin_responsiveness,relatively).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(pregnant_women,gestational_diabetes).
screening_start_range(gestational_diabetes,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,increased_insulin_antagonist_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_range(women_with_gestational_diabetes,other_diabetes_after_pregnancy,5,10,percent).
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
condition(insulin,gestational_diabetes,some_cases).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
alias(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_in(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
due_to(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_associated_with_macrosomia).
{ performed(caesarean_section,macrosomia_injury_risk) }.
risk_level(macrosomia_injury_risk,increased).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
reason_for(postpartum_interventions,higher_type_2_risk).
risk_multiplier(type_2_diabetes,gd_history_women,10).
history_of(gd_history_women,gestational_diabetes).
used_to(postpartum_interventions,prevent_progression,type_2_diabetes).
used_to(postpartum_interventions,delay_progression,type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
due_to(mody,single_gene_mutations).
proportion(single_gene_mutations,cause_mody,several).
causes(single_gene_mutations,insulin_production_defects).
full_name(mody,maturity_onset_diabetes,young).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types).
share_of_cases_range(mody,diabetes_mellitus,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_with(mody,age_at_presentation,gene_defect).
varies_with(mody,severity,gene_defect).
subtype_count_at_least(mody,14).
because_of(subtype_count,gene_defect_variation).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
alias(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
differs_from(type_5_diabetes,type_1_diabetes).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(icd_10,malnutrition_related_diabetes_mellitus).
identified_in_year(icd_10,1992).
code(malnutrition_related_diabetes_mellitus,e12).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
taxonomy_introduced_in_year(current_taxonomy,1999).
earlier_than(deprecation,current_taxonomy_introduction).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
cause(unresponsive_tissue_receptors,diabetes_mellitus).
proportion(diabetes_cases,caused_by_unresponsive_receptors,some).
insulin_levels(unresponsive_receptor_diabetes,normal).
separates_from_type_2(unresponsive_receptor_diabetes,normal_insulin_levels).
rare(unresponsive_receptor_diabetes,very).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutations,beta_cell_function_defects) }.
type_of(genetic_mutations,autosomal).
type_of(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
proportion(abnormal_insulin_action,genetically_determined,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ causes(extensive_pancreatic_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage).
example_of(cystic_fibrosis,extensive_pancreatic_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_when_removed(diabetes_mellitus,hormone_excess) :- not -resolved_when_removed(diabetes_mellitus,hormone_excess).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(toxins,increase_insulin_resistance,some).
increases_insulin_resistance(glucocorticoids) :- not -increases_insulin_resistance(glucocorticoids).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
hallmark_of(insulin_resistance,type_2_diabetes).
definition(double_diabetes,type_1_insulin_resistance).
definition(double_diabetes,type_1_with_family_history).
family_history_of(type_1_with_family_history,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
alias(insulin_resistance_in_brain,type_3_diabetes).
caused_by(insulin_resistance_in_brain,alzheimers_disease).
proportion(researchers,use_term_type_3_diabetes,some).
proportion(researchers,reject_term_type_3_diabetes,some).
reason_for_rejection(type_3_diabetes,type_3_label_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood).
uptake_into(glucose,liver).
uptake_into(glucose,adipose_tissue).
uptake_into(glucose,muscle).
-regulated_via_insulin(glucose_uptake,smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because_of(central_role,insulin_regulates_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
alias(glycogenolysis,breakdown_of_glycogen).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,glucose_generation,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role_in_regulating(insulin,glucose_levels).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ stimulates(insulin,fat_cell_glucose_transport) }.
{ stimulates(insulin,muscle_cell_glucose_transport) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
found_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
rising_blood_glucose_after(eating) :- not -rising_blood_glucose_after(eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_for(absorbed_glucose,fuel).
used_for(absorbed_glucose,conversion_to_other_molecules).
used_for(absorbed_glucose,storage).
ratio(body_cells,insulin_glucose_absorbers,2,3).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release).
decreased(insulin_release,beta_cells).
results_in(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
proportion(glycogen_breakdown,controlled_by_glucagon,most).
type_of(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- insulin_resistance(cells).
-absorbed_properly(glucose,body_cells) :- insulin_state(defective).
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- insulin_resistance(cells).
-stored_appropriately(glucose,muscles) :- insulin_resistance(cells).
-stored_appropriately(glucose,liver) :- insulin_state(defective).
-stored_appropriately(glucose,muscles) :- insulin_state(defective).
cells_respond_poorly_to(insulin,insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insulin_failure,blood_glucose,persistently_high).
net_effect(insulin_failure,protein_synthesis,poor).
net_effect(insulin_failure,metabolic_derangement,other).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
cannot_absorb_all(kidneys,glucose) :- blood_glucose(too_high,long_time).
reached(renal_threshold,reabsorption) :- blood_glucose(too_high,long_time).
passed_out_via(extra_glucose,urine) :- blood_glucose(too_high,long_time).
name_of(glycosuria,glucose_in_urine).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_urinary_glucose,urine_osmotic_pressure).
inhibits(extra_urinary_glucose,water_reabsorption_by_kidney).
results_in(extra_urinary_glucose,polyuria).
results_in(extra_urinary_glucose,fluid_loss).
fluid_loss(increased).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,body_cell_water).
replaced_from(lost_blood_volume,body_compartments).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
food_intake(polyphagia,excessive).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_of_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,repeat_test) :- -unequivocal_hyperglycemia(patient).
repeat_on(repeat_test,different_day).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferred_for_diagnosis(fasting_glucose,diabetes_mellitus).
preferred_because(fasting_glucose,ease_of_measurement).
preferred_because(fasting_glucose,time_commitment_of_gtt).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose_measurements,diabetes_mellitus,2,"7.0",mmol_per_l).
diagnostic_for(fasting_glucose_measurements,diabetes_mellitus,2,126,mg_per_dl).
comparison(fasting_glucose_measurements,at_or_above).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose_range(who,"6.1","6.9",mmol_per_l).
impaired_fasting_glucose_range(who,110,125,mg_per_dl).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance_range(plasma_glucose,"7.8","11.1",mmol_per_l).
impaired_glucose_tolerance_range(plasma_glucose,140,200,mg_per_dl).
measured_after(plasma_glucose,2,hours).
oral_glucose_load(75,gram).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
impaired_fasting_glucose_range(ada,"5.6","6.9",mmol_per_l).
impaired_fasting_glucose_range(ada,100,125,mg_per_dl).
uses_since_year(ada,impaired_fasting_glucose_range,2003).
different_from(ada_range,who_range).
difference(ada_range,slight).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose).
used_for(glycated_hemoglobin,cardiovascular_risk).
used_for(glycated_hemoglobin,all_cause_death_risk).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor(islet_autoimmunity,type_1_diabetes) }.
{ predictor(multiple_antibodies,type_1_diabetes) }.
strength(predictor,strong).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
percent_of_cases_range(type_2_diabetes,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevented_by(type_2_diabetes,normal_body_weight).
prevented_by(type_2_diabetes,physical_activity).
prevented_by(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
physical_activity(high,90,minutes_per_day).
reduces_risk(high_physical_activity,diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(whole_grain_diet,diabetes_mellitus).
effective_for_prevention(fiber_rich_diet,diabetes_mellitus).
effective_for_prevention(good_fats,diabetes_mellitus).
example_of(polyunsaturated_fat,good_fats).
found_in(polyunsaturated_fat,nuts).
found_in(polyunsaturated_fat,vegetable_oils).
found_in(polyunsaturated_fat,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(less_red_meat,diabetes_mellitus) }.
{ helps_prevent(less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with_risk(tobacco_smoking,diabetes_mellitus,increased).
associated_with_risk(tobacco_smoking,diabetes_complications,increased).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,smoking_associated_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar_in(modifiable_risk_factors,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
evidence(growing,determinants_reflect_social_forces).
reflect_force(diabetes_determinants,globalization).
reflect_force(diabetes_determinants,urbanization).
reflect_force(diabetes_determinants,population_aging).
reflect_force(diabetes_determinants,health_policy_environment).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact_on(comorbidities,medical_expenses,significant).
impact_on(comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely(diabetes_patients,respiratory_infection)).
more_likely(diabetes_patients,respiratory_infection).
more_likely(diabetes_patients,urinary_tract_infection).
more_likely(diabetes_patients,skin_infection).
more_likely(diabetes_patients,atherosclerosis).
more_likely(diabetes_patients,hypertension).
more_likely(diabetes_patients,chronic_kidney_disease).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complications).
requires(complications,medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
prevalence_range(covid_19,diabetes_patients,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,glycemic_control).
critical_for(glycemic_control,diabetes_management).
prevents_or_postpones(glycemic_control,complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes_patient,autoimmune_disorders).
higher_than(rate_type_1_diabetes,rate_general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_participants(type_1_diabetes,25000).
percent_with(registry_participants,autoimmune_disorders,27).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,near_normal_blood_sugar).
-causes(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(near_normal_blood_sugar,dietary_changes) :- not -accomplished_with(near_normal_blood_sugar,dietary_changes).
accomplished_with(near_normal_blood_sugar,exercise) :- not -accomplished_with(near_normal_blood_sugar,exercise).
accomplished_with(near_normal_blood_sugar,weight_loss) :- not -accomplished_with(near_normal_blood_sugar,weight_loss).
accomplished_with(near_normal_blood_sugar,medications) :- not -accomplished_with(near_normal_blood_sugar,medications).
example_of(insulin,medications).
example_of(oral_medications,medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
complications(well_managed_patients,less_common).
complications(well_managed_patients,less_severe).
important_because(participating_in_treatment,complications_less_common).
important_because(participating_in_treatment,complications_less_severe).
condition_of_comparison(complications_less_common,well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c,below,7,percent).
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
used_to(specialized_footwear,reduce_foot_ulcer_risk).
used_to(specialized_footwear,relieve_foot_pressure).
used(specialized_footwear,diabetic_patients) :- not -used(specialized_footwear,diabetic_patients).
proportion(specialized_footwear,widely_used,most).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patients,annual).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
efficacy(self_management_interventions,severe_mental_illness,poorly_explored).
-sufficient_evidence(self_management_interventions,similar_results,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(education,glucose_within_bounds,short_term).
goal(education,glucose_within_bounds,long_term).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ results_in(weight_loss,partial_remission) }.
{ prevents(weight_loss,progression_to_type_2,prediabetes) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports(evidence,single_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
demonstrated_most_evidence(ada,reduce_carbohydrate_intake,improve_glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes_unmet_targets).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_unmet_targets).
viable_approach(low_carbohydrate_diet,medication_reduction_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patients).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared_in_year(cochrane_review,2020).
compared(non_nutritive_sweeteners,sugar).
compared(non_nutritive_sweeteners,placebo).
compared(non_nutritive_sweeteners,tagatose).
result(cochrane_review,hba1c,unclear).
result(cochrane_review,body_weight,unclear).
result(cochrane_review,adverse_events,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_studies,very_low).
proportion(cochrane_review_studies,very_low_certainty,most).
-reported(cochrane_review_studies,quality_of_life).
-reported(cochrane_review_studies,diabetes_complications).
-reported(cochrane_review_studies,all_cause_mortality).
-reported(cochrane_review_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
percent_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(maternal_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
risk_factor(obesity,type_2_diabetes).
% s181: Children with type 2 diabetes have increased risk of developing complications, which include insulin resistance, hyperglycemia, polyuria, ke
increased_risk(children_type_2_diabetes,complications).
complication_of(children_type_2_diabetes,insulin_resistance).
complication_of(children_type_2_diabetes,hyperglycemia).
complication_of(children_type_2_diabetes,polyuria).
complication_of(children_type_2_diabetes,ketosis).
complication_of(children_type_2_diabetes,dehydration).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_complications).
needed_to_prevent(screening,long_term_complications).
needed_to_prevent(treatment,long_term_complications).
needed_to_prevent(education,long_term_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts_at(type_2_diabetes,10,years) :- not -screening_starts_at(type_2_diabetes,10,years).
screening_group(obese_children).
screening_group(children_two_risk_factors).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(children_type_2_diabetes,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(children_type_2_diabetes,fasting_glucose_above,126,mg_per_dl).
applies_to(fasting_glucose_criterion,children_with_overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ used_to_differentiate(fasting_insulin,type_1_diabetes,type_2_diabetes) }.
{ used_to_differentiate(c_peptide,type_1_diabetes,type_2_diabetes) }.
{ used_to_differentiate(autoantibodies,type_1_diabetes,type_2_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(healthy_lifestyle_children,daily_exercise).
duration(daily_exercise,60,minutes_at_least).
includes(healthy_lifestyle_children,reduced_screen_time).
includes(healthy_lifestyle_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg_per_day).
used_at(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose_above(children,250,mg_per_dl); hba1c_above(children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(child_diabetes_management,family_integration).
requires(child_diabetes_management,health_care_team_integration).
commitment(child_diabetes_management,continuous).
promotes(child_diabetes_management,self_management).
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
empowers_to(child,make_informed_decisions).
purpose_of_decisions(make_informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
mechanism(diabetes_medication,lowering_blood_sugar).
mechanisms_differ(diabetes_medication,different_mechanisms).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(people_with_diabetes,tight_glucose_control).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
consensus(broad,tight_glucose_control,fewer_complications).
definition(tight_glucose_control,glucose_levels,within_normal_range).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(older_people_with_diabetes,hypoglycemia,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,several).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideal_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
component(basal_bolus,long_acting_insulin,basal_rate).
component(basal_bolus,short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable,some).
requires_eventually(type_2_diabetes_patient,insulin).
requires_eventually(type_2_diabetes_patient,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,evidence_decreases_mortality).
decreases(metformin,mortality).
evidence_level(metformin_decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
proportion(other_drug_groups,decrease_blood_sugar_type_2,several).
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
route(other_drug_groups,oral) :- not -route(other_drug_groups,oral).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
member(sulfonylurea,other_drug_groups).
increases(sulfonylurea,insulin_release).
member(acarbose,other_drug_groups).
decreases(acarbose,sugar_absorption_intestines).
member(dpp_4_inhibitor,other_drug_groups).
example_of(sitagliptin,dpp_4_inhibitor).
inhibits(dpp_4_inhibitor,dipeptidyl_peptidase_4).
inactivates(dipeptidyl_peptidase_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
member(thiazolidinedione,other_drug_groups).
increases(thiazolidinedione,insulin_sensitivity).
member(sglt2_inhibitor,other_drug_groups).
increases(sglt2_inhibitor,urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(oral_medication,insulin_in_type_2).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,some).
increased_gradually_until(insulin,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication_of(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
proportion(international_guidelines,recommend_bp_target_below_140_90,many).
bp_target_below(people_with_diabetes,140,90,mmhg).
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence_level(blood_pressure_target,diabetes,limited).
lower_target(blood_pressure,diabetes).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
bp_target_below(potential_harm,140,mmhg).
found_in_year(systematic_review,2019,no_additional_benefit_bp_130_140).
bp_range(no_additional_benefit,130,140,mmhg).
increased_risk(bp_lowering_130_140,adverse_events).
found_in_year(systematic_review,2016,potential_harm).
harm_target(systematic_review,blood_pressure,below,140,mmhg).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada_2015,renin_angiotensin_inhibitor,people_with_diabetes_albuminuria).
condition(albuminuria,people_with_diabetes).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
used_to(renin_angiotensin_inhibitor,reduce_progression_esrd).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_to(aceis,arbs).
superior_to(aceis,aliskiren).
superior_for(aceis,preventing_cardiovascular_disease).
evidence_level(aceis,superior_to_arbs,some).
evidence_level(aceis,superior_to_aliskiren,some).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
similar_effects(aceis,arbs,cardiovascular_renal_outcomes).
source(similar_effects,recent_review).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-provides_additional_benefit(combining_aceis_arbs).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,prevent_cardiovascular_disease).
controversial_in(aspirin,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,high_cardiovascular_risk_people).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
basis(ada_2015_aspirin_recommendation,expert_consensus).
basis(ada_2015_aspirin_recommendation,clinical_experience).
risk_range(intermediate_risk,cardiovascular_disease,10,years,5,10,percent).
recommends(ada_2015,low_dose_aspirin,intermediate_risk_adults).
reasonable(low_dose_aspirin,intermediate_risk_adults).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,type_1_diabetes_without_cvd).
recommends_against(nice,aspirin,type_2_diabetes_without_cvd).
applies_to(nice,england_and_wales).
-recommended(nice,aspirin,unconfirmed_cvd_diabetics).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_and_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_and_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
requires_little_or_no_medication(obesity_type_2_patient,after_weight_loss_surgery).
decreased(long_term_mortality,weight_loss_surgery).
proportion(obesity_type_2_patient,normal_sugar_after_surgery,many).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,less_than,1,percent).
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
unclear(bmi_cutoffs,weight_loss_surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consider(weight_loss_surgery,uncontrolled_weight_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
example_complication(end_stage_kidney_disease,type_1_diabetes).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
location(compression,anatomical_narrowing_sites).
treatable(nerve_compression).
-cause_of_symptoms(diabetic_peripheral_neuropathy,majority_dpn_symptoms).
theory(dpn,predisposes,nerve_compression).
theory(dpn_symptoms,attributable_to,nerve_compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_scores,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- health_system(general_practitioner_system).
example_of(united_kingdom,general_practitioner_system_country).
used_only_in(hospital_specialist_care,complications).
used_only_in(hospital_specialist_care,difficult_blood_sugar_control).
used_only_in(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shared_care(general_practitioners,specialists,diabetes_care,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,type_2_diabetes,slight).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_adults_type_2,computer_self_management).
purpose(computer_self_management,tailored_responses).
used_to(computer_self_management,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
example_of(physical_activity,behavioral_change).
example_of(diet,behavioral_change).
-evidence(computer_self_management,effect,cholesterol).
-evidence(computer_self_management,effect,blood_pressure).
-evidence(computer_self_management,effect,behavioral_change).
-evidence(computer_self_management,effect,depression).
-evidence(computer_self_management,effect,weight).
-evidence(computer_self_management,effect,quality_of_life).
-evidence(computer_self_management,effect,biological_outcomes).
-evidence(computer_self_management,effect,cognitive_outcomes).
-evidence(computer_self_management,effect,emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,2013,382000000).
estimated_cases(diabetes_mellitus,worldwide,1980,108000000).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_in_year(diabetes_mellitus,adults,1980,"4.7",percent).
adjusted_for(prevalence,age_structure).
nearly_double(prevalence_current,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_cases,90).
approximate(proportion_percent_type_2).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
equal_rates(diabetes_mellitus,women,men,roughly).
source(equal_rates,some_data).
male_excess(diabetes_mellitus,populations_high_type_2_incidence).
proportion(populations,male_excess_found,many).
{ cause(sex_differences_insulin_sensitivity,male_excess) }.
{ cause(obesity_consequences,male_excess) }.
{ cause(regional_body_fat_deposition,male_excess) }.
{ cause(high_blood_pressure,male_excess) }.
{ cause(tobacco_smoking,male_excess) }.
{ cause(alcohol_intake,male_excess) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimated_deaths(who,diabetes_mellitus,2012,1500000).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
example_complication(kidney_failure,diabetes_mellitus).
leads_to(cardiovascular_disease,premature_death) :- not -leads_to(cardiovascular_disease,premature_death).
listed_as_underlying_cause(cardiovascular_disease,death_certificates) :- not -listed_as_underlying_cause(cardiovascular_disease,death_certificates).
-listed_as_underlying_cause(diabetes_mellitus,death_certificates).
attributable_deaths(high_blood_glucose,2200000,worldwide).
attributable_deaths(diabetes_complications,2200000,worldwide).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimated_deaths(idf,diabetes_mellitus,2017,4000000).
method(idf_estimate,modeling).
scope(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_mellitus,low_income_countries).
greatest_increase(diabetes_mellitus,middle_income_countries).
deaths_percent_in(diabetes_mellitus,low_income_countries,80,more_than).
deaths_percent_in(diabetes_mellitus,middle_income_countries,80,more_than).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected(diabetes_mellitus,asia).
fastest_increase_expected(diabetes_mellitus,africa).
probably(most_people_with_diabetes_live_in(asia_and_africa,2030)).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(diabetes_increase_developing_countries,urbanization).
follows_trend(diabetes_increase_developing_countries,lifestyle_changes).
lifestyle_change(sedentary_lifestyle,increasing).
lifestyle_change(physical_work_demand,less).
lifestyle_change(global_nutrition_transition,present).
marked_by(global_nutrition_transition,increased_intake,dense_poor_food).
often(high_in(dense_poor_food,sugar)).
often(high_in(dense_poor_food,saturated_fat)).
alias(dense_poor_food,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase_percent(diabetes_cases_global,48,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence_in_year(prediabetes,us_adults,2020,38,percent).
% s245: Prediabetes is an early stage of diabetes.
stage(prediabetes,early,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
among_first_described(diabetes_mellitus).
date_approx(egyptian_manuscript,1500,bce).
mentioned_in(egyptian_manuscript,excess_urine_emptying).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of "too great emptying of the urine".
includes(ebers_papyrus,drink_recommendation).
recommendation_for(drink,excess_urine_emptying).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(apollonius_of_memphis,diabetes,230,bce).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
comment(galen,seen_only_cases,2).
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ cause(diet_and_lifestyle,rarity_in_roman_empire) }.
{ cause(late_stage_observation,rarity_in_roman_empire) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_of_urine).
latin_name(diarrhea_of_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(diabetes_mellitus,indian_physicians,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
expected(urine_taste,saltish,hypothesis_author).
-expected(urine_taste,sweet,hypothesis_author).
hypothesis(author,blood_dissolution,causes_urine_flow).
hypothesis(author,salts_combination,mediates_urine_flow).
difficult_to_demonstrate(urine_sweetness,diabetes_mellitus).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
reply(author,urine_lacks_salt_taste).
reason(urine_lacks_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(experiments_of_chymists,salt_acid_mixing_effect).
mixed_with(salts_of_different_kind,acid).
example_of_salt_kind(fixed,salts_of_different_kind).
example_of_salt_kind(volatile,salts_of_different_kind).
effect(mixing_salts_with_acid,sharpness_of_both,rebated_or_lost).
reason_no_wonder(urine_of_diabetes_patients,not_salt,mixing_effect).
-salty(urine,diabetes_mellitus).
claimed_by(urine_not_salty,thomas_willis).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
taste(urine,diabetes_mellitus,sweet).
taste_like(urine,sugar).
taste_like(urine,honey).
degree(sweetness_of_urine,wonderful).
explanation_difficulty(sweet_urine_in_diabetes,hard_to_explain).
% s258: "—Thomas Willis (1684).
attributed_to(quotation,thomas_willis).
year_of_work(thomas_willis,1684).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(diabetes_mellitus,aretaeus_of_cappadocia).
lived_in_century(aretaeus_of_cappadocia,second_century_ce).
{ lived_in_century(aretaeus_of_cappadocia,early_third_century_ce) }.
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(diabetes_mellitus,moisture,aretaeus_of_cappadocia).
attributed_to(diabetes_mellitus,coldness,aretaeus_of_cappadocia).
reflects_belief_in(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in_region(work_of_aretaeus,west,until_year,1552).
first_latin_edition_published(work_of_aretaeus,venice,1552).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate_types(diabetes_mellitus,sushruta,first_time).
identified_as_separate_types(diabetes_mellitus,charaka,first_time).
nationality(sushruta,indian).
nationality(charaka,indian).
profession(sushruta,physician).
profession(charaka,physician).
period_range(identification_of_two_types,400,500,ce).
associated_with(first_type_of_diabetes,youth).
associated_with(second_type_of_diabetes,overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-effective_treatment_developed(diabetes_mellitus,before_early_20th_century).
isolated_and_purified(frederick_banting,insulin,1921).
isolated_and_purified(charles_best,insulin,1921).
isolated_and_purified(frederick_banting,insulin,1922).
isolated_and_purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_of_insulin,development_of_nph).
developed_in_decade(nph,1940).
type_of(nph,long_acting_insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
word_origin(diabetes,diabetes_latin).
word_origin(diabetes_latin,diabetes_ancient_greek).
literal_meaning(diabetes_ancient_greek,passer_through).
literal_meaning(diabetes_ancient_greek,siphon).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word_for_disease(aretaeus_of_cappadocia,diabetes).
flourished_in_century(aretaeus_of_cappadocia,second_century_ce).
intended_meaning(diabetes,excessive_discharge_of_urine).
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimate_origin(diabetes,diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,diabete).
first_recorded_year(diabete,1425).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
word_origin(mellitus,mellitus_classical_latin).
meaning(mellitus_classical_latin,sweetened_with_honey).
meaning(mellitus_classical_latin,honey_sweet).
root_of(mel,mellitus_classical_latin).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
language_of(mel,latin).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation_for(mellitus_diabetes,diabetes_mellitus).
noticed(thomas_willis,urine_taste,honey_sweet).
taste(urine,diabetes_mellitus,honey_sweet).
name_for_taste(honey_sweet,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_millennia_earlier(sweet_urine_taste,ancient_greeks).
noticed_millennia_earlier(sweet_urine_taste,chinese).
noticed_millennia_earlier(sweet_urine_taste,egyptians).
noticed_millennia_earlier(sweet_urine_taste,indians).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
declaration_year(st_vincent_declaration,1989).
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care).
beneficiary(international_efforts,diabetes_patients).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economics).
shown(diabetes_expenses,major_drain,health_resources).
shown(diabetes_expenses,major_drain,productivity_resources).
drain_on(diabetes_expenses,healthcare_systems).
drain_on(diabetes_expenses,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_national_diabetes_programmes,several).
purpose(national_diabetes_programmes,improve_diabetes_treatment).
success_level(national_diabetes_programmes,mixed).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
definition(diabetes_stigma,negative_attitudes).
definition(diabetes_stigma,judgment).
definition(diabetes_stigma,discrimination).
definition(diabetes_stigma,prejudice).
directed_against(diabetes_stigma,diabetes_patients).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_of_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_of_poor_lifestyle).
particularly_applies_to(idea_of_poor_lifestyle,type_2_diabetes).
other_causal_factor(diabetes_mellitus,genetics).
other_causal_factor(diabetes_mellitus,social_determinants).
neglected_by(diabetes_stigma,other_causal_factor).
stems_from(diabetes_stigma,unhealthy_food_choices) :- not -stems_from(diabetes_stigma,unhealthy_food_choices).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario_of(diabetes_stigma,marriage_proposals).
scenario_of(diabetes_stigma,workplace_employment).
scenario_of(diabetes_stigma,social_standing).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma,diabetes_patients).
{ negative_beliefs_about_self(diabetes_patients) }.
% s280: Often these cases of self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depression, and
associated_with(self_stigma,diabetes_distress,higher) :- not -associated_with(self_stigma,diabetes_distress,higher).
associated_with(self_stigma,self_efficacy,lower) :- not -associated_with(self_stigma,self_efficacy,lower).
associated_with(self_stigma,depression_rate,higher) :- not -associated_with(self_stigma,depression_rate,higher).
associated_with(self_stigma,provider_patient_interaction,poorer) :- not -associated_with(self_stigma,provider_patient_interaction,poorer).
% s281: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,widely,between_countries).
varies(diabetes_burden,widely,within_countries).
varies(access_to_care,widely,between_countries).
varies(access_to_care,widely,within_countries).
% s282: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
period_range(prevalence_rise,1990,2022,year).
faster_rise(diabetes_prevalence,low_income_countries,high_income_countries).
faster_rise(diabetes_prevalence,middle_income_countries,high_income_countries).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion_not_taking_medication(adults_aged_30_plus,diabetes_mellitus,more_than_half,2022).
treatment_coverage(low_income_countries,lowest,2022).
treatment_coverage(middle_income_countries,lowest,2022).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
pooled_analysis_studies(1108).
estimated(pooled_analysis,treatment_not_increased_enough,most_countries).
gap_in_treatment_coverage(women,1990,56,percentage_points).
gap_in_treatment_coverage(men,1990,43,percentage_points).
gap_in_treatment_coverage(women,2022,78,percentage_points).
gap_in_treatment_coverage(men,2022,71,percentage_points).
reported_by(who,2021,essential_diabetes_medicines_availability).
availability_of_essential_medicines(global,80,percent_of_facilities).
especially(low_income_countries).
especially(middle_income_countries).
availability_of_essential_medicines(low_income_countries,50,percent_of_facilities).
availability_of_essential_medicines(lower_middle_income_countries,50,percent_of_facilities).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,undiagnosed_adults,252000000).
age_range(undiagnosed_adults,20,79).
estimate_year(undiagnosed_adults,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
develops_at_bmi(south_asian_people,type_2_diabetes,normal) :- not -develops_at_bmi(south_asian_people,type_2_diabetes,normal).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani).
study_population(british_bangladeshi).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
diagnosed_earlier_by(high_genetic_risk_group,low_genetic_risk_group,8,years).
bmi_lower_by(high_genetic_risk_group,low_genetic_risk_group,3,kg_per_m2).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
documented_disparity(type_2_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,2018,2019).
prevalence(first_nations_adults,17,percent).
prevalence(non_indigenous_adults,"6.1",percent).
higher_rate_in(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,report_diabetes,"2.8").
likelihood_ratio(first_nations_adults,non_indigenous_adults,report_high_glucose,"2.8").
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,socioeconomic_disadvantage_higher_risk,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(year_2011,23,studies).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk_range(socioeconomic_factors,"1.3","1.4").
data_limited(low_income_countries).
data_limited(middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
consistency(socioeconomic_disadvantage_diabetes_relationship,less_consistent,elsewhere).
{ associated_with(lower_education,higher_prevalence,china) }.
result(income_in_china,unclear).
result(occupation_in_china,unclear).
noted_by(systematic_review_authors,opposite_pattern).
found_opposite_pattern(developing_low_income_countries).
found_opposite_pattern(developing_middle_income_countries).
proportion(developing_low_income_countries,found_opposite_pattern,some).
proportion(developing_middle_income_countries,found_opposite_pattern,some).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_and_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
age_standardised_prevalence(women,"13.9",percent,2022).
age_standardised_prevalence(men,"14.3",percent,2022).
similar_to(prevalence_women_2022,prevalence_men_2022).
higher_prevalence_in(women,most_sub_saharan_africa).
higher_prevalence_in(women,latin_america_and_caribbean).
higher_treatment_coverage_in(women,latin_america_and_caribbean).
higher_treatment_coverage_in(men,most_sub_saharan_africa).
higher_prevalence_in(men,western_high_income_countries).
proportion(western_high_income_countries,higher_prevalence_in_men,most).
higher_treatment_coverage_in(women,western_high_income_countries).
proportion(western_high_income_countries,higher_coverage_in_women,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(year_2023).
diagnosed_younger_age(men,type_2_diabetes) :- not -diagnosed_younger_age(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
relative_risk(women_with_type_2_diabetes,cardiovascular_disease,higher).
relative_risk(women_with_type_2_diabetes,death,higher).
absolute_cardiovascular_mortality(men,higher).
less_likely(women,receive_cardiovascular_risk_reduction).
less_likely(younger_women,receive_cardiovascular_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
prevalence(racial_ethnic_minorities,diabetes_mellitus,higher).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance_of_type_2(us_adults,40,percent).
chance_of_type_2(hispanic_latino_adults,more_than_50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
diagnosis_likelihood(african_americans,diabetes_mellitus,much_higher).
compared_with(african_americans,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
risk(asians,diabetes_mellitus,increased).
develops_at_bmi(asians,diabetes_mellitus,lower).
cause(difference_in_visceral_fat,lower_bmi_development,asians).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_age(asians,diabetes_mellitus,younger).
body_fat(asians,diabetes_mellitus_onset,lower).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
ratio_undiagnosed(asian_american_people,1,3).
ratio_undiagnosed(national_average,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
symptom_location(feet).
symptom_location(hands).
likelihood_unemployed(neuropathic_diabetes_patients,2,times).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
location(er_visit_rates,united_states).
higher_than(er_visit_rate_poorest,er_visit_rate_richest).
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
share_of_er_visits(uninsured,"9.4",percent).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
experience(women,diabetes_care,worse_than_men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
experiences_more(women,mental_health_issues,diabetes_mellitus).
example_of(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_housebound(women,3,times).
reason_housebound(societal_pressures).
pressures_target(societal_pressures,diabetes_patients).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_help(women,more).
receive_help(women,less,men).
matched_on(women,men,race).
matched_on(women,men,economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle_with_diabetes_care(transgender_people).
reported_treatment(transgender_people,less_preferential).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes).
proportion(former_terms,replaced_by_type_1_diabetes,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes).
proportion(former_terms,replaced_by_type_2_diabetes,several).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(diabetes_mellitus,beyond_two_types).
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
indication(amphibians,ability_to_develop_diabetes,some).
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_affected_by(middle_aged_animals,diabetes_mellitus) :- not -most_affected_by(middle_aged_animals,diabetes_mellitus).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
more_prone(male_cats,female_cats,diabetes_mellitus) :- not -more_prone(male_cats,female_cats,diabetes_mellitus).
source_qualifier(more_prone_male_cats,some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_diabetes,some).
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes,strikingly).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,diabetes_mellitus,other_cat_breeds).
higher_risk(russian_blue,diabetes_mellitus,other_cat_breeds).
higher_risk(abyssinian,diabetes_mellitus,other_cat_breeds).
higher_risk(norwegian_forest_cat,diabetes_mellitus,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus,other_cats).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom_related_to(diabetes_mellitus,cats,fluid_loss) }.
{ symptom_related_to(diabetes_mellitus,cats,polyuria) }.
{ course(diabetes_mellitus,cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
long_term_complications(diabetes_mellitus,humans,recognized).
rarity(long_term_complications,animals,much_rarer_than_humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_animals,treatment_principles_humans,diabetes_mellitus).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar_to(emergency_management_animals,emergency_management_humans,diabetes_mellitus).
emergency_example(diabetes_mellitus,ketoacidosis).
