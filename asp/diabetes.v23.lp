% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,some).
characterized_by(diabetes_mellitus,blood_sugar_level(sustained,high)).
blood_sugar_level(diabetes_mellitus,high).
duration(blood_sugar_level_elevation,diabetes_mellitus,sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,reduced_insulin_production).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
reduced_production(insulin,pancreas).
caused_by(diabetes_mellitus,cell_unresponsiveness_to_insulin).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus).
classic_symptom(diabetes_mellitus,polydipsia).
classic_symptom(diabetes_mellitus,polyuria).
classic_symptom(diabetes_mellitus,polyphagia).
classic_symptom(diabetes_mellitus,weight_loss).
classic_symptom(diabetes_mellitus,blurred_vision).
means(polydipsia,thirst,excessive).
means(polyuria,urination,excessive).
means(polyphagia,hunger,excessive).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complication,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(health_complication,complication_of_untreated_diabetes,many).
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
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
timing(resolves_after_delivery,gestational_diabetes,shortly).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(immune_system_attack,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in(glucose,bloodstream) :- insulin_resistance(body).
-absorbed_by(glucose,cells) :- insulin_resistance(body).
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ cause_of(genetic_condition,diabetes_mellitus) }.
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
{ cause_of(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ cause_of(certain_medication,diabetes_mellitus) }.
{ cause_of(certain_chemical,diabetes_mellitus) }.
example_of(glucocorticoid,certain_medication).
example_of(post_transplant_drug,certain_medication).
used_after(post_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people(diabetes_mellitus,worldwide,200,million,1990).
diagnosed_people(diabetes_mellitus,worldwide,828,million,2024).
trend(diagnosed_people,diabetes_mellitus,increased_sharply,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2,million).
proportion(deaths_per_year_figure,approximate,some).
proportion(people_with_diabetes,unaware_of_condition,majority).
unaware(people_with_diabetes,condition,above,50,percent).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
exceeds(diagnosed_people,projection).
projection(diabetes_mellitus,adults,783,million,2045).
earlier_projection(diabetes_mellitus,783,million,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing,continuing).
increase_most_dramatic_in(prevalence,low_middle_income_countries).
leading_cause_of_death_rank(diabetes_mellitus,low_middle_income_countries,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_healthcare,global,760,billion,usd,yearly).
estimated(expenditure_figure).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(diabetes_mellitus,thirst,increased).
common_symptom(diabetes_mellitus,urination,frequent).
common_symptom(diabetes_mellitus,hunger,extreme).
common_symptom(diabetes_mellitus,weight_loss,unexplained).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
specificity(fatigue,non_specific).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(people_with_diabetes,asymptomatic,half).
{ asymptomatic(people_with_diabetes) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents(type_1_diabetes,abruptly).
follows(type_1_diabetes_presentation,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(type_2_patient,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
cause_of(ketone_body_production,diabetic_ketoacidosis_signs).
ketone_body_production(diabetic_ketoacidosis,excessive).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_breath_smell,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
sign(consciousness_level_decreased,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency).
complication_of(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia,severe).
leads_to(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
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
rarely(death,hypoglycemia).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_symptom_threshold) }.
{ -appears_before(mild_symptoms,cognitive_deterioration) } :- lowered(glycemic_symptom_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom_of(insulin_resistance,type_2_diabetes).
located_on(acanthosis_nigricans,skin).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
major_long_term_complication(diabetes_mellitus,blood_vessel_damage).
level(blood_vessel_damage,macrovascular).
level(blood_vessel_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(people_with_diabetes,coronary_artery_disease,75,percent).
approximate(share_of_deaths_figure).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(diabetes_mellitus,stroke).
macrovascular_morbidity(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eye).
affects(microvascular_disease,kidney).
affects(microvascular_disease,nerve).
microvascular_disease_in(diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,eye) }.
{ causes(diabetes_mellitus,cataract) }.
{ causes(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(people_with_diabetes,eye_specialist,1,yearly).
is_a(optometrist,eye_specialist).
is_a(ophthalmologist,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_dialysis_patients(diabetic_nephropathy,united_states,above,50,percent).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifestation(diabetic_neuropathy,sensory_loss).
manifestation(diabetic_neuropathy,neuropathic_pain).
manifestation(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation in diabetic neuropathy predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most c
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) } :- pain_sensation_loss(diabetic_neuropathy).
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,amputation,non_traumatic_lower_limb).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,extensive_data).
based_on(causal_link_hypothesis,gallstone_cases).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(people_with_diabetes,gallstones,individuals_without_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
higher_risk(people_with_diabetes,cognitive_decline,individuals_without_diabetes).
shown_by(greater_risk,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk(earlier_diagnosis,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
higher_risk(elderly_treated_with_insulin,falls) :- not -higher_risk(elderly_treated_with_insulin,falls).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
{ combination_of_forms(people_with_diabetes) }.
variability(diabetes_mellitus,higher_than_once_thought).
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type(type_1_diabetes,diabetes_mellitus,age(below,20,years)).
-used(juvenile_onset_diabetes).
{ onset_in_adulthood(type_1_diabetes) }.
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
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
caused_by(beta_cell_loss,t_cell_autoimmune_attack).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_level(type_1_patient,irregular) :- not -blood_sugar_level(type_1_patient,irregular).
blood_sugar_level(type_1_patient,unpredictable) :- not -blood_sugar_level(type_1_patient,unpredictable).
caused_by(irregular_blood_sugar,insulin_level_very_low).
impaired(counter_response,hypoglycemia).
caused_by(irregular_blood_sugar,impaired_counter_response).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
influences_risk(multiple_genes,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(person).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,virus_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
under_research(genes,diabetes_mellitus).
narrowed_down_by(genes,gene_mutation_investigation).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_genes,genetic_risk,diabetes_mellitus).
example_of(metabolism,environmental_response_gene_function).
example_of(pregnancy_symptoms,environmental_response_gene_function).
example_of(autoimmune_disorder_development,environmental_response_gene_function).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_chance(monozygotic_twins,dizygotic_twins,type_1_diabetes).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_risk(sibling_diabetes,type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,large_environmental_factor,type_2_diabetes).
indicates(twin_sibling_data,some_genetic_factor,type_1_diabetes).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,monozygotic_twins,50,percent).
approximate(concordance_rate_figure).
defined_as(concordance_rate,identical_twins_both_affected,percentage).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk,type_1_diabetes).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_in_adults).
onset(lada,slower).
compared_with(onset(lada,slower),type_1_diabetes_in_children).
full_name(lada,latent_autoimmune_diabetes).
applies_to(lada,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_by(type_1_5_diabetes,some).
used_because(type_1_5_diabetes,lada_differs_in_onset).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada_adults,type_2_diabetes) :- not -misdiagnosed_as(lada_adults,type_2_diabetes).
misdiagnosis_basis(lada_adults,age).
-misdiagnosis_basis(lada_adults,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1_diabetes).
-sufficient_for(insulin_production(lada),healthy_blood_glucose).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,relatively_reduced_insulin_secretion) }.
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
responsiveness(body_tissues,insulin,defective).
believed_to_involve(responsiveness(body_tissues,insulin,defective),insulin_receptor).
occurs_in(responsiveness(body_tissues,insulin,defective),type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,specific).
involved_in(insulin_receptor_defects,tissue_insulin_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_diabetes).
caused_by(known_defect_diabetes,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ reversed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ slowed_by(prediabetes_progression,glucose_production_reducing_medication) }.
{ reversed_by(prediabetes_progression,glucose_production_reducing_medication) }.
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
increases_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
helps_prevent(polyunsaturated_fat,type_2_diabetes).
helps_prevent(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excessive_white_rice,diabetes_mellitus) }.
especially_in(increases_risk(excessive_white_rice,diabetes_mellitus),chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
risk_increase(adverse_childhood_experiences,type_2_diabetes,32,percent).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
{ risk_factor(antipsychotic_medication_side_effects,type_2_diabetes) }.
{ risk_factor(ssri_side_effects,type_2_diabetes) }.
{ risk_factor(snri_side_effects,type_2_diabetes) }.
includes(medication_side_effects,metabolic_abnormalities).
includes(medication_side_effects,dyslipidemia).
includes(medication_side_effects,weight_gain).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,relatively_inadequate_insulin_secretion).
involves(gestational_diabetes,inadequate_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,pregnancy,between,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(pregnant_women,gestational_diabetes,between,24,28,weeks_gestation).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,excess_insulin_antagonistic_hormones).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion(gestational_diabetes_women,other_diabetes_after_pregnancy,between,5,10,percent).
other_form_found(gestational_diabetes_women,type_2_diabetes) :- not -other_form_found(gestational_diabetes_women,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
fully_treatable(gestational_diabetes).
requires(gestational_diabetes,careful_medical_supervision).
duration_of_supervision(gestational_diabetes,pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
synonym(macrosomia,high_birth_weight).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ result_of(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_gestational_diabetes) }.
caused_by(perinatal_death,poor_placental_perfusion) :- not -caused_by(perinatal_death,poor_placental_perfusion).
caused_by(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_for(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_for(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed_for(caesarean_section,injury_from_macrosomia) }.
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
risk_multiplier(type_2_diabetes,gd_history_women,10,times).
history_of(gd_history_women,gestational_diabetes).
used_to(postpartum_screening,prevent_type_2_diabetes).
used_to(postpartum_screening,delay_type_2_diabetes).
recommended_because(postpartum_screening,risk_multiplier(type_2_diabetes,gd_history_women,10,times)).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
mody_is_a(mody,diabetes_mellitus).
rare(mody).
inheritance(mody,autosomal_dominant).
caused_by(mody,single_gene_mutation).
proportion(single_gene_mutation,cause_mody,several).
causes(single_gene_mutation,insulin_production_defects).
full_name(mody,maturity_onset_young_diabetes).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
share_of_cases(mody,diabetes_mellitus,between,1,2,percent).
less_common_than(mody,main_diabetes_types).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
subject_of(early_hypotheses,mody_nature).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
caused_by(mody,defective_gene).
varies_with(mody_age_at_presentation,specific_gene_defect).
varies_with(mody_severity,specific_gene_defect).
subtypes(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without(mody,insulin) :- not -controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_called(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-caused_by(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_entity(malnutrition_related_diabetes,e12).
deprecated_by(icd_10_entity_e12,who).
deprecated_in_year(icd_10_entity_e12,1999).
taxonomy_introduced_in_year(current_taxonomy,1999).
icd_10_edition_year(1992).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
insulin_levels(tissue_receptor_diabetes,normal).
distinguishes_from(normal_insulin_levels,type_2_diabetes).
very_uncommon(tissue_receptor_diabetes).
caused_by(some_diabetes_cases,receptor_nonresponse).
receptor_nonresponse_of(receptor_nonresponse,insulin).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutation,beta_cell_function_defects) }.
type_of(genetic_mutation,autosomal).
type_of(genetic_mutation,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action,some_diabetes_cases) }.
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreatic_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage_disease).
example_of(cystic_fibrosis,extensive_pancreatic_damage_disease).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_when(diabetes_from_hormone_excess,hormone_excess_removed) :- not -resolved_when(diabetes_from_hormone_excess,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
increases(other_drugs_and_toxins,insulin_resistance).
especially(glucocorticoids,increases_insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
hallmark_of(insulin_resistance,type_2_diabetes).
defined_when(double_diabetes,insulin_resistant_type_1).
defined_when(double_diabetes,type_2_family_history_type_1).
% s116: Double diabetes was first discovered in 1990 or 1991.
first_discovered_in_year(double_diabetes,1990).
first_discovered_in_year(double_diabetes,1991).
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
rejected_label(type_3_diabetes,some).
termed_by(brain_insulin_resistance,type_3_diabetes,some_researchers).
caused_by(brain_insulin_resistance,alzheimers_disease).
rejected_because(type_3_diabetes,type_3_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance).
occurs_in(age_related_insulin_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood).
uptake_target(insulin,most_body_cells).
uptake_target(insulin,liver).
uptake_target(insulin,adipose_tissue).
uptake_target(insulin,muscle).
-uptake_via_insulin(smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
reason(insulin_regulates_glucose_uptake,central_role_in_diabetes).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogen_breakdown).
glucose_source(body,gluconeogenesis).
number_of_main_glucose_sources(body,3).
synonym(glycogenolysis,glycogen_breakdown).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,glucose_generation).
generated_from(glucose,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role(insulin,glucose_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ stimulates(insulin,fat_cell_glucose_transport) }.
{ stimulates(insulin,muscle_cell_glucose_transport) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
follows(rising_blood_glucose,eating) :- not -follows(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_for(glucose_absorbed_by_insulin,fuel).
used_for(glucose_absorbed_by_insulin,conversion_to_other_molecules).
used_for(glucose_absorbed_by_insulin,storage).
proportion(body_cells,insulin_dependent_absorption,two_thirds).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
causes(lower_blood_glucose,decreased_insulin_release).
source_of(insulin_release,beta_cells).
causes(lower_blood_glucose,glycogen_breakdown).
produces(glycogen_breakdown,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
mainly_controls(glucagon,glycogen_breakdown).
is_a(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insufficient(insulin).
-absorbed_properly(glucose,body_cells) :- poor_response(cells,insulin).
-absorbed_properly(glucose,body_cells) :- defective(insulin).
-stored_appropriately(glucose,liver) :- insufficient(insulin).
-stored_appropriately(glucose,muscles) :- insufficient(insulin).
-stored_appropriately(glucose,liver) :- poor_response(cells,insulin).
-stored_appropriately(glucose,muscles) :- poor_response(cells,insulin).
-stored_appropriately(glucose,liver) :- defective(insulin).
-stored_appropriately(glucose,muscles) :- defective(insulin).
synonym(poor_response_of_cells,insulin_resistance).
requires(body_cells,glucose_absorption).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
effect(insufficient_insulin,persistent_blood_glucose,high).
effect(poorly_effective_insulin,persistent_blood_glucose,high).
effect(defective_insulin,persistent_blood_glucose,high).
effect(insufficient_insulin,protein_synthesis,poor).
effect(poorly_effective_insulin,protein_synthesis,poor).
effect(defective_insulin,protein_synthesis,poor).
effect(insufficient_insulin,metabolic_derangements,other).
effect(poorly_effective_insulin,metabolic_derangements,other).
effect(defective_insulin,metabolic_derangements,other).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidneys,glucose) :- blood_glucose(excess,long_duration).
reaches(kidneys,reabsorption_threshold) :- blood_glucose(excess,long_duration).
excreted_in(glucose,urine) :- blood_glucose(excess,long_duration).
synonym(glucose_in_urine,glycosuria).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
causes(glycosuria,polyuria).
causes(glycosuria,fluid_loss).
synonym(increased_urine_production,polyuria).
increased(fluid_loss).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,body_cells,osmosis).
replaced_from(lost_blood_volume,body_compartments,osmosis).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
synonym(increased_thirst,polydipsia).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
causes(intracellular_glucose_deficiency,increased_appetite).
causes(increased_appetite,polyphagia).
synonym(excessive_food_intake,polyphagia).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_by(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -present(unequivocal_hyperglycemia).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose,diabetes_mellitus).
reason_preferred(fasting_glucose,ease_of_measurement).
reason_preferred(fasting_glucose,time_commitment_of_gtt).
duration(glucose_tolerance_test,2,hours).
-advantage(glucose_tolerance_test,prognostic,fasting_glucose).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
defined_as(diagnostic_for(diabetes_mellitus),fasting_glucose(at_least,70,tenth_mmol_per_l)).
defined_as(diagnostic_for(diabetes_mellitus),fasting_glucose(at_least,126,mg_per_dl)).
required_measurements(diabetes_mellitus,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
defined_as(impaired_fasting_glucose,fasting_glucose(between,61,69,tenth_mmol_per_l)).
defined_as(impaired_fasting_glucose,fasting_glucose(between,110,125,mg_per_dl)).
defined_by(impaired_fasting_glucose,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
defined_as(impaired_glucose_tolerance,plasma_glucose(between,78,111,tenth_mmol_per_l)).
defined_as(impaired_glucose_tolerance,plasma_glucose(between,140,200,mg_per_dl)).
measured_after(plasma_glucose,2,hours).
glucose_load(oral,75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
defined_as(impaired_fasting_glucose_ada,fasting_glucose(between,56,69,tenth_mmol_per_l)).
defined_as(impaired_fasting_glucose_ada,fasting_glucose(between,100,125,mg_per_dl)).
uses_since_year(ada,impaired_fasting_glucose_ada,2003).
different_from(impaired_fasting_glucose_ada,impaired_fasting_glucose,slightly).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_risk_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,determining_risk,death).
better_than(glycated_hemoglobin,fasting_glucose,determining_risk,cardiovascular_disease).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known(preventive_measure,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor(islet_autoimmunity,onset,type_1_diabetes) }.
{ strong_predictor(multiple_antibodies,onset,type_1_diabetes) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
share_of_cases(type_2_diabetes,diabetes_mellitus,between,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity(above,90,minutes,daily),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(diet_rich_in_fiber,diabetes_mellitus).
effective_for_prevention(good_fats,diabetes_mellitus).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
effective_for_prevention(whole_grain_diet,diabetes_mellitus).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
helps_prevent(limiting_sugary_beverages,diabetes_mellitus).
helps_prevent(eating_less_red_meat,diabetes_mellitus).
helps_prevent(eating_less_saturated_fat,diabetes_mellitus).
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,smoking_increases_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
similar_relationship_in(modifiable_risk_factors,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(determinants_of_diabetes,reflect,major_forces).
driving_force(globalization,social_economic_cultural_change).
driving_force(urbanization,social_economic_cultural_change).
driving_force(population_aging,social_economic_cultural_change).
driving_force(health_policy_environment,social_economic_cultural_change).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(comorbidities,medical_expenses,significant).
impact(comorbidities,related_costs,significant).
% s155: It has been demonstrated that patients with diabetes are more likely to experience respiratory, urinary tract, and skin infections, develop 
demonstrated(more_likely,diabetes_patients,respiratory_infection).
demonstrated(more_likely,diabetes_patients,urinary_tract_infection).
demonstrated(more_likely,diabetes_patients,skin_infection).
demonstrated(more_likely,diabetes_patients,atherosclerosis).
demonstrated(more_likely,diabetes_patients,hypertension).
demonstrated(more_likely,diabetes_patients,chronic_kidney_disease).
increased_risk(diabetes_patients,infection).
increased_risk(diabetes_patients,complications).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_patients,infection).
example_of(covid_19,infection).
prevalence(covid_19,diabetes_patients,between,53,355,tenth_percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
critical_for(adequate_glycemic_control,managing_diabetes).
critical_for(adequate_glycemic_control,preventing_complications).
critical_for(adequate_glycemic_control,postponing_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_than(rate_autoimmune_disorders(type_1_diabetes),rate_autoimmune_disorders(general_population)).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes_registry,participants,25000).
proportion_with(type_1_diabetes_registry,autoimmune_disorders,27,percent).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,between,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_management,blood_sugar,close_to_normal).
goal(diabetes_management,-low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
achieved_with(normal_blood_sugar,dietary_changes) :- not -achieved_with(normal_blood_sugar,dietary_changes).
achieved_with(normal_blood_sugar,exercise) :- not -achieved_with(normal_blood_sugar,exercise).
achieved_with(normal_blood_sugar,weight_loss) :- not -achieved_with(normal_blood_sugar,weight_loss).
achieved_with(normal_blood_sugar,appropriate_medications) :- not -achieved_with(normal_blood_sugar,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
reason_important(complications_less_common,well_managed_blood_sugar).
reason_important(complications_less_severe,well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems,accelerate_effects_of_diabetes).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates_effects(tobacco_smoking,diabetes_mellitus) }.
{ accelerates_effects(high_blood_pressure,diabetes_mellitus) }.
{ accelerates_effects(metabolic_syndrome,diabetes_mellitus) }.
{ accelerates_effects(obesity,diabetes_mellitus) }.
{ accelerates_effects(lack_of_regular_exercise,diabetes_mellitus) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
reduces_risk_of(specialized_footwear,diabetic_foot_ulcer).
used_to(specialized_footwear,relieve_foot_pressure).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,self_management_interventions,type_2_diabetes,severe_mental_illness).
insufficient_evidence(similar_results,severe_mental_illness,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits(diabetes_patients,diabetes_education) }.
{ benefits(diabetes_patients,dietary_changes) }.
{ benefits(diabetes_patients,exercise) }.
goal(education,short_term_blood_glucose,acceptable).
goal(education,long_term_blood_glucose,acceptable).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ helps_prevent(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
{ prevents(weight_loss,progression_to_diabetes) }.
progression(prediabetes,type_2_diabetes).
{ prevents_progression(weight_loss,prediabetes,type_2_diabetes) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports(evidence,dietary_pattern_preference).
-supports_over(evidence,single_dietary_pattern,other_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
most_evidence(ada,reducing_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes,cannot_meet_glycemic_targets).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes,cannot_meet_glycemic_targets).
viable_approach(low_carbohydrate_diet,type_2_diabetes,reducing_medications_priority).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes,reducing_medications_priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
is_a(tagatose,nutritive_low_calorie_sweetener).
result_clarity(cochrane_review_2020,hba1c,unclear).
result_clarity(cochrane_review_2020,body_weight,unclear).
result_clarity(cochrane_review_2020,adverse_events,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020,quality_of_life).
-reported(cochrane_review_2020,diabetes_complications).
-reported(cochrane_review_2020,all_cause_mortality).
-reported(cochrane_review_2020,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,pediatric_diabetes).
increasing_prevalence(type_2_diabetes,pediatric_diabetes).
proportion_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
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
complication(insulin_resistance,children_with_type_2_diabetes).
complication(hyperglycemia,children_with_type_2_diabetes).
complication(polyuria,children_with_type_2_diabetes).
complication(ketosis,children_with_type_2_diabetes).
complication(dehydration,children_with_type_2_diabetes).
% s182: Early recognition, screening, treatment, and education of diabetic children are needed to prevent long-term diabetes complications.
needed_to_prevent(early_recognition,long_term_complications).
needed_to_prevent(screening,long_term_complications).
needed_to_prevent(treatment,long_term_complications).
needed_to_prevent(education,long_term_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)).
screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)).
risk_factor_count(children_with_risk_factors,at_least,2).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose(above,200,mg_per_dl)).
diagnostic_criterion(type_2_diabetes,children_with_overt_symptoms,fasting_glucose(above,126,mg_per_dl)).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_insulin,type_1_diabetes,type_2_diabetes) }.
{ differentiates(c_peptide,type_1_diabetes,type_2_diabetes) }.
{ differentiates(autoantibodies,type_1_diabetes,type_2_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
lifestyle_change(children_with_type_2_diabetes,exercise(at_least,60,minutes,daily)).
lifestyle_change(children_with_type_2_diabetes,reduced_screen_time).
lifestyle_change(children_with_type_2_diabetes,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg,daily).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_when(insulin,children,blood_glucose(above,250,mg_per_dl),hba1c(above,85,tenth_percent)).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
required_property(diabetes_management_children,committed).
required_property(diabetes_management_children,continuous).
purpose(diabetes_management_children,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(children_diabetes_management,pediatric_endocrinologist) }.
{ team_member(children_diabetes_management,physician_trained_pediatric_diabetes) }.
{ team_member(children_diabetes_management,diabetes_specialist_nurse) }.
{ team_member(children_diabetes_management,registered_dietitian) }.
{ team_member(children_diabetes_management,psychologist) }.
{ team_member(children_diabetes_management,social_worker) }.
{ team_member(children_diabetes_management,child_life_specialist) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
goal(health_care_team,empower,child,informed_decisions).
goal(child_family,empower,child,informed_decisions).
purpose(informed_decisions,health_promoting_lifestyle).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
acts_by(diabetes_medication,lowering_blood_sugar).
mechanism(diabetes_medication,different_mechanisms).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(people_with_diabetes,tight_glucose_control).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
consensus(broad,reduces(tight_glucose_control,complications)).
reduces(tight_glucose_control,complications).
defined_as(tight_glucose_control,glucose_levels,normal_ranges).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,diabetes_later_life).
debate(tight_glucose_control,cost_effective,diabetes_later_life).
{ risk(hypoglycemia,diabetes_later_life,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
has_classes(anti_diabetic_medication,several).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideally_regimen(type_1_diabetes,basal_bolus).
matches(basal_bolus,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
requires_eventually(type_2_diabetes_patient,insulin).
requires_eventually(type_2_diabetes_patient,glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,evidence_decreases_mortality).
decreases(metformin,mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_stored,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
proportion(other_drug_groups,oral_medication,most).
proportion(other_drug_groups,decrease_blood_sugar,several).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
drug_group(sulfonylurea,increase_insulin_release).
drug_group(acarbose,decrease_sugar_absorption_intestines).
drug_group(sitagliptin,inhibit_dpp_4).
inactivates(dpp_4,incretin).
example(glp_1,incretin).
example(gip,incretin).
drug_group(thiazolidinedione,increase_insulin_sensitivity).
drug_group(sglt2_inhibitor,increase_urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- not -added_initially(long_acting_insulin,type_2_diabetes).
continued_with(oral_medication,insulin,type_2_diabetes).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
proportion(severe_type_2_diabetes_cases,treated_with_insulin,some).
increased_gradually(insulin,until_glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus,serious).
proportion(international_guidelines,recommend_lower_bp_target,many).
recommends_target(international_guidelines,people_with_diabetes,blood_pressure(below,140,90,mmhg)).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence(lower_blood_pressure_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review,2016,potential_harm,blood_pressure(below,140,mmhg)).
found(systematic_review,2019,-additional_benefit,blood_pressure(between,130,140,mmhg)).
increased_risk(adverse_events,blood_pressure(between,130,140,mmhg)).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
recommends(ada,2015,renin_angiotensin_inhibitor,diabetes_with_albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_progression,end_stage_kidney_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
evidence(superior_to,aceis,arbs,cardiovascular_disease_prevention,some).
evidence(superior_to,aceis,aliskiren,cardiovascular_disease_prevention,some).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
found(recent_review,similar_effects,aceis,arbs).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-provides(combined_aceis_arbs,additional_benefit,people_with_diabetes).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,cardiovascular_disease_prevention,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,people_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada,2015,low_dose_aspirin,adults_with_diabetes).
applies_when(low_dose_aspirin,intermediate_cardiovascular_risk,risk(cardiovascular_disease,10,years,between,5,10,percent)).
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_to(nice_recommendation,type_1_diabetes).
applies_to(nice_recommendation,type_2_diabetes).
scope(nice,england_and_wales).
-recommended(nice,aspirin,diabetes_without_cvd).
-has(diabetes_without_cvd,confirmed_cardiovascular_disease).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
decreases(weight_loss_surgery,long_term_mortality).
proportion(obese_type_2_patients,normal_blood_sugar,many).
maintains(obese_type_2_patients,normal_blood_sugar).
after(maintains(obese_type_2_patients,normal_blood_sugar),weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
mortality_risk(weight_loss_surgery,short_term,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs_for_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consideration(weight_loss_surgery,uncontrolled_weight_and_glucose).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
includes(severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed_with(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(diabetic_peripheral_neuropathy,predisposes_nerves_to_compression).
location(compression,anatomical_narrowing_sites).
theory(dpn_symptoms,attributable_to_nerve_compression).
proportion(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_scores,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(multiple_nerve_decompression,falls,fewer).
applies_to(fewer_falls,lower_extremity_decompression).
associated_with(multiple_nerve_decompression,amputations,fewer).
measure_of(two_point_discrimination,sensory_improvement).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals,general_practitioner_countries) }.
example(united_kingdom,general_practitioner_countries).
used_only_when(hospital_specialist_care,complications).
used_only_when(hospital_specialist_care,difficult_blood_sugar_control).
used_only_when(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioners,specialists,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,type_2_diabetes,slight).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_educational_programs,computer_based_interventions).
purpose(computer_based_interventions,tailored_responses).
purpose(computer_based_interventions,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_interventions,effect_on,cholesterol).
-evidence(computer_based_interventions,effect_on,blood_pressure).
-evidence(computer_based_interventions,effect_on,behavioral_change).
-evidence(computer_based_interventions,effect_on,depression).
-evidence(computer_based_interventions,effect_on,weight).
-evidence(computer_based_interventions,effect_on,quality_of_life).
-evidence(computer_based_interventions,effect_on,other_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,2013,382,million).
estimated_cases(diabetes_mellitus,worldwide,1980,108,million).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,88,tenth_percent).
prevalence(diabetes_mellitus,adults_1980,47,tenth_percent).
adjusted_for(prevalence,age_structure).
higher_than(prevalence_2013,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rates,women,men).
proportion(populations_high_type_2_incidence,male_excess_diabetes,many).
{ caused_by(male_excess_diabetes,sex_differences_insulin_sensitivity) }.
{ caused_by(male_excess_diabetes,obesity_consequences) }.
{ caused_by(male_excess_diabetes,regional_body_fat_deposition) }.
{ caused_by(male_excess_diabetes,high_blood_pressure) }.
{ caused_by(male_excess_diabetes,tobacco_smoking) }.
{ caused_by(male_excess_diabetes,alcohol_intake) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimated_by(who,deaths(diabetes_mellitus,2012,15,tenth_million)).
rank(diabetes_mellitus,cause_of_death,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
attributable_deaths(high_blood_glucose,2012,22,tenth_million).
leads_to(cardiovascular_disease,premature_death) :- not -leads_to(cardiovascular_disease,premature_death).
example(kidney_failure,associated_complications).
often_listed_as_cause(associated_complications,death_certificates).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimated_by(idf,deaths(diabetes_mellitus,2017,40,tenth_million)).
method(idf_estimate,modeling).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,more_developed_countries).
more_common(type_2_diabetes,more_developed_countries) :- not -more_common(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,low_income_countries).
greatest_increase(diabetes_rates,middle_income_countries).
share_of_deaths(diabetic_deaths,low_income_countries,above,80,percent).
share_of_deaths(diabetic_deaths,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected(fastest_increase,diabetes_prevalence,asia).
expected(fastest_increase,diabetes_prevalence,africa).
{ most_people_with_diabetes_live(asia,2030) }.
{ most_people_with_diabetes_live(africa,2030) }.
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
high_in(energy_dense_foods,sugar) :- not -high_in(energy_dense_foods,sugar).
high_in(energy_dense_foods,saturated_fat) :- not -high_in(energy_dense_foods,saturated_fat).
{ also_called(energy_dense_foods,western_style_diet) }.
marked_by(global_nutrition_transition,increased_intake,energy_dense_foods).
marked_by(global_nutrition_transition,increased_intake,nutrient_poor_foods).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases,global,48,percent) }.
period(diabetes_cases_increase,2017,2045).
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
as_of_year(prevalence_prediabetes,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_diseases_described(diabetes_mellitus).
dated(egyptian_manuscript,1500,bce).
mentioned_in(egyptian_manuscript,urine_emptying_excessive).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation,urine_emptying_excessive).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(diabetes,apollonius_of_memphis,230,bce).
nationality(apollonius_of_memphis,greek).
meaning(diabetes,to_pass_through).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
observed_cases(galen,2).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ reason(diabetes_rarity_rome,diet_and_lifestyle) }.
{ reason(diabetes_rarity_rome,symptoms_late_stage_only) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes,diarrhea_of_the_urine).
latin_name(diabetes,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes_mellitus,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
expected(urine,saltish,more_than_sweet).
difficult_to_demonstrate(urine_sweetness,honey_taste).
hypothesis(author,blood_dissolution,urine_flow_salts).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
reply(author,urine_lacks_salt_taste).
reason(urine_lacks_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
rebated_or_lost(sharpness,salts_and_acid) :- mingled(salts,acid); kind(salts,different).
example_of_different_kind(fixed,salts).
example_of_different_kind(volatile,salts).
-taste(urine,diabetes_patients,salt).
reason_no_wonder(urine_not_salt,sharpness_rebated_by_mingling).
evident_from(chemists,experiments).
mingled_with(salts,acid).
effect_of_mingling(salts,acid,sharpness,rebated).
{ effect_of_mingling(salts,acid,sharpness,lost) }.
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_patients,wonderfully_sweet).
similar_to(urine_sweetness,sugar).
similar_to(urine_sweetness,honey).
difficulty(explaining_urine_sweetness,not_easy).
stated_by(thomas_willis,1684).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(aretaeus_of_cappadocia,diabetes_mellitus).
dated(aretaeus_of_cappadocia,second_century_ce).
{ dated(aretaeus_of_cappadocia,early_third_century_ce) }.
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
published(first_latin_edition,aretaeus_work,venice,1552).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_conditions(sushruta,charaka,diabetes_types).
nationality(sushruta,indian).
nationality(charaka,indian).
identified_in_period(diabetes_types,between,400,500,ce).
first_time(identification,diabetes_types).
associated_with(diabetes_type_a,youth).
associated_with(diabetes_type_b,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before,early_20th_century).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
isolated(frederick_banting,insulin,1921).
isolated(charles_best,insulin,1921).
isolated(frederick_banting,insulin,1922).
isolated(charles_best,insulin,1922).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_of_insulin,development_of_nph).
development_decade(nph,1940).
type_of(nph,long_acting_insulin).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
derived_from(diabetes,latin_diabetes).
derived_from(latin_diabetes,greek_diabetes).
meaning(greek_diabetes,passer_through).
meaning(greek_diabetes,siphon).
pronunciation(diabetes,first_variant).
pronunciation(diabetes,second_variant).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,disease_name).
intended_meaning(diabetes,excessive_discharge_of_urine).
flourished(aretaeus_of_cappadocia,second_century_ce).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
ultimately_derived_from(diabetes,diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english,diabete).
recorded_in_year(diabetes,medical_text,1425).
approximate(recorded_in_year).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
derived_from(mellitus,mellitus_latin).
meaning(mellitus_latin,sweetened_with_honey).
meaning(mellitus_latin,honey_sweet).
root(mellitus_latin,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,ish).
similar_to(itus,al).
similar_to(itus,ite).
pronunciation(mellitus,first_variant).
pronunciation(mellitus,second_variant).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
purpose(mellitus,disease_designation).
noticed(thomas_willis,urine_taste,honey_sweet).
synonym(honey_sweet_taste,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_earlier(ancient_greeks,sweet_urine_taste).
noticed_earlier(chinese,sweet_urine_taste).
noticed_earlier(egyptians,sweet_urine_taste).
noticed_earlier(indians,sweet_urine_taste).
noticed_millennia_before(sweet_urine_taste,thomas_willis).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
declared_in_year(st_vincent_declaration,1989).
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_diabetes_care).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important_for(improving_diabetes_care,quality_of_life).
important_for(improving_diabetes_care,life_expectancy).
important_for(improving_diabetes_care,economics).
shown(diabetes_expenses,major_drain,health_resources).
drain_on(diabetes_expenses,productivity_resources).
drain_on(diabetes_expenses,healthcare_systems).
drain_on(diabetes_expenses,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(countries,national_diabetes_programmes).
proportion(countries,established_programmes,several).
purpose(national_diabetes_programmes,improve_diabetes_treatment).
success_level(national_diabetes_programmes,mixed).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
directed_against(diabetes_stigma,people_with_diabetes).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,belief_about_cause) :- not -stems_from(diabetes_stigma,belief_about_cause).
belief_about_cause(diabetes_stigma,diabetes_mellitus,poor_lifestyle).
belief_about_cause(diabetes_stigma,diabetes_mellitus,unhealthy_food_choices).
particularly_applies(belief_about_cause,type_2_diabetes).
contrasted_with(belief_about_cause,genetics).
contrasted_with(belief_about_cause,social_determinants_of_health).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
{ negative_beliefs(people_with_diabetes,themselves) }.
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
rose_faster(diabetes_prevalence,low_middle_income_countries,high_income_countries,period,between,1990,2022).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_with_diabetes,not_taking_medication,majority).
age(adults_with_diabetes,at_least,30,years).
year(not_taking_medication,2022).
lowest(treatment_coverage,low_middle_income_countries,2022).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
pooled_analysis(studies,1108).
estimated(diabetes_treatment,not_kept_pace,diabetes_prevalence).
proportion(countries,treatment_not_kept_pace,most).
especially(low_middle_income_countries,treatment_not_kept_pace).
coverage_gap(low_middle_income_countries,high_income_countries,women,1990,56,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,men,1990,43,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,women,2022,78,percentage_points).
coverage_gap(low_middle_income_countries,high_income_countries,men,2022,71,percentage_points).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported(who,2021,essential_medicines_availability).
availability(essential_diabetes_medicines,global,facilities,about,80,percent).
availability(essential_diabetes_medicines,low_income_countries,facilities,about,half).
availability(essential_diabetes_medicines,lower_middle_income_countries,facilities,about,half).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated(international_diabetes_federation,unaware_adults,252,million,2024).
age(unaware_adults,between,20,79,years).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,between_ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
develops_at_bmi(south_asian_people,type_2_diabetes,normal) :- not -develops_at_bmi(south_asian_people,type_2_diabetes,normal).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani_participants).
study_population(british_bangladeshi_participants).
diagnosed_earlier(high_genetic_risk_group,low_genetic_risk_group,type_2_diabetes,8,years,about).
bmi_lower(high_genetic_risk_group,low_genetic_risk_group,3,kg_per_m2,about).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
documented_disparity(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_year(australia,between,2018,2019).
higher_rates(first_nations_adults,remote_areas).
age_standardised(survey_data).
likelihood_ratio(first_nations_adults,non_indigenous_adults,reported_diabetes,28,tenths).
likelihood_ratio(first_nations_adults,non_indigenous_adults,reported_high_blood_sugar,28,tenths).
prevalence(reported_diabetes,first_nations_adults,17,percent).
prevalence(reported_high_blood_sugar,first_nations_adults,17,percent).
prevalence(reported_diabetes,non_indigenous_adults,61,tenth_percent).
prevalence(reported_high_blood_sugar,non_indigenous_adults,61,tenth_percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,association_holds,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23,studies).
associated_with(lower_education,type_2_diabetes_incidence,higher).
associated_with(lower_occupation,type_2_diabetes_incidence,higher).
associated_with(lower_income,type_2_diabetes_incidence,higher).
relative_risk(socioeconomic_disadvantage,type_2_diabetes,between,13,14,tenths).
limited(data,low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
systematic_review(china).
{ associated_with(lower_education,type_2_diabetes_prevalence,higher) }.
unclear(income,type_2_diabetes_prevalence,china).
unclear(occupation,type_2_diabetes_prevalence,china).
consistency(socioeconomic_disadvantage,type_2_diabetes,less_consistent).
noted_by_authors(opposite_pattern,rapidly_developing_countries).
income_level(rapidly_developing_countries,low_and_middle).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(diabetes_mellitus,women,139,tenth_percent,2022).
prevalence(diabetes_mellitus,men,143,tenth_percent,2022).
similar(prevalence_women,prevalence_men,worldwide).
age_standardised(prevalence_2022).
higher_in(prevalence,men,high_income_western_countries,most).
higher_in(prevalence,women,sub_saharan_africa,most).
higher_in(prevalence,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,women,high_income_western_countries,most).
higher_in(treatment_coverage,women,latin_america_and_caribbean,most).
higher_in(treatment_coverage,men,sub_saharan_africa,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_at_younger_age(men,type_2_diabetes) :- not -diagnosed_at_younger_age(men,type_2_diabetes).
diagnosed_at_lower_bmi(men,type_2_diabetes) :- not -diagnosed_at_lower_bmi(men,type_2_diabetes).
relative_risk(women_with_type_2_diabetes,cardiovascular_disease,higher).
relative_risk(women_with_type_2_diabetes,death,higher).
absolute_cardiovascular_mortality(men,higher).
less_likely(women_with_type_2_diabetes,receive_cardiovascular_risk_reduction).
particularly(younger_women,less_likely_guideline_care).
less_likely(younger_women,cardiovascular_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
prevalence_higher(racial_ethnic_minorities,non_minority_individuals,diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus,much).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at(diabetes_mellitus,asians,bmi,lower).
reason(visceral_fat_differences,lower_bmi_diabetes_asians).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at(diabetes_mellitus,asians,age,younger).
develops_at(diabetes_mellitus,asians,body_fat,lower).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_american_people,highly).
undiagnosed_ratio(asian_american_people,1,3).
undiagnosed_ratio(united_states,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(people_with_neuropathic_symptoms,people_without_symptoms,unemployed,2,times).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(diabetes_mellitus,united_states,lowest_income_communities,2010,526,per_10000).
er_visit_rate(diabetes_mellitus,united_states,highest_income_communities,2010,236,per_10000).
higher_than(er_visit_rate,lowest_income_communities,highest_income_communities).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_of_er_visits(diabetes_mellitus,united_states,uninsured,2010,94,tenth_percent,approximately).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,men,diabetes_care).
worse_experience(women,men,diabetes_mellitus).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_issues(women,mental_health,diabetes_mellitus).
example(eating_disorders,mental_health).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,housebound,3,times).
reason(societal_pressure,housebound_women_with_diabetes).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seek_more_help(women_with_diabetes,men_with_diabetes).
receive_less_help(women_with_diabetes,men_with_diabetes).
controlled_for(race).
controlled_for(economic_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
reports_less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard_nomenclature(beyond_type_1_and_type_2).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ known_as(diabetes_mellitus,sugar_diabetes) }.
purpose(sugar_diabetes,differentiate_from_diabetes_insipidus).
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
indication(amphibians,ability_develop_diabetes,some).
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
context(encountered_in,animals).
% s320: Middle-aged animals are most commonly affected by diabetes.
most_commonly_affected(animals,diabetes_mellitus,middle_aged) :- not -most_commonly_affected(animals,diabetes_mellitus,middle_aged).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(diabetes_mellitus,female_dogs,male_dogs,2).
{ more_prone(male_cats,female_cats,diabetes_mellitus) }.
source_qualifier(more_prone(male_cats,female_cats,diabetes_mellitus),some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
particularly_likely(small_dog_breeds,diabetes_mellitus).
proportion(small_dog_breeds,particularly_likely_diabetes_mellitus,some).
example_of(miniature_poodle,small_dog_breeds).
particularly_likely(miniature_poodle,diabetes_mellitus).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar_to(feline_diabetes,type_2_diabetes,strikingly).
% s324: The Burmese, Russian Blue, Abyssinian, and Norwegian Forest cat breeds are at higher risk of diabetes than other breeds.
higher_risk(burmese,diabetes_mellitus,other_cat_breeds).
higher_risk(russian_blue,diabetes_mellitus,other_cat_breeds).
higher_risk(abyssinian,diabetes_mellitus,other_cat_breeds).
higher_risk(norwegian_forest_cat,diabetes_mellitus,other_cat_breeds).
% s325: Overweight cats are also at higher risk of diabetes.
higher_risk(overweight_cats,diabetes_mellitus,other_cats).
% s326: The symptoms may relate to fluid loss and polyuria, but the course may also be insidious.
{ relates_to(symptoms,fluid_loss) }.
{ relates_to(symptoms,polyuria) }.
{ course(diabetes_mellitus,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
recognized_in(long_term_complications,humans).
rarer(long_term_complications,animals,humans,much).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar_to(treatment_principles_animals,treatment_principles_humans).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar_to(emergency_management_animals,emergency_management_humans).
example_of(ketoacidosis,diabetic_emergency).
