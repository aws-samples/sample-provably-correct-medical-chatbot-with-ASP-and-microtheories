% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,common).
characterized_by(diabetes_mellitus,blood_sugar,high).
duration(blood_sugar_elevation,sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses_in_severity(diabetes_mellitus) :- not -progresses_in_severity(diabetes_mellitus).
caused_by(diabetes_mellitus,insulin_production_by_pancreas,reduced).
caused_by(diabetes_mellitus,cellular_response_to_insulin,unresponsive).
produces(pancreas,insulin).
is_a(insulin,hormone).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
classic_symptom(diabetes_mellitus,polydipsia).
classic_symptom(diabetes_mellitus,polyuria).
classic_symptom(diabetes_mellitus,polyphagia).
classic_symptom(diabetes_mellitus,weight_loss).
classic_symptom(diabetes_mellitus,blurred_vision).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(health_complications,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(health_complications,diabetes_mellitus,many).
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
% s4: The major types of diabetes are type 1 and type 2.
major_type(diabetes_mellitus,type_1_diabetes).
major_type(diabetes_mellitus,type_2_diabetes).
% s5: The most common type of diabetes is type 2.
most_common_type(diabetes_mellitus,type_2_diabetes).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(type_1_diabetes,insulin_replacement_therapy).
is_a(insulin_injection,insulin_replacement_therapy).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
{ manages(lifestyle_modification,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolved_after(gestational_diabetes,delivery) :- not -resolved_after(gestational_diabetes,delivery).
timing(resolution,shortly).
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
{ causes(monogenic_diabetes_syndrome,diabetes_mellitus) }.
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
{ causes(pancreatic_disease,diabetes_mellitus) }.
example_of(pancreatitis,pancreatic_disease).
{ causes(certain_medication,diabetes_mellitus) }.
{ causes(certain_chemical,diabetes_mellitus) }.
example_of(glucocorticoid,certain_medication).
example_of(post_transplant_drug,certain_medication).
used_after(post_transplant_drug,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people(world,200000000,1990).
diagnosed_people(world,828000000,2024).
trend(diagnosed_people,increased_sharply,recent_decades).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
ratio_above(diabetes_patient,unaware_of_condition,1,2).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
share_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
exceeds(diagnosed_people,projection_2045).
projection(diagnosed_adults,2045,783000000).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
most_dramatic_increase(diabetes_mellitus,low_middle_income_nations).
cause_of_death_rank(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar_rate(diabetes_mellitus,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_healthcare,global,-209211392,usd,yearly).
estimated(expenditure).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
common_symptom(diabetes_mellitus,thirst,increased).
common_symptom(diabetes_mellitus,urination,frequent).
common_symptom(diabetes_mellitus,hunger,extreme).
common_symptom(diabetes_mellitus,weight_loss,unexplained).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ nonspecific_symptom(diabetes_mellitus,fatigue) }.
{ nonspecific_symptom(diabetes_mellitus,blurred_vision) }.
{ nonspecific_symptom(diabetes_mellitus,sweet_smelling_urine) }.
{ nonspecific_symptom(diabetes_mellitus,sweet_smelling_semen) }.
{ nonspecific_symptom(diabetes_mellitus,genital_itchiness) }.
caused_by(genital_itchiness,candida_infection).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents(type_1_diabetes,abruptly).
follows(type_1_diabetes_presentation,pre_clinical_phase).
onset(type_2_diabetes,insidious).
duration(asymptomatic_period,many,years).
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(individual,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
production(ketone_body,excessive).
causes(ketone_body_production,nausea).
causes(ketone_body_production,vomiting).
causes(ketone_body_production,abdominal_pain).
causes(ketone_body_production,acetone_breath_smell).
causes(ketone_body_production,kussmaul_breathing).
is_a(kussmaul_breathing,deep_breathing).
causes(ketone_body_production,consciousness_level_decrease) :- severity(diabetic_ketoacidosis,severe).
symptom_of(nausea,diabetic_ketoacidosis).
symptom_of(vomiting,diabetic_ketoacidosis).
symptom_of(abdominal_pain,diabetic_ketoacidosis).
symptom_of(acetone_breath_smell,diabetic_ketoacidosis).
symptom_of(kussmaul_breathing,diabetic_ketoacidosis).
symptom_of(consciousness_level_decrease,diabetic_ketoacidosis) :- severity(diabetic_ketoacidosis,severe).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
leads_to(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
recognized(hypoglycemia_complication).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
symptom(hypoglycemia,sweating,mild).
symptom(hypoglycemia,trembling,mild).
symptom(hypoglycemia,palpitations,mild).
symptom(hypoglycemia,impaired_cognition,serious).
symptom(hypoglycemia,confusion,serious).
symptom(hypoglycemia,seizures,serious).
symptom(hypoglycemia,coma,serious).
{ symptom(hypoglycemia,death,serious) }.
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ -appears_before(mild_symptoms,cognitive_deterioration) } :- lowers(recurrent_hypoglycemia,glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
located_on(acanthosis_nigricans,skin).
symptom_of(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(diabetes_mellitus,blood_vessel_damage).
level(blood_vessel_damage,macrovascular).
level(blood_vessel_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
share_of_deaths(diabetes_patient,coronary_artery_disease,"75",percent).
approximate(share_of_deaths).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(diabetes_mellitus,stroke).
macrovascular_morbidity(diabetes_mellitus,peripheral_artery_disease).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
occurs_in(microvascular_disease,diabetes_mellitus).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
known_as(retina_damage,diabetic_retinopathy).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,eye_specialist,1,yearly).
is_a(optometrist,eye_specialist).
is_a(ophthalmologist,eye_specialist).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
share_of_patients(diabetic_nephropathy,dialysis,above,50,percent,united_states).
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
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
occurs_in(pain_sensation_loss,diabetic_neuropathy).
cause_of(diabetic_foot_problem,amputation,most_common).
amputation_type(amputation,non_traumatic).
amputation_site(amputation,lower_limb).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_hypothesis,gallstone_disease_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patient,gallstones,non_diabetic_people).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetes_patient,cognitive_decline,non_diabetic_people).
shown_by(greater_risk,studies).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increases_risk(diabetes_mellitus,dementia).
higher_risk(earlier_diagnosis,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
especially(predisposes_to_falls,insulin_treated_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_mellitus,who,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variability(diabetes_mellitus,more_variable_than_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
percent_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type(diabetes_mellitus,type_1_diabetes,age(below,20,years)).
-used(juvenile_onset_diabetes).
older_term(juvenile_onset_diabetes,type_1_diabetes).
{ onset_in(type_1_diabetes,adulthood) }.
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
subtype(type_1_diabetes,immune_mediated_diabetes).
subtype(type_1_diabetes,idiopathic_diabetes).
causes(idiopathic_diabetes,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar_pattern(type_1_diabetes,irregular_unpredictable) :- not -blood_sugar_pattern(type_1_diabetes,irregular_unpredictable).
caused_by(irregular_blood_sugar,insulin,very_low).
caused_by(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(multiple_genes,type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,virus_triggers_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
researched(diabetes_genes).
narrowed_by(diabetes_genes,gene_mutation).
related_to(gene_mutation,beta_cell,insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to_risk(environmental_response_genes,diabetes_mellitus).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,identical_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
higher_than(concordance_monozygotic_type_1,concordance_dizygotic_type_1).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_than(sibling_rate_type_2,sibling_rate_type_1).
magnitude(sibling_rate_difference,much_greater).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,environmental_factor,type_2_diabetes,large).
indicates(twin_sibling_data,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance(type_1_diabetes,identical_twins,50,percent).
approximate(concordance).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk,type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_patient,diagnosed_during_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes_in_adults).
onset_speed(lada,slower).
compared_with(lada,type_1_diabetes_in_children).
full_name(lada,latent_autoimmune_diabetes,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_by(type_1_5_diabetes,some).
used_because(type_1_5_diabetes,slower_onset_of_lada).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(lada_patient,type_2_diabetes) :- not -misdiagnosed_as(lada_patient,type_2_diabetes).
misdiagnosis_basis(lada_patient,age).
-misdiagnosis_basis(lada_patient,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than_type_1_diabetes).
-sufficient_insulin_production(lada,healthy_blood_sugar).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_involved(insulin_receptor,tissue_responsiveness,insulin).
defective(tissue_responsiveness,insulin).
occurs_in(tissue_responsiveness,type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,tissue_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_cases,diabetes_mellitus).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
most_common_type(type_2_diabetes,diabetes_mellitus).
proportion_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
{ alternative_forms(impaired_fasting_glucose,impaired_glucose_tolerance) }.
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ reversed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_drugs) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_drugs) }.
{ slowed_by(prediabetes_progression,glucose_reducing_drugs) }.
{ reversed_by(prediabetes_progression,glucose_reducing_drugs) }.
progression(prediabetes,type_2_diabetes).
prediabetes_progression_from(prediabetes,type_2_diabetes).
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factor).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(lifestyle_factor,type_2_diabetes).
proportion(lifestyle_factor,important_for_type_2_diabetes,many).
risk_factor(obesity,type_2_diabetes).
defined_by(obesity,bmi(above,30)).
risk_factor(sedentary_lifestyle,type_2_diabetes).
risk_factor(poor_diet,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
risk_factor(stress,type_2_diabetes).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_with_cases(excess_body_fat,type_2_diabetes,chinese_and_japanese_people,30,percent).
associated_with_cases(excess_body_fat,type_2_diabetes,european_and_african_people,between,60,80,percent).
associated_with_cases(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_with_cases(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
associated_with(sugar_sweetened_drinks,increased_risk,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(fat_type,type_2_diabetes).
increases_risk(saturated_fat,type_2_diabetes).
increases_risk(trans_fat,type_2_diabetes).
decreases(polyunsaturated_fat,type_2_diabetes).
decreases(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increases_risk(excessive_white_rice_eating,diabetes_mellitus) }.
especially_in(excessive_white_rice_eating,chinese_people).
especially_in(excessive_white_rice_eating,japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_likelihood(adverse_childhood_experiences,type_2_diabetes,later_in_life,32,percent).
includes(adverse_childhood_experiences,abuse).
includes(adverse_childhood_experiences,neglect).
includes(adverse_childhood_experiences,household_difficulties).
strongest_effect(neglect,adverse_childhood_experiences).
% s84: Antipsychotic medication, SSRI, and SNRI side effects (specifically metabolic abnormalities, dyslipidemia and weight gain) are also potentia
potential_risk_factor(antipsychotic_medication_side_effects,type_2_diabetes).
potential_risk_factor(ssri_side_effects,type_2_diabetes).
potential_risk_factor(snri_side_effects,type_2_diabetes).
includes(medication_side_effects,metabolic_abnormalities).
includes(medication_side_effects,dyslipidemia).
includes(medication_side_effects,weight_gain).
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
recommended_testing(pregnant_women,gestational_diabetes,gestation_weeks,between,24,28).
applies_to(recommended_testing,all_pregnant_women).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,insulin_antagonist_hormones).
increase(insulin_antagonist_hormones,second_trimester).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_range(women_with_gestational_diabetes,other_diabetes_after_pregnancy,5,10,percent).
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision).
degree(medical_supervision,careful).
duration(medical_supervision,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
proportion(gestational_diabetes_patient,requires_insulin,some).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
synonym(macrosomia,high_birth_weight).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_from(high_blood_bilirubin,red_blood_cell_destruction) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in_severe_cases(perinatal_death) }.
caused_by(perinatal_death,poor_placental_perfusion) :- not -caused_by(perinatal_death,poor_placental_perfusion).
caused_by(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated_for(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed_for(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed_for(caesarean_section,macrosomia_injury_risk) }.
increased_risk(macrosomia,injury).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
used_to(postpartum_screening_interventions,prevent_type_2_diabetes).
used_to(postpartum_screening_interventions,delay_type_2_diabetes).
recommended_because(postpartum_screening_interventions,higher_type_2_diabetes_risk).
risk_multiplier(type_2_diabetes,gd_history_women,10).
history_of(gd_history_women,gestational_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
due_to(mody,single_gene_mutations).
causes(single_gene_mutations,defects_in_insulin_production).
full_name(mody,maturity_onset_diabetes,young).
proportion(mody_cases,single_gene_mutations,several).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
percent_of_cases(mody,diabetes_mellitus,between,1,2,percent).
less_common_than(mody,main_diabetes_types).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies_by(mody,age_at_presentation,specific_gene_defect).
varies_by(mody,severity,specific_gene_defect).
subtype_count(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without(mody,insulin) :- not -controllable_without(mody,insulin).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
synonym(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,decreased_insulin_production).
resembles(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
differs_from(type_5_diabetes,type_1_diabetes).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(malnutrition_related_diabetes_mellitus,icd_10).
identified_in_year(icd_10,1992).
icd_10_code(malnutrition_related_diabetes_mellitus,e12).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
previously(deprecated_by(malnutrition_related_diabetes_mellitus,who)).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
normal_insulin_levels(tissue_receptor_nonresponse_diabetes).
separates_from(normal_insulin_levels,type_2_diabetes).
rare(tissue_receptor_nonresponse_diabetes).
degree(rare,very).
proportion(diabetes_cases,receptor_nonresponse,some).
nonresponsive_to(tissue_receptors,insulin).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,beta_cell_function_defects) }.
types_of(genetic_mutations,autosomal).
types_of(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action) }.
proportion(diabetes_cases,genetic_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreas_damage).
example_of(cystic_fibrosis,extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_after(diabetes_mellitus,hormone_excess_removed) :- not -resolved_after(diabetes_mellitus,hormone_excess_removed).
% s113: Many drugs impair insulin secretion and some toxins damage pancreatic beta cells, whereas other drugs and toxins increase insulin resistance
proportion(drugs,impair_insulin_secretion,many).
proportion(toxins,damage_beta_cells,some).
proportion(drugs_and_toxins,increase_insulin_resistance,some).
increases(glucocorticoids,insulin_resistance).
{ provokes(glucocorticoids,steroid_diabetes) }.
% s114: Yet another form of diabetes that people may develop is double diabetes.
{ develops(people,double_diabetes) }.
% s115: Double diabetes is when a type 1 diabetic becomes insulin resistant, the hallmark for type 2 diabetes, or has a family history for type 2 di
hallmark_of(insulin_resistance,type_2_diabetes).
definition(double_diabetes,type_1_insulin_resistant).
definition(double_diabetes,type_1_family_type_2).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
{ discovered_in_year(double_diabetes,1991) }.
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increases_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
rejected_by(type_3_diabetes,some).
termed_by(alzheimers_brain_resistance,type_3_diabetes,some).
rejected_because(type_3_diabetes,type_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,lean_mice_resistance).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone(insulin,glucose_uptake_regulation).
regulates_uptake(insulin,glucose,blood,most_cells).
especially(regulates_uptake_in,liver).
especially(regulates_uptake_in,adipose_tissue).
especially(regulates_uptake_in,muscle).
exception(smooth_muscle,insulin_regulation).
acts_via(insulin,smooth_muscle,igf_1).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
applies_to(central_role,all_diabetes_forms).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
number_of_sources(glucose,3).
definition(glycogenolysis,glycogen_breakdown).
storage_form_of(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,glucose_generation,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
critical_role(insulin,regulating_glucose_levels).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glycogen_storage) }.
{ stimulates(insulin,glucose_transport_fat) }.
{ stimulates(insulin,glucose_transport_muscle) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cells).
found_in(beta_cells,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,rising_blood_glucose).
released_after(insulin,eating) :- not -released_after(insulin,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by_cells(insulin,glucose_absorption,2,3,fraction).
used_to(insulin,absorb_glucose_for_fuel).
used_to(insulin,absorb_glucose_for_conversion).
used_to(insulin,absorb_glucose_for_storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release).
source_of(beta_cells,insulin_release).
results_in(lower_blood_glucose,glycogen_breakdown).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
proportion(glucose_regulation_process,controlled_by_glucagon,most).
type_of(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- insulin_response(cells,poor).
-absorbed_properly(glucose,body_cells) :- insulin_defective.
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- insulin_response(cells,poor).
-stored_appropriately(glucose,muscles) :- insulin_response(cells,poor).
-stored_appropriately(glucose,liver) :- insulin_defective.
-stored_appropriately(glucose,muscles) :- insulin_defective.
synonym(insulin_resistance,insulin_response_poor).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
net_effect(insufficient_insulin,blood_glucose,persistently_high).
net_effect(poorly_effective_insulin,blood_glucose,persistently_high).
net_effect(defective_insulin,blood_glucose,persistently_high).
net_effect(insufficient_insulin,protein_synthesis,poor).
net_effect(poorly_effective_insulin,protein_synthesis,poor).
net_effect(defective_insulin,protein_synthesis,poor).
net_effect(insufficient_insulin,metabolic_derangements,other).
net_effect(complete_insulin_deficiency,metabolic_acidosis,present).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
-absorbed_all(kidneys,glucose) :- blood_glucose(excessive,long_time).
reached(kidneys,reabsorption_threshold) :- blood_glucose(excessive,long_time).
passed_out_via(glucose,urine) :- blood_glucose(excessive,long_time).
synonym(glycosuria,glucose_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
results_in(glycosuria,polyuria).
results_in(glycosuria,fluid_loss_increased).
synonym(polyuria,increased_urine_production).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_from(lost_blood_volume,body_cell_water,osmotic).
replaced_from(lost_blood_volume,other_body_compartments,osmotic).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
synonym(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,food_intake_excessive).
synonym(polyphagia,food_intake_excessive).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_listed_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -present(unequivocal_hyperglycemia).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable(fasting_glucose_test,diagnosing_diabetes_mellitus).
preferable_because(fasting_glucose_test,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose_test).
preferable_because(fasting_glucose_test,glucose_tolerance_test_burden).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose(at_least,7,mmol_per_l),diabetes_mellitus).
diagnostic_for(fasting_glucose(at_least,126,mg_per_dl),diabetes_mellitus).
measurements_required(fasting_glucose,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose(who,fasting_glucose(between,"6.1","6.9",mmol_per_l)).
impaired_fasting_glucose(who,fasting_glucose(between,110,125,mg_per_dl)).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance(plasma_glucose(between,"7.8","11.1",mmol_per_l)).
impaired_glucose_tolerance(plasma_glucose(between,140,200,mg_per_dl)).
measured_after(plasma_glucose,oral_glucose_load,2,hours).
dose(oral_glucose_load,75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
risk_factor_for(impaired_glucose_tolerance,diabetes_mellitus,major).
risk_factor_for(impaired_glucose_tolerance,cardiovascular_disease,major).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
uses_range(ada,impaired_fasting_glucose,fasting_glucose(between,"5.6","6.9",mmol_per_l)).
uses_range(ada,impaired_fasting_glucose,fasting_glucose(between,100,125,mg_per_dl)).
since_year(ada,2003).
different_from(ada_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_cardiovascular_risk).
better_than(glycated_hemoglobin,fasting_glucose,all_cause_mortality).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ predictor_of(islet_autoimmunity,type_1_diabetes_onset) }.
{ predictor_of(multiple_antibodies,type_1_diabetes_onset) }.
strength(predictor,strong).
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
percent_of_cases(type_2_diabetes,diabetes_mellitus,between,85,90,percent).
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
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ preventive_measure(smoking_cessation,diabetes_mellitus) }.
recommended_because(smoking_cessation,smoking_associated_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,poor_diet).
modifiable_risk_factor(type_2_diabetes,sedentary_lifestyle).
modifiable_risk_factor(type_2_diabetes,tobacco_smoking).
similar_relationship_in(modifiable_risk_factors,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
evidence_level(determinants_reflect_social_change,growing).
determinant_of(globalization,diabetes_mellitus).
determinant_of(urbanization,diabetes_mellitus).
determinant_of(population_aging,diabetes_mellitus).
determinant_of(health_policy_environment,diabetes_mellitus).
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
increased_risk(diabetes_patients,complications_requiring_medical_attention).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_mellitus_patients,covid_19).
prevalence_range(diabetes_mellitus_patients,covid_19,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
reason(adequate_glycemic_control,critical_for_managing_diabetes).
prevents(adequate_glycemic_control,diabetes_complications).
postpones(adequate_glycemic_control,diabetes_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes_patients,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
proportion_pct(type_1_diabetes_registry,other_autoimmune_disorders,27,percent).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(type_1_diabetes_patients,celiac_disease,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
-causes(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(blood_sugar_near_normal,dietary_changes) :- not -accomplished_with(blood_sugar_near_normal,dietary_changes).
accomplished_with(blood_sugar_near_normal,exercise) :- not -accomplished_with(blood_sugar_near_normal,exercise).
accomplished_with(blood_sugar_near_normal,weight_loss) :- not -accomplished_with(blood_sugar_near_normal,weight_loss).
accomplished_with(blood_sugar_near_normal,appropriate_medications) :- not -accomplished_with(blood_sugar_near_normal,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(participating_in_treatment).
reason(learning_about_diabetes,fewer_complications).
complication_frequency(well_managed_glucose_people,far_less_common).
complication_severity(well_managed_glucose_people,less_severe).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems).
{ accelerates(other_health_problems,diabetes_negative_effects) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(tobacco_smoking,diabetes_negative_effects) }.
{ accelerates(hypertension,diabetes_negative_effects) }.
{ accelerates(metabolic_syndrome,diabetes_negative_effects) }.
{ accelerates(obesity,diabetes_negative_effects) }.
{ accelerates(sedentary_lifestyle,diabetes_negative_effects) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
works_by(specialized_footwear,relieving_foot_pressure).
usage_extent(specialized_footwear,widely).
used_to(specialized_footwear,reduce_foot_ulcer_risk).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
should_be_done(foot_examination,diabetes_patients,1,yearly).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
efficacy_explored(type_2_diabetes_self_management,severe_mental_illness,poorly).
-sufficient_evidence(type_2_diabetes_self_management,similar_results,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefit_from(diabetes_patients,diabetes_education) }.
{ benefit_from(diabetes_patients,dietary_changes) }.
{ benefit_from(diabetes_patients,exercise) }.
used_to(diabetes_education,control_short_term_glucose).
used_to(diabetes_education,control_long_term_glucose).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
used_to(lifestyle_modification,control_blood_pressure).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases(weight_loss,cardiovascular_disease_risk) }.
{ results_in(weight_loss,partial_remission) }.
{ prevents(weight_loss,prediabetes_progression) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended_for(mediterranean_diet,diabetes_patients) :- not -recommended_for(mediterranean_diet,diabetes_patients).
recommended_for(low_carbohydrate_diet,diabetes_patients) :- not -recommended_for(low_carbohydrate_diet,diabetes_patients).
recommended_for(dash_diet,diabetes_patients) :- not -recommended_for(dash_diet,diabetes_patients).
-evidence_supports_over_others(dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
demonstrated_most_evidence(ada,reducing_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,type_2_unmet_targets).
viable_approach(very_low_carbohydrate_diet,type_2_unmet_targets).
viable_approach(low_carbohydrate_diet,type_2_medication_reduction).
viable_approach(very_low_carbohydrate_diet,type_2_medication_reduction).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patients).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared_in(cochrane_review,non_nutritive_sweeteners,sugar).
compared_in(cochrane_review,non_nutritive_sweeteners,placebo).
compared_in(cochrane_review,non_nutritive_sweeteners,tagatose).
year(cochrane_review,2020).
result_clarity(cochrane_review,hba1c,unclear).
result_clarity(cochrane_review,body_weight,unclear).
result_clarity(cochrane_review,adverse_events,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
proportion(cochrane_review_studies,very_low_certainty,most).
-reported(cochrane_review_studies,quality_of_life).
-reported(cochrane_review_studies,diabetes_complications).
-reported(cochrane_review_studies,all_cause_mortality).
-reported(cochrane_review_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,type_2_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
proportion_pct(type_2_diabetes,new_pediatric_diagnoses,33,percent).
% s180: Risk factors for type 2 diabetes include ethnicity, family history, sedentary lifestyle, unhealthy diet, a mother with gestational diabetes,
risk_factor(type_2_diabetes,ethnicity).
risk_factor(type_2_diabetes,family_history).
risk_factor(type_2_diabetes,sedentary_lifestyle).
risk_factor(type_2_diabetes,poor_diet).
risk_factor(type_2_diabetes,mother_with_gestational_diabetes).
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
screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,obese_children,age(at_least,10,years)).
screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)) :- not -screening_starts(type_2_diabetes,children_with_risk_factors,age(at_least,10,years)).
risk_factor_count(children_with_risk_factors,at_least,2).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose(above,200,mg_per_dl)).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose(above,126,mg_per_dl)) :- overt_symptoms(children).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_insulin,type_1_diabetes,type_2_diabetes) }.
{ differentiates(c_peptide,type_1_diabetes,type_2_diabetes) }.
{ differentiates(autoantibodies,type_1_diabetes,type_2_diabetes) }.
% s186: Adoption of healthy lifestyle practices and metformin medication are recommended as initial treatments for children with type 2 diabetes.
recommended_initial_treatment(children_with_type_2_diabetes,healthy_lifestyle).
recommended_initial_treatment(children_with_type_2_diabetes,metformin).
% s187: Healthy lifestyle changes for children with type 2 diabetes include daily exercise for at least 60 minutes, reduced screen time, and dietary
includes(healthy_lifestyle_children,exercise(at_least,60,minutes,daily)).
includes(healthy_lifestyle_children,reduced_screen_time).
includes(healthy_lifestyle_children,dietary_education).
% s188: Metformin at 500 mg per day is used upon diagnosis.
dose(metformin,500,mg,daily).
used_upon(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children_with_type_2_diabetes) :- blood_glucose_above(children,250,mg_per_dl); hba1c(children,above,"8.5",percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
commitment(diabetes_management_children,continuous).
used_to(family_integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ member_of(pediatric_endocrinologist,children_diabetes_team) }.
{ member_of(diabetes_specialist_nurse,children_diabetes_team) }.
{ member_of(registered_dietitian,children_diabetes_team) }.
{ member_of(psychologist,children_diabetes_team) }.
{ member_of(social_worker,children_diabetes_team) }.
{ member_of(child_life_specialist,children_diabetes_team) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
goal(health_care_team,empower(child,informed_decisions)).
goal(child_family,empower(child,informed_decisions)).
empowers(health_care_team,child).
empowers(child_family,child).
health_promoting(lifestyle_choices).
aim(health_care_team,empower,child).
aim(child_family,empower,child).
empower_to(child,make_decisions,informed).
decisions_about(child,lifestyle_choices,health_promoting).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
mechanism_differs(diabetes_medication,lowering_blood_sugar).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
tight_glucose_control(people_with_diabetes).
definition(tight_glucose_control,glucose_within_normal_range).
example_of(kidney_problems,complication).
example_of(eye_problems,complication).
consensus(tight_glucose_control,fewer_complications,broad).
fewer(complication,people_with_diabetes,tight_glucose_control).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debated(tight_glucose_control,appropriate,older_people_with_diabetes).
debated(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(hypoglycemia,older_people_with_diabetes,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideally(type_1_diabetes,basal_bolus_regimen).
matches(basal_bolus_regimen,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_for(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treats_with(type_2_diabetes,oral_medication) :- not -treats_with(type_2_diabetes,oral_medication).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
injectable_treatment(insulin).
injectable_treatment(glp_1_agonist).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,evidence_decreases_mortality).
evidence(metformin,decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_storage,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
proportion(other_drug_groups,several,several).
mainly(other_drug_groups,oral_medication).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
increases(sulfonylurea,insulin_release).
decreases(acarbose,sugar_absorption_from_intestine).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
increases(thiazolidinedione,insulin_sensitivity).
increases(sglt2_inhibitor,urine_glucose_excretion).
other_drug_group(sulfonylurea).
other_drug_group(acarbose).
other_drug_group(sitagliptin).
other_drug_group(thiazolidinedione).
other_drug_group(sglt2_inhibitor).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses(type_2_diabetes,insulin); not -added_initially(long_acting_insulin,type_2_diabetes).
continued(oral_medication) :- uses(type_2_diabetes,insulin).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treated_with(severe_type_2_diabetes,insulin) }.
increased_gradually(insulin,until_glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus,serious).
proportion(international_guidelines,recommend_blood_pressure_target,many).
recommends_target(international_guidelines,people_with_diabetes,blood_pressure(below,140,90,mmhg)).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence(lower_blood_pressure_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,blood_pressure(below,140,mmhg)).
identified_in_year(systematic_review_2016,2016).
found(systematic_review_2019,no_additional_benefit,blood_pressure(between,130,140,mmhg)).
identified_in_year(systematic_review_2019,2019).
found(systematic_review_2019,increased_risk,adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
identified_in_year(ada_2015,2015).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
recommends(ada_2015,renin_angiotensin_inhibitor,albuminuria_patients).
has_condition(albuminuria_patients,diabetes_mellitus).
has_condition(albuminuria_patients,albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_progression,end_stage_renal_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior_in(aceis,preventing_cardiovascular_disease).
evidence(aceis,superior_to,arbs,some).
evidence(aceis,superior_to,aliskiren,some).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
found(recent_review,similar_effects,aceis_and_arbs).
outcome(cardiovascular_and_renal,major).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-evidence(combining_aceis_and_arbs,additional_benefit,people_with_diabetes).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,preventing_cardiovascular_disease,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,people_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada_2015,low_dose_aspirin,adults_with_diabetes).
risk(cardiovascular_disease,10,years,between,5,10,percent).
basis(ada_2015_aspirin,expert_consensus).
basis(ada_2015_aspirin,clinical_experience).
identified_in_year(ada_2015_aspirin,2015).
reasonable(low_dose_aspirin,adults,intermediate_cardiovascular_risk).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
guideline_region(nice,england_and_wales).
recommends_against(nice,aspirin,type_1_diabetes_no_cvd).
recommends_against(nice,aspirin,type_2_diabetes_no_cvd).
-confirmed(cardiovascular_disease,type_1_diabetes_no_cvd).
-confirmed(cardiovascular_disease,type_2_diabetes_no_cvd).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
decreased(long_term_mortality,weight_loss_surgery).
medication_need(obesity_type_2_diabetes_patient,after_surgery,little_or_none).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
risk(short_term_mortality,weight_loss_surgery,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoff,surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended(weight_loss_surgery,uncontrolled_weight_and_glucose).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
includes(severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
{ considered(pancreas_transplant,type_1_severe_complications) }.
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable_with(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
predisposes(diabetic_peripheral_neuropathy,nerve_compression).
site(nerve_compression,anatomical_narrowing).
proportion(diabetic_peripheral_neuropathy_symptoms,attributable_to_nerve_compression,majority).
-attributable(diabetic_peripheral_neuropathy_symptoms,diabetic_peripheral_neuropathy_itself).
treatable(nerve_compression).
theory(nerve_compression_explains_symptoms).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_scores,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
measure_of(two_point_discrimination,sensory_improvement).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- health_system(country,general_practitioner_system).
example_of(united_kingdom,general_practitioner_system_country).
used_only_for(hospital_specialist_care,complications).
used_only_for(hospital_specialist_care,difficult_blood_sugar_control).
used_only_for(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,diabetes_care).
approach(diabetes_care,team).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
evidence(social_prescribing,slight_improvement,type_2_blood_sugar_control).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
target_group(technology_education,adults_with_type_2_diabetes).
includes(technology_education,self_management_software).
purpose(self_management_software,tailored_responses).
purpose(self_management_software,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(self_management_software,effect_on_cholesterol,adequate).
-evidence(self_management_software,effect_on_blood_pressure,adequate).
-evidence(self_management_software,effect_on_behavioral_change,adequate).
-evidence(self_management_software,effect_on_depression,adequate).
-evidence(self_management_software,effect_on_weight,adequate).
-evidence(self_management_software,effect_on_other_outcomes,adequate).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,world,382000000,people,2013).
estimated_cases(diabetes_mellitus,world,108000000,people,1980).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_in_year(diabetes_mellitus,adults,"4.7",percent,1980).
adjusted_for(prevalence,age_structure).
nearly_double(prevalence_now,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
proportion_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
equal(diabetes_rate,women,men,roughly).
evidence_source(equal_rate,some_data).
{ causes(obesity_consequences,male_excess_in_diabetes) }.
{ causes(regional_body_fat_deposition,male_excess_in_diabetes) }.
{ causes(high_blood_pressure,male_excess_in_diabetes) }.
{ causes(tobacco_smoking,male_excess_in_diabetes) }.
{ causes(alcohol_intake,male_excess_in_diabetes) }.
proportion(high_type_2_populations,male_excess_in_diabetes,many).
{ causes(sex_insulin_sensitivity_differences,male_excess_in_diabetes) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
deaths_in_year(diabetes_mellitus,1500000,2012).
estimated_by(deaths_in_year,who).
leading_cause_of_death(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
increased_risk(cardiovascular_disease,diabetes_mellitus).
example_of(kidney_failure,complication).
lead_to(complication,premature_death) :- not -lead_to(complication,premature_death).
listed_as_underlying_cause(complication,death_certificate) :- not -listed_as_underlying_cause(complication,death_certificate).
-listed_as_underlying_cause(diabetes_mellitus,death_certificate_often).
deaths_attributable(elevated_blood_glucose,2200000,worldwide).
deaths_attributable(associated_complications,2200000,worldwide).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimated_by(idf,diabetes_deaths_2017).
deaths_in_year(diabetes_mellitus,4000000,2017).
method(idf_estimate,modeling).
counts(idf_estimate,attributed_deaths).
attribution_type(idf_estimate,direct_or_indirect).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,more_developed_countries).
especially(type_2_diabetes,more_common_in_developed).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rates,low_income_countries).
greatest_increase(diabetes_rates,middle_income_countries).
proportion_of_deaths(diabetic_deaths,low_income_countries,above,80,percent).
proportion_of_deaths(diabetic_deaths,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected(fastest_increase(diabetes_prevalence),asia).
expected(fastest_increase(diabetes_prevalence),africa).
location(people_with_diabetes,asia_and_africa,2030) :- not -location(people_with_diabetes,asia_and_africa,2030).
proportion(people_with_diabetes,live_in_asia_africa_2030,most) :- not -proportion(people_with_diabetes,live_in_asia_africa_2030,most).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_rate_increase,urbanization).
follows(diabetes_rate_increase,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
setting(diabetes_rate_increase,developing_countries).
marked_by(global_nutrition_transition,dense_poor_food).
intake(dense_poor_food,increased).
often(dense_poor_food,high_sugar).
often(dense_poor_food,high_saturated_fat).
{ also_called(dense_poor_food,western_style_diet) }.
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence_in_year(prediabetes,us_adults,38,percent,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
identified_in_year(egyptian_manuscript,1500,bce).
mentions(egyptian_manuscript,excess_urine_emptying).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
recommended_for(drink_recommendation,excess_urine_emptying).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used(term_diabetes,230,bce).
meaning(diabetes,to_pass_through).
coined_by(term_diabetes,apollonius_of_memphis).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered(diabetes_mellitus,rare,roman_empire).
comment(galen,seen_cases,2).
cases_seen_by(galen,2).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ reason(diabetes_considered_rare,roman_diet_lifestyle) }.
{ reason(diabetes_considered_rare,symptoms_only_advanced) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_of_urine).
alternative_name(diarrhea_of_urine,diarrhea_urinosa).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified(indian_physicians,diabetes_mellitus,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
hard_to_demonstrate(sweet_urine_of_diabetes,author).
expected(urine,saltish,more_than_sweet).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
deprived_of(urine,salt_taste).
reason(urine_lacks_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
rebated_or_lost(sharpness,salt_acid_mingling).
mingled_with(salts,acid).
salt_kind(salts,fixed).
salt_kind(salts,volatile).
-salt(urine,diabetes_mellitus_patient).
stated_by(thomas_willis,1684).
evident_from(chymists_experiments,salt_acid_mingling).
-reason_to_wonder(urine,diabetes_mellitus,not_salt).
because(not_salt,urine,diabetes_mellitus,salt_acid_mingling).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_mellitus_patient,wonderful).
similar_taste(urine,sugar).
similar_taste(urine,honey).
-easy_to_explain(urine_sweetness,diabetes_mellitus).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work(aretaeus_of_cappadocia,diabetes_mellitus).
detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
lived_in(aretaeus_of_cappadocia,second_century_ce).
lived_in(aretaeus_of_cappadocia,early_third_century_ce).
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(attribution_moisture_coldness,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,thirst,excessive).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
-known_in(aretaeus_work,west,before,1552).
published_in_year(first_latin_edition,1552).
published_in_place(first_latin_edition,venice).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_types(sushruta,diabetes_mellitus,first_time).
identified_separate_types(charaka,diabetes_mellitus,first_time).
nationality(sushruta,indian).
nationality(charaka,indian).
period(identification_of_two_types,between,400,500,ce).
associated_with(first_type,youth).
associated_with(second_type,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before,early_20th_century).
purified(frederick_banting,insulin,1921).
purified(frederick_banting,insulin,1922).
purified(charles_best,insulin,1921).
purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(isolation_of_insulin,development_of_npH).
long_acting(npH).
developed_in_decade(npH,1940).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
etymology(diabetes,latin_diabetes).
etymology(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,disease_name).
intended_meaning(diabetes,excessive_discharge_of_urine).
flourished(aretaeus_of_cappadocia,second_century_ce).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
etymology(diabetes,greek_diabainein).
meaning(greek_diabainein,to_pass_through).
composed_of(greek_diabainein,dia).
composed_of(greek_diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded(diabetes,english,diabete).
recorded_in_year(diabetes,english,1425).
source_type(diabetes,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
etymology(mellitus,classical_latin_mellitus).
meaning(classical_latin_mellitus,honey_sweet).
root_of(mel,classical_latin_mellitus).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
resembles(itus,ish).
resembles(itus,al).
resembles(itus,ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation_for(diabetes_mellitus,disease).
noticed(thomas_willis,honey_sweet_taste,urine_of_diabetes_mellitus).
synonym(honey_sweet_taste,glycosuria).
contrasted_with(honey_sweet_taste,tasteless_diabetes).
synonym(tasteless,insipidus).
noticed_before(sweet_urine_taste,ancient_greeks).
noticed_before(sweet_urine_taste,chinese).
noticed_before(sweet_urine_taste,egyptians).
noticed_before(sweet_urine_taste,indians).
noticed_before_by_millennia(sweet_urine_taste,thomas_willis).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
improves(international_efforts,care,diabetes_mellitus).
year(st_vincent_declaration,1989).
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
proportion(countries,established_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
used_to(national_diabetes_programmes,improve_diabetes_treatment).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
describes(diabetes_stigma,negative_attitudes).
describes(diabetes_stigma,judgment).
describes(diabetes_stigma,discrimination).
describes(diabetes_stigma,prejudice).
directed_against(diabetes_stigma,people_with_diabetes).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,poor_lifestyle_idea) :- not -stems_from(diabetes_stigma,poor_lifestyle_idea).
particularly(diabetes_stigma,type_2_diabetes).
other_causal_factor(genetics).
other_causal_factor(social_determinants_of_health).
contrasted_with(poor_lifestyle_idea,other_causal_factor).
stems_from(diabetes_stigma,unhealthy_food_idea) :- not -stems_from(diabetes_stigma,unhealthy_food_idea).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma).
negative_beliefs(people_with_diabetes,themselves).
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
period(rise,between,1990,2022,year).
rose_faster(diabetes_prevalence,lmic,high_income_countries).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults,not_taking_diabetes_medication,majority).
applies_to(adults,age(at_least,30,years)).
year(measurement,2022).
lowest(treatment_coverage,lmic).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
source(pooled_analysis,studies,1108).
estimated(pooled_analysis,treatment_not_keeping_pace,most_countries).
gap_widened(treatment_coverage,women,56,78,percentage_points,1990,2022).
gap_widened(treatment_coverage,men,43,71,percentage_points,1990,2022).
especially(lmic).
gap_between(lmic,high_income_countries).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported(who,2021).
availability(essential_diabetes_medicines,facilities_globally,about,80,percent).
availability(essential_diabetes_medicines,lmic_facilities,about,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(idf,unaware_adults,252,million).
applies_to(unaware_adults,age(between,20,79,years)).
year(unaware_adults,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
develops_at_normal_bmi(south_asian_people,type_2_diabetes) :- not -develops_at_normal_bmi(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani).
study_population(british_bangladeshi).
genetic_risk(high,insulin_deficiency).
genetic_risk(high,unfavourable_fat_distribution).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
lower_bmi(high_genetic_risk_group,3,kg_per_m2).
compared_with(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
documented(disparities_in_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,2018,2019,age_standardised).
higher_rates(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,diabetes_high_glucose,"2.8").
prevalence(first_nations_adults,diabetes_high_glucose,17,percent).
prevalence(non_indigenous_adults,diabetes_high_glucose,"6.1",percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,socioeconomic_disadvantage_higher_risk,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23,studies).
associated_with(lower_education,higher_incidence,type_2_diabetes).
associated_with(lower_occupation,higher_incidence,type_2_diabetes).
associated_with(lower_income,higher_incidence,type_2_diabetes).
relative_risk(socioeconomic_disadvantage,type_2_diabetes,between,"1.3","1.4").
limited(data,lmic).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
consistency(socioeconomic_disadvantage_type_2_diabetes,elsewhere,less).
{ associated_with(lower_education,higher_prevalence,china) }.
unclear(income,prevalence,china).
unclear(occupation,prevalence,china).
noted_opposite_pattern(authors,rapid_developing_lmic).
proportion(rapid_developing_lmic,opposite_pattern,some).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_and_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,diabetes_mellitus,"13.9",percent).
prevalence(men,diabetes_mellitus,"14.3",percent).
similar(prevalence_women,prevalence_men).
year(prevalence,2022).
higher_prevalence(women,most_sub_saharan_africa).
higher_prevalence(women,latin_america_and_caribbean).
higher_treatment_coverage(women,latin_america_and_caribbean).
higher_treatment_coverage(men,most_sub_saharan_africa).
higher_prevalence(men,western_high_income).
proportion(western_high_income,higher_prevalence_men,most).
higher_treatment_coverage(women,western_high_income).
proportion(western_high_income,higher_coverage_women,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_lower_bmi(men,type_2_diabetes) :- not -diagnosed_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease).
higher_relative_risk(women_with_type_2_diabetes,death).
higher_absolute_mortality(men,cardiovascular_disease).
less_likely(women_with_type_2_diabetes,guideline_cardiovascular_risk_reduction).
particularly(younger_women).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
disproportionately_affected(racial_ethnic_minorities,diabetes_mellitus).
higher_prevalence(racial_ethnic_minorities,non_minority_individuals).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at(diabetes_mellitus,asians,bmi,lower).
because(lower_bmi_development,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at(diabetes_mellitus,asians,age,younger).
develops_at(diabetes_mellitus,asians,body_fat,lower).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_americans,highly).
ratio(undiagnosed_cases,asian_americans,1,3).
ratio(undiagnosed_cases,nation_average,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(people_with_neuropathic_symptoms,people_without_symptoms,unemployed,2).
neuropathic_symptom(numbness).
neuropathic_symptom(tingling).
location(neuropathic_symptoms,feet).
location(neuropathic_symptoms,hands).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_of_visits(uninsured,"9.4",percent,2010).
approximate(proportion_of_visits).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_issues(women,mental_health,diabetes_mellitus).
example(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,men,housebound,3).
because(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seek_help(women_with_diabetes,more).
receive_help(women_with_diabetes,less).
compared_with(women_with_diabetes,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
reports(transgender_people,less_preferential_treatment).
compared_with(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_onset_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes).
proportion(former_terms,replaced_by_type_1,several).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes).
proportion(former_terms,replaced_by_type_2,several).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-agreed_standard(nomenclature,other_types).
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
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
age_group(middle_aged_animals,middle_aged).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
more_prone(male_cats,female_cats,diabetes_mellitus) :- not -more_prone(male_cats,female_cats,diabetes_mellitus).
source_qualifier(more_prone_male_cats,some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
particularly_likely(miniature_poodle,diabetes_mellitus).
small_dog_breed(miniature_poodle).
proportion(small_dog_breeds,likely_to_develop,some).
likelihood(small_dog_breeds,diabetes_mellitus,particularly_high).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar(feline_diabetes,type_2_diabetes,strikingly).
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
rarity(long_term_complications,animals,much_rarer).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar(treatment_principles,humans,animals).
treatment_principle(weight_loss).
treatment_principle(oral_antidiabetics).
treatment_principle(subcutaneous_insulin).
similar(emergency_management,humans,animals).
emergency_example(ketoacidosis).
