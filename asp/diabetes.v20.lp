% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
name_for(diabetes_mellitus,diabetes).
name_for(diabetes_mellitus,diabetes) :- not -name_for(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,group).
characterized_by(diabetes_mellitus,blood_sugar,high_sustained).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses(diabetes_mellitus,severity) :- not -progresses(diabetes_mellitus,severity).
caused_by(diabetes_mellitus,insulin_production,reduced).
produced_by(insulin,pancreas).
is_a(insulin,hormone).
caused_by(diabetes_mellitus,cell_response_to_insulin,unresponsive).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus) :- not -symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus) :- not -symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus) :- not -symptom(polyphagia,diabetes_mellitus).
definition(polydipsia,thirst,excessive).
definition(polyuria,urination,excessive).
definition(polyphagia,hunger,excessive).
symptom(weight_loss,diabetes_mellitus) :- not -symptom(weight_loss,diabetes_mellitus).
symptom(blurred_vision,diabetes_mellitus) :- not -symptom(blurred_vision,diabetes_mellitus).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_problems,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_problems,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(diabetes_mellitus,health_complications,many).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s6: The most common treatment for type 1 diabetes is insulin replacement therapy (insulin injections), while anti-diabetic medications (such as 
most_common_treatment(insulin_replacement_therapy,type_1_diabetes).
is_a(insulin_injection,insulin_replacement_therapy).
{ manages(anti_diabetic_medication,type_2_diabetes) }.
{ manages(lifestyle_modification,type_2_diabetes) }.
example_of(metformin,anti_diabetic_medication).
example_of(semaglutide,anti_diabetic_medication).
example_of(tirzepatide,anti_diabetic_medication).
% s7: Gestational diabetes, a form of diabetes that sometimes arises during pregnancy, normally resolves shortly after delivery.
is_a(gestational_diabetes,diabetes_mellitus).
{ arises_during(gestational_diabetes,pregnancy) }.
resolves_after(gestational_diabetes,delivery) :- not -resolves_after(gestational_diabetes,delivery).
% s8: Type 1 diabetes is an autoimmune condition in which the body's immune system attacks the beta cells (β-cell) in the pancreas, preventing the
is_a(type_1_diabetes,autoimmune_condition).
attacks(immune_system,beta_cell).
located_in(beta_cell,pancreas).
prevents(type_1_diabetes,insulin_production).
% s9: Type 1 diabetes typically is present from birth or develops early in life.
present_from(type_1_diabetes,birth) :- not -present_from(type_1_diabetes,birth).
develops_in(type_1_diabetes,early_life) :- not -develops_in(type_1_diabetes,early_life).
% s10: Type 2 diabetes occurs when the body becomes resistant to insulin and thus glucose remains in the bloodstream instead of being absorbed by t
occurs_when(type_2_diabetes,insulin_resistance).
remains_in_bloodstream(glucose,type_2_diabetes).
-absorbed_by(glucose,cells) :- insulin_resistance.
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ caused_by(diabetes_mellitus,genetic_condition) }.
{ caused_by(diabetes_mellitus,pancreatic_disease) }.
{ caused_by(diabetes_mellitus,medication) }.
{ caused_by(diabetes_mellitus,chemical) }.
example_of(neonatal_diabetes,monogenic_diabetes).
example_of(mody,monogenic_diabetes).
example_of(monogenic_diabetes,genetic_condition).
example_of(pancreatitis,pancreatic_disease).
example_of(glucocorticoid,medication).
used_after(medication,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
people_diagnosed(diabetes_mellitus,worldwide,200,million,1990).
people_diagnosed(diabetes_mellitus,worldwide,828,million,2024).
change(people_diagnosed,diabetes_mellitus,increased,sharp).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patient,unaware_of_condition,majority).
more_than(diabetes_patient,unaware_of_condition,half).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
proportion_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
exceeds(people_diagnosed,projection,783,million,2045).
risen_beyond(people_diagnosed,earlier_projection).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
trend_most(prevalence,diabetes_mellitus,low_middle_income_nations,dramatic).
leading_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar(diabetes_rate,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_healthcare,global,760,billion_usd,yearly).
% s19: Common symptoms of diabetes include increased thirst, frequent urination, extreme hunger, and unexplained weight loss.
symptom(increased_thirst,diabetes_mellitus) :- not -symptom(increased_thirst,diabetes_mellitus).
symptom(frequent_urination,diabetes_mellitus) :- not -symptom(frequent_urination,diabetes_mellitus).
symptom(hunger_extreme,diabetes_mellitus) :- not -symptom(hunger_extreme,diabetes_mellitus).
symptom(weight_loss_unexplained,diabetes_mellitus) :- not -symptom(weight_loss_unexplained,diabetes_mellitus).
% s20: Several other non-specific signs and symptoms of diabetes may also occur, including fatigue, blurred vision, sweet smelling urine/semen and 
{ symptom(fatigue,diabetes_mellitus) }.
{ symptom(blurred_vision,diabetes_mellitus) }.
{ symptom(sweet_smelling_urine,diabetes_mellitus) }.
{ symptom(sweet_smelling_semen,diabetes_mellitus) }.
{ symptom(genital_itchiness,diabetes_mellitus) }.
caused_by(genital_itchiness,candida_infection).
non_specific(fatigue,diabetes_mellitus).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patient,asymptomatic,half).
{ asymptomatic(diabetes_patient) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
presents(type_1_diabetes,abruptly).
follows(type_1_diabetes,pre_clinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(patients,many_years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) }.
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- beta_cell_dysfunction(patient,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
causes(ketone_body_production_excessive,diabetic_ketoacidosis_signs).
sign(nausea,diabetic_ketoacidosis).
sign(vomiting,diabetic_ketoacidosis).
sign(abdominal_pain,diabetic_ketoacidosis).
sign(acetone_breath,diabetic_ketoacidosis).
sign(kussmaul_breathing,diabetic_ketoacidosis).
is_a(kussmaul_breathing,deep_breathing).
sign(consciousness_decreased,diabetic_ketoacidosis) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,emergency_of_diabetes).
secondary_to(dehydration,hyperglycemia_severe).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
result_of(hypernatremia,dehydration).
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication_of(hypoglycemia,insulin_treatment).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
{ symptom(impaired_cognition,hypoglycemia) }.
{ symptom(confusion,hypoglycemia) }.
{ symptom(seizures,hypoglycemia) }.
{ symptom(coma,hypoglycemia) }.
{ symptom(death,hypoglycemia) }.
severity(sweating,mild).
severity(trembling,mild).
severity(palpitations,mild).
% s28: Recurrent hypoglycemic episodes may lower the glycemic threshold at which symptoms occur, meaning mild symptoms may not appear before cognit
{ lowers(recurrent_hypoglycemia,glycemic_symptom_threshold) }.
{ -appears_before(mild_symptoms,cognitive_deterioration) } :- lowers(recurrent_hypoglycemia,glycemic_symptom_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
complication(diabetes_mellitus,macrovascular_damage).
complication(diabetes_mellitus,microvascular_damage).
major(complication_long_term,diabetes_mellitus).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
proportion_of_deaths(diabetes_patient,coronary_artery_disease,75,percent).
about(proportion_of_deaths,coronary_artery_disease).
% s32: Other macrovascular morbidities of diabetes include stroke and peripheral artery disease.
macrovascular_morbidity(stroke,diabetes_mellitus).
macrovascular_morbidity(peripheral_artery_disease,diabetes_mellitus).
% s33: Microvascular disease in diabetes affects the eyes, kidneys, and nerves.
affects(microvascular_disease,eyes).
affects(microvascular_disease,kidneys).
affects(microvascular_disease,nerves).
% s34: Damage to the retina, known as diabetic retinopathy, is the most common cause of blindness in people of working age.
is_a(diabetic_retinopathy,retinal_damage).
most_common_cause(diabetic_retinopathy,blindness,working_age_people).
% s35: The eyes can also be affected by diabetes in other ways, including development of cataract and glaucoma.
{ affects(diabetes_mellitus,cataract) }.
{ affects(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patient,eye_specialist,1,yearly).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
proportion_of_dialysis(diabetic_nephropathy,united_states,above,50,percent).
% s38: Diabetic neuropathy, damage to nerves, manifests in various ways, including sensory loss, neuropathic pain, and autonomic dysfunction (such 
is_a(diabetic_neuropathy,nerve_damage).
manifests_as(diabetic_neuropathy,sensory_loss).
manifests_as(diabetic_neuropathy,neuropathic_pain).
manifests_as(diabetic_neuropathy,autonomic_dysfunction).
example_of(postural_hypotension,autonomic_dysfunction).
example_of(diarrhea,autonomic_dysfunction).
example_of(erectile_dysfunction,autonomic_dysfunction).
% s39: Loss of pain sensation in diabetic neuropathy predisposes to trauma that can lead to diabetic foot problems (such as ulceration), the most c
predisposes_to(pain_sensation_loss,trauma).
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,non_traumatic_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
complication(diabetes_mellitus,hearing_loss).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link,extensive_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patient,gallstones,non_diabetic_people).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
greater_risk(diabetes_patient,cognitive_decline,non_diabetic_people).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increased_risk(diabetes_mellitus,dementia).
higher_risk(earlier_diagnosis,dementia).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls_in_elderly).
more_likely(insulin_treated_elderly,falls) :- not -more_likely(insulin_treated_elderly,falls).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
number_of_categories(diabetes_mellitus,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variable_disease(diabetes_mellitus,more_than_thought).
{ combination_of_forms(diabetes_patient) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
share_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type(type_1_diabetes,diabetes_mellitus,age(below,20,years)).
-used(juvenile_onset_diabetes).
{ onset_in_adulthood(type_1_diabetes) }.
reason(-used(juvenile_onset_diabetes),onset_in_adulthood_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,pancreatic_islets).
leads_to(beta_cell_loss,insulin_deficiency_severe).
subtype(type_1_diabetes,immune_mediated).
subtype(type_1_diabetes,idiopathic).
cause(idiopathic,unknown).
% s51: The majority of type 1 diabetes cases are immune-mediated, in which a T cell-mediated autoimmune attack causes loss of beta cells and thus i
proportion(type_1_diabetes_cases,immune_mediated,majority).
causes(t_cell_autoimmune_attack,beta_cell_loss).
causes(beta_cell_loss,insulin_deficiency).
% s52: Patients with type 1 diabetes often have irregular and unpredictable blood sugar levels due to very low insulin and an impaired counter-resp
blood_sugar(type_1_diabetes_patient,irregular) :- not -blood_sugar(type_1_diabetes_patient,irregular).
blood_sugar(type_1_diabetes_patient,unpredictable) :- not -blood_sugar(type_1_diabetes_patient,unpredictable).
due_to(irregular_blood_sugar,insulin,very_low).
due_to(irregular_blood_sugar,counter_response_to_hypoglycemia,impaired).
% s53: Type 1 diabetes is partly inherited, with multiple genes, including certain HLA genotypes, known to influence the risk of diabetes.
partly_inherited(type_1_diabetes).
influences_risk(hla_genotype,type_1_diabetes).
proportion(genes,influences_risk_of_diabetes,multiple).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(people).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,triggers(viruses,type_1_diabetes,humans)).
-evidence(stringent,virus_trigger,diabetes_mellitus,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
researching(genes,diabetes_mellitus).
narrowed_down_by(genes,beta_cell_insulin_mutation).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_genes,genetic_risk).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,monozygotic_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rate,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_risk(monozygotic_twins,type_1_diabetes,dizygotic_twins).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
greater_risk(siblings,type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_data,environmental_factor,type_2_diabetes,large).
indicates(twin_data,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,about,50,percent).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
inherited_risk(type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any_age) }.
proportion(type_1_diabetes_patient,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term(lada,type_1_diabetes,adults).
onset_speed(lada,slower).
compared_with_onset(lada,type_1_diabetes,children).
alias(lada,latent_autoimmune_diabetes).
applies_to(lada,adults).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
used_by(type_1_5_diabetes,some).
reason_for_term(type_1_5_diabetes,slower_onset).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_basis(adults_with_lada,age).
-misdiagnosis_basis(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,adults,higher_than_type_1_diabetes).
-sufficient_insulin_production(lada,healthy_blood_glucose).
% s69: Type 2 diabetes is characterized by insulin resistance, which may be combined with relatively reduced insulin secretion.
characterized_by(type_2_diabetes,insulin_resistance).
{ combined_with(insulin_resistance,reduced_insulin_secretion) }.
degree(reduced_insulin_secretion,relative).
% s70: The defective responsiveness of body tissues to insulin in type 2 diabetes is believed to involve the insulin receptor.
believed_to_involve(tissue_insulin_responsiveness,insulin_receptor).
responsiveness(body_tissues,insulin,defective).
occurs_in(tissue_insulin_responsiveness,type_2_diabetes).
% s71: However, the specific defects in the insulin receptor involved in the defective responsiveness of body tissues to insulin are not known.
-known(insulin_receptor_defects,tissue_insulin_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(known_defect_diabetes).
cause(known_defect_diabetes,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
{ includes_both(prediabetes,impaired_fasting_glucose,impaired_glucose_tolerance) }.
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ reversed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ reversed_by(prediabetes_progression,insulin_sensitizing_medication) }.
{ slowed_by(prediabetes_progression,glucose_reducing_medication) }.
{ reversed_by(prediabetes_progression,glucose_reducing_medication) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primary_cause(type_2_diabetes,lifestyle_factors).
primary_cause(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
defined_by(obesity,bmi(above,30,kg_per_m2)).
example_of(western_pattern_diet,poor_diet).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_share(excess_body_fat,type_2_diabetes,chinese_and_japanese_people,30,percent).
associated_share(excess_body_fat,type_2_diabetes,european_and_african_people,between,60,80,percent).
associated_share(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_share(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for_risk(dietary_fat_type,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fats,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice,diabetes_mellitus) }.
especially_in(excessive_white_rice,chinese_and_japanese_people).
% s83: Adverse childhood experiences, including abuse, neglect, and household difficulties, increase the likelihood of type 2 diabetes later in lif
increases_risk(adverse_childhood_experiences,type_2_diabetes,32,percent).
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
involves(gestational_diabetes,insulin_secretion,inadequate).
involves(gestational_diabetes,insulin_responsiveness,inadequate).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence(gestational_diabetes,pregnancies,between,2,10,percent).
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_testing(all_pregnant_women,gestational_diabetes,starting,between,24,28,weeks_gestation).
applies_to(recommended_testing,all_pregnant_women).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
because(diagnosed_in_late_pregnancy,insulin_antagonist_hormone_increase).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
proportion_after_pregnancy(women_with_gestational_diabetes,another_form_of_diabetes,between,5,10,percent).
form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -form_found(women_with_gestational_diabetes,type_2_diabetes).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision,careful).
duration_of_supervision(gestational_diabetes,throughout_pregnancy).
% s91: Management of gestational diabetes may include dietary changes, blood glucose monitoring, and in some cases, insulin may be required.
{ management_includes(gestational_diabetes,dietary_changes) }.
{ management_includes(gestational_diabetes,blood_glucose_monitoring) }.
{ management_includes(gestational_diabetes,insulin) }.
condition_for(insulin,some_cases).
% s92: Though gestational diabetes may be transient, untreated gestational diabetes can damage the health of the fetus or mother.
{ transient(gestational_diabetes) }.
{ damages_health(untreated_gestational_diabetes,fetus) }.
{ damages_health(untreated_gestational_diabetes,mother) }.
% s93: Risks to the baby from untreated gestational diabetes include macrosomia (high birth weight), congenital heart and central nervous system ab
risk_to_baby(untreated_gestational_diabetes,macrosomia).
risk_to_baby(untreated_gestational_diabetes,congenital_heart_abnormalities).
risk_to_baby(untreated_gestational_diabetes,central_nervous_system_abnormalities).
risk_to_baby(untreated_gestational_diabetes,skeletal_muscle_malformations).
definition(macrosomia,birth_weight,high).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(fetal_insulin,fetal_surfactant_production,increased) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_in(red_blood_cell_destruction,blood_bilirubin,high) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in_severe_cases(perinatal_death) }.
cause(poor_placental_perfusion,perinatal_death) :- not -cause(poor_placental_perfusion,perinatal_death).
cause(vascular_impairment,poor_placental_perfusion).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_associated_with_macrosomia).
{ performed(caesarean_section,macrosomia_injury_risk) }.
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ postpartum_screening_involves(dietary_interventions) }.
{ postpartum_screening_involves(lifestyle_interventions) }.
{ postpartum_screening_involves(drug_interventions) }.
risk_ratio(type_2_diabetes,gd_history_women,10,times).
history_of(gd_history_women,gestational_diabetes).
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
due_to(mody,single_gene_mutations).
proportion(mody_mutations,causes_insulin_production_defect,several).
alias(mody,maturity_onset_diabetes).
abbreviation_qualifier(mody,young).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,three_main_types).
share_of_cases(mody,diabetes_mellitus,between,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
due_to(mody,defective_gene).
varies(mody,age_at_presentation,by_gene_defect).
varies(mody,severity,by_gene_defect).
subtype_count(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controlled_without_insulin(mody) :- not -controlled_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
alias(malnutrition_related_diabetes_mellitus,type_5_diabetes).
involves(type_5_diabetes,insulin_production,decreased).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patient,ketonuria).
-develops(type_5_diabetes_patient,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
icd_10_entity(malnutrition_related_diabetes_mellitus,e12).
identified_in_year(icd_10,1992).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
occurred_when(deprecation,current_taxonomy_introduced).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
insulin_level(tissue_receptor_form,normal).
distinguishes_from(normal_insulin_level,type_2_diabetes).
frequency(tissue_receptor_form,very_uncommon).
proportion(diabetes_cases,receptor_insulin_nonresponse,some).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ leads_to(genetic_mutations,beta_cell_function_defects) }.
type_of_mutation(autosomal).
type_of_mutation(mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action) }.
proportion(diabetes_cases,genetically_determined_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ leads_to(extensive_pancreatic_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreatic_damage).
example_of(cystic_fibrosis,extensive_pancreatic_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolved_when_removed(excess_insulin_antagonistic_hormones) :- not -resolved_when_removed(excess_insulin_antagonistic_hormones).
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
definition(double_diabetes,type_1_insulin_resistant).
definition(double_diabetes,type_1_type_2_family).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
{ discovered_in_year(double_diabetes,1991) }.
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
termed_by(insulin_resistance_in_brain,type_3_diabetes,some_researchers).
caused_by(insulin_resistance_in_brain,alzheimers_disease).
rejected_by(type_3_diabetes,some).
reason_for_rejection(type_3_diabetes,type_3_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,age_related_insulin_resistance,lean_mice).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-used_in(type_3_diabetes,human_health_care).
-used_in(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone(insulin,glucose_uptake_regulation).
regulates_uptake(insulin,glucose,most_body_cells).
especially_regulates(insulin,liver).
especially_regulates(insulin,adipose_tissue).
especially_regulates(insulin,muscle).
-regulates_uptake_via_insulin(smooth_muscle).
acts_via(insulin,smooth_muscle,igf_1).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
central_role(insulin_deficiency,diabetes_mellitus).
central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because(central_role,insulin_regulates_glucose_uptake).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
definition(glycogenolysis,breakdown_of_glycogen).
storage_form(glycogen,glucose).
found_in(glycogen,liver).
definition(gluconeogenesis,glucose_from_noncarbohydrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
role(insulin,regulating_glucose_levels,critical).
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
occurs_after(rising_blood_glucose,eating) :- not -occurs_after(rising_blood_glucose,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_for(glucose_absorbed,fuel).
used_for(glucose_absorbed,conversion_to_other_molecules).
used_for(glucose_absorbed,storage).
ratio(body_cells,insulin_glucose_absorbers,2,3).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
results_in(lower_blood_glucose,decreased_insulin_release).
source_of(beta_cells,insulin_release).
results_in(lower_blood_glucose,glycogen_breakdown).
converts_to(glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controlled_by(glycogen_breakdown,glucagon).
proportion(glycogen_breakdown,controlled_by_glucagon,most).
type_of(glucagon,hormone).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
not_absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
not_absorbed_properly(glucose,body_cells) :- insulin_resistance(cells).
not_absorbed_properly(glucose,body_cells) :- insulin_defective.
not_stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
not_stored_appropriately(glucose,liver) :- insulin_resistance(cells).
not_stored_appropriately(glucose,liver) :- insulin_defective.
not_stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
not_stored_appropriately(glucose,muscles) :- insulin_resistance(cells).
not_stored_appropriately(glucose,muscles) :- insulin_defective.
requires(body_cells,glucose_absorption).
synonym(insulin_resistance,insulin_response,poor).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
effect(insufficient_insulin,blood_glucose,persistently_high).
effect(poorly_effective_insulin,blood_glucose,persistently_high).
effect(defective_insulin,blood_glucose,persistently_high).
effect(insufficient_insulin,protein_synthesis,poor).
effect(poorly_effective_insulin,protein_synthesis,poor).
effect(defective_insulin,protein_synthesis,poor).
effect(insufficient_insulin,metabolic_derangements,other).
effect(complete_insulin_deficiency,metabolic_acidosis,present).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all(kidneys,glucose) :- blood_glucose(too_much,long_time).
reached(kidneys,threshold_of_reabsorption) :- blood_glucose(too_much,long_time).
passed_out_through(extra_glucose,urine) :- blood_glucose(too_much,long_time).
name_of(glycosuria,glucose_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
results_in(glycosuria,polyuria).
results_in(glycosuria,increased_fluid_loss).
urine_production(increased,polyuria).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_osmotically(lost_blood_volume,body_cell_water).
replaced_osmotically(lost_blood_volume,body_compartment_water).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
name_of(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
leads_to(intracellular_glucose_deficiency,polyphagia).
name_of(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_criterion).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus,repeat_test,different_day) :- -present(unequivocal_high_blood_sugar).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_measurement,diabetes_mellitus).
preferable_because(fasting_glucose_measurement,ease_of_measurement).
duration(glucose_tolerance_test,2,hours).
-offers(glucose_tolerance_test,prognostic_advantage,fasting_test).
preferable_because(fasting_glucose_measurement,formal_gtt_time_commitment).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose(at_least,70,tenth_mmol_per_l),diabetes_mellitus).
diagnostic_for(fasting_glucose(at_least,126,mg_per_dl),diabetes_mellitus).
required_measurements(diabetes_mellitus,fasting_glucose,2).
basis(diagnostic_criterion,current_definition).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose(P) :- fasting_glucose(P,between,61,69,tenth_mmol_per_l).
impaired_fasting_glucose(P) :- fasting_glucose(P,between,110,125,mg_per_dl).
source(impaired_fasting_glucose_definition,who).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance(P) :- plasma_glucose_after_load(P,between,78,111,tenth_mmol_per_l,2,hours,75,g).
impaired_glucose_tolerance(P) :- plasma_glucose_after_load(P,between,140,200,mg_per_dl,2,hours,75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
uses_range(ada,impaired_fasting_glucose,between,56,69,tenth_mmol_per_l).
uses_range(ada,impaired_fasting_glucose,between,100,125,mg_per_dl).
since_year(ada_range,2003).
differs_slightly_from(ada_range,who_range).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,determining_cardiovascular_risk).
better_than(glycated_hemoglobin,fasting_glucose,all_cause_mortality).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known(specific_preventive_measure,type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor(islet_autoimmunity,type_1_diabetes) }.
{ strong_predictor(multiple_antibodies,type_1_diabetes) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
share_of_cases(type_2_diabetes,diabetes_mellitus,between,85,90,percent).
scope(type_2_diabetes_share,worldwide).
preventable(type_2_diabetes,normal_body_weight) :- not -preventable(type_2_diabetes,normal_body_weight).
preventable(type_2_diabetes,physical_activity) :- not -preventable(type_2_diabetes,physical_activity).
preventable(type_2_diabetes,healthy_diet) :- not -preventable(type_2_diabetes,healthy_diet).
delayable(type_2_diabetes,normal_body_weight) :- not -delayable(type_2_diabetes,normal_body_weight).
delayable(type_2_diabetes,physical_activity) :- not -delayable(type_2_diabetes,physical_activity).
delayable(type_2_diabetes,healthy_diet) :- not -delayable(type_2_diabetes,healthy_diet).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity(above,90,minutes,daily),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(whole_grain_rich_diet,diabetes_mellitus).
effective_for_prevention(fiber_rich_diet,diabetes_mellitus).
effective_for_prevention(good_fats,diabetes_mellitus).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ helps_prevent(limiting_sugary_beverages,diabetes_mellitus) }.
{ helps_prevent(eating_less_red_meat,diabetes_mellitus) }.
{ helps_prevent(eating_less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,tobacco_smoking_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,sedentary_lifestyle).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
relationship_similar(type_2_diabetes,modifiable_risk_factors,all_world_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
reflects(diabetes_determinants,globalization).
reflects(diabetes_determinants,urbanization).
reflects(diabetes_determinants,population_aging).
reflects(diabetes_determinants,health_policy_environment).
evidence_level(diabetes_determinants,reflect_social_change,growing).
% s154: Diabetes patients' comorbidities have a significant impact on medical expenses and related costs.
impact(diabetes_comorbidities,medical_expenses,significant).
impact(diabetes_comorbidities,related_costs,significant).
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
more_likely(diabetes_mellitus,infection).
more_likely(diabetes_mellitus,covid_19).
prevalence(covid_19,diabetes_mellitus,between,53,355,tenth_percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,adequate_glycemic_control).
critical_for(adequate_glycemic_control,managing_diabetes).
critical_for(adequate_glycemic_control,preventing_complications).
critical_for(adequate_glycemic_control,postponing_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
proportion_of_participants(type_1_diabetes_registry,autoimmune_disorders,27,percent).
participants(type_1_diabetes_registry,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence(celiac_disease,type_1_diabetes,between,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
concentrates_on(diabetes_management,blood_sugar_near_normal).
avoids(diabetes_management,low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
accomplished_with(near_normal_blood_sugar,dietary_changes) :- not -accomplished_with(near_normal_blood_sugar,dietary_changes).
accomplished_with(near_normal_blood_sugar,exercise) :- not -accomplished_with(near_normal_blood_sugar,exercise).
accomplished_with(near_normal_blood_sugar,weight_loss) :- not -accomplished_with(near_normal_blood_sugar,weight_loss).
accomplished_with(near_normal_blood_sugar,appropriate_medications) :- not -accomplished_with(near_normal_blood_sugar,appropriate_medications).
example_of(insulin,appropriate_medications).
example_of(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(learning_about_diabetes).
important(active_participation_in_treatment).
frequency(complications,well_managed_blood_sugar,less_common).
severity(complications,well_managed_blood_sugar,less_severe).
important_because(learning_about_diabetes,fewer_complications).
condition(fewer_complications,well_managed_glucose).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
goal(diabetes_treatment,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems,accelerating_diabetes_effects).
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates_effects(smoking,diabetes_mellitus) }.
{ accelerates_effects(hypertension,diabetes_mellitus) }.
{ accelerates_effects(metabolic_syndrome,diabetes_mellitus) }.
{ accelerates_effects(obesity,diabetes_mellitus) }.
{ accelerates_effects(lack_of_regular_exercise,diabetes_mellitus) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
widely_used(specialized_footwear).
used_to(specialized_footwear,relieve_foot_pressure).
used_to(specialized_footwear,reduce_foot_ulcer_risk).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
poorly_explored(efficacy,type_2_diabetes_self_management,severe_mental_illness).
insufficient_evidence(type_2_diabetes_self_management,similar_results,severe_mental_illness).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(diabetes_education,short_term_glucose_controlled).
goal(diabetes_education,long_term_glucose_controlled).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ results_in(weight_loss,partial_remission) }.
{ prevents(weight_loss,prediabetes_progression) }.
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_mellitus).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_mellitus) :- not -recommended(mediterranean_diet,diabetes_mellitus).
recommended(low_carbohydrate_diet,diabetes_mellitus) :- not -recommended(low_carbohydrate_diet,diabetes_mellitus).
recommended(dash_diet,diabetes_mellitus) :- not -recommended(dash_diet,diabetes_mellitus).
-supports(evidence,single_dietary_pattern).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
demonstrated_most_evidence(ada,reduced_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes) :- cannot_meet_glycemic_targets(type_2_diabetes).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes) :- cannot_meet_glycemic_targets(type_2_diabetes).
viable_approach(low_carbohydrate_diet,type_2_diabetes) :- reducing_antiglycemic_medications(priority).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes) :- reducing_antiglycemic_medications(priority).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,type_2_diabetes) :- overweight(type_2_diabetes_patient).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review_2020,non_nutritive_sweeteners,sugar).
compared(cochrane_review_2020,non_nutritive_sweeteners,placebo).
compared(cochrane_review_2020,non_nutritive_sweeteners,tagatose).
type_of(tagatose,nutritive_low_calorie_sweetener).
clarity(cochrane_review_2020,hba1c_effect,unclear).
clarity(cochrane_review_2020,body_weight_effect,unclear).
clarity(cochrane_review_2020,adverse_events_effect,unclear).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
certainty(cochrane_review_2020_studies,very_low).
proportion(cochrane_review_2020_studies,very_low_certainty,most).
-reported(cochrane_review_2020_studies,diabetes_complications).
-reported(cochrane_review_2020_studies,all_cause_mortality).
-reported(cochrane_review_2020_studies,socioeconomic_effects).
-reported(cochrane_review_2020_studies,quality_of_life).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,pediatric_diabetes).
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
increased_risk(children_with_type_2_diabetes,complications).
complication(insulin_resistance,children_with_type_2_diabetes).
complication(hyperglycemia,children_with_type_2_diabetes).
complication(polyuria,children_with_type_2_diabetes).
complication(ketosis,children_with_type_2_diabetes).
complication(dehydration,children_with_type_2_diabetes).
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
diagnostic_criterion(type_2_diabetes,children,fasting_glucose(above,126,mg_per_dl)).
condition(fasting_glucose_criterion,overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates(fasting_blood_insulin,type_1_diabetes,type_2_diabetes) }.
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
used_at(metformin,diagnosis).
% s189: Insulin is used for children with a blood glucose of more than 250 mg per dl and a HbA1C greater than 8.5%.
used_for(insulin,children) :- blood_glucose(children,above,250,mg_per_dl); hba1c(children,above,85,tenth_percent).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
commitment(diabetes_management_children,continuous).
purpose(diabetes_management_children,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(children_diabetes_team,pediatric_endocrinologist) }.
{ team_member(children_diabetes_team,diabetes_specialist_nurse) }.
{ team_member(children_diabetes_team,registered_dietitian) }.
{ team_member(children_diabetes_team,psychologist) }.
{ team_member(children_diabetes_team,social_worker) }.
{ team_member(children_diabetes_team,child_life_specialist) }.
{ team_member(children_diabetes_team,pediatric_diabetes_physician) }.
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
goal(health_care_team,empower(child,informed_decisions)).
goal(child_family,empower(child,informed_decisions)).
purpose(informed_decisions,health_promoting_lifestyle_choices).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowering_blood_sugar,most).
used_to(diabetes_medication,treat_diabetes_mellitus).
mechanism_varies(diabetes_medication,lowering_blood_sugar,different).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
consensus(tight_glucose_control,fewer_complications,broad).
fewer_complications(people_with_diabetes,tight_glucose_control).
example_complication(kidney_problems,diabetes_mellitus).
example_complication(eye_problems,diabetes_mellitus).
definition(tight_glucose_control,keeping_glucose_in_range).
within_range(blood_glucose,normal_range).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,people_with_diabetes).
debate(tight_glucose_control,cost_effective,people_with_diabetes).
life_stage(people_with_diabetes,later_in_life).
{ risk(hypoglycemia,older_diabetes_patients,more_significant) }.
life_stage(older_diabetes_patients,later_in_life).
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires_treatment(type_1_diabetes,insulin).
ideally(type_1_diabetes,basal_bolus_regimen).
closely_matches(basal_bolus_regimen,normal_insulin_release).
component(basal_bolus_regimen,long_acting_insulin,basal_rate).
component(basal_bolus_regimen,short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treats(oral_medication,type_2_diabetes) :- not -treats(oral_medication,type_2_diabetes).
example_of(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
treats(insulin,type_2_diabetes_patient_advanced).
treats(glp_1_agonist,type_2_diabetes_patient_advanced).
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
decreases(metformin,mortality).
evidence_level(metformin_decreases_mortality,good).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,liver_glucose_production).
increases(metformin,glucose_storage).
location(glucose_storage,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
mainly(other_drug_groups,oral_medication).
proportion(other_drug_groups,decrease_blood_sugar,several).
{ decreases(other_drug_groups,blood_sugar,type_2_diabetes) }.
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
includes(other_drug_groups,sulfonylurea).
includes(other_drug_groups,acarbose).
includes(other_drug_groups,sitagliptin).
includes(other_drug_groups,thiazolidinedione).
includes(other_drug_groups,sglt2_inhibitor).
increases(sulfonylurea,insulin_release).
decreases(acarbose,sugar_absorption_from_intestine).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example_of(glp_1,incretin).
example_of(gip,incretin).
increases(thiazolidinedione,insulin_sensitivity).
increases(sglt2_inhibitor,urinary_glucose_excretion).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses(insulin,type_2_diabetes); not -added_initially(long_acting_insulin,type_2_diabetes).
continues(oral_medication,type_2_diabetes) :- uses(insulin,type_2_diabetes).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
{ treats(insulin,severe_type_2_diabetes) }.
proportion(type_2_diabetes_cases,severe_treated_with_insulin,some).
increased_gradually(insulin,until_glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
complication(cardiovascular_disease,diabetes_mellitus).
severity(cardiovascular_disease,serious).
recommends_target(international_guidelines,people_with_diabetes,blood_pressure(below,140,90,mmhg)).
proportion(international_guidelines,recommend_bp_target,many).
recommends_target(international_guidelines,blood_pressure(below,140,90,mmhg),people_with_diabetes).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence_amount(lower_blood_pressure_targets,people_with_diabetes,limited).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review_2016,potential_harm,blood_pressure_target(below,140,mmhg)).
identified_in_year(systematic_review_2016,2016).
found(systematic_review_2019,no_additional_benefit,blood_pressure_target(between,130,140,mmhg)).
identified_in_year(systematic_review_2019,2019).
increased_risk(adverse_events,blood_pressure_target(between,130,140,mmhg)).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada_2015,renin_angiotensin_inhibitor,people_with_diabetes_albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
used_to(renin_angiotensin_inhibitor,reduce_progression).
reduces_risk_of(renin_angiotensin_inhibitor,end_stage_renal_disease).
reduces_risk_of(renin_angiotensin_inhibitor,cardiovascular_events).
reduces_risk_of(renin_angiotensin_inhibitor,death).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
superior(aceis,arbs,preventing_cardiovascular_disease).
superior(aceis,aliskiren,preventing_cardiovascular_disease).
evidence_amount(superior_to(aceis,arbs),preventing_cardiovascular_disease,some).
evidence_amount(superior_to(aceis,aliskiren),preventing_cardiovascular_disease,some).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
found(recent_review,similar_effects,aceis_arbs).
similar_effects(aceis,arbs,major_cardiovascular_outcomes).
similar_effects(aceis,arbs,major_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-additional_benefit(aceis_arbs_combination,people_with_diabetes).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,prevent_cardiovascular_disease).
used_to(aspirin,prevent_cardiovascular_disease).
applies_to(aspirin,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,people_high_cardiovascular_risk).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada_2015,low_dose_aspirin,adults_with_diabetes).
condition(low_dose_aspirin,cardiovascular_risk,intermediate).
risk(cardiovascular_disease,10,years,between,5,10,percent).
evidence_basis(ada_2015_aspirin,expert_consensus).
evidence_basis(ada_2015_aspirin,clinical_experience).
appropriateness(low_dose_aspirin,reasonable).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_to(nice,england).
applies_to(nice,wales).
applies_to(nice_aspirin_recommendation,type_1_diabetes).
applies_to(nice_aspirin_recommendation,type_2_diabetes).
recommends_against(nice,aspirin,diabetes_without_cvd).
-confirmed(diabetes_without_cvd,cardiovascular_disease).
group_includes(diabetes_without_cvd,type_1_diabetes).
group_includes(diabetes_without_cvd,type_2_diabetes).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
requires_little_or_no_medication(weight_loss_surgery_patients).
decreases(weight_loss_surgery,long_term_mortality).
proportion(obese_type_2_patients,maintain_normal_glucose,many).
follows(maintain_normal_glucose,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
risk(short_term_mortality,weight_loss_surgery,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs,surgery_appropriate).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_consider(weight_loss_surgery,uncontrolled_patients).
unable_to_control(uncontrolled_patients,weight).
unable_to_control(uncontrolled_patients,blood_sugar).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_diabetes_severe_complications) }.
includes(severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(predisposes(diabetic_peripheral_neuropathy,peripheral_nerves_to_compression)).
location(compression,anatomical_narrowing_sites).
theory(proportion(dpn_symptoms,attributable_to_nerve_compression,majority)).
treatable(nerve_compression).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,pain_score,lower).
associated_with(multiple_nerve_decompression,two_point_discrimination,higher).
associated_with(multiple_nerve_decompression,ulceration_rate,lower).
associated_with(lower_extremity_decompression,falls,fewer).
associated_with(multiple_nerve_decompression,amputations,fewer).
measure_of(two_point_discrimination,sensory_improvement).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ care_location(diabetes_care,outside_hospitals) } :- health_system(country,general_practitioner_system).
example_of(united_kingdom,general_practitioner_system_country).
used_only_in(hospital_specialist_care,complications).
used_only_in(hospital_specialist_care,difficult_blood_sugar_control).
used_only_in(hospital_specialist_care,research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,diabetes_care,team_approach).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
improves(social_prescribing,blood_sugar_control,type_2_diabetes,slight).
evidence_exists(social_prescribing,blood_sugar_control).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
includes(technology_education_programs,computer_based_self_management).
target_group(technology_education_programs,adults_with_type_2_diabetes).
used_to(tailored_responses,facilitate_self_management).
used_to(computer_based_self_management,collect_data).
purpose(collect_data,tailored_responses).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
-evidence(computer_based_self_management,effect,cholesterol).
-evidence(computer_based_self_management,effect,blood_pressure).
-evidence(computer_based_self_management,effect,behavioral_change).
-evidence(computer_based_self_management,effect,depression).
-evidence(computer_based_self_management,effect,weight).
-evidence(computer_based_self_management,effect,biological_outcomes).
-evidence(computer_based_self_management,effect,cognitive_outcomes).
-evidence(computer_based_self_management,effect,emotional_outcomes).
example_of(physical_activity,behavioral_change).
example_of(diet,behavioral_change).
-evidence(computer_based_self_management,effect,quality_of_life).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
cases(diabetes_mellitus,worldwide,382,million,2013).
cases(diabetes_mellitus,worldwide,108,million,1980).
higher_than(cases_2013,cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,88,tenth_percent).
prevalence(diabetes_mellitus,adults_1980,47,tenth_percent).
adjusted_for(prevalence,age_structure).
higher_than(prevalence_2013,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
roughly_equal(diabetes_rate,women,men).
proportion(populations,male_excess_in_diabetes,many).
context(male_excess,high_type_2_incidence).
{ cause(sex_differences_insulin_sensitivity,male_excess) }.
{ cause(obesity_consequences,male_excess) }.
{ cause(regional_body_fat_deposition,male_excess) }.
{ cause(high_blood_pressure,male_excess) }.
{ cause(tobacco_smoking,male_excess) }.
{ cause(alcohol_intake,male_excess) }.
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,deaths(diabetes_mellitus,15,tenth_million,2012)).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
complication(kidney_failure,diabetes_mellitus).
lead_to(complications,premature_death) :- not -lead_to(complications,premature_death).
listed_as_underlying_cause(complications,death_certificates) :- not -listed_as_underlying_cause(complications,death_certificates).
-listed_as_underlying_cause(diabetes_mellitus,death_certificates_complication_cases).
deaths_attributable(high_blood_glucose,22,tenth_million,worldwide).
deaths_attributable(diabetes_complications,22,tenth_million,worldwide).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,deaths(diabetes_mellitus,40,tenth_million,2017)).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,developed_countries) :- not -more_common(diabetes_mellitus,developed_countries).
more_common(type_2_diabetes,developed_countries) :- not -more_common(type_2_diabetes,developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_rate,lmic_countries).
deaths_share(diabetic_deaths,lmic_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
expected_fastest_increase(diabetes_prevalence,asia).
expected_fastest_increase(diabetes_prevalence,africa).
proportion(people_with_diabetes_2030,live_in_asia_africa,most).
{ live_in(people_with_diabetes_2030,asia_africa) }.
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows_trend(diabetes_increase_developing_countries,urbanization).
follows_trend(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,physically_undemanding_work).
includes(lifestyle_changes,nutrition_transition).
high_in(energy_dense_foods,sugar) :- not -high_in(energy_dense_foods,sugar).
high_in(energy_dense_foods,saturated_fat) :- not -high_in(energy_dense_foods,saturated_fat).
alias(western_style_diet,nutrition_transition_diet).
marked_by(nutrition_transition,energy_dense_food_intake,increased).
marked_by(nutrition_transition,nutrient_poor_food_intake,increased).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases,global,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
as_of_year(prevalence_prediabetes,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
date(egyptian_manuscript,1500,bce).
mentions(egyptian_manuscript,polyuria_phrase).
description(polyuria_phrase,excessive_urine_emptying).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
recommended_for(drink_recommendation,excessive_urine_emptying).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used_term(apollonius_of_memphis,diabetes_mellitus,230,bce).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
observed_cases(galen,diabetes_mellitus,2).
observed_cases(galen,2,cases_in_career).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ cause(diet_lifestyle,rarity_in_rome) }.
{ cause(late_stage_symptoms,rarity_in_rome) }.
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_of_the_urine).
alias(diarrhea_urinosa,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified_by(indian_physicians,diabetes_mellitus).
date(indian_physicians_identification,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
expected(liquor,saltish_more_than_sweet).
hypothesis(author,salt_combination_dissolves_blood).
difficult_to_demonstrate(sweet_urine_cause).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
reply(author,urine_lacks_salt_taste).
reason(urine_lacks_salt_taste,united_different_salts).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
rebated_or_lost(sharpness,salts,acid) :- mingled(salts,acid); salt_kind(salts,different).
salt_kind(fixed_salt,fixed).
salt_kind(volatile_salt,volatile).
-salty(urine,diabetes_mellitus).
evident_from(chemists,experiments).
mingled_with(different_salts,acid).
effect(sharpness,different_salts,rebated).
effect(sharpness,acid,rebated).
reason(no_wonder,sharpness_rebated).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_mellitus,wonderful).
similar_taste(urine,sugar).
similar_taste(urine,honey).
difficulty(cause_of_urine_sweetness,hard_to_explain).
stated_by(thomas_willis,1684).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_detailed_work(aretaeus_of_cappadocia,diabetes_mellitus).
lived_in(aretaeus_of_cappadocia,second_century_ce).
{ lived_in(aretaeus_of_cappadocia,third_century_ce) }.
% s259: Aretaeus of Cappadocia described the symptoms and the course of diabetes, which he attributed to moisture and coldness, reflecting his belie
described(aretaeus_of_cappadocia,symptoms,diabetes_mellitus).
described(aretaeus_of_cappadocia,course,diabetes_mellitus).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,moisture).
attributed_to(aretaeus_of_cappadocia,diabetes_mellitus,coldness).
reflects_belief(attribution,aretaeus_of_cappadocia,pneumatic_school).
% s260: Aretaeus of Cappadocia hypothesized a correlation between diabetes and other diseases, and he discussed differential diagnosis from a snakeb
hypothesized_correlation(aretaeus_of_cappadocia,diabetes_mellitus,other_diseases).
discussed_differential_diagnosis(aretaeus_of_cappadocia,diabetes_mellitus,snakebite).
provokes(snakebite,excessive_thirst).
% s261: His work remained unknown in the West until 1552, when the first Latin edition was published in Venice.
unknown_in(work_of_aretaeus,west,until_year,1552).
published(first_latin_edition,work_of_aretaeus,venice,1552).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_conditions(sushruta,diabetes_type,first_time).
identified_separate_conditions(charaka,diabetes_type,first_time).
nationality(sushruta,indian).
nationality(charaka,indian).
occupation(sushruta,physician).
occupation(charaka,physician).
period(identification,between,400,500,ce).
associated_with(first_diabetes_type,youth).
associated_with(second_diabetes_type,overweight).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before_early_20th_century).
isolated_and_purified(frederick_banting,insulin,1921).
isolated_and_purified(charles_best,insulin,1921).
isolated_and_purified(frederick_banting,insulin,1922).
isolated_and_purified(charles_best,insulin,1922).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,development_of_nph).
developed_in_decade(nph,1940).
long_acting(nph,insulin).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
etymology(diabetes,latin_diabetes).
etymology(latin_diabetes,ancient_greek_diabetes).
literal_meaning(ancient_greek_diabetes,passer_through).
literal_meaning(ancient_greek_diabetes,siphon).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,disease_name).
intended_meaning(diabetes,excessive_discharge_of_urine).
flourished_in(aretaeus_of_cappadocia,second_century_ce).
nationality(aretaeus_of_cappadocia,ancient_greek).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
etymology(diabetes,greek_diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in_english(diabetes,diabete).
recorded_in_year(diabete,1425).
source_type(diabete,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
etymology(mellitus,classical_latin_mellitus).
meaning(mellitus,sweetened_with_honey).
meaning(mellitus,honey_sweet).
root_of(mel,mellitus).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffix(mellitus,itus).
suffix_type(itus,adjective_forming).
similar_to(itus,english_ish).
similar_to(itus,english_al).
similar_to(itus,english_ite).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes,1675).
designation(mellitus_added,diabetes_mellitus).
noticed(thomas_willis,urine_taste,honey_sweet).
taste(urine,diabetes_mellitus,honey_sweet).
name_for(glycosuria,honey_sweet_urine).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
taste(urine,diabetes_insipidus,tasteless).
noticed_before(urine_taste,ancient_greeks).
noticed_before(urine_taste,chinese).
noticed_before(urine_taste,egyptians).
noticed_before(urine_taste,indians).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
purpose(international_efforts,improve_care_diabetes_mellitus).
declared_in_year(st_vincent_declaration,1989).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_care,quality_of_life).
important(improving_care,life_expectancy).
important(improving_care,economic_reasons).
major_drain(diabetes_expenses,health_resources).
major_drain(diabetes_expenses,productivity_resources).
affects(diabetes_expenses,healthcare_systems).
affects(diabetes_expenses,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(country,national_diabetes_programmes).
proportion(country,established_national_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
purpose(national_diabetes_programmes,improve_treatment_diabetes_mellitus).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
definition(diabetes_stigma,negative_attitudes).
definition(diabetes_stigma,judgment).
definition(diabetes_stigma,discrimination).
definition(diabetes_stigma,prejudice).
directed_at(diabetes_stigma,people_with_diabetes).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
stems_from(diabetes_stigma,poor_lifestyle_idea) :- not -stems_from(diabetes_stigma,poor_lifestyle_idea).
belief(diabetes_stigma,type_2_diabetes,poor_lifestyle).
belief(diabetes_stigma,type_2_diabetes,unhealthy_food_choices).
-considered(diabetes_stigma,genetics).
-considered(diabetes_stigma,social_determinants_of_health).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing).
% s278: Diabetes stigma is also seen internally, as people with diabetes can also have negative beliefs about themselves.
seen_internally(diabetes_stigma,people_with_diabetes).
negative_beliefs(people_with_diabetes,themselves).
% s279: Often these cases of diabetes self-stigma are associated with higher diabetes-specific distress, lower self-efficacy, higher rates of depres
associated_with(diabetes_self_stigma,distress,higher) :- not -associated_with(diabetes_self_stigma,distress,higher).
associated_with(diabetes_self_stigma,self_efficacy,lower) :- not -associated_with(diabetes_self_stigma,self_efficacy,lower).
associated_with(diabetes_self_stigma,depression_rate,higher) :- not -associated_with(diabetes_self_stigma,depression_rate,higher).
associated_with(diabetes_self_stigma,provider_patient_interaction,poorer) :- not -associated_with(diabetes_self_stigma,provider_patient_interaction,poorer).
% s280: Diabetes burden and access to care vary widely between and within countries.
varies(diabetes_burden,between_countries,widely).
varies(diabetes_burden,within_countries,widely).
varies(access_to_care,between_countries,widely).
varies(access_to_care,within_countries,widely).
% s281: Between 1990 and 2022, diabetes prevalence rose faster in low and middle income countries than in high-income countries.
period(prevalence_rise,between,1990,2022,year).
faster_rise(diabetes_prevalence,low_middle_income_countries,high_income_countries).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion(adults_with_diabetes,not_taking_medication,majority).
age(adults_with_diabetes,at_least,30,years).
year_of_data(not_taking_medication,2022).
lowest_treatment_coverage(low_middle_income_countries).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
pooled_analysis(studies,1108).
estimated(treatment_increase,insufficient,most_countries).
more_so(treatment_increase,insufficient,low_middle_income_countries).
coverage_gap(low_middle_income_countries,high_income_countries,women,56,percentage_points,1990).
coverage_gap(low_middle_income_countries,high_income_countries,men,43,percentage_points,1990).
coverage_gap(low_middle_income_countries,high_income_countries,women,78,percentage_points,2022).
coverage_gap(low_middle_income_countries,high_income_countries,men,71,percentage_points,2022).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,2021).
availability(essential_diabetes_medicines,global_facilities,about,80,percent).
availability(essential_diabetes_medicines,low_income_facilities,about,50,percent).
availability(essential_diabetes_medicines,lower_middle_income_facilities,about,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults,252,million,2024).
age(unaware_adults,between,20,79,years).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_development(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_development(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
study_population(british_pakistani).
study_population(british_bangladeshi).
diagnosed_earlier(high_genetic_risk_group,type_2_diabetes,8,years).
bmi_lower(high_genetic_risk_group,3,kg_per_m2).
genetic_risk(high_genetic_risk_group,insulin_deficiency,high).
genetic_risk(high_genetic_risk_group,unfavourable_fat_distribution,high).
compared_with(high_genetic_risk_group,low_genetic_risk_group).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
disparity_documented(diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_period(australia,between,2018,2019,year).
higher_rate(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,diabetes,28,tenths).
likelihood_ratio(first_nations_adults,non_indigenous_adults,high_blood_sugar,28,tenths).
prevalence(first_nations_adults,diabetes,17,percent).
prevalence(first_nations_adults,high_blood_sugar,17,percent).
prevalence(non_indigenous_adults,diabetes,61,tenth_percent).
prevalence(non_indigenous_adults,high_blood_sugar,61,tenth_percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,higher_risk).
proportion(settings,socioeconomic_association,many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,studies,23).
associated_with(lower_education,higher_incidence_type_2_diabetes).
associated_with(lower_occupation,higher_incidence_type_2_diabetes).
associated_with(lower_income,higher_incidence_type_2_diabetes).
relative_risk(socioeconomic_disadvantage,type_2_diabetes,between,13,14,tenths).
data_limited(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
consistency(socioeconomic_disadvantage_type_2_diabetes,elsewhere,less).
{ associated_with(lower_education,higher_prevalence_type_2_diabetes) }.
study_setting(systematic_review,china).
clarity(income_results,unclear).
clarity(occupation_results,unclear).
noted_by(authors,opposite_pattern).
found_in(opposite_pattern,rapidly_developing_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_and_women).
differs(diabetes_patterns,regions).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,diabetes_mellitus,139,tenth_percent).
prevalence(men,diabetes_mellitus,143,tenth_percent).
similar(prevalence_women,prevalence_men).
year_of_data(prevalence,2022).
higher_prevalence_in(men,high_income_western_countries).
higher_prevalence_in(women,sub_saharan_africa).
higher_prevalence_in(women,latin_america_caribbean).
higher_coverage_in(women,high_income_western_countries).
higher_coverage_in(women,latin_america_caribbean).
higher_coverage_in(men,sub_saharan_africa).
proportion(regions,sex_differences,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
review_year(2023).
diagnosed_younger(men,type_2_diabetes) :- not -diagnosed_younger(men,type_2_diabetes).
diagnosed_at_lower_bmi(men,type_2_diabetes) :- not -diagnosed_at_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease_and_death).
higher_absolute_cardiovascular_mortality(men).
less_likely(women_with_type_2_diabetes,guideline_recommended_risk_reduction).
particularly(younger_women,less_likely_risk_reduction).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(racial_ethnic_minorities,diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,white_americans,diabetes_mellitus).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_bmi(asians,diabetes_mellitus).
caused_by(lower_bmi_development,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_americans).
ratio(undiagnosed_cases_asian_americans,cases,1,3).
ratio(undiagnosed_cases_nation,cases,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(unemployed,neuropathic_symptoms_group,no_symptoms_group,2,times).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
higher_than(er_visit_rate,lowest_income_communities,highest_income_communities).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_of_er_visits(uninsured,94,tenth_percent,2010).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_mental_health_issues(women,diabetes_mellitus).
example_of(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(housebound,women,men,3,times).
caused_by(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seeks_more_help(women_with_diabetes,medical_help).
receives_less_help(women_with_diabetes,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced_term(type_1_diabetes,childhood_onset_diabetes).
replaced_term(type_1_diabetes,juvenile_onset_diabetes).
replaced_term(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced_term(type_2_diabetes,adult_onset_diabetes).
replaced_term(type_2_diabetes,obesity_related_diabetes).
replaced_term(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(other_diabetes_types).
% s314: Diabetes mellitus is also occasionally known as "sugar diabetes" to differentiate diabetes mellitus from diabetes insipidus.
{ name_for(diabetes_mellitus,sugar_diabetes) }.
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
caused_by(no_diabetes_in_birds,high_tolerance).
% s318: There is some indication that amphibians have the ability to develop diabetes.
{ develops(amphibians,diabetes_mellitus) }.
% s319: In animals, diabetes is most commonly encountered in dogs and cats.
encountered_in(diabetes_mellitus,dogs) :- not -encountered_in(diabetes_mellitus,dogs).
encountered_in(diabetes_mellitus,cats) :- not -encountered_in(diabetes_mellitus,cats).
% s320: Middle-aged animals are most commonly affected by diabetes.
affected_by(middle_aged_animals,diabetes_mellitus) :- not -affected_by(middle_aged_animals,diabetes_mellitus).
most_commonly_affected(diabetes_mellitus,middle_aged_animals).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
{ more_prone(male_cats,female_cats,diabetes_mellitus) }.
reported_by(more_prone(male_cats,female_cats,diabetes_mellitus),some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(all_dog_breeds,diabetes_mellitus) }.
{ affected_by(all_cat_breeds,diabetes_mellitus) }.
particularly_likely(miniature_poodle,diabetes_mellitus).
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
{ symptom_relates_to(diabetes_mellitus,fluid_loss) }.
{ symptom_relates_to(diabetes_mellitus,polyuria) }.
{ course(diabetes_mellitus,insidious) }.
% s327: Diabetic animals are more prone to infections.
more_prone(diabetic_animals,infections).
% s328: The long-term complications of diabetes recognized in humans are much rarer in animals.
complication_frequency(long_term_complications,animals,much_rarer).
compared_with(long_term_complications,humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar(treatment_principles,animals,humans).
part_of(weight_loss,treatment_principles).
part_of(oral_antidiabetics,treatment_principles).
part_of(subcutaneous_insulin,treatment_principles).
similar(emergency_management,animals,humans).
example_of(ketoacidosis,emergency_management).
