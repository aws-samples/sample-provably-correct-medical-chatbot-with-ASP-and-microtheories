% s0: Diabetes mellitus, commonly known as diabetes, is a group of common endocrine diseases characterized by sustained high blood sugar levels.
is_a(diabetes_mellitus,endocrine_disease).
known_as(diabetes_mellitus,diabetes).
proportion(endocrine_disease,diabetes_mellitus,group).
known_as(diabetes_mellitus,diabetes) :- not -known_as(diabetes_mellitus,diabetes).
characterized_by(diabetes_mellitus,blood_sugar,sustained_high).
% s1: Diabetes tends to progress in severity, and is due to either a reduced production of the hormone insulin by the pancreas or unresponsiveness
progresses(diabetes_mellitus,severity) :- not -progresses(diabetes_mellitus,severity).
caused_by(diabetes_mellitus,insulin_production,reduced).
released_by(insulin,pancreas).
is_a(insulin,hormone).
caused_by(diabetes_mellitus,cell_response_to_insulin,unresponsive).
% s2: Classic symptoms of diabetes include the three Ps: polydipsia (excessive thirst), polyuria (excessive urination), and polyphagia (excessive 
symptom(polydipsia,diabetes_mellitus).
symptom(polyuria,diabetes_mellitus).
symptom(polyphagia,diabetes_mellitus).
common_symptom(polydipsia,diabetes_mellitus).
common_symptom(polyuria,diabetes_mellitus).
common_symptom(polyphagia,diabetes_mellitus).
common_symptom(weight_loss,diabetes_mellitus).
common_symptom(blurred_vision,diabetes_mellitus).
thirst(polydipsia,excessive).
urination(polyuria,excessive).
hunger(polyphagia,excessive).
% s3: If left untreated, diabetes can lead to many health complications, including disorders of the cardiovascular system, eye, kidney, and nerves
{ complication(cardiovascular_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(eye_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(kidney_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
{ complication(nerve_disorder,diabetes_mellitus) } :- untreated(diabetes_mellitus).
proportion(diabetes_mellitus,health_complications,many).
% s4: The major types of diabetes are type 1 and type 2.
major_type(type_1_diabetes,diabetes_mellitus).
major_type(type_2_diabetes,diabetes_mellitus).
% s5: The most common type of diabetes is type 2.
most_common_type(type_2_diabetes,diabetes_mellitus).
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
timing(resolves_after,gestational_diabetes,shortly).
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
remains_in(glucose,bloodstream) :- insulin_resistance.
-absorbed_by(glucose,cells) :- insulin_resistance.
% s11: Additionally, diabetes can result from other specific causes, such as genetic conditions (monogenic diabetes syndromes like neonatal diabete
{ cause(diabetes_mellitus,genetic_condition) }.
example_of(monogenic_diabetes_syndrome,genetic_condition).
example_of(neonatal_diabetes,monogenic_diabetes_syndrome).
example_of(mody,monogenic_diabetes_syndrome).
{ cause(diabetes_mellitus,pancreatic_disease) }.
example_of(pancreatitis,pancreatic_disease).
{ cause(diabetes_mellitus,certain_medication) }.
{ cause(diabetes_mellitus,certain_chemical) }.
example_of(glucocorticoid,certain_medication).
used_after(certain_medication,organ_transplantation).
% s12: The number of people worldwide diagnosed as living with diabetes has increased sharply in recent decades, from 200 million in 1990 to 828 mi
diagnosed_people(worldwide,diabetes_mellitus,200,million,1990).
diagnosed_people(worldwide,diabetes_mellitus,828,million,2024).
trend(diagnosed_people,diabetes_mellitus,increased_sharply).
% s13: Diabetes accounts for some two million deaths each year, and more than half of those affected by diabetes are unaware of their condition.
deaths_per_year(diabetes_mellitus,2000000).
proportion(diabetes_patients,unaware_of_condition,majority).
proportion_at_least(diabetes_patients,unaware_of_condition,above,50,percent).
% s14: Diabetes affects one in seven of the adult human population, with type 2 diabetes accounting for more than 95% of cases.
ratio(diabetes_mellitus,adults,1,7).
proportion_of_cases(type_2_diabetes,diabetes_mellitus,above,95,percent).
% s15: The numbers of people worldwide diagnosed as living with diabetes have already risen beyond earlier projections of 783 million adults by 204
higher_than(diagnosed_people_current,projection_2045).
projection(diabetes_mellitus,adults,783,million,2045).
% s16: The prevalence of diabetes continues to increase, most dramatically in low-middle income nations, where diabetes is now the seventh leading 
trend(prevalence,diabetes_mellitus,increasing).
increase_degree(prevalence,low_middle_income_nations,most_dramatic).
leading_cause_of_death(diabetes_mellitus,low_middle_income_nations,7).
% s17: Diabetes rates are similar in women and men.
similar(diabetes_rate,women,men).
% s18: The global expenditure on diabetes-related healthcare is an estimated US$760 billion a year.
expenditure(diabetes_healthcare,global,760,billion_usd,yearly).
estimated(expenditure,diabetes_healthcare).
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
cause(genital_itchiness,candida_infection).
non_specific(fatigue,diabetes_mellitus).
% s21: About half of individuals affected by diabetes may also be asymptomatic.
proportion(diabetes_patients,asymptomatic,half).
{ asymptomatic(diabetes_patients) }.
% s22: Type 1 diabetes presents abruptly following a pre-clinical phase, while type 2 diabetes has a more insidious onset; patients may remain asym
onset(type_1_diabetes,abrupt).
follows(type_1_diabetes_onset,preclinical_phase).
onset(type_2_diabetes,insidious).
{ asymptomatic_for(type_2_diabetes_patient,many,years) }.
% s23: Diabetic ketoacidosis is a medical emergency that occurs most commonly in type 1 diabetes, but may also occur in type 2 diabetes if type 2 d
is_a(diabetic_ketoacidosis,medical_emergency).
occurs_in(diabetic_ketoacidosis,type_1_diabetes) :- not -occurs_in(diabetic_ketoacidosis,type_1_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- longstanding(type_2_diabetes).
{ occurs_in(diabetic_ketoacidosis,type_2_diabetes) } :- dysfunction(beta_cell,significant).
% s24: Excessive production of ketone bodies in diabetic ketoacidosis leads to signs and symptoms including nausea, vomiting, abdominal pain, the s
production(ketone_body,excessive) :- present(diabetic_ketoacidosis).
causes(ketone_body_excess,nausea).
causes(ketone_body_excess,vomiting).
causes(ketone_body_excess,abdominal_pain).
causes(ketone_body_excess,acetone_breath).
causes(ketone_body_excess,kussmaul_breathing).
is_a(kussmaul_breathing,deep_breathing).
causes(ketone_body_excess,decreased_consciousness) :- severe(diabetic_ketoacidosis).
% s25: Hyperosmolar hyperglycemic state is another emergency of diabetes characterized by dehydration secondary to severe hyperglycemia, with resul
is_a(hyperosmolar_hyperglycemic_state,medical_emergency).
complication(hyperosmolar_hyperglycemic_state,diabetes_mellitus).
characterized_by(hyperosmolar_hyperglycemic_state,dehydration).
secondary_to(dehydration,hyperglycemia).
severity(hyperglycemia,severe).
results_in(hyperglycemia,hypernatremia).
leads_to(hypernatremia,altered_mental_state).
{ leads_to(hypernatremia,coma) }.
% s26: Hypoglycemia is a recognized complication of insulin treatment used in diabetes.
complication(hypoglycemia,insulin_treatment).
used_in(insulin_treatment,diabetes_mellitus).
% s27: An acute presentation of hypoglycemia can include mild symptoms such as sweating, trembling, and palpitations, to more serious effects inclu
{ symptom(sweating,hypoglycemia) }.
{ symptom(trembling,hypoglycemia) }.
{ symptom(palpitations,hypoglycemia) }.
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
{ lowers(recurrent_hypoglycemia,glycemic_threshold) }.
{ -appear_before(mild_symptoms,cognitive_deterioration) } :- lowered(glycemic_threshold).
% s29: Acanthosis nigricans on the skin may also be a sign of insulin resistance, which is a symptom of type 2 diabetes.
{ sign_of(acanthosis_nigricans,insulin_resistance) }.
symptom(insulin_resistance,type_2_diabetes).
% s30: The major long-term complications of diabetes relate to damage to blood vessels at both macrovascular and microvascular levels.
long_term_complication(vascular_damage,diabetes_mellitus).
level(vascular_damage,macrovascular).
level(vascular_damage,microvascular).
% s31: Diabetes doubles the risk of cardiovascular disease, and about 75% of deaths in people with diabetes are due to coronary artery disease.
risk_multiplier(diabetes_mellitus,cardiovascular_disease,2).
proportion_of_deaths(diabetes_patients,coronary_artery_disease,about,75,percent).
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
{ causes(diabetes_mellitus,cataract) }.
{ causes(diabetes_mellitus,glaucoma) }.
% s36: It is recommended that people with diabetes visit an optometrist or ophthalmologist once a year.
recommended_visit(diabetes_patients,optometrist,1,yearly).
recommended_visit(diabetes_patients,ophthalmologist,1,yearly).
% s37: Diabetic nephropathy is a major cause of chronic kidney disease, accounting for over 50% of patients on dialysis in the United States.
major_cause(diabetic_nephropathy,chronic_kidney_disease).
proportion_of_dialysis_patients(diabetic_nephropathy,united_states,above,50,percent).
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
{ leads_to(trauma,diabetic_foot_problem) }.
example_of(ulceration,diabetic_foot_problem).
most_common_cause(diabetic_foot_problem,lower_limb_amputation).
non_traumatic(lower_limb_amputation).
% s40: Hearing loss is another long-term complication associated with diabetes.
long_term_complication(hearing_loss,diabetes_mellitus).
% s41: Based on extensive data and numerous cases of gallstone disease, it appears that a causal link might exist between type 2 diabetes and galls
{ causal_link(type_2_diabetes,gallstones) }.
based_on(causal_link_evidence,extensive_data).
% s42: People with diabetes are at a higher risk of developing gallstones compared to those without diabetes.
higher_risk(diabetes_patients,gallstones,people_without_diabetes).
% s43: There is a link between cognitive deficit and diabetes; studies have shown that diabetic individuals are at a greater risk of cognitive decl
linked(cognitive_deficit,diabetes_mellitus).
higher_risk(diabetic_individuals,cognitive_decline,non_diabetic_individuals).
% s44: Diabetes increases the risk of dementia, and the earlier that one is diagnosed with diabetes, the higher the risk becomes.
increased_risk(diabetes_mellitus,dementia).
risk_higher_if(dementia,earlier_diagnosis) :- diagnosed(diabetes_mellitus,earlier).
% s45: Diabetes also predisposes to falls in the elderly, especially those treated with insulin.
predisposes_to(diabetes_mellitus,falls,elderly).
higher_risk_in(falls,insulin_treated_elderly) :- not -higher_risk_in(falls,insulin_treated_elderly).
% s47: Diabetes is classified by the World Health Organization into six categories:
classified_by(diabetes_mellitus,who).
category_count(diabetes_classification,6).
% s48: Diabetes is a more variable disease than once thought, and individuals with diabetes may have a combination of forms.
variability(diabetes_mellitus,more_variable_than_thought).
{ combination_of_forms(diabetes_patients) }.
% s49: Type 1 diabetes accounts for 5 to 10% of diabetes cases and is the most common type of diabetes diagnosed in patients under 20 years; howeve
proportion_of_cases(type_1_diabetes,diabetes_mellitus,between,5,10,percent).
most_common_type_diagnosed(type_1_diabetes,patients,age(below,20,years)).
-used(juvenile_onset_diabetes).
{ onset_in(type_1_diabetes,adulthood) }.
reason_not_used(juvenile_onset_diabetes,adult_onset_possible).
% s50: Type 1 diabetes is characterized by loss of the insulin-producing beta cells of the pancreatic islets, leading to severe insulin deficiency,
characterized_by(type_1_diabetes,beta_cell_loss).
located_in(beta_cell,islets_of_langerhans).
produces(beta_cell,insulin).
leads_to(beta_cell_loss,insulin_deficiency).
severity(insulin_deficiency,severe).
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
heritability(type_1_diabetes,partly).
influences_risk(hla_genotype,type_1_diabetes).
proportion(genes,influence_risk_type_1,multiple).
% s54: In genetically susceptible people, the onset of type 1 diabetes can be triggered by one or more environmental factors, such as a viral infec
{ triggers(environmental_factor,type_1_diabetes) } :- genetically_susceptible(P).
example_of(viral_infection,environmental_factor).
example_of(diet,environmental_factor).
% s55: Several viruses have been implicated as environmental triggers of type 1 diabetes, but to date there is no stringent evidence to support the
implicated_in(virus,type_1_diabetes).
proportion(virus,implicated_in_type_1,several).
-evidence(stringent,viruses_trigger_diabetes,humans).
% s56: The genes that are responsible for diabetes are still being researched, but scientists have narrowed them down by investigating the gene mut
status(diabetes_genes,still_researched).
narrowed_by(diabetes_genes,gene_mutation_investigation).
related_to(gene_mutation,beta_cell_insulin_production).
% s57: Genes related to environmental responses (metabolism, pregnancy symptoms, autoimmune disorder development, etc.) also contribute to a person
contributes_to(environmental_response_genes,genetic_risk,diabetes_mellitus).
example_of(metabolism,environmental_response_genes).
example_of(pregnancy_symptoms,environmental_response_genes).
example_of(autoimmune_disorder_development,environmental_response_genes).
% s58: The occurrence of diabetes in monozygotic and dizygotic twins has been tested, and the rates of diabetes in monozygotic and dizygotic twins 
tested(diabetes_occurrence,identical_twins).
tested(diabetes_occurrence,dizygotic_twins).
gives_insight(twin_diabetes_rates,genetic_component).
% s59: In type 1 diabetes, the chance of monozygotic twins both developing type 1 diabetes was greater than the risk for dizygotic twins.
greater_chance(identical_twins,dizygotic_twins,type_1_diabetes).
% s60: However, the rate of any siblings contracting diabetes was much greater with type 2 diabetes.
higher_risk(sibling_diabetes,type_2_diabetes,type_1_diabetes).
% s61: This indicates that there must be a large environmental factor involved in type 2, and some genetic factor with type 1.
indicates(twin_sibling_data,environmental_factor,type_2_diabetes,large).
indicates(twin_sibling_data,genetic_factor,type_1_diabetes,some).
% s62: Type 1 diabetes has only about a 50% concordance rate (the percentage of two identical twins both having the condition).
concordance_rate(type_1_diabetes,identical_twins,about,50,percent).
defined_as(concordance_rate,percentage_both_twins_affected).
applies_to(concordance_rate,identical_twins).
% s63: Thus, type 1 diabetes is not fully genetic, but the results from the twin studies point to some inherited risk.
-fully_genetic(type_1_diabetes).
indicates(twin_studies,inherited_risk,type_1_diabetes,some).
% s64: Type 1 diabetes can occur at any age, and a significant proportion is diagnosed during adulthood.
{ occurs_at_age(type_1_diabetes,any) }.
proportion(type_1_diabetes_cases,diagnosed_in_adulthood,significant).
% s65: Latent autoimmune diabetes of adults (LADA) is the diagnostic term applied when type 1 diabetes develops in adults; LADA has a slower onset 
diagnostic_term_for(lada,type_1_diabetes_in_adults).
slower_onset(lada,type_1_diabetes_in_children).
% s66: Given this difference, some use the unofficial term "type 1.5 diabetes" for this condition.
unofficial_term(type_1_5_diabetes,lada).
proportion(researchers,use_term_type_1_5_diabetes,some).
used_because(type_1_5_diabetes,slower_onset_of_lada).
% s67: Adults with LADA are frequently initially misdiagnosed as having type 2 diabetes, based on age rather than a cause.
misdiagnosed_as(adults_with_lada,type_2_diabetes) :- not -misdiagnosed_as(adults_with_lada,type_2_diabetes).
misdiagnosis_based_on(adults_with_lada,age).
-misdiagnosis_based_on(adults_with_lada,cause).
% s68: LADA leaves adults with higher levels of insulin production than type 1 diabetes, but not enough insulin production for healthy blood sugar 
insulin_production(lada,higher_than,type_1_diabetes).
-sufficient_for(insulin_production(lada),healthy_blood_sugar_levels).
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
specific_defects(insulin_receptor,insulin_responsiveness).
% s72: Diabetes mellitus cases due to a known defect are classified separately.
classified_separately(diabetes_cases,known_defect).
% s73: Type 2 diabetes is the most common type of diabetes mellitus, accounting for 95% of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,95,percent).
% s74: Many people with type 2 diabetes have evidence of prediabetes (impaired fasting glucose and/or impaired glucose tolerance) before meeting th
proportion(type_2_diabetes_patient,prediabetes_before_diagnosis,many).
includes(prediabetes,impaired_fasting_glucose).
includes(prediabetes,impaired_glucose_tolerance).
% s75: The progression of prediabetes to overt type 2 diabetes can be slowed or reversed by lifestyle changes or medications that improve insulin s
{ slowed_by(prediabetes_progression,lifestyle_changes) }.
{ slowed_by(prediabetes_progression,insulin_sensitizing_drugs) }.
{ slowed_by(prediabetes_progression,liver_glucose_reducers) }.
% s76: Type 2 diabetes is primarily due to lifestyle factors and genetics.
primarily_due_to(type_2_diabetes,lifestyle_factors).
primarily_due_to(type_2_diabetes,genetics).
% s77: A number of lifestyle factors are known to be important to the development of type 2 diabetes, including obesity (defined by a body mass ind
important_for_development(obesity,type_2_diabetes).
important_for_development(physical_inactivity,type_2_diabetes).
important_for_development(poor_diet,type_2_diabetes).
important_for_development(stress,type_2_diabetes).
example_of(western_pattern_diet,poor_diet).
defined_by(obesity,bmi(above,30,kg_per_m2)).
% s78: Excess body fat is associated with 30% of cases of type 2 diabetes in people of Chinese and Japanese descent, 60–80% of cases in those of Eu
associated_cases(excess_body_fat,type_2_diabetes,chinese_and_japanese_people,30,percent).
associated_cases_range(excess_body_fat,type_2_diabetes,european_and_african_people,60,80,percent).
associated_cases(excess_body_fat,type_2_diabetes,pima_indians,100,percent).
associated_cases(excess_body_fat,type_2_diabetes,pacific_islanders,100,percent).
% s79: Even those who are not obese may have a high waist–hip ratio.
{ waist_hip_ratio(non_obese_people,high) }.
% s80: Dietary factors such as sugar-sweetened drinks are associated with an increased risk of type 2 diabetes.
increased_risk(sugar_sweetened_drinks,type_2_diabetes).
% s81: The type of fats in the diet is also important, with saturated fat and trans fats increasing the risk and polyunsaturated and monounsaturate
important_for(fat_type,type_2_diabetes).
increased_risk(saturated_fat,type_2_diabetes).
increased_risk(trans_fat,type_2_diabetes).
decreases_risk(polyunsaturated_fat,type_2_diabetes).
decreases_risk(monounsaturated_fat,type_2_diabetes).
% s82: Eating white rice excessively may increase the risk of diabetes, especially in Chinese and Japanese people.
{ increased_risk(excessive_white_rice,diabetes_mellitus) }.
especially_in(excessive_white_rice,chinese_and_japanese_people).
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
side_effect_of(metabolic_abnormalities,antipsychotic_medication).
side_effect_of(dyslipidemia,antipsychotic_medication).
side_effect_of(weight_gain,antipsychotic_medication).
% s85: Gestational diabetes resembles type 2 diabetes in several respects, involving a combination of relatively inadequate insulin secretion and r
resembles(gestational_diabetes,type_2_diabetes).
involves(gestational_diabetes,reduced_insulin_secretion).
involves(gestational_diabetes,reduced_insulin_responsiveness).
% s86: Gestational diabetes occurs in about 2–10% of all pregnancies and may improve or disappear after delivery.
prevalence_range(gestational_diabetes,pregnancies,2,10,percent).
{ improves_after_delivery(gestational_diabetes) }.
{ disappears_after_delivery(gestational_diabetes) }.
% s87: It is recommended that all pregnant women get tested for gestational diabetes starting around 24–28 weeks gestation.
recommended_screening(gestational_diabetes,pregnant_women,gestation_age(between,24,28,weeks)).
% s88: Gestational diabetes is most often diagnosed in the second or third trimester because of the increase in insulin-antagonist hormone levels t
diagnosed_in(gestational_diabetes,second_trimester) :- not -diagnosed_in(gestational_diabetes,second_trimester).
diagnosed_in(gestational_diabetes,third_trimester) :- not -diagnosed_in(gestational_diabetes,third_trimester).
diagnosed_because(gestational_diabetes,insulin_antagonist_hormones).
increase(insulin_antagonist_hormones,second_trimester).
increase(insulin_antagonist_hormones,third_trimester).
% s89: However, after pregnancy approximately 5–10% of women with gestational diabetes are found to have another form of diabetes, most commonly ty
other_form_found(women_with_gestational_diabetes,type_2_diabetes) :- not -other_form_found(women_with_gestational_diabetes,type_2_diabetes).
proportion_range(women_with_gestational_diabetes,other_diabetes_postpartum,5,10,percent).
% s90: Gestational diabetes is fully treatable, but requires careful medical supervision throughout the pregnancy.
treatable(gestational_diabetes,fully).
requires(gestational_diabetes,medical_supervision,pregnancy).
degree(medical_supervision,careful).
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
birth_weight(macrosomia,high).
% s94: Increased levels of insulin in a fetus's blood may inhibit fetal surfactant production and cause infant respiratory distress syndrome.
{ inhibits(increased_fetal_insulin,fetal_surfactant_production) }.
{ causes(increased_fetal_insulin,infant_respiratory_distress_syndrome) }.
% s95: A high blood bilirubin level may result from red blood cell destruction.
{ results_in(red_blood_cell_destruction,bilirubin_level(high)) }.
% s96: In severe cases, perinatal death may occur, most commonly as a result of poor placental perfusion due to vascular impairment.
{ occurs_in(perinatal_death,severe_gestational_diabetes) }.
cause(perinatal_death,poor_placental_perfusion) :- not -cause(perinatal_death,poor_placental_perfusion).
cause(poor_placental_perfusion,vascular_impairment).
% s97: Labor induction may be indicated with decreased placental function.
{ indicated(labor_induction,decreased_placental_function) }.
% s98: A caesarean section may be performed if there is marked fetal distress or an increased risk of injury associated with macrosomia, such as sh
{ performed(caesarean_section,marked_fetal_distress) }.
example_of(shoulder_dystocia,injury_from_macrosomia).
{ performed(caesarean_section,macrosomia_injury_risk) }.
risk(macrosomia,injury,increased).
% s99: As the risk of developing type 2 diabetes is about 10 times higher in women with a history of gestational diabetes, postpartum screening may
{ involves(postpartum_screening,dietary_interventions) }.
{ involves(postpartum_screening,lifestyle_interventions) }.
{ involves(postpartum_screening,drug_interventions) }.
risk_multiplier(type_2_diabetes,gd_history_women,10).
used_to(postpartum_interventions,prevent_type_2_diabetes).
used_to(postpartum_interventions,delay_type_2_diabetes).
recommended_because(postpartum_interventions,type_2_diabetes_risk).
% s100: Maturity-onset diabetes of the young (MODY) is a rare autosomal dominant inherited form of diabetes, due to one of several single-gene mutat
rare(mody).
inheritance(mody,autosomal_dominant).
form_of(mody,diabetes_mellitus).
cause(mody,single_gene_mutations).
proportion(single_gene_mutations,cause_of_mody,several).
causes(single_gene_mutations,insulin_production_defects).
% s101: MODY is significantly less common than the three main types of diabetes, constituting 1–2% of all cases.
less_common_than(mody,main_types_of_diabetes).
share_of_cases_range(mody,diabetes_mellitus,1,2,percent).
% s102: The name of maturity-onset diabetes of the young (MODY) refers to early hypotheses as to MODY's nature.
name_refers_to(mody,early_hypotheses).
% s103: Being due to a defective gene, MODY varies in age at presentation and in severity according to the specific gene defect; thus, there are at 
cause(mody,defective_gene).
varies_with(mody_age_at_presentation,specific_gene_defect).
varies_with(mody_severity,specific_gene_defect).
subtype_count(mody,at_least,14).
% s104: People with MODY often can control MODY without using insulin.
controllable_without_insulin(mody) :- not -controllable_without_insulin(mody).
% s105: Malnutrition-related diabetes, also termed Type 5 diabetes, involves decreased insulin production, similar to Type 1 diabetes, but is primar
also_termed(malnutrition_related_diabetes,type_5_diabetes).
involves(type_5_diabetes,reduced_insulin_production).
similar_to(type_5_diabetes,type_1_diabetes).
primarily_related_to(type_5_diabetes,malnutrition).
-primarily_related_to(type_5_diabetes,autoimmune_beta_cell_damage).
% s106: Unlike in Type 1 diabetes, patients with Type 5 diabetes do not develop ketonuria or ketosis.
-develops(type_5_diabetes_patients,ketonuria).
-develops(type_5_diabetes_patients,ketosis).
% s107: The ICD-10 (1992) diagnostic entity, malnutrition-related diabetes mellitus (ICD-10 code E12), was previously deprecated by the World Health
diagnostic_entity(icd_10,malnutrition_related_diabetes_mellitus).
identified_in_year(icd_10,1992).
icd_10_code(malnutrition_related_diabetes_mellitus,e12).
deprecated_by(malnutrition_related_diabetes_mellitus,who).
deprecated_in_year(malnutrition_related_diabetes_mellitus,1999).
introduced_in_year(current_taxonomy,1999).
% s108: Some cases of diabetes are caused by the body's tissue receptors not responding to insulin (even when insulin levels are normal, which is wh
cause(tissue_receptors_not_responding,insulin).
insulin_level(tissue_receptor_nonresponse_diabetes,normal).
differs_from(tissue_receptor_nonresponse_diabetes,type_2_diabetes).
rare(tissue_receptor_nonresponse_diabetes).
degree(rare,very).
proportion(diabetes_cases,receptor_nonresponse,some).
% s109: Genetic mutations (autosomal or mitochondrial) can lead to defects in beta cell function.
{ causes(genetic_mutations,beta_cell_function_defects) }.
types(genetic_mutations,autosomal).
types(genetic_mutations,mitochondrial).
% s110: Abnormal insulin action may also have been genetically determined in some cases of diabetes.
{ genetically_determined(abnormal_insulin_action) }.
proportion(diabetes_cases,genetically_determined_insulin_action,some).
% s111: Any disease that causes extensive damage to the pancreas may lead to diabetes (for example, chronic pancreatitis and cystic fibrosis).
{ causes(extensive_pancreas_damage,diabetes_mellitus) }.
example_of(chronic_pancreatitis,extensive_pancreas_damage).
example_of(cystic_fibrosis,extensive_pancreas_damage).
% s112: Diseases associated with excessive secretion of insulin-antagonistic hormones can cause diabetes (which is typically resolved once the hormo
{ causes(excess_insulin_antagonistic_hormones,diabetes_mellitus) }.
resolves_when(diabetes_mellitus,hormone_excess_removed) :- not -resolves_when(diabetes_mellitus,hormone_excess_removed).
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
definition(double_diabetes,type_1_insulin_resistance).
definition(double_diabetes,type_1_family_history).
family_history_of(type_1_diabetic,type_2_diabetes).
% s116: Double diabetes was first discovered in 1990 or 1991.
discovered_in_year(double_diabetes,1990).
discovered_in_year(double_diabetes,1991).
% s117: The following is a list of disorders that may increase the risk of diabetes:
{ increased_risk(listed_disorders,diabetes_mellitus) }.
% s118: Insulin resistance in the brain caused by Alzheimer's disease has been termed by some researchers as Type 3 diabetes, though the label Type 
cause(insulin_resistance_in_brain,alzheimers_disease).
proportion(researchers,term_type_3_diabetes,some).
proportion(researchers,reject_label_type_3_diabetes,some).
termed_by_some(alzheimers_insulin_resistance,type_3_diabetes).
rejected_to_avoid(type_3_diabetes,type_3_confusion).
% s119: "Type 4 diabetes" has been used to describe age-related insulin resistance in lean mice.
used_to_describe(type_4_diabetes,lean_mice_insulin_resistance).
age_related(lean_mice_insulin_resistance).
% s120: Neither of the terms "Type 3 diabetes" and "Type 4 diabetes" are commonly used in human health care.
-commonly_used(type_3_diabetes,human_health_care).
-commonly_used(type_4_diabetes,human_health_care).
% s121: Insulin is the principal hormone that regulates the uptake of glucose from the blood into most cells of the body, especially liver, adipose 
principal_hormone_regulating(insulin,glucose_uptake_from_blood).
regulates_uptake_in(insulin,liver).
regulates_uptake_in(insulin,adipose_tissue).
regulates_uptake_in(insulin,muscle).
-regulates_uptake_in(insulin,smooth_muscle).
acts_via(insulin,igf_1,smooth_muscle).
% s122: Therefore, deficiency of insulin or the insensitivity of insulin's receptors play a central role in all forms of diabetes mellitus.
plays_central_role(insulin_deficiency,diabetes_mellitus).
plays_central_role(insulin_receptor_insensitivity,diabetes_mellitus).
because(insulin_regulates_glucose_uptake,central_role).
applies_to(central_role,diabetes_forms).
% s123: The body obtains glucose from three main sources: the intestinal absorption of food; the breakdown of glycogen (glycogenolysis), the storage
glucose_source(body,intestinal_absorption_of_food).
glucose_source(body,glycogenolysis).
glucose_source(body,gluconeogenesis).
storage_form_of_glucose(glycogen,liver).
breakdown_of(glycogenolysis,glycogen).
generation_of_glucose_from(gluconeogenesis,non_carbohydrate_substrates).
% s124: Insulin plays a critical role in regulating glucose levels in the body.
plays_critical_role(insulin,glucose_level_regulation).
% s125: Insulin can inhibit the breakdown of glycogen or the process of gluconeogenesis, insulin can stimulate the transport of glucose into fat and
{ inhibits(insulin,glycogen_breakdown) }.
{ inhibits(insulin,gluconeogenesis) }.
{ stimulates(insulin,glucose_storage_as_glycogen) }.
{ stimulates(insulin,fat_glucose_transport) }.
{ stimulates(insulin,muscle_glucose_transport) }.
% s126: Insulin is released into the blood by beta cells (β-cells), found in the islets of Langerhans in the pancreas, in response to rising levels 
released_by(insulin,beta_cell).
located_in(beta_cell,islets_of_langerhans).
located_in(islets_of_langerhans,pancreas).
released_in_response_to(insulin,blood_glucose_level(rising)).
released_after(insulin,eating) :- not -released_after(insulin,eating).
% s127: Insulin is used by about two-thirds of the body's cells to absorb glucose from the blood for use as fuel, for conversion to other needed mol
used_by(insulin,body_cells,fraction,2,3).
used_to(insulin,absorb_glucose_from_blood).
purpose_of_glucose_absorption(fuel).
purpose_of_glucose_absorption(conversion_to_other_molecules).
purpose_of_glucose_absorption(storage).
% s128: Lower blood glucose levels result in decreased insulin release from the beta cells and in the breakdown of glycogen to glucose.
decreases(lower_blood_glucose,insulin_release,beta_cell).
causes(lower_blood_glucose,glycogen_breakdown).
converts(glycogen_breakdown,glycogen,glucose).
% s129: This process is mainly controlled by the hormone glucagon, which acts in the opposite manner to insulin.
controls(glucagon,glucose_regulation_process) :- not -controls(glucagon,glucose_regulation_process).
proportion(glucose_regulation_process,controlled_by_glucagon,most).
hormone(glucagon).
acts_opposite_to(glucagon,insulin).
% s130: If the amount of insulin available is insufficient, or if cells respond poorly to the effects of insulin (insulin resistance), or if the ins
-absorbed_properly(glucose,body_cells) :- insulin_amount(insufficient).
-absorbed_properly(glucose,body_cells) :- cell_response_to_insulin(poor).
-absorbed_properly(glucose,body_cells) :- insulin_state(defective).
-stored_appropriately(glucose,liver) :- insulin_amount(insufficient).
-stored_appropriately(glucose,muscles) :- insulin_amount(insufficient).
-stored_appropriately(glucose,liver) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,muscles) :- cell_response_to_insulin(poor).
-stored_appropriately(glucose,liver) :- insulin_state(defective).
-stored_appropriately(glucose,muscles) :- insulin_state(defective).
synonym(insulin_resistance,poor_cell_response).
response_to(cells,insulin,poor).
% s131: The net effect of insufficient, poorly effective or defective insulin is persistently high levels of blood glucose, poor protein synthesis, 
causes(insufficient_insulin,blood_glucose_level(persistent,high)).
causes(defective_insulin,blood_glucose_level(persistent,high)).
causes(poorly_effective_insulin,blood_glucose_level(persistent,high)).
causes(insufficient_insulin,protein_synthesis_poor).
causes(insufficient_insulin,metabolic_derangement).
causes(complete_insulin_deficiency,metabolic_acidosis).
% s132: When there is too much glucose in the blood for a long time, the kidneys cannot absorb it all (reach a threshold of reabsorption) and the ex
cannot_absorb_all_glucose(kidneys) :- blood_glucose(excess,long_duration).
reaches(kidneys,reabsorption_threshold) :- blood_glucose(excess,long_duration).
excreted_in(glucose,urine) :- blood_glucose(excess,long_duration).
synonym(glycosuria,glucose_in_urine).
% s133: This increases the osmotic pressure of the urine and inhibits reabsorption of water by the kidney, resulting in increased urine production (
increases(glycosuria,urine_osmotic_pressure).
inhibits(glycosuria,water_reabsorption_by_kidney).
causes(glycosuria,polyuria).
causes(glycosuria,fluid_loss).
synonym(polyuria,increased_urine_production).
% s134: Lost blood volume is replaced osmotically from water in body cells and other body compartments, causing dehydration and increased thirst (po
replaced_by(lost_blood_volume,water_in_body_cells).
replaced_by(lost_blood_volume,water_in_body_compartments).
causes(blood_volume_replacement,dehydration).
causes(blood_volume_replacement,polydipsia).
synonym(polydipsia,increased_thirst).
% s135: In addition, intracellular glucose deficiency stimulates appetite leading to excessive food intake (polyphagia).
stimulates(intracellular_glucose_deficiency,appetite).
causes(intracellular_glucose_deficiency,polyphagia).
synonym(polyphagia,excessive_food_intake).
% s136: Diabetes mellitus is diagnosed with a test for the glucose content in the blood, and is diagnosed by demonstrating any one of the following:
diagnosed_with(diabetes_mellitus,blood_glucose_test).
diagnosed_by(diabetes_mellitus,any_one_of_criteria).
% s137: A positive result for diabetes mellitus, in the absence of unequivocal high blood sugar, should be confirmed by a repeat of any of the above
should_be_confirmed(positive_result,diabetes_mellitus) :- -present(unequivocal_hyperglycemia).
confirmation_method(repeat_of_any_method,different_day).
% s138: For diagnosing diabetes mellitus, it is preferable to measure a fasting glucose level because of the ease of measurement and the considerabl
preferable_for_diagnosis(fasting_glucose_test,diabetes_mellitus).
recommended_because(fasting_glucose_test,ease_of_measurement).
recommended_because(fasting_glucose_test,time_commitment_of_gtt).
duration(glucose_tolerance_test,2,hours).
-prognostic_advantage(glucose_tolerance_test,fasting_glucose_test).
% s139: According to the current definition, two fasting glucose measurements at or above 7.0 mmol/L (126 mg/dL) is considered diagnostic for diabet
diagnostic_for(fasting_glucose(at_least,"7.0",mmol_per_l),diabetes_mellitus).
diagnostic_for(fasting_glucose(at_least,126,mg_per_dl),diabetes_mellitus).
number_of_measurements(diagnosis,2).
% s140: Per the WHO, people with fasting glucose levels from 6.1 to 6.9 mmol/L (110 to 125 mg/dL) are considered to have impaired fasting glucose.
impaired_fasting_glucose(who,fasting_glucose(between,"6.1","6.9",mmol_per_l)).
impaired_fasting_glucose(who,fasting_glucose(between,110,125,mg_per_dl)).
% s141: People with plasma glucose at or above 7.8 mmol/L (140 mg/dL), but not over 11.1 mmol/L (200 mg/dL), two hours after a 75 gram oral glucose 
impaired_glucose_tolerance(plasma_glucose(at_least,"7.8",mmol_per_l)).
impaired_glucose_tolerance(plasma_glucose(at_least,140,mg_per_dl)).
impaired_glucose_tolerance(plasma_glucose(at_most,"11.1",mmol_per_l)).
impaired_glucose_tolerance(plasma_glucose(at_most,200,mg_per_dl)).
measured_after(plasma_glucose,2,hours,oral_glucose_load,75,g).
% s142: Of the two prediabetic states, impaired fasting glucose and impaired glucose tolerance, impaired glucose tolerance in particular is a major 
prediabetic_state(impaired_fasting_glucose).
prediabetic_state(impaired_glucose_tolerance).
major_risk_factor(impaired_glucose_tolerance,diabetes_mellitus).
major_risk_factor(impaired_glucose_tolerance,cardiovascular_disease).
% s143: The American Diabetes Association (ADA) since 2003 uses a slightly different range for impaired fasting glucose of 5.6 to 6.9 mmol/L (100 to
uses_range(ada,impaired_fasting_glucose,"5.6","6.9",mmol_per_l).
uses_range(ada,impaired_fasting_glucose,100,125,mg_per_dl).
uses_since_year(ada,impaired_fasting_range,2003).
% s144: Glycated hemoglobin is better than fasting glucose for determining risks of cardiovascular disease and death from any cause.
better_than(glycated_hemoglobin,fasting_glucose,risk_of_cardiovascular_disease).
better_than(glycated_hemoglobin,fasting_glucose,risk_of_death).
% s145: There is no known specific preventive measure for type 1 diabetes.
-known_preventive_measure(type_1_diabetes).
% s146: However, islet autoimmunity and multiple antibodies can be a strong predictor of the onset of type 1 diabetes.
{ strong_predictor(islet_autoimmunity,type_1_diabetes) }.
{ strong_predictor(multiple_antibodies,type_1_diabetes) }.
% s147: Type 2 diabetes—which accounts for 85–90% of all cases of diabetes worldwide—can often be prevented or delayed by maintaining a normal body 
proportion_of_cases(type_2_diabetes,diabetes_mellitus,85,90,percent).
preventable(type_2_diabetes) :- not -preventable(type_2_diabetes).
delayable(type_2_diabetes) :- not -delayable(type_2_diabetes).
prevents(normal_body_weight,type_2_diabetes).
prevents(physical_activity,type_2_diabetes).
prevents(healthy_diet,type_2_diabetes).
% s148: Higher levels of physical activity (more than 90 minutes per day) reduce the risk of diabetes by 28%.
reduces_risk(physical_activity(above,90,minutes,daily),diabetes_mellitus,28,percent).
% s149: Dietary changes known to be effective in helping to prevent diabetes include maintaining a diet rich in whole grains and fiber, and choosing
effective_for_prevention(whole_grain_diet,diabetes_mellitus).
effective_for_prevention(high_fiber_diet,diabetes_mellitus).
effective_for_prevention(good_fats,diabetes_mellitus).
example_of(polyunsaturated_fats,good_fats).
found_in(polyunsaturated_fats,nuts).
found_in(polyunsaturated_fats,vegetable_oils).
found_in(polyunsaturated_fats,fish).
% s150: Limiting sugary beverages and eating less red meat and other sources of saturated fat can also help prevent diabetes.
{ prevents(limiting_sugary_beverages,diabetes_mellitus) }.
{ prevents(less_red_meat,diabetes_mellitus) }.
{ prevents(less_saturated_fat,diabetes_mellitus) }.
% s151: Tobacco smoking is also associated with an increased risk of diabetes and diabetes's complications, so smoking cessation can be an important
associated_with(tobacco_smoking,increased_risk,diabetes_mellitus).
associated_with(tobacco_smoking,increased_risk,diabetes_complications).
{ important_preventive_measure(smoking_cessation) }.
recommended_because(smoking_cessation,tobacco_associated_risk).
% s152: The relationship between type 2 diabetes and the main modifiable risk factors (excess weight, unhealthy diet, physical inactivity and tobacc
modifiable_risk_factor(type_2_diabetes,excess_weight).
modifiable_risk_factor(type_2_diabetes,unhealthy_diet).
modifiable_risk_factor(type_2_diabetes,physical_inactivity).
modifiable_risk_factor(type_2_diabetes,tobacco_use).
similar_relationship_in(modifiable_risk_factors,type_2_diabetes,all_regions).
% s153: There is growing evidence that the underlying determinants of diabetes are a reflection of the major forces driving social, economic and cul
growing_evidence(determinants_of_diabetes,reflect_social_change).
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
increased_risk(diabetes_patients,complications).
% s156: Patients with diabetes mellitus are more likely to experience certain infections, such as COVID-19, with prevalence rates ranging from 5.3 t
more_likely(diabetes_mellitus,covid_19).
prevalence_range(covid_19,diabetes_mellitus,"5.3","35.5",percent).
% s157: Maintaining adequate glycemic control is the primary goal of diabetes management since maintaining adequate glycemic control is critical to 
primary_goal(diabetes_management,glycemic_control).
recommended_because(glycemic_control,critical_to_managing_diabetes).
prevents(glycemic_control,diabetes_complications).
postpones(glycemic_control,diabetes_complications).
% s158: People with type 1 diabetes have higher rates of autoimmune disorders than the general population.
higher_rate(type_1_diabetes,autoimmune_disorders,general_population).
% s159: An analysis of a type 1 diabetes registry found that 27% of the 25,000 participants had other autoimmune disorders.
registry_finding(type_1_diabetes,other_autoimmune_disorders,27,percent).
registry_participants(type_1_diabetes,25000).
% s160: Between 2% and 16% of people with type 1 diabetes also have celiac disease.
prevalence_range(celiac_disease,type_1_diabetes,2,16,percent).
% s161: Diabetes management concentrates on keeping blood sugar levels close to normal, without causing low blood sugar.
goal(diabetes_management,blood_sugar,near_normal).
goal(diabetes_management,-low_blood_sugar).
% s162: Keeping blood sugar levels close to normal, without causing low blood sugar, can usually be accomplished with dietary changes, exercise, wei
achieves(dietary_changes,near_normal_blood_sugar) :- not -achieves(dietary_changes,near_normal_blood_sugar).
achieves(exercise,near_normal_blood_sugar) :- not -achieves(exercise,near_normal_blood_sugar).
achieves(weight_loss,near_normal_blood_sugar) :- not -achieves(weight_loss,near_normal_blood_sugar).
achieves(appropriate_medications,near_normal_blood_sugar) :- not -achieves(appropriate_medications,near_normal_blood_sugar).
medication(insulin,appropriate_medications).
medication(oral_medications,appropriate_medications).
% s163: Learning about diabetes and actively participating in the treatment of diabetes is important, since complications are far less common and le
important(diabetes_education).
important(active_participation_in_treatment).
complication_frequency(well_managed_blood_sugar,far_less_common).
complication_severity(well_managed_blood_sugar,less_severe).
recommended_because(diabetes_education,fewer_complications).
recommended_because(diabetes_education,less_severe_complications).
condition_for(fewer_complications,well_managed_blood_sugar).
% s164: The goal of diabetes treatment is an HbA1C level below 7%.
treatment_goal(diabetes_mellitus,hba1c(below,7,percent)).
% s165: Attention is also paid to other health problems that may accelerate the negative effects of diabetes.
attention_paid_to(other_health_problems).
{ accelerates(other_health_problems,diabetes_negative_effects) }.
% s166: Other health problems that may accelerate the negative effects of diabetes include smoking, high blood pressure, metabolic syndrome, obesity
{ accelerates(smoking,diabetes_negative_effects) }.
{ accelerates(hypertension,diabetes_negative_effects) }.
{ accelerates(metabolic_syndrome,diabetes_negative_effects) }.
{ accelerates(obesity,diabetes_negative_effects) }.
{ accelerates(lack_of_exercise,diabetes_negative_effects) }.
% s167: Specialized footwear is widely used to reduce the risk of diabetic foot ulcers by relieving the pressure on the foot.
used_to(specialized_footwear,reduce_foot_ulcer_risk).
used_to(specialized_footwear,relieve_foot_pressure).
used_widely(specialized_footwear) :- not -used_widely(specialized_footwear).
% s168: Foot examination for patients living with diabetes should be done annually which includes sensation testing, foot biomechanics, vascular int
recommended_frequency(foot_examination,diabetes_patients,annually).
includes(foot_examination,sensation_testing).
includes(foot_examination,foot_biomechanics).
includes(foot_examination,vascular_integrity).
includes(foot_examination,foot_structure).
% s169: Concerning those with severe mental illness, the efficacy of type 2 diabetes self-management interventions is still poorly explored, with in
evidence_level(self_management_interventions,severe_mental_illness,poorly_explored).
-sufficient_evidence(self_management_interventions,similar_results).
compared_with(similar_results,general_population).
% s170: People with diabetes can benefit from education about diabetes and its treatment, dietary changes, and exercise, with the goal of keeping bo
{ benefits_from(diabetes_patients,diabetes_education) }.
{ benefits_from(diabetes_patients,dietary_changes) }.
{ benefits_from(diabetes_patients,exercise) }.
goal(diabetes_education,glucose_within_acceptable_bounds).
goal(diabetes_education,short_term_control).
goal(diabetes_education,long_term_control).
% s171: In addition, given the higher risks of cardiovascular disease associated with diabetes, lifestyle modifications are recommended to control b
recommended(lifestyle_modification,control_blood_pressure).
recommended_because(lifestyle_modification,higher_cardiovascular_risk).
% s172: Weight loss can prevent progression from prediabetes to diabetes type 2, decrease the risk of cardiovascular disease, or result in a partial
{ decreases_risk(weight_loss,cardiovascular_disease) }.
{ causes(weight_loss,partial_remission) }.
{ prevents(weight_loss,progression_to_type_2) }.
progression_from(progression_to_type_2,prediabetes).
% s173: No single dietary pattern is best for all people with diabetes.
-best_for_all(single_dietary_pattern,diabetes_patients).
% s174: Healthy dietary patterns, such as the Mediterranean diet, low-carbohydrate diet, or DASH diet, are often recommended for people with diabete
recommended(mediterranean_diet,diabetes_patients) :- not -recommended(mediterranean_diet,diabetes_patients).
recommended(low_carbohydrate_diet,diabetes_patients) :- not -recommended(low_carbohydrate_diet,diabetes_patients).
recommended(dash_diet,diabetes_patients) :- not -recommended(dash_diet,diabetes_patients).
-supports_evidence(evidence,single_dietary_pattern).
-supports_over(evidence,single_dietary_pattern,other_patterns).
% s175: According to the ADA, "reducing overall carbohydrate intake for individuals with diabetes has demonstrated the most evidence for improving g
most_evidence(ada,reducing_carbohydrate_intake,improving_glycemia).
viable_approach(low_carbohydrate_diet,type_2_diabetes_unmet_targets).
viable_approach(very_low_carbohydrate_diet,type_2_diabetes_unmet_targets).
viable_approach(low_carbohydrate_diet,priority_reducing_medications).
% s176: For overweight people with type 2 diabetes, any diet that achieves weight loss is effective.
effective(weight_loss_diet,overweight_type_2_diabetes_patients).
% s177: A 2020 Cochrane systematic review compared several non-nutritive sweeteners to sugar, placebo and a nutritive low-calorie sweetener (tagatos
compared(cochrane_review,non_nutritive_sweeteners,sugar).
compared(cochrane_review,non_nutritive_sweeteners,placebo).
compared(cochrane_review,non_nutritive_sweeteners,tagatose).
identified_in_year(cochrane_review,2020).
result_clarity(cochrane_review,unclear,hba1c).
result_clarity(cochrane_review,unclear,body_weight).
result_clarity(cochrane_review,unclear,adverse_events).
% s178: The studies included in the 2020 Cochrane systematic review were mainly of very low-certainty and did not report on health-related quality o
proportion(cochrane_review_studies,very_low_certainty,most).
-reported(cochrane_review_studies,quality_of_life).
-reported(cochrane_review_studies,diabetes_complications).
-reported(cochrane_review_studies,all_cause_mortality).
-reported(cochrane_review_studies,socioeconomic_effects).
% s179: While type 1 diabetes is more prevalent in pediatric diabetes, type 2 diabetes has increasing prevalence, accounting for some 33% of new dia
more_prevalent(type_1_diabetes,type_2_diabetes,pediatric_diabetes).
prevalence_trend(type_2_diabetes,pediatric_diabetes,increasing).
proportion_of_new_diagnoses(type_2_diabetes,pediatric_diabetes,33,percent).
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
needed_to_prevent(early_recognition,long_term_complications).
needed_to_prevent(screening,long_term_complications).
needed_to_prevent(treatment,long_term_complications).
needed_to_prevent(education,long_term_complications).
% s183: Screening for type 2 diabetes typically starts at 10 years old for obese children and those who have at least two risk factors.
screening_starts(type_2_diabetes,age(at_least,10,years),obese_children) :- not -screening_starts(type_2_diabetes,age(at_least,10,years),obese_children).
screening_starts(type_2_diabetes,age(at_least,10,years),children_with_risk_factors(at_least,2)) :- not -screening_starts(type_2_diabetes,age(at_least,10,years),children_with_risk_factors(at_least,2)).
% s184: Diagnostic criteria for type 2 diabetes in children include plasma blood glucose of more than 200 mg per deciliter (dl) or a fasting blood g
diagnostic_criterion(type_2_diabetes,children,plasma_glucose(above,200,mg_per_dl)).
diagnostic_criterion(type_2_diabetes,children,fasting_glucose(above,126,mg_per_dl)).
applies_to(fasting_glucose_criterion,children_with_overt_symptoms).
% s185: Differentiating type 1 from type 2 diabetes may include assessment of fasting blood insulin or C-peptide, or determination of autoantibodies
{ differentiates_by(type_1_diabetes,type_2_diabetes,fasting_insulin) }.
{ differentiates_by(type_1_diabetes,type_2_diabetes,c_peptide) }.
{ differentiates_by(type_1_diabetes,type_2_diabetes,autoantibodies) }.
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
used_for(insulin,children,blood_glucose(above,250,mg_per_dl)).
used_for(insulin,children,hba1c(above,"8.5",percent)).
% s190: Diabetes management for children requires the integration of the family and health care team to be committed and continuous for promotion of
requires(diabetes_management_children,family_integration).
requires(diabetes_management_children,health_care_team_integration).
requires(diabetes_management_children,committed).
requires(diabetes_management_children,continuous).
used_to(integration,promote_self_management).
% s191: A health care team for children's diabetes management may include a pediatric endocrinologist or physician trained in pediatric diabetes, a 
{ team_member(children_diabetes_team,pediatric_endocrinologist) }.
{ team_member(children_diabetes_team,diabetes_specialist_nurse) }.
{ team_member(children_diabetes_team,registered_dietitian) }.
{ team_member(children_diabetes_team,psychologist) }.
{ team_member(children_diabetes_team,social_worker) }.
{ team_member(children_diabetes_team,child_life_specialist) }.
{ team_member(children_diabetes_team,trained_physician) }.
trained_in(trained_physician,pediatric_diabetes).
% s192: The goal of the health care team and the child's family is to empower the child to make informed decisions for health‐promoting lifestyle ch
goal(health_care_team,empower_child).
goal(child_family,empower_child).
purpose(empower_child,informed_decisions).
decisions_about(informed_decisions,lifestyle_choices).
property(lifestyle_choices,health_promoting).
% s193: Most medications used to treat diabetes act by lowering blood sugar levels through different mechanisms.
proportion(diabetes_medication,lowers_blood_sugar,most).
mechanism_differs(diabetes_medication,lowering_blood_sugar).
% s194: There is broad consensus that when people with diabetes maintain tight glucose control – keeping the glucose levels in their blood within no
fewer_complications(diabetes_patients,tight_glucose_control).
example_complication(kidney_problems,tight_glucose_control).
example_complication(eye_problems,tight_glucose_control).
consensus(broad,tight_glucose_control).
reduces(tight_glucose_control,complications).
defined_as(tight_glucose_control,glucose_in_normal_range).
% s195: There is, however, debate as to whether tight glucose control is appropriate and cost effective for people with diabetes later in life in wh
debate(tight_glucose_control,appropriate,older_people_with_diabetes).
debate(tight_glucose_control,cost_effective,older_people_with_diabetes).
{ risk(older_people_with_diabetes,hypoglycemia,more_significant) }.
% s196: There are a number of different classes of anti-diabetic medications.
proportion(anti_diabetic_medication,different_classes,many).
% s197: Type 1 diabetes requires treatment with insulin, ideally using a "basal bolus" regimen that most closely matches normal insulin release: lon
requires(type_1_diabetes,insulin).
ideally_uses(type_1_diabetes,basal_bolus_regimen).
matches(basal_bolus_regimen,normal_insulin_release,most_closely).
used_for(long_acting_insulin,basal_rate).
used_with(short_acting_insulin,meals).
% s198: Type 2 diabetes is generally treated with medication that is taken by mouth (e.g. metformin) although some people with type 2 diabetes event
treated_with(type_2_diabetes,oral_medication) :- not -treated_with(type_2_diabetes,oral_medication).
example(metformin,oral_medication).
proportion(type_2_diabetes_patient,eventually_require_injectable_treatment,some).
{ requires(type_2_diabetes,insulin) }.
{ requires(type_2_diabetes,glp_1_agonist) }.
% s199: Metformin is generally recommended as a first-line treatment for type 2 diabetes, as there is good evidence that metformin decreases mortali
recommended_first_line(metformin,type_2_diabetes) :- not -recommended_first_line(metformin,type_2_diabetes).
recommended_because(metformin,good_evidence_decreases_mortality).
decreases(metformin,mortality).
% s200: Metformin works by decreasing the liver's production of glucose, and increasing the amount of glucose stored in peripheral tissue.
decreases(metformin,glucose_production,liver).
increases(metformin,glucose_stored,peripheral_tissue).
% s201: Several other groups of drugs, mainly oral medication, may also decrease blood sugar in type 2 diabetes.
{ decreases_blood_sugar(other_drug_groups,type_2_diabetes) }.
mainly_form(other_drug_groups,oral_medication).
proportion(other_drug_groups,lowering_blood_sugar,several).
{ decreases(other_drug_groups,blood_sugar) }.
applies_in(other_drug_groups,type_2_diabetes).
% s202: These other groups of drugs include agents that increase insulin release (sulfonylureas), agents that decrease absorption of sugar from the 
increases_insulin_release(sulfonylurea).
decreases_sugar_absorption(acarbose,intestines).
inhibits(sitagliptin,dpp_4).
inactivates(dpp_4,incretin).
example(glp_1,incretin).
example(gip,incretin).
increases_insulin_sensitivity(thiazolidinedione).
increases_glucose_excretion(sglt2_inhibitor,urine).
other_drug_group_of(sulfonylurea,type_2_diabetes).
other_drug_group_of(acarbose,type_2_diabetes).
other_drug_group_of(sitagliptin,type_2_diabetes).
other_drug_group_of(thiazolidinedione,type_2_diabetes).
other_drug_group_of(sglt2_inhibitor,type_2_diabetes).
% s203: When insulin is used in type 2 diabetes, a long-acting formulation of insulin is usually added initially, while continuing oral medications.
added_initially(long_acting_insulin,type_2_diabetes) :- uses(type_2_diabetes,insulin); not -added_initially(long_acting_insulin,type_2_diabetes).
continues(oral_medication,type_2_diabetes) :- uses(type_2_diabetes,insulin).
% s204: Some severe cases of type 2 diabetes may also be treated with insulin, which is increased gradually until glucose targets are reached.
proportion(severe_type_2_diabetes,treated_with_insulin,some).
{ treated_with(severe_type_2_diabetes,insulin) }.
increased_gradually(insulin,glucose_targets_reached).
% s205: Cardiovascular disease is a serious complication associated with diabetes, and many international guidelines recommend blood pressure treatm
serious_complication(cardiovascular_disease,diabetes_mellitus).
proportion(international_guidelines,recommend_bp_target,many).
recommends_target(international_guidelines,diabetes_patients,systolic_blood_pressure(below,140,mmhg)).
recommends_target(international_guidelines,diabetes_patients,diastolic_blood_pressure(below,90,mmhg)).
% s206: However, there is only limited evidence regarding what the lower blood pressure treatment targets for people with diabetes should be.
evidence(limited,lower_blood_pressure_targets,diabetes_patients).
% s207: A 2016 systematic review found potential harm to treating blood pressure to targets lower than 140 mmHg, and a subsequent systematic review 
found(systematic_review,2016,potential_harm,blood_pressure_target(below,140,mmhg)).
found(systematic_review,2019,no_additional_benefit,blood_pressure_target(between,130,140,mmhg)).
increased_risk(blood_pressure_target(between,130,140,mmhg),adverse_events).
% s208: 2015 American Diabetes Association recommendations are that people with diabetes and albuminuria should receive an inhibitor of the renin-an
recommends(ada,2015,renin_angiotensin_inhibitor,people_with_diabetes_albuminuria).
used_to(renin_angiotensin_inhibitor,reduce_cardiovascular_events).
used_to(renin_angiotensin_inhibitor,reduce_death).
used_to(renin_angiotensin_inhibitor,reduce_progression_risk).
progression_to(reduce_progression_risk,end_stage_renal_disease).
% s209: There is some evidence that angiotensin converting enzyme inhibitors (ACEIs) are superior to other inhibitors of the renin-angiotensin syste
evidence(some,aceis_superior_to_arbs).
evidence(some,aceis_superior_to_aliskiren).
superior_for(aceis,preventing_cardiovascular_disease).
% s210: Although a more recent review found similar effects of angiotensin converting enzyme inhibitors (ACEIs) and angiotensin receptor blockers (A
found(recent_review,similar_effects,aceis,arbs,cardiovascular_and_renal_outcomes).
% s211: There is no evidence that combining ACEIs and ARBs provides additional benefits in people with diabetes.
-provides_benefit(combining_aceis_arbs,additional,diabetes_patients).
% s212: The use of aspirin to prevent cardiovascular disease in diabetes is controversial.
controversial(aspirin,preventing_cardiovascular_disease,diabetes_mellitus).
% s213: Aspirin is recommended by some in people at high risk of cardiovascular disease; however, routine use of aspirin has not been found to impro
recommended_by(aspirin,some,high_cardiovascular_risk_people).
-improves(routine_aspirin,outcomes_in_uncomplicated_diabetes).
% s214: 2015 American Diabetes Association recommendations for aspirin use (based on expert consensus or clinical experience) are that low-dose aspi
recommends(ada,2015,low_dose_aspirin,adults_with_diabetes).
reasonable(low_dose_aspirin,adults_with_diabetes) :- cardiovascular_risk(adults_with_diabetes,intermediate).
risk(cardiovascular_disease,10,years,between,5,10,percent).
basis(ada_aspirin_recommendation,expert_consensus).
basis(ada_aspirin_recommendation,clinical_experience).
% s215: National guidelines for England and Wales by the National Institute for Health and Care Excellence (NICE) recommend against the use of aspir
applies_to(nice,england_and_wales).
recommends_against(nice,aspirin,diabetes_without_cvd).
applies_to(diabetes_without_cvd,type_1_diabetes).
applies_to(diabetes_without_cvd,type_2_diabetes).
% s216: Weight loss surgery in those with obesity and type 2 diabetes is often an effective measure.
effective(weight_loss_surgery,obesity_with_type_2_diabetes) :- not -effective(weight_loss_surgery,obesity_with_type_2_diabetes).
% s217: Many people with obesity and type 2 diabetes are able to maintain normal blood sugar levels with little or no medications following weight l
decreased(long_term_mortality,weight_loss_surgery).
% s218: There is, however, a short-term mortality risk of less than 1% from weight loss surgery.
short_term_mortality_risk(weight_loss_surgery,below,1,percent).
% s219: The body mass index cutoffs for when surgery is appropriate are not yet clear.
-clear(bmi_cutoffs_for_surgery).
% s220: It is recommended that this option be considered in those who are unable to get both their weight and blood sugar under control.
recommended_considered(weight_loss_surgery,uncontrolled_weight_and_glucose).
% s221: A pancreas transplant is occasionally considered for people with type 1 diabetes who have severe complications of their disease, including e
{ considered(pancreas_transplant,type_1_severe_complications) }.
includes_complication(type_1_severe_complications,end_stage_kidney_disease).
requires(end_stage_kidney_disease,kidney_transplantation).
% s222: Diabetic peripheral neuropathy (DPN) affects 30% of all diabetes patients.
prevalence(diabetic_peripheral_neuropathy,diabetes_patients,30,percent).
% s223: When diabetic peripheral neuropathy (DPN) is superimposed with nerve compression, DPN may be treatable with multiple nerve decompressions.
{ treatable(diabetic_peripheral_neuropathy,multiple_nerve_decompression) } :- superimposed(diabetic_peripheral_neuropathy,nerve_compression).
% s224: The theory is that diabetic peripheral neuropathy (DPN) predisposes peripheral nerves to compression at anatomical sites of narrowing, and t
theory(diabetic_peripheral_neuropathy,predisposes,peripheral_nerves,compression).
location(compression,anatomical_narrowing_sites).
proportion(dpn_symptoms,attributable_to_nerve_compression,majority).
treatable(nerve_compression).
-attributable_to(dpn_symptoms,diabetic_peripheral_neuropathy_itself).
% s225: The multiple nerve decompression surgery is associated with lower pain scores, higher two-point discrimination (a measure of sensory improve
associated_with(multiple_nerve_decompression,lower_pain_scores).
associated_with(multiple_nerve_decompression,higher_two_point_discrimination).
measure_of(two_point_discrimination,sensory_improvement).
associated_with(multiple_nerve_decompression,lower_ulceration_rate).
associated_with(lower_extremity_decompression,fewer_falls).
associated_with(multiple_nerve_decompression,fewer_amputations).
% s226: In countries using a general practitioner system, such as the United Kingdom, diabetes care may take place mainly outside hospitals, with ho
{ diabetes_care_location(countries_with_gp_system,outside_hospitals) }.
example(united_kingdom,countries_with_gp_system).
hospital_specialist_care_used_only(complications).
hospital_specialist_care_used_only(difficult_blood_sugar_control).
hospital_specialist_care_used_only(research_projects).
% s227: In other circumstances, general practitioners and specialists share diabetes care in a team approach.
shares_care(general_practitioner,specialist,other_circumstances).
approach(diabetes_care,team).
% s228: Evidence has shown that social prescribing led to slight improvements in blood sugar control for people with type 2 diabetes.
evidence(social_prescribing,slight_improvement,blood_sugar_control,type_2_diabetes).
% s229: Home telehealth support can be an effective diabetes management technique.
{ effective(home_telehealth_support,diabetes_management) }.
% s230: The use of technology to deliver educational programs for adults with type 2 diabetes includes computer-based self-management interventions 
applies_to(technology_educational_programs,adults_with_type_2_diabetes).
includes(technology_educational_programs,computer_based_interventions).
purpose(computer_based_interventions,tailored_responses).
purpose(computer_based_interventions,facilitate_self_management).
% s231: There is no adequate evidence to support effects of computer-based self-management interventions for adults with type 2 diabetes on choleste
example(physical_activity_levels,behavioral_change).
example(diet,behavioral_change).
-adequate_evidence(computer_based_interventions,cholesterol).
-adequate_evidence(computer_based_interventions,blood_pressure).
-adequate_evidence(computer_based_interventions,behavioral_change).
-adequate_evidence(computer_based_interventions,depression).
-adequate_evidence(computer_based_interventions,weight).
-adequate_evidence(computer_based_interventions,quality_of_life).
-adequate_evidence(computer_based_interventions,biological_outcomes).
-adequate_evidence(computer_based_interventions,cognitive_outcomes).
-adequate_evidence(computer_based_interventions,emotional_outcomes).
% s232: An estimated 382 million people worldwide had diabetes in 2013 up from 108 million in 1980.
estimated_cases(diabetes_mellitus,worldwide,2013,382000000).
estimated_cases(diabetes_mellitus,worldwide,1980,108000000).
higher_than(estimated_cases_2013,estimated_cases_1980).
% s233: Accounting for the shifting age structure of the global population, the prevalence of diabetes is 8.8% among adults, nearly double the rate 
prevalence(diabetes_mellitus,adults,"8.8",percent).
prevalence_1980(diabetes_mellitus,adults,"4.7",percent).
adjusted_for(prevalence,age_structure).
nearly_double(prevalence_2013,prevalence_1980).
% s234: Type 2 diabetes makes up about 90% of the cases of diabetes.
share_of_cases(type_2_diabetes,diabetes_mellitus,90,percent).
% s235: Some data indicate diabetes rates are roughly equal in women and men, but male excess in diabetes has been found in many populations with hi
{ equal_rates(diabetes_mellitus,women,men) }.
evidence(some_data,equal_rates_women_men).
{ cause(sex_differences_insulin_sensitivity,male_excess) }.
{ cause(obesity_consequences,male_excess) }.
{ cause(regional_body_fat_deposition,male_excess) }.
{ cause(high_blood_pressure,male_excess) }.
{ cause(tobacco_smoking,male_excess) }.
{ cause(alcohol_intake,male_excess) }.
found(male_excess,diabetes_mellitus,populations_high_incidence).
proportion(populations_high_incidence,male_excess_found,many).
incidence(populations_high_incidence,type_2_diabetes,high).
% s236: The WHO estimates that diabetes resulted in 1.5 million deaths in 2012, making diabetes the 8th leading cause of death.
estimates(who,deaths(diabetes_mellitus,2012,1500000)).
leading_cause_of_death_rank(diabetes_mellitus,8).
% s237: However, another 2.2 million deaths worldwide were attributable to high blood glucose and the increased risks of cardiovascular disease and 
deaths_attributable(high_blood_glucose,worldwide,2200000).
lead_to(cardiovascular_disease,premature_death) :- not -lead_to(cardiovascular_disease,premature_death).
lead_to(kidney_failure,premature_death) :- not -lead_to(kidney_failure,premature_death).
listed_as_underlying_cause(cardiovascular_disease,death_certificates) :- not -listed_as_underlying_cause(cardiovascular_disease,death_certificates).
-listed_as_underlying_cause(diabetes_mellitus,death_certificates).
example(kidney_failure,associated_complication).
% s238: For example, in 2017, the International Diabetes Federation (IDF) estimated that diabetes resulted in 4.0 million deaths worldwide, using mo
estimates(idf,deaths(diabetes_mellitus,2017,4000000)).
method(idf_estimate,modeling).
includes(idf_estimate,direct_and_indirect_deaths).
% s239: Diabetes occurs throughout the world but is more common (especially type 2) in more developed countries.
occurs_throughout(diabetes_mellitus,worldwide).
more_common(diabetes_mellitus,more_developed_countries).
more_common(type_2_diabetes,more_developed_countries).
% s240: The greatest increase in diabetes rates has, however, been seen in low- and middle-income countries, where more than 80% of diabetic deaths 
greatest_increase(diabetes_mellitus,low_income_countries).
greatest_increase(diabetes_mellitus,middle_income_countries).
share_of_deaths(diabetic_deaths,low_income_countries,above,80,percent).
share_of_deaths(diabetic_deaths,middle_income_countries,above,80,percent).
% s241: The fastest increase in diabetes prevalence is expected to occur in Asia and Africa, where most people with diabetes will probably live in 2
fastest_increase_expected(diabetes_mellitus,asia).
fastest_increase_expected(diabetes_mellitus,africa).
lives_in(diabetes_patients,asia_and_africa,2030) :- not -lives_in(diabetes_patients,asia_and_africa,2030).
% s242: The increase in diabetes rates in developing countries follows the trend of urbanization and lifestyle changes, including increasingly seden
follows(diabetes_increase_developing_countries,urbanization).
follows(diabetes_increase_developing_countries,lifestyle_changes).
includes(lifestyle_changes,sedentary_lifestyle).
includes(lifestyle_changes,less_physically_demanding_work).
includes(lifestyle_changes,global_nutrition_transition).
marked_by(global_nutrition_transition,increased_intake_unhealthy_foods).
property(unhealthy_foods,energy_dense).
property(unhealthy_foods,nutrient_poor).
high_in(unhealthy_foods,sugar) :- not -high_in(unhealthy_foods,sugar).
high_in(unhealthy_foods,saturated_fat) :- not -high_in(unhealthy_foods,saturated_fat).
alias(western_style_diet,unhealthy_foods).
% s243: The global number of diabetes cases might increase by 48% between 2017 and 2045.
{ increase(diabetes_cases,worldwide,48,percent,2017,2045) }.
% s244: As of 2020, 38% of all US adults had prediabetes.
prevalence(prediabetes,us_adults,38,percent).
year(prevalence_prediabetes,2020).
% s245: Prediabetes is an early stage of diabetes.
early_stage_of(prediabetes,diabetes_mellitus).
% s246: Diabetes was one of the first diseases described, with an Egyptian manuscript from c. 1500 BCE mentioning "too great emptying of the urine".
one_of_first_described(diabetes_mellitus).
date(egyptian_manuscript,1500,bce).
mentioned_in(urine_emptying_too_great,egyptian_manuscript).
% s247: The Ebers papyrus includes a recommendation for a drink to take in cases of too great emptying of the urine.
includes(ebers_papyrus,drink_recommendation).
for(drink_recommendation,urine_emptying_too_great).
% s248: The first described cases of diabetes are believed to have been type 1 diabetes.
believed(first_described_cases,type_1_diabetes).
% s249: The term "diabetes" or "to pass through" was first used in 230 BCE by the Greek Apollonius of Memphis.
first_used(term_diabetes,230,bce).
used_by(term_diabetes,apollonius_of_memphis).
meaning(diabetes,to_pass_through).
nationality(apollonius_of_memphis,greek).
% s250: Diabetes was considered rare during the time of the Roman Empire, with Galen commenting he had seen only two cases during his career.
considered_rare(diabetes_mellitus,roman_empire).
comment(galen,seen_cases,2).
context(galen_comment,career).
% s251: That diabetes was considered rare during the time of the Roman Empire is possibly due to the diet and lifestyle of the people of that time, 
{ cause(diet_and_lifestyle,rarity_in_roman_empire) }.
{ cause(late_stage_observation,rarity_in_roman_empire) }.
observed_only_in(clinical_symptoms,advanced_stage).
% s252: Galen named diabetes "diarrhea of the urine" (diarrhea urinosa).
named(galen,diabetes_mellitus,diarrhea_of_the_urine).
alias(diarrhea_urinosa,diarrhea_of_the_urine).
% s253: Indian physicians around the sixth century CE identified diabetes and classified it as madhumeha or "honey urine", noting the urine would at
identified(indian_physicians,diabetes_mellitus,sixth_century_ce).
classified_as(diabetes_mellitus,madhumeha).
meaning(madhumeha,honey_urine).
noted(indian_physicians,urine_attracts_ants).
% s254: ”But it seems more hard to demonstrate, why the Piss of such as are sick of this Distemper, is so wonderfully sweet, or should taste like Ho
difficult_to_demonstrate(diabetic_urine,sweet_taste).
expected(liquor_with_salts,saltish_more_than_sweet).
hypothesis(author,blood_dissolution,combination_of_salts).
causes(blood_dissolution,urine_flow).
% s255: But to this I easily reply, and say, that the Urin is deprived of any salt taste, in as much as several Salts that are of a different nature
-salt_taste(urine,present).
reason(urine,no_salt_taste,several_different_salts_united).
% s256: For this is evident from the manifold experiments among Chymists, that when Salts, that are of a different kind (as fixed or volatile) are m
mingled_with(salts_of_different_kind,acid).
salt_kind(fixed).
salt_kind(volatile).
reduced(sharpness,salts_of_different_kind,rebated_or_lost) :- mingled_with(salts_of_different_kind,acid).
reduced(sharpness,acid,rebated_or_lost) :- mingled_with(salts_of_different_kind,acid).
no_reason_to_wonder(urine_not_salt,diabetes_patients).
-salty(urine,diabetes_patients).
evident_from(chymists_experiments,salt_acid_mingling).
effect(salt_acid_mingling,sharpness,lost).
explained_by(-salty(urine,diabetes_patients),salt_acid_mingling).
% s257: But why the Urin of those who are sick of a Diabetes should be so wonderfully sweet, like Sugar or Honey, is a knot not easie to untie."—Tho
sweetness(urine,diabetes_patients,wonderful).
similar_to(urine_sweetness,sugar).
similar_to(urine_sweetness,honey).
stated_by(thomas_willis,1684).
difficulty_explaining(sweet_urine,diabetes_mellitus,hard).
% s258: The earliest surviving work with a detailed reference to diabetes is that of Aretaeus of Cappadocia (2nd or early 3rd century CE).
earliest_surviving_work_with_detailed_reference(aretaeus_of_cappadocia,diabetes_mellitus).
period(aretaeus_of_cappadocia,second_century_ce).
period(aretaeus_of_cappadocia,early_third_century_ce).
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
unknown_in(work_of_aretaeus,west).
unknown_until_year(work_of_aretaeus,west,1552).
published_in_year(aretaeus_latin_edition,1552).
edition_type(aretaeus_latin_edition,first).
published_in(aretaeus_latin_edition,venice).
% s262: Two types of diabetes were identified as separate conditions for the first time by the Indian physicians Sushruta and Charaka in 400–500 CE 
identified_separate_conditions(sushruta,two_types_of_diabetes).
identified_separate_conditions(charaka,two_types_of_diabetes).
nationality(sushruta,indian).
nationality(charaka,indian).
first_time_identified(two_types_of_diabetes).
associated_with(first_type_of_diabetes,youth).
associated_with(second_type_of_diabetes,overweight).
identified_in_period(two_diabetes_types,400,500,ce).
% s263: Effective treatment for diabetes was not developed until the early part of the 20th century when Canadians Frederick Banting and Charles Bes
-developed(effective_treatment,diabetes_mellitus,before_early_20th_century).
isolated_and_purified(frederick_banting,insulin).
isolated_and_purified(charles_best,insulin).
nationality(frederick_banting,canadian).
nationality(charles_best,canadian).
identified_in_year(insulin_isolation,1921).
identified_in_year(insulin_purification,1922).
enabled(insulin_isolation,effective_treatment).
% s264: The isolation and purification of insulin by Frederick Banting and Charles Best in 1921 and 1922 was followed by the development of the long
followed_by(insulin_isolation,development_of_nph).
developed_in_decade(nph,1940).
type_of(nph,long_acting_insulin).
% s265: The word diabetes (/ˌdaɪ.əˈbiːtiːz/ or /ˌdaɪ.əˈbiːtɪs/) comes from Latin diabētēs, which in turn comes from Ancient Greek διαβήτης (diabētēs
derived_from(diabetes,latin_diabetes).
derived_from(latin_diabetes,greek_diabetes).
literal_meaning(greek_diabetes,passer_through).
literal_meaning(greek_diabetes,siphon).
pronunciation(diabetes,variant_one).
pronunciation(diabetes,variant_two).
% s266: Ancient Greek physician Aretaeus of Cappadocia (fl. 2nd century CE) used the word diabetes, with the intended meaning "excessive discharge o
used_word(aretaeus_of_cappadocia,diabetes,disease_name).
intended_meaning(diabetes,excessive_discharge_of_urine).
% s267: Ultimately, the word diabetes comes from Greek διαβαίνειν (diabainein), meaning "to pass through", which is composed of δια- (dia-), meaning
derived_from(diabetes,greek_diabainein).
meaning(diabainein,to_pass_through).
composed_of(diabainein,dia).
composed_of(diabainein,bainein).
meaning(dia,through).
meaning(bainein,to_go).
% s268: The word "diabetes" is first recorded in English, in the form diabete, in a medical text written around 1425.
first_recorded_in(diabetes,english).
form(diabetes,diabete).
recorded_in_year(diabetes,english,1425).
source(diabetes_first_record,medical_text).
% s269: The word mellitus (/məˈlaɪtəs/ or /ˈmɛlɪtəs/) comes from the Classical Latin word mellītus, meaning "sweetened with honey" or "honey-sweet",
derived_from(mellitus,classical_latin_mellitus).
meaning(mellitus,sweetened_with_honey).
meaning(mellitus,honey_sweet).
root(mellitus,mel).
meaning(mel,honey).
meaning(mel,sweetness).
meaning(mel,pleasant_thing).
suffixed_with(mel,itus).
type_of(itus,adjective_forming_suffix).
similar_to(itus,ish).
similar_to(itus,al).
similar_to(itus,ite).
pronunciation(mellitus,variant_one).
pronunciation(mellitus,variant_two).
% s270: It was Thomas Willis who in 1675 added "mellitus" to the word "diabetes" as a designation for the disease, when he noticed the urine of a pe
added_word(thomas_willis,mellitus,diabetes).
identified_in_year(mellitus_addition,1675).
designation(diabetes_mellitus,disease).
noticed(thomas_willis,honey_sweet_taste,diabetic_urine).
synonym(honey_sweet_taste,glycosuria).
contrasted_with(diabetes_mellitus,diabetes_insipidus).
meaning(insipidus,tasteless).
noticed_earlier(ancient_greeks,sweet_taste,diabetic_urine).
noticed_earlier(chinese,sweet_taste,diabetic_urine).
noticed_earlier(egyptians,sweet_taste,diabetic_urine).
noticed_earlier(indians,sweet_taste,diabetic_urine).
time_before(noticed_earlier,millennia).
% s271: The 1989 "St. Vincent Declaration" was the result of international efforts to improve the care accorded to those with diabetes.
result_of(st_vincent_declaration,international_efforts).
identified_in_year(st_vincent_declaration,1989).
purpose(international_efforts,improve_care).
applies_to(improve_care,diabetes_mellitus).
% s272: Doing so is important not only in terms of quality of life and life expectancy but also economically – expenses due to diabetes have been sh
important(improving_diabetes_care,quality_of_life).
important(improving_diabetes_care,life_expectancy).
important(improving_diabetes_care,economics).
drain(expenses_of_diabetes,health_resources,major).
drain(expenses_of_diabetes,productivity_resources,major).
affects(expenses_of_diabetes,healthcare_systems).
affects(expenses_of_diabetes,governments).
% s273: Several countries established more and less successful national diabetes programmes to improve treatment of diabetes.
established(several_countries,national_diabetes_programmes).
proportion(countries,established_national_diabetes_programmes,several).
success_level(national_diabetes_programmes,mixed).
purpose(national_diabetes_programmes,improve_treatment).
applies_to(improve_treatment,diabetes_mellitus).
% s274: Diabetes stigma describes the negative attitudes, judgment, discrimination, or prejudice against people with diabetes.
definition(diabetes_stigma,negative_attitudes).
definition(diabetes_stigma,judgment).
definition(diabetes_stigma,discrimination).
definition(diabetes_stigma,prejudice).
directed_at(diabetes_stigma,diabetes_patients).
% s275: Often, diabetes stigma stems from the idea that diabetes (particularly Type 2 diabetes) resulted from poor lifestyle and unhealthy food choi
ignored_causes(diabetes_stigma,genetics).
ignored_causes(diabetes_stigma,social_determinants_of_health).
stems_from(diabetes_stigma,lifestyle_causation_belief) :- not -stems_from(diabetes_stigma,lifestyle_causation_belief).
stems_from(diabetes_stigma,food_choice_causation_belief) :- not -stems_from(diabetes_stigma,food_choice_causation_belief).
particularly(type_2_diabetes,lifestyle_causation_belief).
% s276: Manifestation of diabetes stigma can be seen throughout different cultures and contexts.
seen_in(diabetes_stigma,different_cultures).
seen_in(diabetes_stigma,different_contexts).
% s277: Scenarios of diabetes stigma include diabetes statuses affecting marriage proposals, workplace-employment, and social standing in communitie
scenario(diabetes_stigma,marriage_proposals).
scenario(diabetes_stigma,workplace_employment).
scenario(diabetes_stigma,social_standing_in_communities).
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
period_range(prevalence_rise,1990,2022,year).
faster_than(prevalence_rise,low_middle_income,high_income).
% s282: In 2022, more than half of adults aged 30 and over with diabetes were not taking medication for diabetes, and treatment coverage was lowest 
proportion_not_taking_medication(adults_with_diabetes,age(at_least,30,years),more_than_half,2022).
lowest(treatment_coverage,low_middle_income_countries,2022).
% s283: A pooled analysis of 1,108 population-based studies estimated that in most countries, especially low and middle income ones, diabetes treatm
pooled_analysis_studies(1108).
estimated(pooled_analysis,treatment_not_increased_enough,most_countries).
especially(low_middle_income_countries).
gap_treatment_coverage(women,1990,56,percentage_points).
gap_treatment_coverage(men,1990,43,percentage_points).
gap_treatment_coverage(women,2022,78,percentage_points).
gap_treatment_coverage(men,2022,71,percentage_points).
widened(gap_treatment_coverage,low_middle_income_countries,high_income_countries).
% s284: WHO reported in 2021 that essential diabetes medicines were available in only about half of facilities in low and lower middle income countr
reported_by(who,2021).
availability(essential_diabetes_medicines,facilities_globally,80,percent).
availability(essential_diabetes_medicines,low_lower_middle_income,50,percent).
% s285: The International Diabetes Federation estimated that 252 million adults aged 20–79 were unaware they had diabetes in 2024.
estimated_by(international_diabetes_federation,unaware_adults,252000000).
age_range(unaware_adults,20,79,years).
identified_in_year(estimate_unaware,2024).
% s286: Diabetes risk also differs between ethnic groups.
differs(diabetes_risk,ethnic_groups).
% s287: South Asian people tend to develop type 2 diabetes earlier in life and often at a normal body mass index.
develops_earlier(south_asian_people,type_2_diabetes) :- not -develops_earlier(south_asian_people,type_2_diabetes).
normal_bmi_at_development(south_asian_people,type_2_diabetes) :- not -normal_bmi_at_development(south_asian_people,type_2_diabetes).
% s288: In a study of British Pakistani and British Bangladeshi participants, those with a high genetic risk of both insulin deficiency and unfavour
studied(british_pakistani_participants).
studied(british_bangladeshi_participants).
earlier_diagnosis(high_genetic_risk,type_2_diabetes,8,years).
lower_bmi_at_diagnosis(high_genetic_risk,3,kg_per_m2).
compared_to(high_genetic_risk,low_genetic_risk).
genetic_risk(participants,insulin_deficiency,high).
genetic_risk(participants,unfavourable_fat_distribution,high).
% s289: Disparities in diabetes risk are also documented for Indigenous peoples.
documented(disparities_in_diabetes_risk,indigenous_peoples).
% s290: In Australia, age-standardised survey data for 2018–19 showed First Nations adults were 2.8 times as likely as non-Indigenous adults to repo
survey_data(australia,2018,2019,age_standardised).
higher_rates(first_nations_adults,remote_areas).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",report_diabetes).
likelihood_ratio(first_nations_adults,non_indigenous_adults,"2.8",report_high_glucose).
prevalence(first_nations_adults,diabetes_mellitus,17,percent).
prevalence(first_nations_adults,high_blood_glucose,17,percent).
prevalence(non_indigenous_adults,diabetes_mellitus,"6.1",percent).
prevalence(non_indigenous_adults,high_blood_glucose,"6.1",percent).
% s291: Socioeconomic disadvantage is associated with higher risk in many settings.
associated_with(socioeconomic_disadvantage,risk,higher) :- not -associated_with(socioeconomic_disadvantage,risk,higher).
setting(many).
% s292: A 2011 meta-analysis of 23 studies found that lower education, occupation and income were each associated with higher incidence of type 2 di
meta_analysis(2011,23,studies).
associated_with(lower_education,incidence_type_2_diabetes,higher).
associated_with(lower_occupation,incidence_type_2_diabetes,higher).
associated_with(lower_income,incidence_type_2_diabetes,higher).
relative_risk_range(socioeconomic_disadvantage,type_2_diabetes,"1.3","1.4").
data_limited(low_middle_income_countries).
% s293: The relationship between socioeconomic disadvantage and type 2 diabetes is less consistent elsewhere: a systematic review of studies in Chin
consistency(socioeconomic_disadvantage_type_2_diabetes,elsewhere,less).
{ associated_with(lower_education,prevalence_type_2_diabetes_china,higher) }.
unclear(income,prevalence_type_2_diabetes_china).
unclear(occupation,prevalence_type_2_diabetes_china).
noted_by(authors,opposite_pattern).
found_in(opposite_pattern,low_middle_income,some).
context(opposite_pattern,rapidly_developing_countries).
% s294: Patterns of diabetes also differ between men and women and by region.
differs(diabetes_patterns,men_women).
differs(diabetes_patterns,region).
% s295: In 2022, age-standardised diabetes prevalence was similar worldwide in women (13.9%) and men (14.3%), but was higher in men in most high-inc
prevalence(women,diabetes_mellitus,"13.9",percent).
prevalence(men,diabetes_mellitus,"14.3",percent).
similar(prevalence_women,prevalence_men).
higher_in(treatment_coverage,men,most_sub_saharan_africa).
proportion(high_income_western,prevalence_higher_in_men,most).
proportion(sub_saharan_africa,prevalence_higher_in_women,most).
proportion(latin_america_caribbean,prevalence_higher_in_women,most).
proportion(high_income_western,coverage_higher_in_women,most).
proportion(latin_america_caribbean,coverage_higher_in_women,most).
proportion(sub_saharan_africa,coverage_higher_in_men,most).
% s296: A 2023 review found that men tend to be diagnosed with type 2 diabetes at a younger age and lower BMI, and that women with type 2 diabetes h
diagnosed_younger_lower_bmi(men,type_2_diabetes) :- not -diagnosed_younger_lower_bmi(men,type_2_diabetes).
higher_relative_risk(women_with_type_2_diabetes,cardiovascular_disease_and_death).
higher_absolute_cardiovascular_mortality(men).
less_likely(women_with_type_2_diabetes,guideline_recommended_risk_reduction).
particularly(younger_women).
% s297: Racial and ethnic minorities are disproportionately affected with higher prevalence of diabetes compared to non-minority individuals.
higher_prevalence(racial_ethnic_minorities,diabetes_mellitus).
% s298: While US adults overall have a 40% chance of developing type 2 diabetes, Hispanic/Latino adults' chance of developing type 2 diabetes is mor
chance(us_adults,type_2_diabetes,40,percent).
chance(hispanic_latino_adults,type_2_diabetes,above,50,percent).
% s299: African Americans also are much more likely to be diagnosed with diabetes compared to White Americans.
more_likely_diagnosed(african_americans,diabetes_mellitus,white_americans).
% s300: Asians have increased risk of diabetes as diabetes can develop at lower BMI due to differences in visceral fat compared to other races.
increased_risk(asians,diabetes_mellitus).
develops_at_lower_body_fat(asians,diabetes_mellitus).
cause(lower_bmi_development,visceral_fat_differences).
% s301: For Asians, diabetes can develop at a younger age and lower body fat compared to other groups.
develops_at_younger_age(asians,diabetes_mellitus).
% s302: Additionally, diabetes is highly underreported in Asian American people, as 1 in 3 cases are undiagnosed compared to the average 1 in 5 for 
underreported(diabetes_mellitus,asian_americans,highly).
undiagnosed_ratio(asian_americans,1,3).
undiagnosed_ratio(nation,1,5).
% s303: People with diabetes who have neuropathic symptoms such as numbness or tingling in feet or hands are twice as likely to be unemployed as peo
likelihood_ratio(unemployed,people_with_neuropathic_symptoms,people_without_symptoms,2).
symptom(numbness,neuropathy).
symptom(tingling,neuropathy).
% s304: In 2010, diabetes-related emergency room (ER) visit rates in the United States were higher among people from the lowest income communities (
er_visit_rate(lowest_income_communities,526,per_10000,2010).
er_visit_rate(highest_income_communities,236,per_10000,2010).
higher_than(er_visit_rate,lowest_income,highest_income).
% s305: Approximately 9.4% of diabetes-related ER visits in the United States in 2010 were for the uninsured.
proportion_er_visits_uninsured("9.4",percent,2010).
% s306: Women also have worse experiences with diabetes and care for diabetes than men do.
worse_experience(women,diabetes_care,men).
% s307: Women experience more mental health issues, like eating disorders, associated with diabetes.
more_issues(women,mental_health,diabetes_mellitus).
example(eating_disorders,mental_health_issues).
% s308: Women are also three times more likely to be housebound because of societal pressures put on people with diabetes.
likelihood_ratio(women,housebound,3).
cause(housebound,societal_pressures).
% s309: Overall, women with diabetes seek out more medical help, while at the same time receiving less help than men who are the same race and econo
seeks_more_help(women_with_diabetes_mellitus).
receives_less_help(women_with_diabetes_mellitus,men_same_race_class).
% s310: Transgender people also struggle with diabetes care reporting less preferential treatment than non-transgender people.
struggle(transgender_people,diabetes_care).
less_preferential_treatment(transgender_people,non_transgender_people).
% s311: The term "type 1 diabetes" has replaced several former terms, including childhood-onset diabetes, juvenile diabetes, and insulin-dependent d
replaced(type_1_diabetes,childhood_onset_diabetes).
replaced(type_1_diabetes,juvenile_diabetes).
replaced(type_1_diabetes,insulin_dependent_diabetes_mellitus).
% s312: Likewise, the term "type 2 diabetes" has replaced several former terms, including adult-onset diabetes, obesity-related diabetes, and nonins
replaced(type_2_diabetes,adult_onset_diabetes).
replaced(type_2_diabetes,obesity_related_diabetes).
replaced(type_2_diabetes,noninsulin_dependent_diabetes_mellitus).
% s313: Beyond these two types, there is no agreed-upon standard nomenclature.
-standard_nomenclature(beyond_type_1_and_type_2).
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
most_commonly_affected(diabetes_mellitus,middle_aged_animals).
% s321: Female dogs are twice as likely to be affected as males, while according to some sources, male cats are more prone than females.
likelihood_ratio(female_dogs,male_dogs,diabetes_mellitus,2).
sex_predisposition(cats,male,diabetes_mellitus,more_prone).
source_attribution(sex_predisposition,cats,some_sources).
% s322: In both species, all breeds may be affected, but some small dog breeds are particularly likely to develop diabetes, such as Miniature Poodle
{ affected_by(dog_breeds,diabetes_mellitus) }.
{ affected_by(cat_breeds,diabetes_mellitus) }.
proportion(small_dog_breeds,particularly_likely_diabetes,some).
particularly_likely(miniature_poodle,develop,diabetes_mellitus).
small_dog_breed(miniature_poodle).
% s323: Feline diabetes is strikingly similar to human type 2 diabetes.
similar(feline_diabetes,type_2_diabetes,strikingly).
occurs_in(type_2_diabetes,humans).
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
rarity(long_term_complications,animals,much_rarer,humans).
% s329: The principles of treatment (weight loss, oral antidiabetics, subcutaneous insulin) and management of emergencies (e.g. ketoacidosis) of dia
similar(treatment_principles,animals,humans).
treatment_principle(diabetes_mellitus,weight_loss).
treatment_principle(diabetes_mellitus,oral_antidiabetics).
treatment_principle(diabetes_mellitus,subcutaneous_insulin).
similar(emergency_management,animals,humans).
emergency(diabetes_mellitus,ketoacidosis).
