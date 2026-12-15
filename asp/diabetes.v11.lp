% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease_group).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_diseases,common,many).
characterized_by(diabetes_mellitus,blood_sugar,sustained_high).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
caused_by(diabetes_mellitus,cell_response_to_insulin,unresponsive).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus) :- not -symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus) :- not -symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus) :- not -symptom(polyphagia,diabetes_mellitus).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
symptom(weight_loss,diabetes_mellitus) :- not -symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus) :- not -symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complication,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(health_complication,caused_by_untreated_diabetes,many).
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
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
{ manages(lifestyle_modification,type_2_diabetes) }.
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
form_of(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(resolution_of_gestational_diabetes,shortly).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(attack_on_beta_cell,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in_bloodstream(glucose,type_2_diabetes).
-absorbed_by(glucose,cell) :- insulin_resistance.
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ causes(diabetes_mellitus,genetic_condition) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
{ causes(diabetes_mellitus,pancreatic_disease) }.
example_of(pancreatitis,pancreatic_disease).
{ causes(diabetes_mellitus,medication) }.
{ causes(diabetes_mellitus,chemical) }.
example_of(glucocorticoid,medication).
{ causes(diabetes_mellitus,specific_drug) }.
used_after(specific_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_count(diabetes_mellitus,worldwide,200000000,1990).
diagnosed_count(diabetes_mellitus,worldwide,828000000,2024).
increase(diagnosed_count,diabetes_mellitus,sharp).
higher_than(diagnosed_count_2024,diagnosed_count_1990).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
more_than_percent(diabetes_patient,unaware_of_condition,50).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,more_than,95,percent).
% s15: These numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 2
higher_than(diagnosed_count_2024,projection_2045).
projection(diabetes_mellitus,adults,783000000,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
prevalence_trend(diabetes_mellitus,increasing).
increase_most_dramatic(diabetes_mellitus,low_middle_income_nations).
leading_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure_per_year(diabetes_mellitus,global,760,billion_usd).
status(expenditure_estimate,estimated).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(thirst_increased,diabetes_mellitus) :- not -symptom(thirst_increased,diabetes_mellitus).
symptom(urination_frequent,diabetes_mellitus) :- not -symptom(urination_frequent,diabetes_mellitus).
symptom(hunger_extreme,diabetes_mellitus) :- not -symptom(hunger_extreme,diabetes_mellitus).
symptom(weight_loss_unexplained,diabetes_mellitus) :- not -symptom(weight_loss_unexplained,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
causes(genital_itchiness,candida_infection).
specificity(fatigue,non_specific).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
onset(type_2_diabetes,insidious).
{ asymptomatic(type_2_diabetes_patient,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
production(ketone_body,diabetic_ketoacidosis,excessive).
leads_to(ketone_body_production,nausea).
leads_to(ketone_body_production,vomiting).
leads_to(ketone_body_production,abdominal_pain).
leads_to(ketone_body_production,acetone_breath).
leads_to(ketone_body_production,kussmaul_breathing).
is_a(kussmaul_breathing,deep_breathing).
consciousness(diabetic_ketoacidosis,decreased) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration,present).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
results_in(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
recognized(hypoglycemia,complication).
used_in(insulin_treatment,diabetes_mellitus).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
severity(sweating,mild).
{ causes(impaired_cognition,hypoglycemia) }.
{ causes(confusion,hypoglycemia) }.
{ causes(seizures,hypoglycemia) }.
{ causes(coma,hypoglycemia) }.
{ causes(death,hypoglycemia) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms of hypoglycemia occur, meaning mild symptoms may not appe
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ absent_before(mild_symptoms,cognitive_deterioration) } :- lowered(glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication(vascular_damage,diabetes_mellitus,long_term).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(diabetes_patient,coronary_artery_disease,75,percent).
approximate(share_of_deaths_coronary).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retina_damage,diabetic_retinopathy).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,eye_specialist,1,per_year).
example_of(optometrist,eye_specialist).
example_of(ophthalmologist,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,united_states,50,more_than).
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
most_common_cause(diabetic_foot_problem,non_traumatic_amputation,lower_limb).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication_associated(hearing_loss,diabetes_mellitus,long_term).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstone) }.
basis(causal_link_evidence,extensive_data).
basis(causal_link_evidence,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
risk(diabetes_patient,gallstone,higher).
higher_than(risk_gallstone_diabetes,risk_gallstone_non_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
risk(diabetes_patient,cognitive_decline,greater).
rate(cognitive_decline,diabetes_patient,greater).
higher_than(rate_decline_diabetes,rate_decline_non_diabetes).
shown_by(link,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk_if_earlier(diagnosis_age,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
higher_risk(insulin_treated_elderly,falls) :- not -higher_risk(insulin_treated_elderly,falls).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variability(diabetes_mellitus,more_variable_than_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; however, the ol
share_of_cases(type_1_diabetes,diabetes_mellitus,5,10,percent).
most_common_diagnosed(type_1_diabetes,patients_under_20).
-used(juvenile_onset_diabetes,term).
{ onset_in(type_1_diabetes,adulthood) }.
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss,present).
produces(beta_cell,insulin).
located_in(beta_cell,pancreatic_islet).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subtype(immune_mediated,type_1_diabetes).
subtype(idiopathic,type_1_diabetes).
causes(idiopathic,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar(type_1_diabetes_patient,irregular) :- not -blood_sugar(type_1_diabetes_patient,irregular).
blood_sugar(type_1_diabetes_patient,unpredictable) :- not -blood_sugar(type_1_diabetes_patient,unpredictable).
caused_by(blood_sugar_irregularity,insulin,very_low).
caused_by(blood_sugar_irregularity,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
inherited(type_1_diabetes,partly).
influences_risk(gene,diabetes_mellitus).
influences_risk(hla_genotype,diabetes_mellitus).
proportion(gene,influences_risk,many).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(person).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated in triggering the onset of type 1 diabetes, but to date there is no stringent evidence to support the h
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(diabetes_gene,still).
narrowed_by(diabetes_gene,gene_mutation_investigation).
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
concordance_rate(type_1_diabetes,identical_twins,50,percent).
approximate(concordance_rate_type_1).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-genetic(type_1_diabetes,fully).
indicates(twin_studies,inherited_risk,type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
applies_when(lada,develops,type_1_diabetes,adults).
onset(lada,slower).
slower_than(onset_lada,onset_type_1_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
proposed_because(type_1_5_diabetes,onset_difference).
unofficial_term(type_1_5_diabetes,lada).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
higher_than(insulin_production_lada,insulin_production_type_1).
-sufficient(insulin_production_lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involved(insulin_receptor,tissue_unresponsiveness_type_2).
defect(body_tissues,insulin_responsiveness,defective).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(specific_defects,insulin_receptor).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_mellitus_known_defect).
causes(diabetes_mellitus_known_defect,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
percentage_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
component(prediabetes,impaired_fasting_glucose).
component(prediabetes,impaired_glucose_tolerance).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
defined_by_bmi_above(obesity,30).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_cases(excess_body_fat,type_2_diabetes,chinese_japanese_descent,30,percent).
associated_cases_range(excess_body_fat,type_2_diabetes,european_african_descent,60,80,percent).
associated_cases(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_cases(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for(dietary_fat_type,type_2_diabetes).
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excess_white_rice,diabetes_mellitus) }.
especially_in(excess_white_rice,chinese_people).
especially_in(excess_white_rice,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood(adverse_childhood_experiences,type_2_diabetes,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
specific_side_effect(metabolic_abnormalities).
specific_side_effect(dyslipidemia).
specific_side_effect(weight_gain).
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
because(diagnosed_in_late_pregnancy,increase_insulin_antagonist_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
prevalence_range(other_diabetes_after_gestational,women_with_gestational_diabetes,5,10,percent).
form_found_after(type_2_diabetes,gestational_diabetes) :- not -form_found_after(type_2_diabetes,gestational_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision).
duration_of_supervision(gestational_diabetes,pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management(gestational_diabetes,dietary_changes) }.
{ management(gestational_diabetes,blood_glucose_monitoring) }.
{ management(gestational_diabetes,insulin) }.
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormality).
risk_to_baby(untreated_gestational_diabetes,cns_abnormality).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformation).
synonym(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(high_fetal_insulin,fetal_surfactant_production) }.
{ causes(high_fetal_insulin,infant_respiratory_distress) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ result_of(high_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_cases) }.
causes(poor_placental_perfusion,perinatal_death) :- not -causes(poor_placental_perfusion,perinatal_death).
causes(vascular_impairment,poor_placental_perfusion).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
{ performed(caesarean_section,increased_macrosomia_injury_risk) }.
example_of(shoulder_dystocia,macrosomia_injury).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
risk_multiplier(type_2_diabetes,women_with_gdm_history,10).
{ involves(postpartum_screening,dietary_intervention) }.
{ involves(postpartum_screening,lifestyle_intervention) }.
{ involves(postpartum_screening,drug_intervention) }.
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
causes(single_gene_mutation,mody).
proportion(mody_mutations,cause_mody,several).
causes(single_gene_mutation,insulin_production_defect).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types).
proportion_range(mody,diabetes_mellitus,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to the nature of MODY.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
causes(defective_gene,mody).
varies_by(mody,age_at_presentation,gene_defect).
varies_by(mody,severity,gene_defect).
subtypes_at_least(mody,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patients,ketonuria).
-develops(type_5_diabetes_patients,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd10_entity(malnutrition_related_diabetes,e12).
icd10_year(1992).
deprecated_by(malnutrition_related_diabetes,who).
deprecated_in_year(malnutrition_related_diabetes,1999).
taxonomy_introduced_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
proportion(diabetes_cases,receptor_unresponsiveness,some).
causes(receptor_nonresponse,diabetes_form).
insulin_level(receptor_nonresponse_form,normal).
differs_from(receptor_nonresponse_form,type_2_diabetes).
rare(receptor_nonresponse_form).
degree(receptor_nonresponse_form,very_uncommon).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutation,beta_cell_defect) }.
type_of(genetic_mutation,autosomal).
type_of(genetic_mutation,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases.
{ genetically_determined(abnormal_insulin_action) }.
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ causes(pancreatic_damage_disease,diabetes_mellitus) }.
example_of(chronic_pancreatitis,pancreatic_damage_disease).
example_of(cystic_fibrosis,pancreatic_damage_disease).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(insulin_antagonist_hormone_excess,diabetes_mellitus) }.
resolved_when(diabetes_mellitus,hormone_excess_removed) :- not -resolved_when(diabetes_mellitus,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas others increase insulin resistance (especially glu
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(toxins,increase_insulin_resistance,some).
especially(glucocorticoids,increase_insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes or has a family history for type 2 dia
hallmark(insulin_resistance,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the Type 3 diab
termed(insulin_resistance_in_brain,type_3_diabetes).
causes(alzheimers_disease,insulin_resistance_in_brain).
proportion(researchers,use_term_type_3,some).
proportion(researchers,reject_term_type_3,some).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance).
subject(type_4_diabetes,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone(insulin,glucose_uptake_regulation).
regulates_uptake(insulin,glucose,most_cells).
especially_in(insulin_uptake,liver).
especially_in(insulin_uptake,adipose_tissue).
especially_in(insulin_uptake,muscle).
exception(insulin_uptake,smooth_muscle).
acts_via(insulin,smooth_muscle,igf_1).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
central_role(insulin_deficiency,diabetes_mellitus).
central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because(central_role,insulin_regulates_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
source_of_glucose(body,intestinal_absorption).
source_of_glucose(body,glycogenolysis).
source_of_glucose(body,gluconeogenesis).
count_of_sources(glucose,3).
definition(glycogenolysis,glycogen_breakdown).
storage_form(glycogen,glucose).
found_in(glycogen,liver).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glycogen_storage) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
release_source(insulin,beta_cells).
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
result_of(decreased_insulin_release,lower_blood_glucose).
result_of(glycogen_breakdown,lower_blood_glucose).
converts_to(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
proportion(glycogen_breakdown,controlled_by_glucagon,most).
type_of(glucagon,hormone).
opposite_action(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insufficient(insulin).
-absorbed_properly(glucose,body_cells) :- poor_response(cells,insulin).
-absorbed_properly(glucose,body_cells) :- defective(insulin).
-stored_appropriately(glucose,liver) :- insufficient(insulin).
-stored_appropriately(glucose,muscle) :- insufficient(insulin).
-stored_appropriately(glucose,liver) :- poor_response(cells,insulin).
-stored_appropriately(glucose,muscle) :- poor_response(cells,insulin).
-stored_appropriately(glucose,liver) :- defective(insulin).
-stored_appropriately(glucose,muscle) :- defective(insulin).
synonym(poor_response(cells,insulin),insulin_resistance).
% s131: The net effect is persistently high levels of blood glucose, poor protein synthesis, and other metabolic derangements, such as metabolic aci
net_effect(insulin_problem,blood_glucose,persistently_high).
net_effect(insulin_problem,protein_synthesis,poor).
net_effect(insulin_problem,metabolic_derangement,other).
example_of(metabolic_acidosis,metabolic_derangement).
occurs_in(metabolic_acidosis,complete_insulin_deficiency).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb all the glucose (reach a threshold of reabsorption) a
cannot_absorb_all_glucose(kidneys) :- blood_glucose_duration(too_much,long).
reaches(kidneys,reabsorption_threshold) :- blood_glucose_duration(too_much,long).
passed_out_via(extra_glucose,urine) :- blood_glucose_duration(too_much,long).
synonym(glycosuria,glucose_in_urine).
% s133: The extra glucose passed out through urine increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, res
increases(extra_urine_glucose,osmotic_pressure,urine).
inhibits(extra_urine_glucose,water_reabsorption,kidney).
causes(extra_urine_glucose,polyuria).
causes(extra_urine_glucose,fluid_loss).
increased(urine_production,polyuria).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,body_cells,osmosis).
replaced_from(lost_blood_volume,body_compartments,osmosis).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
increased(thirst,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
causes(intracellular_glucose_deficiency,excessive_food_intake).
synonym(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
diagnosed_by_any_of(diabetes_mellitus,following_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -unequivocal_high_blood_sugar.
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferred_for_diagnosis(fasting_glucose,diabetes_mellitus).
preferred_because(fasting_glucose,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose_measurements,diabetes_mellitus,2,7,mmol_per_l).
diagnostic_threshold(fasting_glucose,126,mg_per_dl).
minimum_measurements(diabetes_mellitus,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose_range(who,"6.1","6.9",mmol_per_l).
impaired_fasting_glucose_range(who,110,125,mg_per_dl).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance_range(two_hour_plasma_glucose,"7.8",11,mmol_per_l).
impaired_glucose_tolerance_range(two_hour_plasma_glucose,140,200,mg_per_dl).
glucose_load(oral,75,gram).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
impaired_fasting_glucose_range(ada,"5.6","6.9",mmol_per_l).
impaired_fasting_glucose_range(ada,100,125,mg_per_dl).
uses_range_since(ada,2003).
differs_slightly(ada,who).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,risk_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,risk_death_any_cause).
% s145: There is no known specific preventive measure for type 1 diabetes.
-preventive_measure(specific,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor_of(islet_autoimmunity,type_1_diabetes) }.
{ predictor_of(multiple_antibodies,type_1_diabetes) }.
strength(predictor,strong).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_range(type_2_diabetes,diabetes_mellitus,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
risk_reduction(physical_activity,diabetes_mellitus,28,percent).
physical_activity_level(higher,90,minutes_per_day).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(diet_rich_whole_grains,diabetes_mellitus).
effective_for_prevention(diet_rich_fiber,diabetes_mellitus).
effective_for_prevention(good_fats,diabetes_mellitus).
example_of(polyunsaturated_fat,good_fats).
found_in(polyunsaturated_fat,nuts).
found_in(polyunsaturated_fat,vegetable_oil).
found_in(polyunsaturated_fat,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ effective_for_prevention(limiting_sugary_beverages,diabetes_mellitus) }.
{ effective_for_prevention(eating_less_red_meat,diabetes_mellitus) }.
{ effective_for_prevention(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with_risk(tobacco_smoking,diabetes_mellitus,increased).
associated_with_risk(tobacco_smoking,diabetes_complications,increased).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
recommended_because(smoking_cessation,increased_risk_from_smoking).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(excess_weight,type_2_diabetes).
modifiable_risk_factor(unhealthy_diet,type_2_diabetes).
modifiable_risk_factor(physical_inactivity,type_2_diabetes).
modifiable_risk_factor(tobacco_use,type_2_diabetes).
similar_relationship_in(modifiable_risk_factors,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
evidence_level(determinants_reflect_social_change,growing).
determinant_of(globalization,diabetes_mellitus).
determinant_of(urbanization,diabetes_mellitus).
determinant_of(population_aging,diabetes_mellitus).
determinant_of(health_policy_environment,diabetes_mellitus).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact_on(comorbidities,medical_expenses,significant).
impact_on(comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
more_likely(diabetes_patients,respiratory_infection).
more_likely(diabetes_patients,urinary_tract_infection).
more_likely(diabetes_patients,skin_infection).
more_likely(diabetes_patients,atherosclerosis).
more_likely(diabetes_patients,hypertension).
more_likely(diabetes_patients,chronic_kidney_disease).
increases_risk(diabetes_patients,infection).
increases_risk(diabetes_patients,complications).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,covid_19).
example_of(covid_19,infection).
prevalence_range(covid_19,diabetes_patients,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,glycemic_control).
critical_for(glycemic_control,diabetes_management).
prevents(glycemic_control,diabetes_complications).
postpones(glycemic_control,diabetes_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
proportion_in_registry(type_1_diabetes,other_autoimmune_disorders,27,percent).
registry_participants(type_1_diabetes,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,near_normal_blood_sugar).
avoids(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
achieves(dietary_changes,near_normal_blood_sugar) :- not -achieves(dietary_changes,near_normal_blood_sugar).
achieves(exercise,near_normal_blood_sugar) :- not -achieves(exercise,near_normal_blood_sugar).
achieves(weight_loss,near_normal_blood_sugar) :- not -achieves(weight_loss,near_normal_blood_sugar).
achieves(appropriate_medications,near_normal_blood_sugar) :- not -achieves(appropriate_medications,near_normal_blood_sugar).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
complications(well_managed_people,less_common).
complications(well_managed_people,less_severe).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c,below,7,percent).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(diabetes_management,other_health_problems).
{ accelerates(other_health_problems,negative_effects_of_diabetes) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,negative_effects_of_diabetes) }.
{ accelerates(high_blood_pressure,negative_effects_of_diabetes) }.
{ accelerates(metabolic_syndrome,negative_effects_of_diabetes) }.
{ accelerates(obesity,negative_effects_of_diabetes) }.
{ accelerates(lack_of_exercise,negative_effects_of_diabetes) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
reduces_risk(specialized_footwear,diabetic_foot_ulcer).
works_by(specialized_footwear,relieving_foot_pressure).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
evidence(self_management_interventions,type_2_diabetes,severe_mental_illness,insufficient).
poorly_explored(self_management_interventions,severe_mental_illness).
unknown_whether_similar(self_management_interventions,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports_evidence(one_dietary_pattern,over_others).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
most_evidence_for_glycemia(ada,reducing_carbohydrate_intake).
viable_approach(low_carbohydrate_diet,reducing_medication_priority).
viable_approach(very_low_carbohydrate_diet,reducing_medication_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
type_of(tagatose,nutritive_low_calorie_sweetener).
result_clarity(cochrane_review_2020,hba1c,unclear).
result_clarity(cochrane_review_2020,body_weight,unclear).
result_clarity(cochrane_review_2020,adverse_events,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,quality_of_life).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
proportion_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(ethnicity,type_2_diabetes).
risk_factor(family_history,type_2_diabetes).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(unhealthy_diet,type_2_diabetes).
risk_factor(mother_with_gestational_diabetes,type_2_diabetes).
risk_factor(female_gender,type_2_diabetes).
risk_factor(obesity,type_2_diabetes).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_complications).
needed_to_prevent(screening,long_term_complications).
needed_to_prevent(treatment,long_term_complications).
needed_to_prevent(education,long_term_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,10,years) :- obese(C); not -screening_starts(type_2_diabetes,10,years).
screening_starts(type_2_diabetes,10,years) :- risk_factor_count_at_least(C,2); not -screening_starts(type_2_diabetes,10,years).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose_above,200,mg_per_dl).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose_above,126,mg_per_dl).
condition(diagnostic_criterion,overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_blood_insulin,type_1_diabetes,type_2_diabetes) }.
{ differentiates(c_peptide,type_1_diabetes,type_2_diabetes) }.
{ differentiates(autoantibodies,type_1_diabetes,type_2_diabetes) }.
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg_per_day).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose_above(children,250,mg_per_dl); hba1c_above(children,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
requires(diabetes_management_children,continuous_commitment).
used_to(family_team_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(children_diabetes_management,pediatric_endocrinologist) }.
{ team_member(children_diabetes_management,diabetes_specialist_nurse) }.
{ team_member(children_diabetes_management,registered_dietitian) }.
{ team_member(children_diabetes_management,psychologist) }.
{ team_member(children_diabetes_management,social_worker) }.
{ team_member(children_diabetes_management,child_life_specialist) }.
% s192: The goal of the health care team and child's family is to empower the child to make informed decisions for health‐promoting lifestyle choice
goal(health_care_team,empower_child).
goal(child_family,empower_child).
empowers(health_care_team,child).
empowers(child_family,child).
purpose(empower_child,informed_decisions).
purpose(informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lower_blood_sugar,most).
mechanism_differs(diabetes_medication,lower_blood_sugar).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control,fewer_complications,broad).
definition(tight_glucose_control,glucose_within_normal_range).
fewer_complications(people_with_diabetes,tight_glucose_control).
example_complication(kidney_problems,tight_glucose_control).
example_complication(eye_problems,tight_glucose_control).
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
component(basal_bolus,long_acting_insulin).
component(basal_bolus,short_acting_insulin).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable,some).
{ requires(type_2_diabetes_patient,insulin) }.
{ requires(type_2_diabetes_patient,glp_1_agonist) }.
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,decreases_mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored_peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_group,type_2_diabetes) }.
proportion(other_drug_group,oral,most).
proportion(other_drug_group,decreases_blood_sugar,several).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylurea).
mechanism(sulfonylurea,increase_insulin_release).
drug_group(acarbose).
mechanism(acarbose,decrease_sugar_absorption_intestine).
drug_group(sitagliptin).
mechanism(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
drug_group(thiazolidinedione).
mechanism(thiazolidinedione,increase_insulin_sensitivity).
drug_group(sglt2_inhibitor).
mechanism(sglt2_inhibitor,increase_urine_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued(oral_medication,type_2_diabetes) :- used(insulin,type_2_diabetes).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,some).
dose_change(insulin,increased_gradually).
continues_until(insulin_increase,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
bp_target_below(people_with_diabetes,140,90,mmhg).
% s206: However, there is only limited evidence regarding what the lower blood pressure targets for people with diabetes should be.
evidence(lower_bp_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating to blood pressure targets lower than 140 mmHg, and a subsequent systematic review 
finding(systematic_review_2016,potential_harm,bp_target_below_140).
identified_in_year(systematic_review_2016,2016).
finding(systematic_review_2019,no_additional_benefit,bp_130_to_140).
identified_in_year(systematic_review_2019,2019).
finding(systematic_review_2019,increased_risk,adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada,renin_angiotensin_inhibitor,people_with_albuminuria).
identified_in_year(ada_recommendation,2015).
purpose(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
purpose(renin_angiotensin_inhibitor,reduce_death).
% s210: Although a more recent review found similar effects of ACEIs and ARBs on major cardiovascular and renal outcomes.
finding(recent_review,similar_effects_aceis_arbs,cardiovascular_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits.
-benefit(combining_aceis_arbs,additional).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,high_cardiovascular_risk_people).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
identified_in_year(ada_aspirin_recommendation,2015).
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
status(low_dose_aspirin,reasonable).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
recommends_against(nice,aspirin,diabetes_without_confirmed_cvd).
applies_to(nice,england).
applies_to(nice,wales).
applies_to(nice_aspirin_advice,type_1_diabetes).
applies_to(nice_aspirin_advice,type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
requires_little_medication(obesity_type_2_patient,after_weight_loss_surgery).
decreased(long_term_mortality,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
mortality_risk(weight_loss_surgery,short_term,1,percent,less_than).
% s219: The body mass index cutoffs for when weight loss surgery is appropriate are not yet clear.
-clear(bmi_cutoff,weight_loss_surgery_appropriate).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
example_complication(end_stage_kidney_disease,type_1_diabetes).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patient,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(dpn_with_nerve_compression,multiple_nerve_decompression) }.
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(dpn,predisposes_nerve_compression).
theory(majority_dpn_symptoms,attributable_to_nerve_compression).
treatable(nerve_compression).
-attributable_to(majority_dpn_symptoms,dpn_itself).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospital,general_practitioner_countries) }.
example_of(united_kingdom,general_practitioner_countries).
hospital_specialist_care_used_for(complications).
hospital_specialist_care_used_for(difficult_blood_sugar_control).
hospital_specialist_care_used_for(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,team_approach).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_educational_programs,computer_based_self_management).
purpose(computer_based_self_management,facilitate_self_management).
applies_to(technology_educational_programs,adults_type_2_diabetes).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_self_management,effects_on_cholesterol).
-evidence(computer_based_self_management,effects_on_blood_pressure).
-evidence(computer_based_self_management,effects_on_behavioral_change).
-evidence(computer_based_self_management,effects_on_depression).
-evidence(computer_based_self_management,effects_on_weight).
-evidence(computer_based_self_management,effects_on_other_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
diabetes_cases_worldwide(2013,382000000).
diabetes_cases_worldwide(1980,108000000).
higher_than(diabetes_cases_2013,diabetes_cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_1980(diabetes_mellitus,adults,"4.7",percent).
higher_than(prevalence_2013,prevalence_1980).
adjusted_for(prevalence,age_structure).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_percent(type_2_diabetes,diabetes_cases,90).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rate,women,men).
proportion(populations,male_excess_diabetes,many).
condition(male_excess_diabetes,higher_type_2_incidence).
{ causes(sex_differences_insulin_sensitivity,male_excess_diabetes) }.
{ causes(obesity_consequences,male_excess_diabetes) }.
{ causes(regional_body_fat_deposition,male_excess_diabetes) }.
{ causes(high_blood_pressure,male_excess_diabetes) }.
{ causes(tobacco_smoking,male_excess_diabetes) }.
{ causes(alcohol_intake,male_excess_diabetes) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,diabetes_deaths,1500000,2012).
rank(diabetes_mellitus,cause_of_death,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
premature_death(cardiovascular_disease,diabetes_mellitus) :- not -premature_death(cardiovascular_disease,diabetes_mellitus).
example_complication(kidney_failure,diabetes_mellitus).
listed_cause(complications,death_certificate) :- not -listed_cause(complications,death_certificate).
-listed_cause(diabetes_mellitus,death_certificate).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,diabetes_deaths,4000000,2017).
method(idf_estimate,modeling).
includes(idf_estimate,direct_deaths).
includes(idf_estimate,indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_in(diabetes_mellitus,world).
more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rate,low_middle_income_countries).
deaths_percent(diabetes_mellitus,low_middle_income_countries,80,more_than).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected(diabetes_prevalence,asia).
fastest_increase_expected(diabetes_prevalence,africa).
most_patients_live_in(asia_africa,2030) :- not -most_patients_live_in(asia_africa,2030).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
lifestyle_change(sedentary_lifestyle,increasing).
lifestyle_change(physical_work,less).
lifestyle_change(global_nutrition_transition,present).
high_in(energy_dense_food,sugar) :- not -high_in(energy_dense_food,sugar).
high_in(energy_dense_food,saturated_fat) :- not -high_in(energy_dense_food,saturated_fat).
alias(energy_dense_food,western_style_diet).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases_global,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
identified_in_year(prediabetes_prevalence,2020).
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
first_used_term(apollonius_of_memphis,diabetes).
meaning(diabetes,to_pass_through).
date_bce(first_use_diabetes,230).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
observed_cases(galen,2).
comment_by(galen,diabetes_rare).
% s251: Diabetes being considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, or 
{ causes(diet_and_lifestyle,diabetes_considered_rare) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_urinosa).
meaning(diarrhea_urinosa,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes).
date_ce(indian_identification,6).
classified_as(diabetes,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
causes(salts_combination,blood_dissolution).
difficult_to_demonstrate(urine_sweet_taste).
expected(urine,saltish).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
reply(author,urine_lacks_salt_taste).
causes(different_salts_united,absent_salt_taste).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
evident_from(salts_mingled_with_acid,chymist_experiments).
mingled_with(salt,acid).
kind(salt,fixed).
kind(salt,volatile).
reduced(sharpness,salt_acid_mixture,both).
reduced(sharpness,salt_acid_mixture,lost).
-wonder_reason(urine,diabetes_mellitus).
-taste(urine_of_diabetes_patients,salt).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie.
taste(urine_of_diabetes_patients,sweet).
degree(sweetness,urine_of_diabetes_patients,wonderful).
similar_taste(urine_of_diabetes_patients,sugar).
similar_taste(urine_of_diabetes_patients,honey).
difficulty(explaining_sweet_urine,hard).
% s258: "—Thomas Willis (1684).
attributed_to(quote,thomas_willis).
quote_year(thomas_willis,1684).
% s259: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_reference(diabetes_mellitus,aretaeus_of_cappadocia).
period(aretaeus_of_cappadocia,second_century_ce).
period(aretaeus_of_cappadocia,early_third_century_ce).
% s260: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(diabetes_mellitus,moisture).
attributed_to(diabetes_mellitus,coldness).
attributed_by(diabetes_mellitus,aretaeus_of_cappadocia).
reflects_belief(aretaeus_of_cappadocia,pneumatic_school).
% s261: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,excessive_thirst).
% s262: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(aretaeus_of_cappadocia_work,west).
unknown_until_year(aretaeus_of_cappadocia_work,1552).
published_in_year(first_latin_edition,1552).
published_in(first_latin_edition,venice).
% s263: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_as_separate(two_types,diabetes_mellitus).
identified_by(two_types,sushruta).
identified_by(two_types,charaka).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_period(two_types,400,500,ce).
first_time(identified_as_separate,two_types).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s264: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before_early_20th_century).
isolated_and_purified(frederick_banting,insulin,1921).
isolated_and_purified(frederick_banting,insulin,1922).
isolated_and_purified(charles_best,insulin,1921).
isolated_and_purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
enabled(insulin_isolation,effective_treatment).
% s265: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,npu_development).
followed_by(insulin_isolation,nph_development).
developed_in_decade(nph,1940).
type_of(nph,long_acting_insulin).
% s266: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
etymology(diabetes,latin_diabetes).
etymology(latin_diabetes,greek_diabetes).
literal_meaning(greek_diabetes,passer_through).
literal_meaning(greek_diabetes,siphon).
% s267: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes).
meaning(diabetes,excessive_discharge_of_urine).
name_of(diabetes,disease).
flourished(aretaeus_of_cappadocia,second_century_ce).
nationality(aretaeus_of_cappadocia,ancient_greek).
occupation(aretaeus_of_cappadocia,physician).
% s268: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
etymology(diabetes,greek_diabainein).
meaning(diabainein,pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,go).
% s269: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
form(diabetes,diabete).
recorded_in_year(diabetes,1425).
recorded_in(diabetes,medical_text).
% s270: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
etymology(mellitus,classical_latin_mellitus).
meaning(mellitus,sweetened_with_honey).
meaning(mellitus,honey_sweet).
root(mellitus,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s271: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes).
added_in_year(mellitus,1675).
noticed(thomas_willis,honey_sweet_taste,urine_of_diabetes_patients).
name_of(glycosuria,honey_sweet_taste).
contrasted_with(mellitus,insipidus).
meaning(insipidus,tasteless).
noticed_earlier(honey_sweet_urine,ancient_greeks).
noticed_earlier(honey_sweet_urine,chinese).
noticed_earlier(honey_sweet_urine,egyptians).
noticed_earlier(honey_sweet_urine,indians).
noticed_millennia_before(honey_sweet_urine,thomas_willis).
% s272: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
year(st_vincent_declaration,1989).
purpose(international_efforts,improve_care,diabetes_patients).
% s273: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_care,quality_of_life).
important(improving_care,life_expectancy).
important(improving_care,economics).
shown_to_be(diabetes_expenses,major_drain,health_resources).
shown_to_be(diabetes_expenses,major_drain,productivity_resources).
drain_on(diabetes_expenses,healthcare_systems).
drain_on(diabetes_expenses,governments).
% s274: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
purpose(national_diabetes_programmes,improve_treatment).
success_level(national_diabetes_programmes,mixed).
proportion(countries,established_national_diabetes_programmes,several).
% s275: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
definition(diabetes_stigma,negative_attitudes).
definition(diabetes_stigma,judgment).
definition(diabetes_stigma,discrimination).
definition(diabetes_stigma,prejudice).
directed_against(diabetes_stigma,diabetes_patients).
% s276: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,idea_poor_lifestyle) :- not -stems_from(diabetes_stigma,idea_poor_lifestyle).
stems_from(diabetes_stigma,idea_unhealthy_food_choices) :- not -stems_from(diabetes_stigma,idea_unhealthy_food_choices).
particularly_applies(diabetes_stigma,type_2_diabetes).
other_causal_factor(diabetes_mellitus,genetics).
other_causal_factor(diabetes_mellitus,social_determinants_of_health).
% s277: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_across(diabetes_stigma,different_cultures).
seen_across(diabetes_stigma,different_contexts).
% s278: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s279: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
internal(diabetes_stigma,self_stigma).
{ negative_beliefs(diabetes_patients,themselves) }.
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
prevalence_rose_faster(low_middle_income_countries,high_income_countries,1990,2022).
% s283: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
year(not_taking_medication,2022).
lowest_treatment_coverage(low_middle_income_countries).
ratio_min_age(adults,30).
% s284: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, treatment had n
analysis(pooled,studies,1108).
-sufficient(treatment_increase,rising_prevalence,most_countries).
proportion(countries,treatment_not_keeping_pace,most).
especially(low_middle_income_countries,treatment_not_keeping_pace).
coverage_gap(women,1990,56,percentage_points).
coverage_gap(men,1990,43,percentage_points).
coverage_gap(women,2022,78,percentage_points).
coverage_gap(men,2022,71,percentage_points).
widened(coverage_gap,1990,2022).
reported_by(availability_data,who,2021).
available_percent(essential_diabetes_medicines,global_facilities,80).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(idf,unaware_of_diabetes,252000000,adults).
age_range(unaware_adults,20,79).
year(unaware_estimate,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_onset(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_onset(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani).
study_population(british_bangladeshi).
genetic_risk(high,insulin_deficiency).
genetic_risk(high,unfavourable_fat_distribution).
diagnosed_earlier(high_genetic_risk_group,low_genetic_risk_group,8,years).
bmi_lower(high_genetic_risk_group,low_genetic_risk_group,3,kg_per_m2).
% s289: Disparities in type 2 diabetes risk are also documented for Indigenous peoples.
disparities_documented(type_2_diabetes,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
location(survey_data,australia).
period(survey_data,2018,2019).
higher_rates(remote_areas).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,association_with_disadvantage,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis_year(2011).
studies_count(meta_analysis,23).
relative_risk_range(socioeconomic_factors,"1.3","1.4").
limited_data(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and diabetes risk is less consistent elsewhere: a systematic review of studies in China 
consistency(socioeconomic_disadvantage_diabetes_relationship,less_consistent_elsewhere).
{ associated_with(lower_education,higher_prevalence,china) }.
unclear(income,prevalence,china).
unclear(occupation,prevalence,china).
noted_by(opposite_pattern,review_authors).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_and_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,diabetes_mellitus,"13.9",percent).
prevalence(men,diabetes_mellitus,"14.3",percent).
year(prevalence_data,2022).
similar(prevalence,women,men).
higher_prevalence(women,most_sub_saharan_africa).
higher_prevalence(women,latin_america_caribbean).
higher_coverage(women,latin_america_caribbean).
higher_coverage(men,most_sub_saharan_africa).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
younger_age_at_diagnosis(men,type_2_diabetes) :- not -younger_age_at_diagnosis(men,type_2_diabetes).
lower_bmi_at_diagnosis(men,type_2_diabetes) :- not -lower_bmi_at_diagnosis(men,type_2_diabetes).
higher_relative_risk(women,cardiovascular_disease,type_2_diabetes).
higher_relative_risk(women,death,type_2_diabetes).
higher_absolute_cardiovascular_mortality(men).
less_likely(women,guideline_cardiovascular_risk_reduction).
particularly(younger_women,less_likely_guideline_care).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(racial_ethnic_minorities,diabetes_mellitus).
compared_to(racial_ethnic_minorities,non_minority).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance is more than 50%.
chance(us_adults,type_2_diabetes,40,percent).
chance_more_than(hispanic_latino_adults,type_2_diabetes,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increases_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
causes(lower_bmi_onset,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american).
undiagnosed_ratio(asian_american,1,3).
undiagnosed_ratio(nation,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as tho
likelihood_multiplier(unemployment,neuropathic_diabetes_patients,2).
symptom(neuropathy,numbness).
symptom(neuropathy,tingling).
location(neuropathy_symptoms,feet).
location(neuropathy_symptoms,hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,2010,526,per_10000).
er_visit_rate(highest_income_communities,2010,236,per_10000).
higher_than(er_rate_lowest_income,er_rate_highest_income).
location(er_data,united_states).
% s305: Approximately 9.4% of diabetes-related ER visits were for the uninsured.
percent_er_visits(uninsured,"9.4",approximate).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example_of(mental_health_issues,eating_disorders).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
more_likely_housebound(women,3,times).
causes(housebound,societal_pressures).
% s309: Overall, women seek out more medical help, while at the same time receiving less help than men who are the same race and economic class.
seek_more_help(women,medical_help).
receive_less_help(women,men).
same_race_economic_class(women,men).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
report_less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes).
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
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
age_group(middle_aged_animals,middle_aged).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
{ more_prone(male_cats,female_cats,diabetes_mellitus) }.
source_claim(more_prone_male_cats,some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breed,diabetes_mellitus) }.
{ affected_by(cat_breed,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_diabetes,some).
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar(feline_diabetes,type_2_diabetes,strikingly).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other cat breeds.
higher_risk(burmese,diabetes_mellitus,other_cat_breeds).
higher_risk(russian_blue,diabetes_mellitus,other_cat_breeds).
higher_risk(abyssinian,diabetes_mellitus,other_cat_breeds).
higher_risk(norwegian_forest_cat,diabetes_mellitus,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus,other_cats).
% s326: The symptoms of diabetes in cats may relate to fluid loss and polyuria, but the course may also be insidious.
{ symptom(fluid_loss,diabetes_mellitus,cats) }.
{ symptom(polyuria,diabetes_mellitus,cats) }.
{ course(diabetes_mellitus,cats,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complication(long_term_complications,diabetes_mellitus,humans).
rarity(long_term_complications,animals,much_rarer_than_humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar(treatment_principles,animals,humans).
treatment_principle(weight_loss,diabetes_mellitus,animals).
treatment_principle(oral_antidiabetics,diabetes_mellitus,animals).
treatment_principle(subcutaneous_insulin,diabetes_mellitus,animals).
similar(emergency_management,animals,humans).
emergency_example(ketoacidosis,diabetes_mellitus).
