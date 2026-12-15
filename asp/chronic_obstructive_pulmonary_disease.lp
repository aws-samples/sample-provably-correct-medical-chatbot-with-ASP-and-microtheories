% s0: Chronic obstructive pulmonary disease (COPD) is a long-term lung condition that makes it progressively harder to breathe.
is_a(chronic_obstructive_pulmonary_disease,lung_condition).
duration_type(chronic_obstructive_pulmonary_disease,long_term).
makes_harder(chronic_obstructive_pulmonary_disease,breathing,progressively).
abbreviation(copd,chronic_obstructive_pulmonary_disease).
% s1: Chronic obstructive pulmonary disease (COPD) occurs when the airways and lung tissue become damaged, leading to reduced airflow and reduced 
occurs_when(chronic_obstructive_pulmonary_disease,damaged,airways).
occurs_when(chronic_obstructive_pulmonary_disease,damaged,lung_tissue).
leads_to(damage_to_lungs,airflow,reduced).
leads_to(damage_to_lungs,oxygen_exchange_efficiency,reduced).
% s2: COPD develops gradually over time, and while COPD cannot currently be cured, treatments and lifestyle changes can help control symptoms and 
develops(chronic_obstructive_pulmonary_disease,gradually).
-curable(chronic_obstructive_pulmonary_disease,currently).
{ helps_control(treatment,symptom) }.
{ helps_control(lifestyle_change,symptom) }.
{ slows(treatment,disease_progression) }.
{ slows(lifestyle_change,disease_progression) }.
% s3: Early diagnosis and prompt treatment of COPD are recommended.
recommended(early_diagnosis,chronic_obstructive_pulmonary_disease).
recommended(prompt_treatment,chronic_obstructive_pulmonary_disease).
% s4: COPD includes two related lung problems: chronic bronchitis and emphysema.
includes(chronic_obstructive_pulmonary_disease,chronic_bronchitis).
includes(chronic_obstructive_pulmonary_disease,emphysema).
related(chronic_bronchitis,emphysema).
% s5: Chronic bronchitis involves ongoing inflammation of the airways, causing excess mucus production, coughing, and chest discomfort.
involves(chronic_bronchitis,inflammation,airways).
duration_type(inflammation,ongoing).
causes(chronic_bronchitis,mucus_production,excess).
causes(chronic_bronchitis,cough,present).
causes(chronic_bronchitis,chest_discomfort,present).
% s6: Emphysema involves damage to the small air sacs in the lungs, which reduces the lungs' ability to transfer oxygen into the bloodstream.
involves(emphysema,damage,air_sacs).
size(air_sacs,small).
reduces(emphysema,oxygen_transfer_to_bloodstream,lungs).
% s7: Many people with COPD experience shortness of breath, persistent cough, wheezing, and reduced exercise tolerance.
proportion(copd_patient,shortness_of_breath,many).
proportion(copd_patient,persistent_cough,many).
proportion(copd_patient,wheezing,many).
proportion(copd_patient,reduced_exercise_tolerance,many).
% s8: COPD symptoms can become more severe during acute flare-ups, which can be triggered by viral and bacterial infections and exposure to irrita
{ triggers(viral_infection,acute_flare_up) }.
{ triggers(bacterial_infection,acute_flare_up) }.
{ triggers(irritant_exposure,acute_flare_up) }.
{ severity(copd_symptom,more_severe,acute_flare_up) }.
% s9: People with COPD generally display a combination of these symptoms, and are likely to have additional health issues.
has_symptom_combination(copd_patient) :- not -has_symptom_combination(copd_patient).
has_additional_health_issues(copd_patient) :- not -has_additional_health_issues(copd_patient).
% s10: COPD can develop due to multiple factors, most often involving long-term exposure to lung irritants.
{ develops_due_to(chronic_obstructive_pulmonary_disease,multiple_factors) }.
develops_due_to(chronic_obstructive_pulmonary_disease,long_term_irritant_exposure) :- not -develops_due_to(chronic_obstructive_pulmonary_disease,long_term_irritant_exposure).
% s11: The strongest risk factors for COPD are tobacco smoke, air pollution, and workplace dust and chemical fumes.
strongest_risk_factor(tobacco_smoke,chronic_obstructive_pulmonary_disease).
strongest_risk_factor(air_pollution,chronic_obstructive_pulmonary_disease).
strongest_risk_factor(workplace_dust,chronic_obstructive_pulmonary_disease).
strongest_risk_factor(workplace_fumes,chronic_obstructive_pulmonary_disease).
% s12: Smoke from fuels used for cooking and heating is a primary risk factor for COPD in some places, particularly for women and young children.
primary_risk_factor(fuel_smoke,chronic_obstructive_pulmonary_disease,some_places).
used_for(fuel_smoke_source,cooking).
used_for(fuel_smoke_source,heating).
particularly_affects(fuel_smoke,women).
particularly_affects(fuel_smoke,young_children).
% s13: Factors affecting lung development in early life such as respiratory infections, poor nutrition, and physical inactivity, can increase risk 
{ increases_risk_later(respiratory_infection_early_life,chronic_obstructive_pulmonary_disease) }.
{ increases_risk_later(poor_nutrition_early_life,chronic_obstructive_pulmonary_disease) }.
{ increases_risk_later(physical_inactivity_early_life,chronic_obstructive_pulmonary_disease) }.
affects(early_life_factor,lung_development).
% s14: Genetics can also play a role in COPD.
{ plays_role(genetics,chronic_obstructive_pulmonary_disease) }.
% s15: The diagnosis of COPD is usually confirmed using lung function tests that measure how well air moves in and out of the lungs.
confirms_diagnosis(lung_function_test,chronic_obstructive_pulmonary_disease) :- not -confirms_diagnosis(lung_function_test,chronic_obstructive_pulmonary_disease).
measures(lung_function_test,air_movement).
measures(lung_function_test,air_movement_direction,into_lungs).
measures(lung_function_test,air_movement_direction,out_of_lungs).
% s16: While COPD cannot currently be cured, COPD treatment can significantly improve quality of life.
{ improves(copd_treatment,quality_of_life,significantly) }.
% s17: Common treatments for COPD include inhaled medications that help open the airways, pulmonary rehabilitation programmes that improve fitness 
common_treatment(inhaled_medication,chronic_obstructive_pulmonary_disease).
common_treatment(pulmonary_rehabilitation,chronic_obstructive_pulmonary_disease).
common_treatment(oxygen_therapy,chronic_obstructive_pulmonary_disease).
used_to(inhaled_medication,open_airways).
used_to(pulmonary_rehabilitation,improve_fitness).
used_to(pulmonary_rehabilitation,improve_breathing_control).
used_for(oxygen_therapy,copd_patient).
severity(copd_patient,advanced).
% s18: Quitting smoking is strongly recommended for people with COPD, as is reducing exposure to other lung irritants.
strongly_recommended(quitting_smoking,copd_patient).
strongly_recommended(reducing_irritant_exposure,copd_patient).
% s19: As of 2021, COPD affected about 213 million people worldwide.
affected_count(chronic_obstructive_pulmonary_disease,worldwide,213,million,2021).
approximately(affected_count_2021).
% s20: COPD typically occurs in people over the age of 35–40, and risk of COPD increases with age.
occurs_in(chronic_obstructive_pulmonary_disease,people,age(above,35,years)) :- not -occurs_in(chronic_obstructive_pulmonary_disease,people,age(above,35,years)).
occurs_in(chronic_obstructive_pulmonary_disease,people,age(at_least,40,years)) :- not -occurs_in(chronic_obstructive_pulmonary_disease,people,age(at_least,40,years)).
increases_with(risk,chronic_obstructive_pulmonary_disease,age).
% s21: In 2021, COPD was the fourth-biggest cause of death, responsible for approximately 5% of total deaths.
cause_of_death_rank(chronic_obstructive_pulmonary_disease,4,2021).
share_of_deaths(chronic_obstructive_pulmonary_disease,5,percent,2021).
approximately(share_of_deaths_2021).
% s22: Almost 90% of COPD deaths in those under 70 years of age occur in low and middle income countries.
share_of_deaths_in(chronic_obstructive_pulmonary_disease,age(below,70,years),low_income_countries,at_least,90,percent).
share_of_deaths_in(chronic_obstructive_pulmonary_disease,age(below,70,years),middle_income_countries,at_least,90,percent).
% s23: The number of COPD deaths is projected to increase further because of continued exposure to risk factors and an ageing population.
projected(copd_deaths,increase,further).
projected_because(copd_deaths,continued_risk_factor_exposure).
projected_because(copd_deaths,ageing_population).
% s24: The Global Initiative for Chronic Obstructive Lung Disease (GOLD) defines COPD as a lung condition with multiple underlying causes, characte
defines(gold,chronic_obstructive_pulmonary_disease,lung_condition).
has_cause(chronic_obstructive_pulmonary_disease,multiple_causes).
characterized_by(chronic_obstructive_pulmonary_disease,shortness_of_breath).
characterized_by(chronic_obstructive_pulmonary_disease,cough).
characterized_by(chronic_obstructive_pulmonary_disease,mucus).
duration_type(respiratory_symptoms,long_lasting).
{ flares_up(respiratory_symptoms,intermittently) }.
% s25: COPD symptoms are due to impairments of the airways (bronchitis, bronchiolitis) or small air sacs of the lungs (emphysema) that cause persis
example_of(bronchitis,airway_impairment).
example_of(bronchiolitis,airway_impairment).
example_of(emphysema,air_sac_impairment).
causes(airway_impairment,airflow_obstruction,persistent).
progressive(airflow_obstruction) :- not -progressive(airflow_obstruction).
caused_by(copd_symptom,airway_impairment).
caused_by(copd_symptom,air_sac_impairment).
% s26: A cardinal symptom of COPD is chronic and progressive shortness of breath.
cardinal_symptom(shortness_of_breath,chronic_obstructive_pulmonary_disease).
duration_type(shortness_of_breath,chronic).
progressive(shortness_of_breath).
% s27: Breathlessness is often the most distressing symptom of COPD, causing anxiety and the level of disability that is experienced.
most_distressing_symptom(breathlessness,chronic_obstructive_pulmonary_disease) :- not -most_distressing_symptom(breathlessness,chronic_obstructive_pulmonary_disease).
causes(breathlessness,anxiety).
causes(breathlessness,disability_level).
% s28: Symptoms of wheezing and chest tightness associated with breathlessness in COPD can vary over the course of a day or between days and are no
associated_with(wheezing,breathlessness,chronic_obstructive_pulmonary_disease).
associated_with(chest_tightness,breathlessness,chronic_obstructive_pulmonary_disease).
{ varies(wheezing,during_day) }.
{ varies(wheezing,between_days) }.
{ varies(chest_tightness,during_day) }.
{ varies(chest_tightness,between_days) }.
-always_present(wheezing).
-always_present(chest_tightness).
% s29: Chest tightness in COPD often follows exertion.
follows(chest_tightness,exertion) :- not -follows(chest_tightness,exertion).
% s30: People experiencing distress may naturally adopt a sitting posture, leaning forward with their hands on their knees, known as the tripod pos
{ adopts_posture(person_in_distress,tripod_position) }.
posture_feature(tripod_position,sitting).
posture_feature(tripod_position,leaning_forward).
posture_feature(tripod_position,hands_on_knees).
% s31: The tripod position can help to decrease breathlessness by stabilizing and lifting the shoulder girdle.
{ decreases(tripod_position,breathlessness) }.
mechanism(tripod_position,stabilizing_shoulder_girdle).
mechanism(tripod_position,lifting_shoulder_girdle).
% s32: People with more advanced COPD may also breathe through pursed lips, which can improve shortness of breath.
{ improves(pursed_lip_breathing,shortness_of_breath) }.
{ breathes_through(copd_patient,pursed_lips) }.
% s33: Shortness of breath often results in reduced physical activity, and low physical activity levels are associated with worse outcomes.
causes(shortness_of_breath,reduced_physical_activity) :- not -causes(shortness_of_breath,reduced_physical_activity).
associated_with(reduced_physical_activity,worse_outcomes).
% s34: People with COPD often have increased breathlessness and frequent colds before seeking treatment.
has_before_treatment(copd_patient,increased_breathlessness) :- not -has_before_treatment(copd_patient,increased_breathlessness).
has_before_treatment(copd_patient,frequent_colds) :- not -has_before_treatment(copd_patient,frequent_colds).
% s35: In severe and very severe cases of COPD, there may be constant tiredness, weight loss, muscle loss, and anorexia.
{ symptom(constant_tiredness,chronic_obstructive_pulmonary_disease,severe) }.
{ symptom(weight_loss,chronic_obstructive_pulmonary_disease,severe) }.
{ symptom(muscle_loss,chronic_obstructive_pulmonary_disease,severe) }.
{ symptom(anorexia,chronic_obstructive_pulmonary_disease,severe) }.
{ symptom(constant_tiredness,chronic_obstructive_pulmonary_disease,very_severe) }.
{ symptom(weight_loss,chronic_obstructive_pulmonary_disease,very_severe) }.
{ symptom(muscle_loss,chronic_obstructive_pulmonary_disease,very_severe) }.
{ symptom(anorexia,chronic_obstructive_pulmonary_disease,very_severe) }.
% s36: The first symptom of COPD to appear is usually a chronic cough, which may or may not bring up thick slippery fluid (referred to as sputum, m
first_symptom(chronic_cough,chronic_obstructive_pulmonary_disease) :- not -first_symptom(chronic_cough,chronic_obstructive_pulmonary_disease).
{ brings_up(chronic_cough,sputum) }.
synonym(sputum,mucus).
synonym(sputum,phlegm).
description(sputum,thick_slippery_fluid).
% s37: Coughing up mucus can be intermittent and may be difficult to evaluate.
{ intermittent(coughing_up_mucus) }.
{ difficult_to_evaluate(coughing_up_mucus) }.
% s38: A productive cough that brings up mucus is seen in less than 30% of COPD cases.
proportion_of_cases(productive_cough,chronic_obstructive_pulmonary_disease,below,30,percent).
% s39: Sometimes, limited airflow may develop without a cough in COPD.
{ develops_without(limited_airflow,cough,chronic_obstructive_pulmonary_disease) }.
% s40: Symptoms are usually worse in the morning.
worse_in(symptom,morning) :- not -worse_in(symptom,morning).
% s41: Depending on social or cultural factors, mucus may be swallowed or spat out.
{ swallowed(mucus) }.
{ spat_out(mucus) }.
depends_on(mucus_handling,social_factor).
depends_on(mucus_handling,cultural_factor).
% s42: A chronic productive cough may result from the release of too much mucus within the airways.
{ results_from(chronic_productive_cough,excess_mucus_release) }.
% s43: When a chronic productive cough persists for more than three months each year for at least two years, it is called chronic bronchitis.
defined_as(chronic_bronchitis,chronic_productive_cough_duration(above,3,months,yearly,at_least,2,years)).
% s44: Chronic bronchitis can occur before the restricted airflow diagnostic of COPD.
{ occurs_before(chronic_bronchitis,restricted_airflow_diagnosis) }.
% s45: People with COPD tend to under-report symptoms, and may assume that symptoms result from short-term irritation rather than underlying change
under_reports(copd_patient,symptom) :- not -under_reports(copd_patient,symptom).
{ assumes(copd_patient,short_term_irritation) }.
-assumes(copd_patient,lung_function_change).
% s46: In severe COPD, vigorous coughing may lead to rib fractures or to a brief loss of consciousness.
{ leads_to(vigorous_coughing,rib_fracture,severe_copd) }.
{ leads_to(vigorous_coughing,brief_unconsciousness,severe_copd) }.
% s47: An acute exacerbation of COPD is a sudden flare-up or worsening of signs and symptoms that lasts from several days to two weeks.
is_a(acute_exacerbation,flare_up).
duration(acute_exacerbation,between,several_days,2,weeks).
description(acute_exacerbation,sudden_worsening).
description(acute_exacerbation,worsening_of_symptoms).
description(acute_exacerbation,worsening_of_signs).
% s48: Worsening of COPD symptoms can involve increased breathlessness, an increase in mucus volume, a change in mucus character, or a change in co
involves(symptom_worsening,increased_breathlessness).
involves(symptom_worsening,increased_mucus_volume).
involves(symptom_worsening,changed_mucus_character).
involves(symptom_worsening,changed_cough).
involves(symptom_worsening,changed_wheeze).
% s49: A commonly found sign of chronic obstructive pulmonary disease is air trapping, difficulty in breathing out fully.
commonly_found(air_trapping,chronic_obstructive_pulmonary_disease).
description(air_trapping,difficulty_breathing_out_fully).
% s50: Acute exacerbations (flare-ups) of chronic obstructive pulmonary disease are often associated with inflammation resulting from viral or bact
associated_with(acute_exacerbation,inflammation) :- not -associated_with(acute_exacerbation,inflammation).
caused_by(inflammation,viral_infection).
caused_by(inflammation,bacterial_infection).
caused_by(inflammation,environmental_irritation).
% s51: Viral infections such as the common cold account for 70% of flare-ups of chronic obstructive pulmonary disease.
share_of_flare_ups(viral_infection,70,percent).
example_of(common_cold,viral_infection).
% s52: Colds more often occur during the winter months, but can occur at any time.
occurs_in(cold,winter) :- not -occurs_in(cold,winter).
{ occurs_in(cold,any_time) }.
% s53: Bacterial respiratory infections are the second most frequent triggers of flare-ups, including Haemophilus influenzae, Pseudomonas aeruginos
second_most_frequent_trigger(bacterial_respiratory_infection,flare_up).
example_of(haemophilus_influenzae,bacterial_respiratory_infection).
example_of(pseudomonas_aeruginosa,bacterial_respiratory_infection).
example_of(streptococcus_pneumoniae,bacterial_respiratory_infection).
% s54: Bacterial infections that trigger flare-ups may occur in combination with viral infections or be secondary to viral infections.
{ occurs_with(bacterial_infection,viral_infection) }.
{ secondary_to(bacterial_infection,viral_infection) }.
% s55: Environmental insults that can trigger acute flare-ups include exposure to smoking, use of solid fuels, and other sources of indoor or outdo
{ triggers(smoking_exposure,acute_flare_up) }.
{ triggers(solid_fuel_use,acute_flare_up) }.
{ triggers(air_pollution,acute_flare_up) }.
% s56: Exposure to tobacco smoke can be either active or passive.
{ exposure_type(tobacco_smoke,active) }.
{ exposure_type(tobacco_smoke,passive) }.
% s57: Smoke from wildfires is an increasing risk in many parts of the world due to climate change.
increasing_risk(wildfire_smoke,many_parts_of_world).
caused_by(increase_in_wildfire_smoke,climate_change).
% s58: The United States Environmental Protection Agency recommends the use of well-fitting particulate masks, which give more effective protection
more_effective_protection(particulate_mask,dust_mask).
used_against(particulate_mask,wildfire_fine_particles).
recommends(us_epa,well_fitting_particulate_mask).
% s59: The same advice, to use well-fitting particulate masks, is offered by governments in Canada and Australia regarding forest fires.
recommends(government_of_canada,well_fitting_particulate_mask).
recommends(government_of_australia,well_fitting_particulate_mask).
regarding(recommendation,forest_fire).
% s60: The risk of developing a COPD flare-up is higher in women; in people with one or more flare-ups in the last year; in those with more severe 
higher_risk(flare_up,women).
measured_by(severity,lung_function_test).
higher_risk(flare_up,chronic_bronchitis).
higher_risk(flare_up,gastroesophageal_reflux).
higher_risk(flare_up,pulmonary_hypertension).
higher_risk(flare_up,pulmonary_embolism).
higher_risk(flare_up,prior_flare_up_group).
prior_flare_ups(prior_flare_up_group,last_year,at_least,1).
higher_risk(flare_up,severe_copd).
% s61: People with two or more COPD flare-ups a year are associated with worse disease progression and are classed as frequent exacerbators.
associated_with(flare_up_frequency(at_least,2,yearly),worse_disease_progression).
classed_as(flare_up_frequency(at_least,2,yearly),frequent_exacerbator).
% s62: More COPD flare-ups are associated with more rapid decline in lung function, lower quality of life, and higher morbidity and mortality.
associated_with(more_flare_ups,lung_function_decline,more_rapid).
associated_with(more_flare_ups,quality_of_life,lower).
associated_with(more_flare_ups,morbidity,higher).
associated_with(more_flare_ups,mortality,higher).
% s63: Frailty in ageing is linked to more COPD flare-ups and hospitalizations.
linked_to(frailty,more_flare_ups).
linked_to(frailty,hospitalization).
context(frailty,ageing).
% s64: COPD often occurs along with multiple other conditions (comorbidities) affecting the body's systems.
occurs_with(chronic_obstructive_pulmonary_disease,comorbidity) :- not -occurs_with(chronic_obstructive_pulmonary_disease,comorbidity).
has_many(chronic_obstructive_pulmonary_disease,comorbidity,multiple).
affects(comorbidity,body_system).
% s65: This reflects both shared risk factors and the role of inflammation in illness.
reflects(comorbidity_in_copd,shared_risk_factor).
reflects(comorbidity_in_copd,inflammation_role).
role_in(inflammation,illness).
% s66: Compared to people of the same age without COPD, people with COPD have higher rates of cardiovascular disease, respiratory conditions (lung 
is_a(lung_cancer,respiratory_condition).
is_a(pneumonia,respiratory_condition).
is_a(asthma,respiratory_condition).
is_a(osteoporosis,musculoskeletal_condition).
is_a(depression,neuropsychiatric_condition).
is_a(dementia,neuropsychiatric_condition).
is_a(anxiety,neuropsychiatric_condition).
is_a(diabetes_mellitus,metabolic_disorder).
is_a(metabolic_syndrome,metabolic_disorder).
is_a(chronic_kidney_disease,metabolic_disorder).
is_a(skeletal_muscle_dysfunction,metabolic_disorder).
higher_rate(chronic_obstructive_pulmonary_disease,cardiovascular_disease,people_without_copd,same_age).
higher_rate(chronic_obstructive_pulmonary_disease,respiratory_condition,people_without_copd,same_age).
higher_rate(chronic_obstructive_pulmonary_disease,musculoskeletal_condition,people_without_copd,same_age).
higher_rate(chronic_obstructive_pulmonary_disease,neuropsychiatric_condition,people_without_copd,same_age).
higher_rate(chronic_obstructive_pulmonary_disease,metabolic_disorder,people_without_copd,same_age).
% s67: Cognitive impairment is common in those with COPD, as cognitive impairment is for other lung conditions that affect airflow.
common(cognitive_impairment,chronic_obstructive_pulmonary_disease).
common(cognitive_impairment,lung_condition_affecting_airflow).
% s68: Cognitive impairment is associated with the declining ability to cope with the basic activities of daily living.
associated_with(cognitive_impairment,declining_ability,cope_with_activities).
activity_type(cope_with_activities,activities_of_daily_living).
activity_level(activities_of_daily_living,basic).
% s69: People with COPD have up to 83% higher risk of pneumonia, atrial fibrillation, and heart failure, and 78% higher risk of depression.
higher_risk(chronic_obstructive_pulmonary_disease,pneumonia,at_most,83,percent).
higher_risk(chronic_obstructive_pulmonary_disease,atrial_fibrillation,at_most,83,percent).
higher_risk(chronic_obstructive_pulmonary_disease,heart_failure,at_most,83,percent).
higher_risk(chronic_obstructive_pulmonary_disease,depression,at_most,78,percent).
% s70: Metabolic syndrome has been seen to affect up to 50% percent of those with COPD and significantly affects the outcomes of COPD.
affects_proportion(metabolic_syndrome,chronic_obstructive_pulmonary_disease,at_most,50,percent).
affects_outcomes(metabolic_syndrome,chronic_obstructive_pulmonary_disease,significantly).
% s71: When metabolic syndrome occurs with COPD, there is more systemic inflammation.
systemic_inflammation(metabolic_syndrome_with_copd,more).
% s72: Metabolic syndrome on its own has a high rate of morbidity and mortality, and the rate of morbidity and mortality is amplified when metaboli
morbidity_mortality_rate(metabolic_syndrome,high).
amplified(morbidity_mortality_rate,metabolic_syndrome_with_copd).
% s73: When metabolic syndrome occurs with COPD, there is also an associated risk of developing pulmonary hypertension, which leads to worse outcom
risk_of(metabolic_syndrome_with_copd,pulmonary_hypertension).
leads_to(pulmonary_hypertension,worse_outcomes).
includes(worse_outcomes,risk_of_death).
% s74: The likelihood that pulmonary hypertension will complicate COPD has been reported as 39%.
reported_likelihood(pulmonary_hypertension,complicates,chronic_obstructive_pulmonary_disease,39,percent).
% s75: Of the people with COPD listed for lung transplantation, 82% were documented as having pulmonary hypertension.
documented_proportion(lung_transplant_listed_copd,pulmonary_hypertension,82,percent).
% s76: Other complications of COPD include reduced quality of life and increased disability, cor pulmonale, chest infections, secondary polycythemi
complication(chronic_obstructive_pulmonary_disease,reduced_quality_of_life).
complication(chronic_obstructive_pulmonary_disease,increased_disability).
complication(chronic_obstructive_pulmonary_disease,cor_pulmonale).
complication(chronic_obstructive_pulmonary_disease,chest_infection).
complication(chronic_obstructive_pulmonary_disease,secondary_polycythemia).
complication(chronic_obstructive_pulmonary_disease,respiratory_failure).
complication(chronic_obstructive_pulmonary_disease,pneumothorax).
complication(chronic_obstructive_pulmonary_disease,cachexia).
is_a(cachexia,muscle_wasting).
% s77: Tuberculosis is a risk factor for the development of COPD, and is also a potential comorbidity of COPD.
risk_factor(tuberculosis,chronic_obstructive_pulmonary_disease).
{ comorbidity(tuberculosis,chronic_obstructive_pulmonary_disease) }.
% s78: In cases of COVID-19, COPD patients were at higher risk for severe complications, including hospitalization, intensive care unit admission, 
higher_risk(copd_patient,severe_complication,covid_19).
includes(severe_complication,hospitalization).
includes(severe_complication,intensive_care_unit_admission).
includes(severe_complication,mortality).
% s79: COPD patients were also likely to exhibit symptoms of long COVID involving persistent respiratory symptoms, fatigue, and cognitive dysfuncti
exhibits(copd_patient,long_covid) :- not -exhibits(copd_patient,long_covid).
includes(long_covid,persistent_respiratory_symptom).
includes(long_covid,fatigue).
includes(long_covid,cognitive_dysfunction).
% s80: Differentiating COVID-19 symptoms from a COPD exacerbation is difficult; when symptoms include loss of taste or smell, COVID-19 should be su
difficult(differentiating,covid_19_symptom,copd_exacerbation).
suspect(covid_19) :- symptom(loss_of_taste).
suspect(covid_19) :- symptom(loss_of_smell).
% s81: People with COPD have more health issues than those without COPD.
more_health_issues(chronic_obstructive_pulmonary_disease,people_without_copd).
% s82: Multimorbidity is associated with a worse COPD prognosis.
associated_with(multimorbidity,worse_prognosis,chronic_obstructive_pulmonary_disease).
% s83: People with COPD are more likely to die of respiratory or heart-related causes than those without COPD, and to die at younger ages.
more_likely_die_of(chronic_obstructive_pulmonary_disease,respiratory_cause,people_without_copd).
more_likely_die_of(chronic_obstructive_pulmonary_disease,heart_related_cause,people_without_copd).
dies_at_age(chronic_obstructive_pulmonary_disease,younger,people_without_copd).
% s84: People with COPD often die as a result of comorbidities rather than from respiratory problems.
die_of(chronic_obstructive_pulmonary_disease,comorbidity) :- not -die_of(chronic_obstructive_pulmonary_disease,comorbidity).
-die_of(chronic_obstructive_pulmonary_disease,respiratory_problem) :- die_of(chronic_obstructive_pulmonary_disease,comorbidity); not die_of(chronic_obstructive_pulmonary_disease,respiratory_problem).
% s85: Categorizing COPD in terms of subtypes can support more targeted treatment approaches for COPD patients.
supports(subtype_categorization,targeted_treatment,chronic_obstructive_pulmonary_disease).
% s86: A phenotype refers to a collection of observable characteristics, including symptoms, frequency of episodes, and other details of patient hi
refers_to(phenotype,observable_characteristics).
includes(phenotype,symptom).
includes(phenotype,episode_frequency).
includes(phenotype,patient_history_detail).
used_in(phenotype,clinical_practice).
% s87: An endotype links observable traits such as those of a phenotype (symptoms, frequency of episodes, and other details of patient history) to 
links(endotype,observable_trait,underlying_mechanism).
includes(observable_trait,symptom).
includes(observable_trait,episode_frequency).
includes(observable_trait,patient_history_detail).
% s88: One phenotype may be related to multiple endotypes.
{ related(phenotype,endotype) }.
has_many(phenotype,endotype,multiple).
% s89: A genotype is based on the presence or absence of a genetic factor and the genetic factor's effects on underlying mechanisms.
based_on(genotype,genetic_factor_presence_absence).
based_on(genotype,genetic_factor_effects).
effect_on(genetic_factor,underlying_mechanism).
% s90: An etiotype is a grouping based on contributory causes.
is_a(etiotype,grouping).
based_on(etiotype,contributory_cause).
% s91: Individuals can be affected by multiple causes.
{ affected_by(individual,multiple_causes) }.
% s92: Specific causes may be related to particular phenotypes.
{ related(specific_cause,particular_phenotype) }.
% s93: Historically, phenotypic definitions of COPD have often focused on symptoms of emphysema and chronic bronchitis.
focused_on(phenotypic_definition,symptoms_of_emphysema,historically) :- not -focused_on(phenotypic_definition,symptoms_of_emphysema,historically).
focused_on(phenotypic_definition,chronic_bronchitis_symptoms,historically) :- not -focused_on(phenotypic_definition,chronic_bronchitis_symptoms,historically).
% s94: Emphysema involves enlarged air sacs in the lungs (alveoli) whose walls break down resulting in permanent damage to the lung tissue.
involves(emphysema,enlarged_alveoli).
wall_breakdown(alveolus,emphysema).
results_in(wall_breakdown,permanent_lung_tissue_damage).
% s95: Emphysema can exist without airflow limitation, but emphysema commonly involves airflow limitation.
{ exists_without(emphysema,airflow_limitation) }.
involves(emphysema,airflow_limitation) :- not -involves(emphysema,airflow_limitation).
% s96: Other structural abnormalities can also limit airflow.
{ limits(other_structural_abnormality,airflow) }.
% s97: Chronic bronchitis is defined as a productive cough that is present for at least three months each year for two years.
defined_as(chronic_bronchitis,productive_cough(at_least,3,months,yearly,2,years)).
% s98: Chronic bronchitis does not always result in airflow limitation, although the risk of developing COPD is great.
-always(results_in(chronic_bronchitis,airflow_limitation)).
risk(chronic_bronchitis,chronic_obstructive_pulmonary_disease,great).
% s99: Early categorizations of chronic obstructive pulmonary disease patients grouped patients as type A and type B based on physical symptoms.
grouped_as(early_categorization,type_a,type_b).
based_on(early_categorization,physical_symptom).
% s100: Type A (emphysema types) were known as pink puffers due to their pink complexion, fast breathing rate, and pursed lips.
known_as(type_a,pink_puffer).
is_a(emphysema_type,type_a).
reason(pink_puffer,pink_complexion).
reason(pink_puffer,fast_breathing_rate).
reason(pink_puffer,pursed_lips).
% s101: Type B (chronic bronchitic types) were referred to as blue bloaters due to low oxygen levels causing a bluish color to the skin and lips and
known_as(type_b,blue_bloater).
is_a(chronic_bronchitic_type,type_b).
reason(blue_bloater,swollen_ankles).
reason(blue_bloater,low_oxygen_level).
causes(low_oxygen_level,bluish_skin).
causes(low_oxygen_level,bluish_lips).
% s102: Recently, it has been suggested that the early phenotypes of type A (pink puffers) and type B (blue bloaters) may reflect unique underlying 
{ reflects(type_a,emphysematous_phenotype) }.
{ reflects(type_b,chronic_bronchitis_phenotype) }.
involves(emphysematous_phenotype,alveoli_destruction).
associated_with(chronic_bronchitis_phenotype,airway_inflammation).
suggested_recently(reflects_unique_mechanisms).
% s103: Most people with COPD have a combination of symptoms reflecting both emphysema and airway disease.
proportion(chronic_obstructive_pulmonary_disease,symptoms_of_emphysema,most).
proportion(chronic_obstructive_pulmonary_disease,symptoms_of_airway_disease,most).
% s104: COPD is complex and is increasingly recognized as a diverse group of disorders with differing risk factors and clinical courses.
complex(chronic_obstructive_pulmonary_disease).
increasingly_recognized_as(chronic_obstructive_pulmonary_disease,diverse_group_of_disorders).
differs(chronic_obstructive_pulmonary_disease,risk_factor).
differs(chronic_obstructive_pulmonary_disease,clinical_course).
% s105: COPD being recognized as a complex, diverse group of disorders with differing risk factors and clinical courses has resulted in other subtyp
results_in(recognition_as_diverse,proposed_subtype).
results_in(recognition_as_diverse,proposed_phenotype).
% s106: A common phenotype of COPD is the frequent exacerbator, someone who has had two or more flare-ups within a year.
common(frequent_exacerbator,phenotype).
defined_as(frequent_exacerbator,flare_ups(at_least,2,within_year)).
% s107: Frequent exacerbators have a poor prognosis, so identifying frequent exacerbators and preventing further flare-ups is a major concern.
prognosis(frequent_exacerbator,poor).
major_concern(identifying_frequent_exacerbator).
major_concern(preventing_flare_ups).
recommended_because(identifying_frequent_exacerbator,poor_prognosis).
% s108: Asthma-COPD overlap (ACO phenotype), a condition with clinical features of both asthma and COPD, is another proposed subtype of COPD.
proposed_subtype(asthma_copd_overlap,chronic_obstructive_pulmonary_disease).
has_feature(asthma_copd_overlap,asthma).
has_feature(asthma_copd_overlap,chronic_obstructive_pulmonary_disease).
also_called(asthma_copd_overlap,aco_phenotype).
% s109: Asthma-COPD overlap is considered by some to be a separate medical condition.
considered_separate_condition(asthma_copd_overlap).
proportion(observers,considered_separate_condition,some).
% s110: A pulmonary vascular COPD phenotype has been described involving cardiovascular dysfunction.
described(pulmonary_vascular_phenotype,chronic_obstructive_pulmonary_disease).
involves(pulmonary_vascular_phenotype,cardiovascular_dysfunction).
% s111: A molecular phenotype of CFTR dysfunction is shared between COPD and cystic fibrosis.
shared_between(cftr_dysfunction_phenotype,chronic_obstructive_pulmonary_disease,cystic_fibrosis).
% s112: A combined phenotype of chronic bronchitis and bronchiectasis has been described in chronic obstructive pulmonary disease, with a difficulty
described(combined_phenotype,chronic_obstructive_pulmonary_disease).
includes(combined_phenotype,chronic_bronchitis).
includes(combined_phenotype,bronchiectasis).
difficult(determining,best_treatment,combined_phenotype).
% s113: The identification and recognition of different chronic obstructive pulmonary disease phenotypes can guide appropriate treatment approaches.
can_guide(phenotype_identification,treatment_approach,chronic_obstructive_pulmonary_disease).
% s114: The alpha-1 antitrypsin deficiency (AATD) genetic subtype of chronic obstructive pulmonary disease involves a rare mutation in the SERPINA1 
genetic_subtype(alpha_1_antitrypsin_deficiency,chronic_obstructive_pulmonary_disease).
involves(alpha_1_antitrypsin_deficiency,serpina1_mutation).
rare(serpina1_mutation).
linked_to(serpina1_mutation,proteinase_antiprotease_imbalance).
% s115: In the alpha-1 antitrypsin deficiency (AATD) genotype, unchecked activity of elastase in white blood cells, called neutrophils leads to earl
leads_to(unchecked_elastase_activity,early_onset_emphysema).
activity_in(elastase,neutrophil).
is_a(neutrophil,white_blood_cell).
occurs_in(unchecked_elastase_activity,alpha_1_antitrypsin_deficiency).
% s116: A treatment for the alpha-1 antitrypsin deficiency (AATD) type of COPD has been proposed, involving intravenous administration of purified A
proposed_treatment(purified_aat_protein,alpha_1_antitrypsin_deficiency).
administered(purified_aat_protein,intravenous).
% s117: An endotype of chronic obstructive pulmonary disease is defined in terms of a biological or molecular mechanism that explains why a given pa
defined_as(endotype,biological_or_molecular_mechanism).
explains(endotype,specific_observable_disease_features).
% s118: Two well-defined COPD endotypes are related to inflammation mechanisms of white blood cells in the immune system.
has_many(chronic_obstructive_pulmonary_disease,well_defined_endotype,2).
related_to(well_defined_endotype,white_blood_cell_inflammation).
% s119: The types of white blood cells involved in the two well-defined COPD endotypes are neutrophils and eosinophils.
involved_in(neutrophil,well_defined_endotype).
involved_in(eosinophil,well_defined_endotype).
% s120: Neutrophils are a type of white blood cell that deals with injury and infection.
deals_with(neutrophil,injury).
deals_with(neutrophil,infection).
% s121: Environmental stressors (e.g., cigarette smoke, air pollution) induce neutrophil-associated inflammation in airways, resulting in the releas
induces(environmental_stressor,neutrophil_associated_inflammation).
example_of(cigarette_smoke,environmental_stressor).
example_of(air_pollution,environmental_stressor).
results_in(neutrophil_associated_inflammation,release_of_chemical_messengers).
includes(chemical_messengers,interleukin_1).
includes(chemical_messengers,interleukin_8).
includes(chemical_messengers,th17).
includes(chemical_messengers,other_chemical_messenger).
% s122: The neutrophil-associated inflammation in airways that results in the release of interleukin (IL)−1, IL-8, Th17, and other chemical messenge
called(neutrophil_associated_inflammation,neutrophil_centric_inflammasome_pathway).
called(neutrophil_associated_inflammation,t2_low_copd).
% s123: Patients with the neutrophil-centric inflammasome pathway, or "T2-low" COPD, have elevated levels of IL-17 and other neutrophil proteins.
elevated_level(t2_low_copd_patient,interleukin_17).
elevated_level(t2_low_copd_patient,neutrophil_protein).
% s124: The symptoms of patients with the neutrophil-centric inflammasome pathway, or "T2-low" COPD, align with the classical smoking-associated chr
aligns_with(t2_low_copd_symptoms,smoking_chronic_bronchitis).
phenotype_type(smoking_chronic_bronchitis,classical).
% s125: The neutrophil-centric inflammasome pathway, or "T2-low" COPD, endotype is associated with accelerated decline in lung function and recurren
associated_with(t2_low_copd,accelerated_lung_function_decline).
associated_with(t2_low_copd,recurrent_infectious_flare_up).
% s126: Eosinophils are white blood cells involved in allergies and asthma.
is_a(eosinophil,white_blood_cell).
involved_in(eosinophil,allergy).
involved_in(eosinophil,asthma).
% s127: The mechanisms involved are similar to those in allergen response and asthma.
similar_to(eosinophil_mechanism,allergen_response).
similar_to(eosinophil_mechanism,asthma).
% s128: In a pathway known as IgE-independent mast cell activation, mast cells release inflammatory chemical messengers (histamine and tryptase), st
releases(mast_cell,histamine).
releases(mast_cell,tryptase).
is_a(histamine,inflammatory_chemical_messenger).
is_a(tryptase,inflammatory_chemical_messenger).
stimulates(mast_cell,type_2_helper_cell).
produces(type_2_helper_cell,interleukin_4).
produces(type_2_helper_cell,interleukin_5).
produces(type_2_helper_cell,interleukin_13).
is_a(interleukin_4,cytokine).
is_a(interleukin_5,cytokine).
is_a(interleukin_13,cytokine).
occurs_in_pathway(mast_cell_activation,ige_independent_pathway).
independent_of(ige_independent_pathway,ige).
% s129: The IgE-independent mast cell activation pathway drives eosinophil-induced inflammation and mucus production.
drives(ige_independent_pathway,eosinophil_induced_inflammation).
drives(ige_independent_pathway,mucus_production).
% s130: Eosinophil-induced inflammation and mucus production driven by the IgE-independent mast cell activation pathway is called eosinophil-depende
called(eosinophil_induced_inflammation,eosinophil_dependent_type_2_immunity).
called(mucus_production,eosinophil_dependent_type_2_immunity).
called(eosinophil_induced_inflammation,t2_high_copd).
called(mucus_production,t2_high_copd).
% s131: 20–40% of COPD patients display activation of type 2 immune pathways with elevated eosinophil counts in blood or sputum.
proportion_of(copd_patient,type_2_immune_pathway_activation,between,20,40,percent).
displays(copd_patient,type_2_immune_pathway_activation).
displays(copd_patient,eosinophil_count,elevated,blood).
displays(copd_patient,eosinophil_count,elevated,sputum).
% s132: COPD patients with activation of type 2 immune pathways and elevated eosinophil counts in blood or sputum have "asthma-like" symptoms and a 
symptom(type_2_copd_patient,asthma_like_symptoms).
risk(type_2_copd_patient,flare_up,higher).
risk(type_2_copd_patient,hospitalization,higher).
% s133: The "T2-high" endotype of COPD may overlap with the ACO phenotype.
{ overlaps_with(t2_high_copd,asthma_copd_overlap) }.
% s134: In 2023, the Global Initiative for Chronic Obstructive Lung Disease (GOLD) recognized the variety of causes contributing to COPD by introduc
introduced_in_year(gold_etiotype_classification,2023).
introduced_by(gold_etiotype_classification,gold).
recognized_by(gold,variation_in_copd_causes).
purpose(gold_etiotype_classification,categorize_copd).
categorized_by(chronic_obstructive_pulmonary_disease,cause).
categorized_by(chronic_obstructive_pulmonary_disease,risk_factor).
synonym(etiotype,copd_category).
% s135: The 2023 GOLD report identifies seven distinct COPD etiotypes:
identifies_count(gold_2023_report,copd_etiotype,7).
% s136: This framework better reflects variation in COPD causes and disease progression in global populations.
better_reflects(gold_etiotype_classification,variation_in_copd_causes).
better_reflects(gold_etiotype_classification,variation_in_disease_progression).
applies_to(gold_etiotype_classification,global_populations).
% s137: In low-and middle-income countries, COPD related to the burning of organic materials as fuels (COPD-P) and to repeated childhood respiratory
caused_by(copd_p,burning_of_organic_fuels).
caused_by(copd_i,repeated_childhood_respiratory_infections).
more_common_in(copd_p,low_income_countries).
more_common_in(copd_p,middle_income_countries).
more_common_in(copd_i,low_income_countries).
more_common_in(copd_i,middle_income_countries).
% s138: Identification of the causes of COPD has implications for COPD management.
implication_for(identification_of_copd_causes,copd_management).
% s139: Some COPD etiotypes can be related to specific clinical phenotypes.
{ related_to(copd_etiotype,clinical_phenotype) }.
% s140: For example, biomass and pollution-associated COPD (COPD-P) tends to involve greater tissue damage to small airways and airflow obstruction.
involves(copd_p,small_airway_tissue_damage) :- not -involves(copd_p,small_airway_tissue_damage).
involves(copd_p,airflow_obstruction) :- not -involves(copd_p,airflow_obstruction).
synonym(copd_p,biomass_copd).
synonym(copd_p,pollution_associated_copd).
% s141: Tobacco-related disease (COPD-C) involves more damage to air sacs and reduces oxygen transfer to the bloodstream.
involves(copd_c,air_sac_damage,more).
reduces(copd_c,oxygen_transfer_to_bloodstream).
synonym(copd_c,tobacco_related_copd).
% s142: Identification of such differences between COPD-P and COPD-C emphasizes the need to address underlying issues.
difference(copd_p,copd_c).
identified(difference,copd_p,copd_c).
emphasizes_need(difference,addressing_underlying_issues).
% s143: Health programs to improve early-life lung development can be part of COPD prevention and management.
{ part_of(lung_development_program,copd_prevention) }.
{ part_of(lung_development_program,copd_management) }.
improves(lung_development_program,lung_development,early_life).
% s144: Providing clean-energy cooking fuels reduces exposure to biomass.
reduces(clean_energy_cooking_fuel,biomass_exposure).
% s145: Vaccination can help to prevent respiratory infections such as influenza, pneumococcus, and RSV, and reduce dangerous COPD flare-ups.
{ prevents(vaccination,influenza) }.
{ prevents(vaccination,pneumococcal_infection) }.
{ prevents(vaccination,rsv_infection) }.
{ reduces(vaccination,copd_flare_up) }.
severity(copd_flare_up,dangerous).
% s146: COPD tends to develop as a result of exposure to harmful particles or gases, including tobacco smoke, that irritate the lungs.
irritates(harmful_particle_or_gas,lung).
develops_from(chronic_obstructive_pulmonary_disease,harmful_particle_exposure) :- not -develops_from(chronic_obstructive_pulmonary_disease,harmful_particle_exposure).
develops_from(chronic_obstructive_pulmonary_disease,harmful_gas_exposure) :- not -develops_from(chronic_obstructive_pulmonary_disease,harmful_gas_exposure).
includes(harmful_particle_exposure,tobacco_smoke).
includes(harmful_gas_exposure,tobacco_smoke).
% s147: Exposure to harmful particles or gases that irritate the lungs causes significant or long-term inflammation that interacts with individual h
severity(lung_inflammation,significant).
duration(lung_inflammation,long_term).
interacts_with(lung_inflammation,host_factor).
causes(harmful_particle_exposure,lung_inflammation).
causes(harmful_gas_exposure,lung_inflammation).
% s148: The greatest risk factor for the development of COPD is tobacco smoke, accounting for up to 70% of cases in first-world countries.
greatest_risk_factor(tobacco_smoke,chronic_obstructive_pulmonary_disease).
accounts_for(tobacco_smoke,copd_case,at_most,70,percent,first_world_countries).
% s149: Exposure to tobacco smoke can be either active (smoking yourself) or passive (living in a house where someone else smokes).
exposure_type(tobacco_smoke,active).
exposure_type(tobacco_smoke,passive).
defined_as(active,smoking_yourself).
defined_as(passive,living_with_smoker).
% s150: Up to 30% of COPD cases occur in people who have never smoked, and many heavy smokers do not develop COPD, so other factors also need to be 
occurs_in(copd_case,never_smokers,at_most,30,percent).
proportion(heavy_smoker,not_developing_copd,many).
needs_consideration(other_factor,chronic_obstructive_pulmonary_disease).
% s151: These other factors include exposure to indoor and outdoor pollutants, particulate matter, allergens, occupational exposure, and host factor
includes(other_factor,indoor_pollutant_exposure).
includes(other_factor,outdoor_pollutant_exposure).
includes(other_factor,particulate_matter).
includes(other_factor,allergen).
includes(other_factor,occupational_exposure).
includes(other_factor,host_factor).
% s152: In developing countries, poorly ventilated cooking and heating fires are a common cause of COPD, particularly for women and young children.
common_cause(poorly_ventilated_fire,chronic_obstructive_pulmonary_disease,developing_countries).
is_a(poorly_ventilated_fire,cooking_fire).
is_a(poorly_ventilated_fire,heating_fire).
particularly_affects(poorly_ventilated_fire,women).
particularly_affects(poorly_ventilated_fire,young_children).
% s153: COPD is also caused by exposure to occupational irritants such as dust from farming (e.g. grains), manufacturing (e.g. cadmium dust or fumes
causes(occupational_irritant,chronic_obstructive_pulmonary_disease).
example_of(farming_dust,occupational_irritant).
example_of(grain_dust,farming_dust).
example_of(manufacturing_dust,occupational_irritant).
example_of(cadmium_dust,manufacturing_dust).
example_of(cadmium_fumes,manufacturing_dust).
example_of(mining_dust,occupational_irritant).
example_of(construction_dust,occupational_irritant).
% s154: The three main types of construction dust are silica dust, non-silica dust (e.g., dust from gypsum, cement, limestone, marble, and dolomite)
main_type_count(construction_dust,3).
main_type(silica_dust,construction_dust).
main_type(non_silica_dust,construction_dust).
main_type(wood_dust,construction_dust).
example_of(gypsum_dust,non_silica_dust).
example_of(cement_dust,non_silica_dust).
example_of(limestone_dust,non_silica_dust).
example_of(marble_dust,non_silica_dust).
example_of(dolomite_dust,non_silica_dust).
% s155: Host factors for COPD include genetic susceptibility.
host_factor(genetic_susceptibility,chronic_obstructive_pulmonary_disease).
% s156: Alpha-1 antitrypsin deficiency (A1AD) is an important genetic risk factor for COPD.
genetic_risk_factor(alpha_1_antitrypsin_deficiency,chronic_obstructive_pulmonary_disease).
importance(alpha_1_antitrypsin_deficiency,important).
% s157: It is advised that everybody with COPD be screened for Alpha-1 antitrypsin deficiency (A1AD).
applies_to(advised_screening,everybody).
advised_screening(copd_patient,alpha_1_antitrypsin_deficiency).
% s158: Other host factors for COPD are associated with poverty, physical inactivity and ageing.
host_factor(poverty,chronic_obstructive_pulmonary_disease).
host_factor(low_physical_activity,chronic_obstructive_pulmonary_disease).
host_factor(ageing,chronic_obstructive_pulmonary_disease).
% s159: The role of changes in lung function throughout life is increasingly being recognized in COPD.
increasingly_recognized(lung_function_change_role,chronic_obstructive_pulmonary_disease).
time_span(lung_function_change_role,throughout_life).
% s160: Early-life factors can contribute to abnormal lung development and increase the risk of chronic obstructive pulmonary disease (COPD) in late
{ contributes_to(early_life_factor,abnormal_lung_development) }.
{ increases_risk(early_life_factor,chronic_obstructive_pulmonary_disease,later_life) }.
% s161: Many early-life risk factors for COPD could be prevented, such as poor nutrition, low physical activity, early alcohol consumption, and expo
proportion(early_life_risk_factor,preventable,many).
early_life_risk_factor(poor_nutrition,chronic_obstructive_pulmonary_disease).
early_life_risk_factor(low_physical_activity,chronic_obstructive_pulmonary_disease).
early_life_risk_factor(early_alcohol_consumption,chronic_obstructive_pulmonary_disease).
early_life_risk_factor(smoking_exposure,chronic_obstructive_pulmonary_disease).
early_life_risk_factor(biomass_fume_exposure,chronic_obstructive_pulmonary_disease).
% s162: Another host factor for COPD that can arise during development is airway branching variation.
{ arises_during_development(airway_branching_variation) }.
host_factor(airway_branching_variation,chronic_obstructive_pulmonary_disease).
% s163: In Europe, airway hyperresponsiveness is rated as the second most important risk factor for COPD after smoking.
risk_factor_rank(airway_hyperresponsiveness,chronic_obstructive_pulmonary_disease,second,europe).
ranked_after(airway_hyperresponsiveness,smoking).
% s164: It can contribute to asthma, which is recognized as an additional risk factor.
{ contributes_to(airway_hyperresponsiveness,asthma) }.
risk_factor(asthma,chronic_obstructive_pulmonary_disease).
additional(asthma,risk_factor).
% s165: Alcohol abuse can lead to alcoholic lung disease and is seen to be an independent risk factor for COPD.
{ leads_to(alcohol_abuse,alcoholic_lung_disease) }.
independent_risk_factor(alcohol_abuse,chronic_obstructive_pulmonary_disease).
% s166: Mucociliary clearance is disrupted by chronic exposure to alcohol; macrophage activity is diminished and an inflammatory response promoted.
disrupts(chronic_alcohol_exposure,mucociliary_clearance).
diminishes(chronic_alcohol_exposure,macrophage_activity).
promotes(chronic_alcohol_exposure,inflammatory_response).
% s167: The damage from chronic alcohol exposure leads to a susceptibility for infection, which is increased when combined with smoking.
leads_to(chronic_alcohol_damage,infection_susceptibility).
increased_by(infection_susceptibility,smoking).
% s168: Smoking induces the upregulation of the expression of ACE2, a receptor for the SARS-CoV-2 virus.
induces(smoking,ace2_expression_upregulation).
receptor_for(ace2,sars_cov_2).
% s169: The greatest risk factor for the development of COPD globally is tobacco smoking.
greatest_risk_factor(tobacco_smoking,chronic_obstructive_pulmonary_disease,globally).
% s171: The second most frequent substance that is smoked, after tobacco, is marijuana.
second_most_frequent_smoked_substance(marijuana).
most_frequent_smoked_substance(tobacco).
% s172: Although marijuana smoking carries a lower risk for COPD than tobacco smoking, chronic marijuana smoking is still associated with increased 
lower_risk(marijuana_smoking,tobacco_smoking,chronic_obstructive_pulmonary_disease).
associated_with(chronic_marijuana_smoking,increased_respiratory_symptoms).
similar_to(increased_respiratory_symptoms,chronic_bronchitis_symptoms).
% s173: The highest level of risk for COPD is associated with smoking both marijuana and tobacco.
highest_risk(smoking_marijuana_and_tobacco,chronic_obstructive_pulmonary_disease).
% s174: Smoking both marijuana and tobacco carries a higher symptom burden and greater risk of developing COPD compared to smoking tobacco only or t
higher_than(symptom_burden_dual_smoking,symptom_burden_tobacco_only).
higher_than(symptom_burden_dual_smoking,symptom_burden_marijuana_only).
higher_than(copd_risk_dual_smoking,copd_risk_tobacco_only).
higher_than(copd_risk_dual_smoking,copd_risk_marijuana_only).
% s175: Vaping is also associated with an increased risk of COPD.
associated_with(vaping,increased_risk,chronic_obstructive_pulmonary_disease).
% s176: Smokers and ex-smokers have a higher rate of developing COPD.
higher_rate(smokers,developing,chronic_obstructive_pulmonary_disease).
higher_rate(ex_smoker,developing,chronic_obstructive_pulmonary_disease).
% s177: In high-income countries, smoking is associated with over 70% of COPD cases, while in low and middle income countries, smoking accounts for 
associated_with(smoking,copd_case,above,70,percent,high_income_countries).
accounts_for(smoking,copd_case,between,30,40,percent,low_income_countries).
accounts_for(smoking,copd_case,between,30,40,percent,middle_income_countries).
% s178: In the United States and United Kingdom, of those with COPD, 80–95% are either current or previous smokers.
proportion_of(copd_patient,current_or_previous_smoker,between,80,95,percent,united_states).
proportion_of(copd_patient,current_or_previous_smoker,between,80,95,percent,united_kingdom).
% s179: About 20% of those who smoke will develop COPD, and about 50% of heavy smokers will get COPD.
will_develop(smokers,chronic_obstructive_pulmonary_disease,20,percent,about).
will_develop(heavy_smoker,chronic_obstructive_pulmonary_disease,50,percent,about).
% s180: Several studies indicate that women are more susceptible than men to the harmful effects of tobacco smoke.
more_susceptible(women,men,tobacco_smoke_harm).
proportion(study,women_susceptibility_finding,several).
% s181: Given the same amount of cigarette smoking, women have a higher risk of COPD than men.
higher_risk(women,men,chronic_obstructive_pulmonary_disease) :- same_cigarette_smoking_amount.
% s182: Women who smoke during pregnancy, and during the early life of their child, also increase risk of their child's later development of COPD.
increases_risk(smoking_during_pregnancy,child_later_copd).
increases_risk(smoking_during_early_life,child_later_copd).
% s183: Epigenetic studies support the link between women smoking during pregnancy and during the early life of their child and increased risk of th
differentially_methylated(acsf3,smoke_exposed_fetal_lung).
identified_as_key_regulator(acsf3,chronic_obstructive_pulmonary_disease,integrative_study).
supports(epigenetic_study,maternal_smoking_copd_link).
link_between(maternal_smoking_copd_link,maternal_smoking,child_later_copd).
% s184: Inhaled smoke triggers the excessive release of proteases.
triggers(inhaled_smoke,protease_release,excessive).
% s185: The excessive release of proteases degrades elastin, the major component of the walls of alveoli, the small air sacs in the lungs.
degrades(excessive_protease_release,elastin).
major_component_of(elastin,alveolus_wall).
is_a(alveolus,small_air_sac).
located_in(alveolus,lung).
% s186: Damage to the cell walls interferes with their ability to transfer oxygen from the lungs to the bloodstream.
interferes_with(cell_wall_damage,oxygen_transfer_to_bloodstream).
% s187: Smoke also interferes with cilia, limiting the cilia's ability to clear mucus, cellular debris and unwanted fluid from airways in the respir
interferes_with(smoke,cilia).
limits(smoke,cilia_clearance_of_mucus).
limits(smoke,cilia_clearance_of_debris).
limits(smoke,cilia_clearance_of_fluid).
% s188: Other methods of inhaling tobacco smoke, such as cigar, pipe, water-pipe, and hookah use, also confer a risk.
confers_risk(cigar_smoking,chronic_obstructive_pulmonary_disease).
confers_risk(pipe_smoking,chronic_obstructive_pulmonary_disease).
confers_risk(water_pipe_smoking,chronic_obstructive_pulmonary_disease).
confers_risk(hookah_use,chronic_obstructive_pulmonary_disease).
% s189: Water-pipe or hookah smoke appears to be as harmful or even more harmful than smoking cigarettes.
as_harmful_as(water_pipe_smoke,cigarette_smoke) :- not -as_harmful_as(water_pipe_smoke,cigarette_smoke).
{ more_harmful_than(water_pipe_smoke,cigarette_smoke) }.
% s191: Both cannabis and tobacco smoke contain toxic and carcinogenic compounds such as polycyclic aromatic hydrocarbons (PAHs), volatile organic c
contains(cannabis_smoke,polycyclic_aromatic_hydrocarbons).
contains(cannabis_smoke,volatile_organic_compounds).
contains(cannabis_smoke,reactive_oxygen_species).
contains(tobacco_smoke,polycyclic_aromatic_hydrocarbons).
contains(tobacco_smoke,volatile_organic_compounds).
contains(tobacco_smoke,reactive_oxygen_species).
property(cannabis_smoke,toxic).
property(cannabis_smoke,carcinogenic).
property(tobacco_smoke,toxic).
property(tobacco_smoke,carcinogenic).
% s192: Polycyclic aromatic hydrocarbons (PAHs), volatile organic compounds (VOCs), and reactive oxygen species (ROS) cause DNA, cell, and tissue da
causes(polycyclic_aromatic_hydrocarbons,dna_damage).
causes(polycyclic_aromatic_hydrocarbons,cell_damage).
causes(polycyclic_aromatic_hydrocarbons,tissue_damage).
causes(volatile_organic_compounds,dna_damage).
causes(volatile_organic_compounds,cell_damage).
causes(volatile_organic_compounds,tissue_damage).
causes(reactive_oxygen_species,dna_damage).
causes(reactive_oxygen_species,cell_damage).
causes(reactive_oxygen_species,tissue_damage).
mechanism(polycyclic_aromatic_hydrocarbons,damage,oxidative_stress).
mechanism(polycyclic_aromatic_hydrocarbons,damage,chronic_inflammation).
mechanism(volatile_organic_compounds,damage,oxidative_stress).
mechanism(volatile_organic_compounds,damage,chronic_inflammation).
mechanism(reactive_oxygen_species,damage,oxidative_stress).
mechanism(reactive_oxygen_species,damage,chronic_inflammation).
involved_in(oxidative_stress,chronic_obstructive_pulmonary_disease).
involved_in(chronic_inflammation,chronic_obstructive_pulmonary_disease).
% s193: However, there are differences in the effects of marijuana and tobacco use.
differs(effect,marijuana_use,tobacco_use).
% s194: Tobacco smoke has a bronchoconstrictive effect that tightens smooth muscle in the lungs, contributing to coughing, wheezing, and tightness i
has_effect(tobacco_smoke,bronchoconstriction).
tightens(tobacco_smoke,lung_smooth_muscle).
contributes_to(tobacco_smoke,cough).
contributes_to(tobacco_smoke,wheezing).
contributes_to(tobacco_smoke,chest_tightness).
% s195: In contrast, marijuana use has a bronchodilatory effect that can temporarily counteract airflow obstruction.
has_effect(marijuana_use,bronchodilation).
{ counteracts(marijuana_use,airflow_obstruction,temporarily) }.
% s196: At lower levels (a few joints per month), cannabis smoking may not cause the type of structural damage in small airways that occurs in tobac
{ -causes(cannabis_smoking,structural_damage_small_airways) } :- usage_level(cannabis_smoking,lower).
usage_level(cannabis_smoking,lower,few,joints,monthly).
causes(tobacco_smoking,structural_damage_small_airways).
leads_to(structural_damage_small_airways,airflow_limitation).
leads_to(structural_damage_small_airways,severe_shortness_of_breath).
% s197: In contrast, heavier and prolonged cannabis use (>20 uses per month) leads to chronic inflammation and impaired function in large airways, l
leads_to(cannabis_use(above,20,uses,monthly),chronic_inflammation_large_airways).
leads_to(cannabis_use(above,20,uses,monthly),impaired_function_large_airways).
due_to(chronic_inflammation_large_airways,polycyclic_aromatic_hydrocarbons) :- not -due_to(chronic_inflammation_large_airways,polycyclic_aromatic_hydrocarbons).
due_to(chronic_inflammation_large_airways,volatile_organic_compounds) :- not -due_to(chronic_inflammation_large_airways,volatile_organic_compounds).
due_to(impaired_function_large_airways,polycyclic_aromatic_hydrocarbons) :- not -due_to(impaired_function_large_airways,polycyclic_aromatic_hydrocarbons).
due_to(impaired_function_large_airways,volatile_organic_compounds) :- not -due_to(impaired_function_large_airways,volatile_organic_compounds).
% s198: Chronic cannabis use is associated with increased respiratory symptoms similar to those in chronic bronchitis, including cough, mucus produc
associated_with(chronic_cannabis_use,increased_respiratory_symptoms).
includes(increased_respiratory_symptoms,cough).
includes(increased_respiratory_symptoms,mucus_production).
includes(increased_respiratory_symptoms,wheezing).
% s199: One study reported that the damaging effects on large airway function of a single cannabis joint were comparable to 2.5 to 5 tobacco cigaret
reported_by(study,comparable_damage(cannabis_joint,1,tobacco_cigarettes,between,25,5,tenths)).
damages(cannabis_joint,large_airway_function).
% s200: Also, marijuana smokers typically reported the onset of respiratory symptoms ten years earlier than tobacco smokers.
earlier_onset(marijuana_smokers,respiratory_symptoms,tobacco_smokers,10,years) :- not -earlier_onset(marijuana_smokers,respiratory_symptoms,tobacco_smokers,10,years).
% s201: There is evidence that some cannabis-related respiratory symptoms appear to resolve if users stop smoking, whereas tobacco smokers continue 
evidence_of(resolve_on_stopping(cannabis_related_respiratory_symptoms)).
{ resolve_on_stopping(cannabis_related_respiratory_symptoms) }.
continues_decline_despite_stopping(tobacco_smokers).
% s202: However, when someone smokes both marijuana and tobacco, either in combination or separately, their risk increases more highly, a synergisti
increases_risk(dual_use_marijuana_tobacco,more_highly).
synergistic_effect(marijuana,tobacco).
% s203: Those who smoke both tobacco and cannabis show a higher symptom burden and COPD risk than those who smoke only tobacco (known to affect both
higher_than(symptom_burden(dual_smokers),symptom_burden(tobacco_only_smokers)).
higher_than(symptom_burden(dual_smokers),symptom_burden(marijuana_only_smokers)).
higher_than(copd_risk(dual_smokers),copd_risk(tobacco_only_smokers)).
higher_than(copd_risk(dual_smokers),copd_risk(marijuana_only_smokers)).
affects(tobacco_smoking,large_airways).
affects(tobacco_smoking,small_airways).
affects(marijuana_use,large_airway_function).
% s204: The increase in COPD risk from smoking both tobacco and cannabis was particularly noticeable at high levels of cumulative cannabis exposure 
particularly_noticeable(copd_risk_increase,dual_use,cannabis_exposure(above,50,joints,lifetime)).
% s205: Using both marijuana and tobacco appears to have a cumulative toxic effect.
cumulative_toxic_effect(dual_use_marijuana_tobacco) :- not -cumulative_toxic_effect(dual_use_marijuana_tobacco).
% s206: Using both marijuana and tobacco may increase risk for conditions such as bullous emphysema, spontaneous pneumothorax, and lung cancer.
{ increases_risk(dual_use_marijuana_tobacco,bullous_emphysema) }.
{ increases_risk(dual_use_marijuana_tobacco,spontaneous_pneumothorax) }.
{ increases_risk(dual_use_marijuana_tobacco,lung_cancer) }.
% s207: Air pollution is a major cause of COPD, contributing an estimated 50% of the total attributable risk of COPD worldwide.
major_cause(air_pollution,chronic_obstructive_pulmonary_disease).
attributable_risk_share(air_pollution,chronic_obstructive_pulmonary_disease,50,percent,worldwide,estimated).
% s208: Air pollution is the leading known risk factor for COPD in lifelong nonsmokers, and has no safe threshold.
leading_risk_factor(air_pollution,chronic_obstructive_pulmonary_disease,lifelong_nonsmokers).
-safe_threshold(air_pollution).
% s209: Air can contain a mix of potentially harmful suspended particles and chemicals such as carbon monoxide, heavy metals, lead, ozone, nitrogen 
{ contains(air,suspended_particles) }.
{ contains(air,carbon_monoxide) }.
{ contains(air,heavy_metals) }.
{ contains(air,lead) }.
{ contains(air,ozone) }.
{ contains(air,nitrogen_oxides) }.
{ contains(air,sulfur_oxides) }.
{ contains(air,polycyclic_aromatic_hydrocarbons) }.
{ contains(air,benzene) }.
{ contains(air,acrolein) }.
% s210: Both particulate matter and gases in air pollution contribute to COPD pathophysiology.
contributes_to(particulate_matter,copd_pathophysiology).
contributes_to(air_pollution_gases,copd_pathophysiology).
% s211: The harmfulness of particulate matter depends on the size, structure, and composition of the particles involved.
depends_on(harmfulness,particulate_matter,particle_size).
depends_on(harmfulness,particulate_matter,particle_structure).
depends_on(harmfulness,particulate_matter,particle_composition).
% s212: Particulate matter can carry toxic metals and organic matter and transport toxic metals and organic matter through the lower and upper respi
{ carries(particulate_matter,toxic_metals) }.
{ carries(particulate_matter,organic_matter) }.
{ transports(particulate_matter,toxic_metals,deep_lungs) }.
{ transports(particulate_matter,organic_matter,deep_lungs) }.
transport_route(particulate_matter,lower_respiratory_tract).
transport_route(particulate_matter,upper_respiratory_tract).
% s213: Exposure to particulates can contribute to the development of COPD and trigger COPD flare-ups either directly through irritation or indirect
{ contributes_to(particulate_exposure,copd_development) }.
{ triggers(particulate_exposure,copd_flare_up) }.
mechanism(particulate_exposure,copd_flare_up,direct_irritation).
mechanism(particulate_exposure,copd_flare_up,indirect_infection).
% s214: Air pollution is often described in terms of ambient (outdoor) and household (indoor) air pollutants.
described_as(air_pollution,ambient_air_pollution) :- not -described_as(air_pollution,ambient_air_pollution).
described_as(air_pollution,indoor_air_pollution) :- not -described_as(air_pollution,indoor_air_pollution).
synonym(ambient_air_pollution,outdoor_air_pollution).
synonym(household_air_pollution,indoor_air_pollution).
% s215: Major sources of ambient air pollution include suspended dusts, combustion of fossil fuels and biofuels, industrial emissions, waste disposa
major_source(ambient_air_pollution,suspended_dust).
major_source(ambient_air_pollution,fossil_fuel_combustion).
major_source(ambient_air_pollution,biofuel_combustion).
major_source(ambient_air_pollution,industrial_emissions).
major_source(ambient_air_pollution,waste_disposal).
major_source(ambient_air_pollution,wildfire_smoke).
% s216: Combustion of fossil fuels and biofuels releases fine and ultrafine particulates, greenhouse gases and other pollutants.
releases(fossil_fuel_combustion,fine_particulates).
releases(fossil_fuel_combustion,ultrafine_particulates).
releases(fossil_fuel_combustion,greenhouse_gases).
releases(fossil_fuel_combustion,other_pollutants).
releases(biofuel_combustion,fine_particulates).
releases(biofuel_combustion,ultrafine_particulates).
releases(biofuel_combustion,greenhouse_gases).
releases(biofuel_combustion,other_pollutants).
% s217: Photochemical reactions between sunlight, nitrogen oxides (NOx) and volatile organic compounds (VOCs) produce ozone, which increases the ris
produces(photochemical_reactions,ozone).
reactants(photochemical_reactions,sunlight).
reactants(photochemical_reactions,nitrogen_oxides).
reactants(photochemical_reactions,volatile_organic_compounds).
increases_risk(ozone,death_from_copd).
% s218: Black carbon or soot is an air pollutant associated with an increased risk of hospitalization from COPD flare-ups.
is_a(black_carbon,air_pollutant).
synonym(black_carbon,soot).
increased_risk(black_carbon,hospitalization,copd_flare_up).
% s219: Long-term exposure to black carbon or soot brings with it an increased rate of mortality.
exposure_duration(black_carbon,long_term).
increases(exposure,mortality_rate).
exposure_to(exposure,black_carbon).
% s220: The main indoor air pollutants include particulate matter, VOCs, nitrogen oxides, sulfur dioxide, carbon monoxide, ozone, radon, toxic metal
main_indoor_pollutant(particulate_matter).
main_indoor_pollutant(volatile_organic_compounds).
main_indoor_pollutant(nitrogen_oxides).
main_indoor_pollutant(sulfur_dioxide).
main_indoor_pollutant(carbon_monoxide).
main_indoor_pollutant(ozone).
main_indoor_pollutant(radon).
main_indoor_pollutant(toxic_metals).
main_indoor_pollutant(microorganisms).
% s221: Smoking is a major contributor to indoor air pollution, as is the burning of wood and other biomass fuels for heating and cooking.
major_contributor(smoking,indoor_air_pollution).
major_contributor(biomass_burning,indoor_air_pollution).
used_for(biomass_burning,heating).
used_for(biomass_burning,cooking).
% s222: Building materials and furnishings can be sources of formaldehyde, asbestos, and lead dust.
{ source_of(building_materials,formaldehyde) }.
{ source_of(building_materials,asbestos) }.
{ source_of(building_materials,lead_dust) }.
{ source_of(furnishings,formaldehyde) }.
{ source_of(furnishings,asbestos) }.
{ source_of(furnishings,lead_dust) }.
% s223: Chemicals in cleaning products, paints, varnishes, pesticides, fragrances, air fresheners, and office equipment can release VOCs and aerosol
{ releases(cleaning_products,volatile_organic_compounds) }.
{ releases(paints,volatile_organic_compounds) }.
{ releases(varnishes,volatile_organic_compounds) }.
{ releases(pesticides,volatile_organic_compounds) }.
{ releases(fragrances,volatile_organic_compounds) }.
{ releases(air_fresheners,volatile_organic_compounds) }.
{ releases(office_equipment,volatile_organic_compounds) }.
{ releases(cleaning_products,aerosols) }.
{ releases(paints,aerosols) }.
{ releases(varnishes,aerosols) }.
{ releases(pesticides,aerosols) }.
{ releases(fragrances,aerosols) }.
{ releases(air_fresheners,aerosols) }.
{ releases(office_equipment,aerosols) }.
% s224: Indoor air pollution from microorganisms includes mold, fungi, bacteria, and dust mites.
includes(microorganism_pollution,mold).
includes(microorganism_pollution,fungi).
includes(microorganism_pollution,bacteria).
includes(microorganism_pollution,dust_mites).
% s225: Workplace-related exposures in occupations such as farming, cleaning and industrial work include dust from grinding, blasting, and sanding, 
workplace_exposure(farming,grinding_dust).
workplace_exposure(farming,blasting_dust).
workplace_exposure(farming,sanding_dust).
workplace_exposure(farming,grain_dust).
workplace_exposure(farming,cleaning_solutions).
workplace_exposure(farming,pesticides).
workplace_exposure(cleaning,grinding_dust).
workplace_exposure(cleaning,blasting_dust).
workplace_exposure(cleaning,sanding_dust).
workplace_exposure(cleaning,grain_dust).
workplace_exposure(cleaning,cleaning_solutions).
workplace_exposure(cleaning,pesticides).
workplace_exposure(industrial_work,grinding_dust).
workplace_exposure(industrial_work,blasting_dust).
workplace_exposure(industrial_work,sanding_dust).
workplace_exposure(industrial_work,grain_dust).
workplace_exposure(industrial_work,cleaning_solutions).
workplace_exposure(industrial_work,pesticides).
% s226: Radon gas occurs naturally and can enter buildings through cracks in foundations and walls.
occurs_naturally(radon).
{ enters(radon,buildings,foundation_cracks) }.
{ enters(radon,buildings,wall_cracks) }.
% s227: Pollutants from outdoor air can also enter buildings.
{ enters(outdoor_air_pollutants,buildings) }.
% s228: Comparisons of COPD rates between cities and rural areas can vary widely and tend to reflect underlying factors such as gender, smoking (rur
{ varies_widely(copd_rate_comparison,cities,rural_areas) }.
reflects(copd_rate_comparison,gender) :- not -reflects(copd_rate_comparison,gender).
reflects(copd_rate_comparison,smoking) :- not -reflects(copd_rate_comparison,smoking).
reflects(copd_rate_comparison,workplace_pollutant_exposure) :- not -reflects(copd_rate_comparison,workplace_pollutant_exposure).
reflects(copd_rate_comparison,healthcare_access) :- not -reflects(copd_rate_comparison,healthcare_access).
{ smokes_more(rural_people) }.
workplace_exposure(rural_areas,grain_dust).
workplace_exposure(rural_areas,pesticides).
workplace_exposure(cities,manufacturing).
% s229: Areas with poor outdoor air quality, including that from exhaust gas, generally have higher rates of COPD.
includes(poor_outdoor_air_quality,exhaust_gas).
area_air_quality(poor_air_area,poor).
higher_rate(poor_air_area,chronic_obstructive_pulmonary_disease) :- not -higher_rate(poor_air_area,chronic_obstructive_pulmonary_disease).
% s230: 97% of the major cities in the world fail to meet the World Health Organization (WHO)'s safety standards for particulate matter in ambient a
fails_standard(major_cities,who,particulate_matter_ambient_air,97,percent).
% s231: Urban air pollution significantly affects the developing lung and the developing lung's maturation, and is a potential risk factor for the l
affects(urban_air_pollution,developing_lung).
affects(urban_air_pollution,lung_maturation).
severity(urban_air_pollution,effect,significant).
{ risk_factor(urban_air_pollution,chronic_obstructive_pulmonary_disease,later_development) }.
% s232: Patients with COPD in rural areas experience greater morbidity and obstacles to care than patients with COPD in urban areas.
greater_morbidity(copd_patients_rural,copd_patients_urban).
greater_obstacles_to_care(copd_patients_rural,copd_patients_urban).
% s233: Racial/ethnic minorities and those with low incomes, particularly in rural areas, are also at greater risk of forgoing doctor visits due to 
greater_risk(racial_ethnic_minorities,forgoing_doctor_visits,cost).
greater_risk(low_income_people,forgoing_doctor_visits,cost).
particularly(greater_risk,rural_areas).
% s234: Measures to prevent and control air pollution and reduce emissions have been taken by some governments, and the measures have significantly 
took_measures(some_governments,air_pollution_control).
significantly_reduced(air_pollution_measures,pollution).
significantly_reduced(air_pollution_measures,copd_incidence).
% s235: When outdoor pollution levels are high, people can reduce COPD risk by wearing personal protective equipment such as an N95 mask, and by red
{ reduces_risk(personal_protective_equipment,chronic_obstructive_pulmonary_disease) } :- high_outdoor_pollution.
example(personal_protective_equipment,n95_mask).
{ reduces_risk(reduced_outdoor_activity_time,chronic_obstructive_pulmonary_disease) } :- high_outdoor_pollution.
{ reduces_risk(reduced_outdoor_activity_intensity,chronic_obstructive_pulmonary_disease) } :- high_outdoor_pollution.
% s236: Quitting smoking, using clean fuels for heating and cooking, and improving ventilation are important steps for improving indoor air quality 
important_step(quitting_smoking,improve_indoor_air_quality).
important_step(clean_fuels,improve_indoor_air_quality).
important_step(improved_ventilation,improve_indoor_air_quality).
important_step(quitting_smoking,reduce_copd_risk).
important_step(clean_fuels,reduce_copd_risk).
important_step(improved_ventilation,reduce_copd_risk).
% s237: Between 2 and 3 billion people (most of whom are in low-income countries) cook, heat, or light their homes using solid biomass fuels such as
uses_solid_biomass_fuel(people,between,2,3,billion).
proportion(biomass_fuel_users,in_low_income_countries,most).
used_for(solid_biomass_fuel,cooking).
used_for(solid_biomass_fuel,heating).
used_for(solid_biomass_fuel,lighting).
example(solid_biomass_fuel,wood).
example(solid_biomass_fuel,crop_wastes).
example(solid_biomass_fuel,charcoal).
example(solid_biomass_fuel,dry_dung).
% s238: Poorly ventilated open fires and simple stoves used for cooking and heating often use biomass fuels, kerosene, or coal, generating very high
uses(poorly_ventilated_open_fires,biomass_fuel) :- not -uses(poorly_ventilated_open_fires,biomass_fuel).
uses(poorly_ventilated_open_fires,kerosene) :- not -uses(poorly_ventilated_open_fires,kerosene).
uses(poorly_ventilated_open_fires,coal) :- not -uses(poorly_ventilated_open_fires,coal).
uses(simple_stoves,biomass_fuel) :- not -uses(simple_stoves,biomass_fuel).
uses(simple_stoves,kerosene) :- not -uses(simple_stoves,kerosene).
uses(simple_stoves,coal) :- not -uses(simple_stoves,coal).
generates(poorly_ventilated_open_fires,indoor_air_pollution,very_high).
generates(simple_stoves,indoor_air_pollution,very_high).
% s239: Globally, 50% of all households and 90% of rural households are estimated to use solid biomass fuels such as wood, crop wastes, charcoal, or
household_share(solid_biomass_fuel_use,all_households,50,percent,globally,estimated).
household_share(solid_biomass_fuel_use,rural_households,90,percent,globally,estimated).
% s240: Solid biomass fuels, kerosene, and coal used in poorly ventilated open fires and simple stoves are the main source of energy in 80% of homes
main_energy_source(solid_biomass_fuel,open_fires_simple_stoves,homes,80,percent).
main_energy_source(kerosene,open_fires_simple_stoves,homes,80,percent).
main_energy_source(coal,open_fires_simple_stoves,homes,80,percent).
applies_in(main_energy_source,india).
applies_in(main_energy_source,china).
applies_in(main_energy_source,sub_saharan_africa).
% s241: Wood is also used for household heating in developed countries (e.g., Canada, Australia, USA), but there, wood use tends to be seasonal and 
used_for(wood,household_heating,developed_countries).
example(developed_countries,canada).
example(developed_countries,australia).
example(developed_countries,usa).
seasonal(wood_use,developed_countries) :- not -seasonal(wood_use,developed_countries).
exposure_level(wood_use,developed_countries,lower) :- not -exposure_level(wood_use,developed_countries,lower).
% s242: Use of biomass fuels increases indoor air pollution and is one of the most common causes of COPD in developing countries.
increases(biomass_fuel_use,indoor_air_pollution).
common_cause(biomass_fuel_use,chronic_obstructive_pulmonary_disease,developing_countries).
% s243: Women tend to do the cooking and other tasks.
does_cooking(women) :- not -does_cooking(women).
does_other_tasks(women) :- not -does_other_tasks(women).
% s244: This increases women's exposure to indoor pollutants and the extent to which they are affected.
increases(women_cooking,exposure_indoor_pollutants,women).
increases(women_cooking,extent_affected,women).
% s245: Small children who tend to be at home, and whose lungs are still developing, are also likely to be more affected by indoor pollutants.
at_home(small_children) :- not -at_home(small_children).
developing_lungs(small_children).
more_affected_by(small_children,indoor_pollutants).
% s246: Exposure to indoor biomass smoke has been associated with acute lower respiratory infections in children younger than five, and with COPD in
associated_with(indoor_biomass_smoke,acute_lower_respiratory_infection,children,age(below,5,years)).
associated_with(indoor_biomass_smoke,chronic_obstructive_pulmonary_disease,men_and_women,age(at_least,30,years)).
% s247: The overall risk of COPD for indoor biomass exposure was estimated at 3.2 for women and 1.8 for men.
risk(chronic_obstructive_pulmonary_disease,indoor_biomass_exposure,women,32,tenths).
risk(chronic_obstructive_pulmonary_disease,indoor_biomass_exposure,men,18,tenths).
% s248: Improving cookstoves and kitchen ventilation, and using clean fuels for heating and cooking, are important steps for reducing indoor COPD ri
important_step(improved_cookstoves,reduce_indoor_copd_risk).
important_step(improved_kitchen_ventilation,reduce_indoor_copd_risk).
important_step(clean_fuels,reduce_indoor_copd_risk).
% s249: Switching from biomass fuel to biogas for cooking has been shown to reduce the risk of developing COPD.
reduces_risk(switching_biomass_to_biogas,chronic_obstructive_pulmonary_disease).
% s250: Improving indoor conditions for longer periods more effectively countered the decline in lung function.
more_effective(longer_indoor_improvement,countering_lung_function_decline).
% s251: Exposure to workplace dusts, chemicals and fumes in a wide variety of industries increases the risk of COPD in smokers, nonsmokers and never
increases_risk(workplace_dust,chronic_obstructive_pulmonary_disease,smokers).
increases_risk(workplace_dust,chronic_obstructive_pulmonary_disease,nonsmokers).
increases_risk(workplace_dust,chronic_obstructive_pulmonary_disease,never_smokers).
increases_risk(workplace_chemicals,chronic_obstructive_pulmonary_disease,smokers).
increases_risk(workplace_chemicals,chronic_obstructive_pulmonary_disease,nonsmokers).
increases_risk(workplace_chemicals,chronic_obstructive_pulmonary_disease,never_smokers).
increases_risk(workplace_fumes,chronic_obstructive_pulmonary_disease,smokers).
increases_risk(workplace_fumes,chronic_obstructive_pulmonary_disease,nonsmokers).
increases_risk(workplace_fumes,chronic_obstructive_pulmonary_disease,never_smokers).
% s252: In the United States, workplace exposure is estimated to be the cause of COPD in 31.1% of cases in never-smokers and 19.2% of all cases.
attributable_share(workplace_exposure,chronic_obstructive_pulmonary_disease,never_smokers,311,tenth_percent,united_states,estimated).
attributable_share(workplace_exposure,chronic_obstructive_pulmonary_disease,all_cases,192,tenth_percent,united_states,estimated).
% s253: Workplace exposure likely represents a greater risk of COPD in countries with insufficient regulations.
greater_risk(workplace_exposure,chronic_obstructive_pulmonary_disease,countries_insufficient_regulations) :- not -greater_risk(workplace_exposure,chronic_obstructive_pulmonary_disease,countries_insufficient_regulations).
% s254: In China, the highest occupational risks for COPD were associated with agriculture (farming, forestry, animal husbandry, and fishery), follo
highest_occupational_risk(chronic_obstructive_pulmonary_disease,agriculture,china).
includes(agriculture,farming).
includes(agriculture,forestry).
includes(agriculture,animal_husbandry).
includes(agriculture,fishery).
followed_by(agriculture,manufacturing,china).
followed_by(manufacturing,mining,china).
% s255: Occupational exposure level (low, medium, or high) correlated with the severity of COPD.
correlated_with(occupational_exposure_level,copd_severity).
exposure_level_values(occupational_exposure,low).
exposure_level_values(occupational_exposure,medium).
exposure_level_values(occupational_exposure,high).
% s256: Substances implicated in occupational exposure include organic dusts (e.g. dusts from grains, flour, paper- and textile-making), inorganic d
implicated_in(organic_dust,occupational_exposure).
example_of(grain_dust,organic_dust).
example_of(flour_dust,organic_dust).
example_of(paper_making_dust,organic_dust).
example_of(textile_making_dust,organic_dust).
implicated_in(inorganic_dust,occupational_exposure).
example_of(cadmium,inorganic_dust).
example_of(silica,inorganic_dust).
example_of(coal_dust,inorganic_dust).
example_of(asbestos,inorganic_dust).
example_of(cement,inorganic_dust).
implicated_in(cadmium_fumes,occupational_exposure).
implicated_in(welding_fumes,occupational_exposure).
implicated_in(irritant_gas,occupational_exposure).
used_in(irritant_gas,industrial_production).
used_in(irritant_gas,cleaning).
example_of(nitrous_fumes,irritant_gas).
example_of(sulfur_dioxide,irritant_gas).
example_of(chlorine,irritant_gas).
% s257: The negative effects of occupational exposure and smoking are interrelated, and the two factors, occupational exposure and smoking, may be a
interrelated(negative_effects_of_exposure,occupational_exposure,smoking).
{ effect_type(occupational_exposure,smoking,additive) }.
{ effect_type(occupational_exposure,smoking,synergistic) }.
% s258: Symptoms differ.
differ(symptoms).
% s259: Compared to smokers with COPD, never-smoking patients with COPD are more likely to have symptoms of asthma and bronchiectasis, and a history
more_likely(never_smoking_copd_patients,asthma_symptoms,smokers_with_copd).
more_likely(never_smoking_copd_patients,bronchiectasis_symptoms,smokers_with_copd).
more_likely(never_smoking_copd_patients,history_of_pulmonary_tuberculosis,smokers_with_copd).
less_likely(never_smoking_copd_patients,emphysema_symptoms,smokers_with_copd).
% s260: Occupational exposures may be underdiagnosed, particularly in never-smokers.
{ underdiagnosed(occupational_exposure) }.
particularly_underdiagnosed_in(occupational_exposure,never_smokers).
% s261: Taking a detailed occupational history and identifying possible occupational causes is important for the intervention and management of COPD
important_for(detailed_occupational_history,intervention,chronic_obstructive_pulmonary_disease).
important_for(detailed_occupational_history,management,chronic_obstructive_pulmonary_disease).
important_for(identifying_occupational_causes,intervention,chronic_obstructive_pulmonary_disease).
important_for(identifying_occupational_causes,management,chronic_obstructive_pulmonary_disease).
% s262: Exposure to dusts and gases in the workplace is potentially reducible through regulation, education and training, and increased use of safet
{ reducible(workplace_dust_exposure) }.
{ reducible(workplace_gas_exposure) }.
reducible_through(workplace_dust_exposure,regulation).
reducible_through(workplace_dust_exposure,education).
reducible_through(workplace_dust_exposure,training).
reducible_through(workplace_dust_exposure,safety_measures).
reducible_through(workplace_dust_exposure,protective_equipment).
reducible_through(workplace_gas_exposure,regulation).
reducible_through(workplace_gas_exposure,education).
reducible_through(workplace_gas_exposure,training).
reducible_through(workplace_gas_exposure,safety_measures).
reducible_through(workplace_gas_exposure,protective_equipment).
% s263: Genetics plays a role in the development of COPD.
plays_role_in(genetics,development,chronic_obstructive_pulmonary_disease).
% s264: COPD is more common among relatives of those with COPD who smoke than among unrelated smokers.
more_common(chronic_obstructive_pulmonary_disease,copd_relatives_who_smoke,unrelated_smokers).
% s265: The most well known genetic risk factor is alpha-1 antitrypsin deficiency (AATD) and alpha-1 antitrypsin deficiency is the only genotype (ge
most_well_known(alpha_1_antitrypsin_deficiency,genetic_risk_factor).
only_genotype_with_specific_treatment(alpha_1_antitrypsin_deficiency).
% s266: The COPD risk from alpha-1 antitrypsin deficiency is particularly high if someone deficient in alpha-1 antitrypsin (AAT) also smokes.
risk_of(alpha_1_antitrypsin_deficiency,chronic_obstructive_pulmonary_disease,particularly_high).
condition_for_high_risk(alpha_1_antitrypsin_deficiency,smoking).
% s267: Alpha-1 antitrypsin deficiency is responsible for about 1–5% of COPD cases and the condition is present in about three to four in 10,000 peo
responsible_for_cases(alpha_1_antitrypsin_deficiency,chronic_obstructive_pulmonary_disease,between,1,5,percent).
prevalence(alpha_1_antitrypsin_deficiency,people,between,3,4,per_10000).
% s268: Mutations in MMP1 gene that encodes for interstitial collagenase are associated with COPD.
associated_with(mmp1_gene_mutation,chronic_obstructive_pulmonary_disease).
encodes(mmp1_gene,interstitial_collagenase).
% s269: The COPDGene study is an ongoing longitudinal study investigating the epidemiology of COPD, identifying phenotypes, and looking for the phen
is_a(copdgene_study,longitudinal_study).
ongoing(copdgene_study).
investigates(copdgene_study,phenotypes).
investigates(copdgene_study,epidemiology,chronic_obstructive_pulmonary_disease).
investigates(copdgene_study,association,phenotypes,susceptible_genes).
% s270: Genome-wide analyses in concert with the International COPD Genetics Consortium has identified more than 80 genome regions associated with C
identified_by(genome_regions,genome_wide_analysis).
collaboration(genome_wide_analysis,international_copd_genetics_consortium).
associated_with(genome_region(above,80),chronic_obstructive_pulmonary_disease).
% s271: Whole genome sequencing is an ongoing collaboration (2019) with the National Heart, Lung and Blood Institute (NHLBI) to identify rare geneti
is_a(whole_genome_sequencing,collaboration).
ongoing(whole_genome_sequencing).
year(whole_genome_sequencing,2019).
collaboration(whole_genome_sequencing,nhlbi).
used_to(whole_genome_sequencing,identify_rare_genetic_determinants).
% s272: The role of lung function throughout life is increasingly being recognized in chronic obstructive pulmonary disease.
increasingly_recognized(role_of_lung_function,chronic_obstructive_pulmonary_disease).
% s273: It has been suggested that having smaller airways relative to lung size is a possible indicator of whether someone is likely to develop COPD
suggested(airway_size,relative_to,lung_size).
{ indicator_of(smaller_airways,likely_to_develop,chronic_obstructive_pulmonary_disease) }.
% s274: Mechanisms such as abnormal lung development and accelerated lung function decline, beginning early in life, can lead to COPD in late adulth
can_lead_to(abnormal_lung_development,chronic_obstructive_pulmonary_disease).
can_lead_to(accelerated_lung_function_decline,chronic_obstructive_pulmonary_disease).
begins_in(abnormal_lung_development,early_life).
begins_in(accelerated_lung_function_decline,early_life).
manifests_in(chronic_obstructive_pulmonary_disease,late_adulthood).
% s275: Some early-life factors that contribute to poor lung development may be preventable, such as poor nutrition, low physical activity, early al
proportion(early_life_factor,preventable,some).
contributes_to(early_life_factor,poor_lung_development).
{ preventable(poor_nutrition) }.
{ preventable(low_physical_activity) }.
{ preventable(early_alcohol_consumption) }.
{ preventable(smoking_exposure) }.
% s276: A host factor of an airway branching variation, arising during development, has been described.
described(airway_branching_variation,host_factor).
arises_during(airway_branching_variation,development).
% s277: A branch variant in the central airway is specifically associated with an increased susceptibility for the later development of COPD.
associated_with(central_airway_branch_variant,higher_susceptibility_to_copd).
% s278: A genetic association for the airway branch variants with FGF10 has been suggested.
suggested_association(airway_branch_variant,fgf10).
% s280: In airway hyperresponsiveness (AHR), airway smooth muscle becomes more sensitive.
sensitivity(airway_smooth_muscle,airway_hyperresponsiveness,increased).
% s281: Airway smooth muscle is more likely to tighten in response to stimuli in the environment (direct AHR), or chemical messengers released by ma
more_likely(airway_smooth_muscle,tighten_to_stimuli,direct_ahr).
more_likely(airway_smooth_muscle,tighten_to_messengers,indirect_ahr).
released_by(chemical_messengers,mast_cell).
% s282: The airway smooth muscle's tightening in response to stimuli or chemical messengers drives eosinophilic and type 2 helper T lymphocyte-drive
drives(airway_smooth_muscle_tightening,eosinophilic_airway_inflammation).
drives(airway_smooth_muscle_tightening,type_2_helper_t_inflammation).
% s283: It may lead to airway structural changes known as remodeling and airflow obstruction.
{ leads_to(airway_hyperresponsiveness,airway_remodeling) }.
{ leads_to(airway_hyperresponsiveness,airflow_obstruction) }.
% s284: In those with asthma, AHR can contribute to breathlessness, wheeze, and chest tightness.
{ contributes_to(airway_hyperresponsiveness,breathlessness) } :- has(patient,asthma).
{ contributes_to(airway_hyperresponsiveness,wheeze) } :- has(patient,asthma).
{ contributes_to(airway_hyperresponsiveness,chest_tightness) } :- has(patient,asthma).
% s285: AHR may be a treatable trait.
{ treatable_trait(airway_hyperresponsiveness) }.
% s286: A history of asthma in childhood is associated with decreases in adult lung function and higher susceptibility to COPD.
associated_with(childhood_asthma_history,decreased_adult_lung_function).
associated_with(childhood_asthma_history,higher_susceptibility_to_copd).
% s287: Asthma is a recognized risk factor for chronic obstructive pulmonary disease:
recognized(risk_factor(asthma,chronic_obstructive_pulmonary_disease)).
% s288: Asthma is a recognized risk factor: the comorbidity of COPD is reported to be 12 times higher in patients with asthma after adjusting for sm
comorbidity_ratio(chronic_obstructive_pulmonary_disease,asthma_patients,12,times).
adjusted_for(comorbidity_ratio,smoking_history).
% s289: Asthma commonly starts in childhood, with variable symptoms of breathlessness, chest tightness, cough, and wheeze.
starts_in(asthma,childhood) :- not -starts_in(asthma,childhood).
symptom(asthma,breathlessness,variable).
symptom(asthma,chest_tightness,variable).
symptom(asthma,cough,variable).
symptom(asthma,wheeze,variable).
% s290: The onset of asthma symptoms may relate to times of day and identifiable triggers such as dust, pollen, and grass.
{ relates_to(asthma_symptom_onset,time_of_day) }.
{ relates_to(asthma_symptom_onset,trigger) }.
example_of(dust,trigger).
example_of(pollen,trigger).
example_of(grass,trigger).
% s291: In contrast to asthma, COPD has a later onset and is progressive; airflow limitation in COPD is poorly reversible; and respiratory symptoms 
onset(chronic_obstructive_pulmonary_disease,later_than_asthma).
progressive(chronic_obstructive_pulmonary_disease).
reversibility(airflow_limitation,chronic_obstructive_pulmonary_disease,poor).
persistent(respiratory_symptoms,chronic_obstructive_pulmonary_disease).
% s292: Asthma predominantly involves eosinophilic and type 2 helper T lymphocyte-driven airway inflammation.
predominantly_involves(asthma,eosinophilic_airway_inflammation).
predominantly_involves(asthma,type_2_helper_t_inflammation).
% s293: It has been suggested that a diagnosis of asthma in childhood may be associated with poor lung function in adulthood.
suggested(associated_with(childhood_asthma_diagnosis,poor_adult_lung_function)).
% s294: The occurrence of both asthma and COPD, referred to as Asthma-COPD overlap (ACO), is associated with increased severity of respiratory sympt
also_called(asthma_copd_overlap,aco).
associated_with(asthma_copd_overlap,increased_respiratory_symptom_severity).
associated_with(asthma_copd_overlap,increased_hospital_admission).
associated_with(asthma_copd_overlap,worse_quality_of_life).
compared_to(asthma_copd_overlap,asthma_alone).
compared_to(asthma_copd_overlap,copd_alone).
% s295: Asthma patients who have been exposed to higher levels of air pollution are observed to be almost three times more likely to develop Asthma-
more_likely(asthma_patients_air_pollution,develop_aco,ratio,3,times).
% s296: Higher incidence of Asthma-COPD overlap (ACO) is related to specific industries and occupations, indicating the importance of workplace expo
related_to(aco_incidence,specific_industries).
related_to(aco_incidence,specific_occupations).
indicates_importance(aco_incidence,workplace_exposure,respiratory_health).
% s297: A history of respiratory infections in childhood is associated with decreases in adult lung function and higher susceptibility to COPD.
associated_with(childhood_respiratory_infection_history,decreased_adult_lung_function).
associated_with(childhood_respiratory_infection_history,higher_susceptibility_to_copd).
% s298: Both tuberculosis and pneumonia in childhood are risk factors for COPD, with adult COPD patients experiencing worse symptoms and poorer lung
risk_factor(childhood_tuberculosis,chronic_obstructive_pulmonary_disease).
risk_factor(childhood_pneumonia,chronic_obstructive_pulmonary_disease).
measured_by(lung_function,spirometry).
symptoms(adult_copd_patients_infected,worse).
lung_function(adult_copd_patients_infected,poorer).
% s299: COPD is a progressive lung disease characterized by narrowed airways, which prevent air from moving freely; excess mucus, which clogs air pa
is_a(chronic_obstructive_pulmonary_disease,progressive_lung_disease).
characterized_by(chronic_obstructive_pulmonary_disease,narrowed_airways).
prevents(narrowed_airways,free_air_movement).
characterized_by(chronic_obstructive_pulmonary_disease,excess_mucus).
clogs(excess_mucus,airways).
characterized_by(chronic_obstructive_pulmonary_disease,lung_tissue_breakdown).
located_in(lung_tissue_breakdown,air_sacs).
causes(lung_tissue_breakdown,inefficient_oxygen_transfer).
% s300: Poor airflow due to lung damage (airflow limitation) in chronic obstructive pulmonary disease tends to be chronic and incompletely reversibl
caused_by(airflow_limitation,lung_damage).
chronic(airflow_limitation) :- not -chronic(airflow_limitation).
incompletely_reversible(airflow_limitation) :- not -incompletely_reversible(airflow_limitation).
% s301: Small airway disease (SAD) is the main driver of airflow limitation, through mechanisms of narrowing, chronic inflammation, and airway remod
main_driver_of(small_airway_disease,airflow_limitation).
mechanism(small_airway_disease,narrowing).
mechanism(small_airway_disease,chronic_inflammation).
mechanism(small_airway_disease,airway_remodeling).
destroys(emphysema,air_sacs).
limits(emphysema,oxygen_transfer).
% s302: Those with COPD may have difficulty in breathing out fully (air trapping).
{ difficulty(chronic_obstructive_pulmonary_disease,breathing_out_fully) }.
also_called(difficulty_breathing_out_fully,air_trapping).
% s303: If air cannot fully escape the lungs, the lungs may expand past their normal size (hyperinflation), increasing breathing difficulty.
{ expands_past_normal_size(lungs) } :- cannot_fully_escape(air,lungs).
increases(hyperinflation,breathing_difficulty).
also_called(lung_overexpansion,hyperinflation).
% s304: The relative contributions of small airway disease and emphysema to airflow limitation in chronic obstructive pulmonary disease vary from pe
varies_between_persons(contribution_of_emphysema,airflow_limitation).
varies_between_persons(contribution,airflow_limitation).
contributes_to(small_airway_disease,airflow_limitation).
occurs_in(airflow_limitation,chronic_obstructive_pulmonary_disease).
% s305: There are sex differences in the anatomy of the respiratory system between men and women.
differs_between(respiratory_system_anatomy,men,women).
% s306: Women tend to have smaller airway lumens and thicker airway walls, which may contribute to increased severity of COPD symptoms and frequency
has(women,smaller_airway_lumens) :- not -has(women,smaller_airway_lumens).
has(women,thicker_airway_walls) :- not -has(women,thicker_airway_walls).
{ contributes_to(smaller_airway_lumens,increased_copd_symptom_severity) }.
{ contributes_to(thicker_airway_walls,increased_copd_symptom_severity) }.
{ contributes_to(smaller_airway_lumens,copd_flare_up_frequency,increased) }.
{ contributes_to(thicker_airway_walls,copd_flare_up_frequency,increased) }.
% s307: COPD develops as a significant and chronic inflammatory response to inhaled irritants which ultimately leads to bronchial and alveolar remod
response_to(chronic_obstructive_pulmonary_disease,inhaled_irritants,inflammatory).
significance(inflammatory_response,significant).
chronic(inflammatory_response).
leads_to(inflammatory_response,bronchial_alveolar_remodelling).
known_as(bronchial_alveolar_remodelling,small_airway_disease).
% s308: Small airway disease (sometimes called chronic bronchiolitis) appears to be the precursor for the development of emphysema.
also_called(small_airway_disease,chronic_bronchiolitis).
precursor_of(small_airway_disease,emphysema).
% s309: Airway remodelling with narrowing of peripheral airway and emphysema are responsible for the alteration of lung function in COPD.
responsible_for(airway_remodeling,lung_function_alteration).
responsible_for(emphysema,lung_function_alteration).
involves(airway_remodeling,peripheral_airway_narrowing).
% s310: Clearance of mucus from the airways is also altered in COPD with a dysregulation of cilia and mucus production.
altered_in(mucus_clearance,chronic_obstructive_pulmonary_disease).
dysregulation(cilia,chronic_obstructive_pulmonary_disease).
dysregulation(mucus_production,chronic_obstructive_pulmonary_disease).
% s311: The inflammatory cells involved in the inflammatory response in COPD can include neutrophils, eosinophils, and macrophages, types of white b
{ involved_in(neutrophil,inflammatory_response) }.
{ involved_in(eosinophil,inflammatory_response) }.
{ involved_in(macrophage,inflammatory_response) }.
is_a(macrophage,white_blood_cell).
% s312: Those with COPD who smoke additionally have cytotoxic T cell involvement.
involved_in(cytotoxic_t_cell,inflammatory_response) :- smokes(P); has(P,chronic_obstructive_pulmonary_disease).
% s313: Part of this cell response is brought on by inflammatory mediators such as chemotactic factors.
brought_on_by(cell_response,inflammatory_mediators).
example_of(chemotactic_factor,inflammatory_mediators).
% s314: Other processes involved with lung damage include oxidative stress produced by high concentrations of free radicals in tobacco smoke and rel
involved_in(oxidative_stress,lung_damage).
produced_by(oxidative_stress,free_radicals).
concentration(free_radicals,tobacco_smoke,high).
released_by(free_radicals,inflammatory_cells).
involved_in(connective_tissue_breakdown,lung_damage).
caused_by(connective_tissue_breakdown,protease).
example_of(elastase,protease).
insufficiently_inhibited_by(protease,protease_inhibitor).
% s315: The destruction of the connective tissue of the lungs leads to emphysema, which then contributes to poor airflow and, finally, poor absorpti
leads_to(lung_connective_tissue_destruction,emphysema).
contributes_to(emphysema,poor_airflow).
contributes_to(emphysema,gas_absorption,poor).
contributes_to(emphysema,gas_release,poor).
% s316: General muscle wasting that often occurs in COPD may be partly due to inflammatory mediators released by the lungs into the bloodstream.
occurs_in(general_muscle_wasting,chronic_obstructive_pulmonary_disease) :- not -occurs_in(general_muscle_wasting,chronic_obstructive_pulmonary_disease).
released_into(inflammatory_mediators,bloodstream).
{ partly_due_to(general_muscle_wasting,inflammatory_mediators) }.
released_by(inflammatory_mediators,lungs).
% s317: Narrowing of the airways occurs due to inflammation and subsequent scarring within the airways.
caused_by(airway_narrowing,inflammation).
caused_by(airway_narrowing,scarring).
% s318: The narrowing of the airways due to inflammation and subsequent scarring contributes to the inability to breathe out fully.
contributes_to(airway_narrowing,breathing_out_inability,full).
% s319: The greatest reduction in airflow occurs during breathing out, as the pressure in the chest compresses the airways at this time.
greatest_reduction_in(airflow,breathing_out).
caused_by(airflow_reduction_during_exhalation,chest_pressure).
compresses(chest_pressure,airways).
% s320: The greatest reduction in airflow occurring during breathing out can result in more air from the previous breath remaining within the lungs 
closely_followed_by(air_trapping,hyperinflation).
results_in(greatest_airflow_reduction,air_remaining_in_lungs).
{ results_in(greatest_airflow_reduction,air_remaining_in_lungs) }.
occurs_during(greatest_airflow_reduction,exhalation).
source_of(air_remaining_in_lungs,previous_breath).
condition_when(air_remaining_in_lungs,next_breath_started).
results_in(air_remaining_in_lungs,lung_air_volume_increase).
called(lung_air_volume_increase,air_trapping).
measured_at(lung_air_volume_increase,any_given_time).
% s321: Hyperinflation from exercise is linked to shortness of breath in COPD, as breathing in is less comfortable when the lungs are already partly
linked_to(exercise_hyperinflation,shortness_of_breath,copd_patient).
recommended_because(exercise_hyperinflation_linked_dyspnea,breathing_in_less_comfortable).
less_comfortable(breathing_in,lungs_partly_filled).
% s322: Hyperinflation of the lungs may also worsen during an exacerbation of COPD.
{ worsens_during(hyperinflation,copd_exacerbation) }.
% s323: In COPD, there may also be airway hyperresponsiveness to irritants similar to those found in asthma.
{ has_feature(chronic_obstructive_pulmonary_disease,airway_hyperresponsiveness_to_irritants) }.
similar_to(airway_hyperresponsiveness_to_irritants,airway_hyperresponsiveness_in_asthma).
% s324: In COPD, low oxygen levels and eventually, high carbon dioxide levels in the blood, can occur from poor gas exchange due to decreased ventil
{ occurs_in(low_blood_oxygen,chronic_obstructive_pulmonary_disease) }.
{ occurs_in(high_blood_carbon_dioxide,chronic_obstructive_pulmonary_disease) }.
occurs_eventually(high_blood_carbon_dioxide,chronic_obstructive_pulmonary_disease).
caused_by(low_blood_oxygen,poor_gas_exchange).
caused_by(high_blood_carbon_dioxide,poor_gas_exchange).
caused_by(poor_gas_exchange,decreased_ventilation).
caused_by(decreased_ventilation,airway_obstruction).
caused_by(decreased_ventilation,hyperinflation).
caused_by(decreased_ventilation,reduced_desire_to_breathe).
% s325: During exacerbations, airway inflammation is also increased, resulting in increased hyperinflation, reduced expiratory airflow, and worsenin
increased(airway_inflammation,during_exacerbation).
results_in(increased_airway_inflammation,increased_hyperinflation).
results_in(increased_airway_inflammation,reduced_expiratory_airflow).
results_in(increased_airway_inflammation,worsening_gas_transfer).
% s326: The increased hyperinflation, reduced expiratory airflow, and worsening of gas transfer during exacerbations can lead to low blood oxygen le
{ leads_to(increased_hyperinflation,low_blood_oxygen) }.
{ leads_to(reduced_expiratory_airflow,low_blood_oxygen) }.
{ leads_to(worsening_gas_transfer,low_blood_oxygen) }.
{ leads_to(prolonged_low_blood_oxygen,pulmonary_artery_narrowing) }.
leads_to(emphysema,lung_capillary_breakdown).
% s327: Both narrowing of the arteries in the lungs and breakdown of capillaries in the lungs may result in pulmonary heart disease also classically
{ leads_to(pulmonary_artery_narrowing,pulmonary_heart_disease) }.
{ leads_to(lung_capillary_breakdown,pulmonary_heart_disease) }.
classically_known_as(pulmonary_heart_disease,cor_pulmonale).
% s328: The diagnosis of COPD should be considered in anyone over the age of 35 to 40 with shortness of breath, a chronic cough, coughing up of mucu
should_consider_diagnosis(chronic_obstructive_pulmonary_disease,person,age(above,35,years)).
should_consider_diagnosis(chronic_obstructive_pulmonary_disease,person,age(above,40,years)).
diagnosis_considered_if(chronic_obstructive_pulmonary_disease,shortness_of_breath).
diagnosis_considered_if(chronic_obstructive_pulmonary_disease,chronic_cough).
diagnosis_considered_if(chronic_obstructive_pulmonary_disease,coughing_up_mucus).
diagnosis_considered_if(chronic_obstructive_pulmonary_disease,frequent_winter_colds).
diagnosis_considered_if(chronic_obstructive_pulmonary_disease,risk_factor_exposure_history).
% s329: Spirometry is then used to confirm the diagnosis of COPD.
used_to_confirm(spirometry,copd_diagnosis).
diagnosis_of(copd_diagnosis,chronic_obstructive_pulmonary_disease).
% s330: GOLD initially classified COPD in terms of a 4-level staging system based on the severity of functional impairment.
classified(gold,chronic_obstructive_pulmonary_disease,four_level_staging).
based_on(four_level_staging,functional_impairment_severity).
initially(classified(gold,chronic_obstructive_pulmonary_disease,four_level_staging)).
% s331: The 2023 GOLD report introduced a new definition of COPD, a new taxonomic classification of COPD based on contributory causes or etiotypes, 
introduced_in_year(gold_report_new_definition,2023).
introduced(gold_report,etiotype_taxonomic_classification).
based_on(etiotype_taxonomic_classification,contributory_cause).
introduced(gold_report,revised_diagnosis_recommendations).
introduced(gold_report,revised_assessment_recommendations).
introduced(gold_report,new_copd_definition).
definition_of(new_copd_definition,chronic_obstructive_pulmonary_disease).
% s332: Spirometry measures the degree of airflow obstruction present and is generally carried out after the use of a bronchodilator, a medication t
measures(spirometry,airflow_obstruction_degree).
carried_out_after(spirometry,bronchodilator) :- not -carried_out_after(spirometry,bronchodilator).
is_a(bronchodilator,medication).
used_to(bronchodilator,open_airways).
% s333: Two main components are measured in spirometry to make the diagnosis of COPD, the forced expiratory volume in one second (FEV1), which is th
measured_in(fev1,spirometry).
measured_in(fvc,spirometry).
main_component(spirometry,fev1).
main_component(spirometry,fvc).
defined_as(fev1,greatest_exhaled_volume).
time_span(fev1,first_second).
defined_as(fvc,greatest_exhaled_volume).
time_span(fvc,single_large_breath).
used_to(fev1,diagnose).
used_to(fvc,diagnose).
diagnoses(fev1,chronic_obstructive_pulmonary_disease).
diagnoses(fvc,chronic_obstructive_pulmonary_disease).
% s334: Normally, 75–80% of the FVC comes out in the first second and a FEV1/FVC ratio less than 70% in someone with symptoms of COPD defines a pers
fraction_of_fvc_exhaled_first_second(between,75,80,percent) :- not -fraction_of_fvc_exhaled_first_second(between,75,80,percent).
defined_as(chronic_obstructive_pulmonary_disease,fev1_fvc_ratio(below,70,percent)).
condition_for_definition(chronic_obstructive_pulmonary_disease,symptoms).
% s335: Because pulmonary function declines with ageing, use of this fixed FEV1/FVC ratio threshold of less than 70% will lead to over-diagnosis of 
declines_with(pulmonary_function,ageing).
leads_to(fixed_fev1_fvc_threshold,over_diagnosis_in_elderly).
% s336: The forced expiratory volume in one second (FEV1) is typically expressed as a percentage of the predicted "normal" for the person's age, gen
expressed_as(fev1,percent_of_predicted_normal) :- not -expressed_as(fev1,percent_of_predicted_normal).
depends_on(predicted_normal_fev1,age).
depends_on(predicted_normal_fev1,gender).
depends_on(predicted_normal_fev1,height).
depends_on(predicted_normal_fev1,weight).
% s337: Airflow obstruction that is not fully reversible also can be found in patients with asthma and other diseases.
{ found_in(irreversible_obstruction,asthma) }.
{ found_in(irreversible_obstruction,other_disease) }.
degree(irreversible_obstruction,not_fully_reversible).
% s338: Testing the peak expiratory flow (the maximum speed of expiration), commonly used in asthma diagnosis, is not sufficient for the diagnosis o
defined_as(peak_expiratory_flow,maximum_speed_of_expiration).
commonly_used_in(peak_expiratory_flow,asthma_diagnosis).
-sufficient_for(peak_expiratory_flow,copd_diagnosis).
% s339: Internationally, definitions for the diagnosis of COPD have changed over time.
changed_over_time(diagnosis_definition,chronic_obstructive_pulmonary_disease).
% s340: The British Thoracic Society (BTS) has required both FEV1/ FVC <0.70 and an additional criterion of FEV1 <80% predicted, based on the Health
required(bts,fev1_fvc_ratio(below,70,hundredth_ratio)).
required(bts,fev1_predicted(below,80,percent)).
based_on(bts_criteria,health_survey_for_england).
% s341: National Institute for Health and Care Excellence (NICE) Guidelines for COPD followed the BTS criteria as of 2010.
followed(nice,bts_criteria,2010).
% s342: However, the National Institute for Health and Care Excellence (NICE) Guidelines for COPD were updated in 2019.
updated_in_year(nice_guidelines,2019).
% s343: NICE and GOLD now agree in requiring only the presence of clinical symptoms confirmed by airflow obstruction with a reduced FEV1/FVC ratio l
agree(nice,gold).
defined_as(reduced_fev1_fvc_ratio,fev1_fvc_ratio(below,7,tenths)).
requires_only(nice,clinical_symptoms).
requires_only(gold,clinical_symptoms).
confirmed_by(clinical_symptoms,airflow_obstruction).
accompanied_by(airflow_obstruction,reduced_fev1_fvc_ratio).
% s344: GOLD recommends further testing if COPD symptoms seem out of proportion to the degree of airflow obstruction.
recommends_further_testing(gold,symptom_disproportion).
symptom_disproportion_to(symptom_disproportion,airflow_obstruction).
% s345: Pulmonary function tests (PFTs) such as diffusing capacity of the lung for carbon monoxide, airway resistance, and respiratory oscillometry 
{ helps_assess(pulmonary_function_test,lung_function) }.
example_of(diffusing_capacity_test,pulmonary_function_test).
example_of(airway_resistance_test,pulmonary_function_test).
example_of(respiratory_oscillometry,pulmonary_function_test).
{ detects(pulmonary_function_test,static_lung_hyperinflation) }.
{ detects(pulmonary_function_test,airway_obstruction) }.
{ detects(pulmonary_function_test,small_airway_dysfunction) }.
% s346: In those without symptoms, screening using spirometry is generally not recommended.
-recommended(spirometry_screening,people_without_symptoms) :- not recommended(spirometry_screening,people_without_symptoms).
% s347: However, active case finding and use of primary care data to identify those with risk factors for COPD, followed by spirometry, is recommend
recommended_by(active_case_finding,gold_2024).
recommended_by(primary_care_data_use,gold_2024).
followed_by(active_case_finding,spirometry).
likely_leads_to(active_case_finding,earlier_diagnosis).
% s348: Several methods can be used to assess the effects and severity of COPD.
has_many(chronic_obstructive_pulmonary_disease,assessment_method,several).
% s349: Use of screening questionnaires, such as the COPD diagnostic questionnaire (CDQ), alone or in combination with hand-held flow meters, is app
appropriate_for(screening_questionnaire,screening_in_primary_care).
example_of(copd_diagnostic_questionnaire,screening_questionnaire).
appropriate_for(copd_questionnaire,screening_in_primary_care).
combined_with(copd_questionnaire,hand_held_flow_meter).
appropriate_for(hand_held_flow_meter,screening_in_primary_care).
% s350: The MRC breathlessness scale or the COPD assessment test (CAT) are simple questionnaires that may be used to assess the effects and severity
{ used_to_assess(mrc_breathlessness_scale,severity) }.
{ used_to_assess(copd_assessment_test,severity) }.
is_a(mrc_breathlessness_scale,simple_questionnaire).
is_a(copd_assessment_test,simple_questionnaire).
% s351: The St George Respiratory Questionnaire (SGRQ), can be used with patients who have chronic bronchitis to identify patients at risk of COPD e
{ used_to_identify(sgrq,exacerbation_risk) }.
applies_to(sgrq,chronic_bronchitis_patient).
% s352: Spirometry may help to determine the severity of airflow limitation in COPD.
{ helps_determine(spirometry,airflow_limitation_severity) }.
% s353: GOLD also refers to a modified MRC scale that is simply a test of breathlessness experienced.
refers_to(gold,modified_mrc_scale).
measures(modified_mrc_scale,breathlessness).
% s354: Scores on CAT range from 0–40 with the higher the score, the more severe the disease.
score_range(copd_assessment_test,between,0,40,points).
higher_score_means(copd_assessment_test,more_severe_disease).
% s355: As of 2023, GOLD updated GOLD's guidelines, revising GOLD's assessment approach.
updated_in_year(gold_guidelines,2023).
revised(gold,assessment_approach).
% s356: Once a COPD diagnosis has been confirmed by spirometry, assessment of COPD focuses on the degree of airflow limitation, type and degree of o
assessment_focus(chronic_obstructive_pulmonary_disease,airflow_obstruction_degree).
assessment_focus(chronic_obstructive_pulmonary_disease,other_symptoms).
assessment_focus(chronic_obstructive_pulmonary_disease,exacerbation_history).
assessment_focus(chronic_obstructive_pulmonary_disease,multimorbidity).
assessed_after(assessment,spirometry_confirmation).
% s357: GOLD's 2023 model recognizes that exacerbations are an important risk factor independent of the level of other symptoms.
recognizes(gold_2023,exacerbation_independent_risk_factor).
% s358: In GOLD's 2023 model, COPD patients are classified as A, B, or E.
classified_as(copd_patient,class_a,gold_2023).
classified_as(copd_patient,class_b,gold_2023).
classified_as(copd_patient,class_e,gold_2023).
% s359: COPD patients are considered class E if they have a history in the past year of 1 or more exacerbations leading to hospitalization, or 2 or 
class_e_criterion(exacerbation_hospitalization,at_least,1,per_year).
class_e_criterion(moderate_exacerbation,at_least,2,per_year).
% s360: Patients in Class A or B cannot have more than 1 moderate or severe exacerbation in the past year, not requiring hospital admission.
-possible(class_a_or_b,exacerbation_count(above,1,per_year)).
not_requiring(exacerbation,hospital_admission).
applies_to(class_a,exacerbation).
applies_to(class_b,exacerbation).
% s361: Patients in Class A display a low symptom burden and low exacerbation risk.
symptom_burden(class_a,low).
exacerbation_risk(class_a,low).
% s362: Patients in Class B display a higher symptom burden.
symptom_burden(class_b,higher).
% s363: Initial pharmacological treatment guidelines are suggested based on the presence in these categories.
basis_of(initial_pharmacological_treatment,gold_category).
% s364: A chest X-ray is not useful to establish a diagnosis of COPD, but it can be used either to exclude other conditions or to include comorbidit
{ used_to_exclude(chest_x_ray,other_condition) }.
{ used_to_include(chest_x_ray,comorbidity) }.
example_of(pulmonary_fibrosis,comorbidity).
example_of(bronchiectasis,comorbidity).
-useful_for(chest_x_ray,copd_diagnosis).
% s365: Characteristic signs of COPD on X-ray include hyperinflation (shown by a flattened diaphragm and an increased retrosternal air space) and lu
sign_on_xray(chronic_obstructive_pulmonary_disease,hyperinflation).
sign_on_xray(chronic_obstructive_pulmonary_disease,lung_hyperlucency).
shown_by(hyperinflation,flattened_diaphragm).
shown_by(hyperinflation,increased_retrosternal_air_space).
% s366: A saber-sheath trachea is a tracheal deformity that is also indicative of COPD.
is_a(saber_sheath_trachea,tracheal_deformity).
indicative_of(saber_sheath_trachea,chronic_obstructive_pulmonary_disease).
% s367: A CT scan is not routinely used in COPD except to exclude bronchiectasis.
-routinely_used_in(ct_scan,chronic_obstructive_pulmonary_disease).
used_to_exclude(ct_scan,bronchiectasis).
% s368: Pulse oximetry measurement of peripheral oxygen saturation is recommended in people with clinical signs of respiratory failure or right hear
recommended_for(pulse_oximetry,respiratory_failure_signs).
recommended_for(pulse_oximetry,right_heart_failure_signs).
% s369: An analysis of arterial blood is recommended in those with a peripheral oxygen saturation of 92% or less to determine actual blood oxygen le
recommended_when(arterial_blood_analysis,oxygen_saturation(at_most,92,percent)).
used_to(arterial_blood_analysis,determine_blood_oxygen_level).
{ has_implication(high_blood_carbon_dioxide,non_invasive_ventilation) }.
{ has_implication(high_blood_carbon_dioxide,oxygen_therapy) }.
used_to(arterial_blood_analysis,assess_carbon_dioxide).
level_of(assess_carbon_dioxide,blood_carbon_dioxide,high).
% s370: WHO recommends that all those diagnosed with COPD be screened for alpha-1 antitrypsin deficiency.
recommends(who,alpha_1_antitrypsin_screening,copd_patient).
diagnosis_of(copd_patient,chronic_obstructive_pulmonary_disease).
% s371: COPD may need to be differentiated from other conditions such as congestive heart failure, asthma, bronchiectasis, tuberculosis, obliterativ
{ differentiate_from(chronic_obstructive_pulmonary_disease,congestive_heart_failure) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,asthma) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,bronchiectasis) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,tuberculosis) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,obliterative_bronchiolitis) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,lung_cancer) }.
{ differentiate_from(chronic_obstructive_pulmonary_disease,diffuse_panbronchiolitis) }.
% s372: The key distinction between asthma and COPD is that in asthma, lung function should show significant improvement or return to normal with re
improves_with(lung_function,inhaled_corticosteroid,asthma).
key_distinction(asthma,chronic_obstructive_pulmonary_disease,lung_function_improvement).
condition_of(lung_function_improvement,regular_inhaled_corticosteroid).
% s373: Airflow limitation that disappears following use of bronchodilators is incompatible with a diagnosis of COPD.
-compatible(reversible_airflow_limitation,copd_diagnosis).
% s374: Chronic bronchitis with normal airflow (NOCB) is not classified as COPD.
-is_a(chronic_bronchitis_normal_airflow,chronic_obstructive_pulmonary_disease).
% s375: However, those with chronic bronchitis with normal airflow (NOCB) have an increased risk of developing COPD and higher mortality.
increased_risk(chronic_bronchitis_normal_airflow,chronic_obstructive_pulmonary_disease).
increased_risk(chronic_bronchitis_normal_airflow,mortality).
% s376: Many cases of COPD are potentially preventable through decreasing exposure to tobacco smoke and other indoor and outdoor pollutants.
proportion(chronic_obstructive_pulmonary_disease,potentially_preventable,many).
prevented_by(chronic_obstructive_pulmonary_disease,reduced_tobacco_smoke_exposure).
prevented_by(chronic_obstructive_pulmonary_disease,reduced_pollutant_exposure).
% s377: It may also be possible to prevent the development of COPD in later life by improving conditions that affect lung development in early life,
affects(frequent_respiratory_illness,lung_development).
affects(poor_nutrition,lung_development).
affects(low_physical_activity,lung_development).
affects(early_alcohol_consumption,lung_development).
{ prevented_by(chronic_obstructive_pulmonary_disease,improving_early_lung_development) }.
% s378: The policies of governments, public health agencies, and antismoking organizations can reduce smoking rates by discouraging people from star
{ reduces(government_policy,smoking_rate) }.
{ reduces(public_health_agency_policy,smoking_rate) }.
{ reduces(antismoking_organization_policy,smoking_rate) }.
method(discouraging_starting_smoking,reduce_smoking_rate).
method(encouraging_quitting_smoking,reduce_smoking_rate).
% s379: Smoking bans in public areas and places of work are important measures to decrease exposure to secondhand smoke, and while many places have 
important_for(smoking_ban,decrease_secondhand_smoke_exposure).
applies_to(smoking_ban,public_areas).
applies_to(smoking_ban,workplaces).
has_many(place,smoking_ban,many).
recommended(more_smoking_bans).
% s380: In those who smoke, stopping smoking is a crucial strategy shown to slow down the worsening of COPD.
crucial_strategy(stopping_smoking,smokers).
slows(stopping_smoking,copd_worsening).
worsening_of(copd_worsening,chronic_obstructive_pulmonary_disease).
% s381: In the short term, quitting smoking can reduce respiratory symptoms.
{ reduces(quitting_smoking,respiratory_symptoms,short_term) }.
% s382: In the longer term, quitting smoking can improve lung function, exercise capacity, perceived quality of life, and survival of those with COP
{ improves(quitting_smoking,lung_function,long_term) }.
{ improves(quitting_smoking,exercise_capacity,long_term) }.
{ improves(quitting_smoking,quality_of_life,long_term) }.
{ improves(quitting_smoking,survival,long_term) }.
% s383: Quitting smoking can reduce COPD flare-ups and hospitalizations.
{ reduces(quitting_smoking,copd_exacerbation) }.
{ reduces(quitting_smoking,hospitalization) }.
% s384: Even at a late stage of COPD, quitting smoking can reduce the rate of worsening lung function and delay the onset of disability and death.
{ reduces(quitting_smoking,lung_function_decline_rate,lung_function) }.
{ delays(quitting_smoking,onset,disability) }.
{ delays(quitting_smoking,onset,death) }.
applies_at_stage(quitting_smoking,chronic_obstructive_pulmonary_disease,late).
% s385: Quitting smoking earlier in life and not smoking for longer periods (>10 years) show greater benefits.
greater_benefit(quitting_smoking,earlier_in_life).
greater_benefit(not_smoking,longer_periods).
duration(not_smoking,above,10,years).
% s386: Often, several attempts at quitting smoking are required before long-term abstinence is achieved.
required(several_attempts,quitting_smoking,long_term_cessation) :- not -required(several_attempts,quitting_smoking,long_term_cessation).
% s387: Attempts at quitting smoking over 5 years lead to success in nearly 40% of people.
success_rate(quitting_smoking_attempts,people,at_least,40,percent).
attempt_period(quitting_smoking,above,5,years).
% s388: Some smokers can achieve long-term smoking cessation through willpower alone.
{ achieves(smokers,long_term_cessation,willpower_alone) }.
proportion(smokers,achieve_cessation_by_willpower,some).
% s389: Smoking, however, is highly addictive, and many smokers need further support.
addictive(smoking,highly).
proportion(smokers,need_further_support,many).
% s390: The chance of quitting smoking is improved with social support, engagement in a smoking cessation program and the use of medications such as
improves(social_support,quitting_chance).
improves(smoking_cessation_program,quitting_chance).
improves(medication,quitting_chance).
example_of(nicotine_replacement_therapy,medication).
example_of(bupropion,medication).
example_of(varenicline,medication).
% s391: Combining smoking-cessation medication with behavioral therapy is more than twice as likely to be effective in helping people with COPD stop
more_effective(medication_with_behavioral_therapy,behavioral_therapy_alone,stopping_smoking,copd_patient).
likelihood_ratio(medication_with_behavioral_therapy,behavioral_therapy_alone,above,2,times).
% s392: Measures to reduce occupation exposure in at-risk industries include public policy and regulation to support healthy workplaces; identifying
reduces_exposure_measure(occupational_exposure,public_policy_and_regulation).
purpose(public_policy_and_regulation,support_healthy_workplaces).
reduces_exposure_measure(occupational_exposure,identifying_risky_work_settings).
reduces_exposure_measure(occupational_exposure,identifying_risky_exposures).
reduces_exposure_measure(occupational_exposure,worker_education).
reduces_exposure_measure(occupational_exposure,management_education).
reduces_exposure_measure(occupational_exposure,medical_professional_education).
education_topic(risks).
education_topic(diagnosis).
education_topic(management).
reduces_exposure_measure(occupational_exposure,promoting_smoking_cessation).
reduces_exposure_measure(occupational_exposure,respirators).
purpose(respirators,control_dust_and_gases).
reduces_exposure_measure(occupational_exposure,exposure_reduction_steps).
purpose(exposure_reduction_steps,reduce_exposure,risk_factors).
purpose(exposure_reduction_steps,reduce_exposure,flare_up_triggers).
reduces_exposure_measure(occupational_exposure,worker_checking).
purpose(worker_checking,detect,early_copd_signs).
% s393: Employers must provide a safe working environment, safeguarding employees through the use of ventilation, personal protection equipment, and
must_provide(employers,safe_working_environment).
safeguard_through(employers,ventilation).
safeguard_through(employers,personal_protective_equipment).
safeguard_through(employers,air_quality_monitoring_regular).
% s394: Improving ventilation and using water spraying and dust suppressant techniques can help to reduce respirable dust.
{ reduces(improving_ventilation,respirable_dust) }.
{ reduces(water_spraying,respirable_dust) }.
{ reduces(dust_suppressant_techniques,respirable_dust) }.
% s395: Education and training are important to ensure that methods for reducing occupational exposure to dust and gases are properly used.
important(education_and_training).
purpose(education_and_training,ensure_proper_use,exposure_reduction_methods).
applies_to(exposure_reduction_methods,dust).
applies_to(exposure_reduction_methods,gases).
% s396: Both indoor and outdoor air quality can be improved, which may prevent COPD and slow the worsening of existing COPD.
{ improvable(indoor_air_quality) }.
{ improvable(outdoor_air_quality) }.
{ prevents(improved_air_quality,chronic_obstructive_pulmonary_disease) }.
{ slows(improved_air_quality,worsening_of_copd) }.
% s397: Improving both indoor and outdoor air quality may be achieved through public policy efforts, cultural changes, and personal involvement.
{ achieves(public_policy_efforts,improved_air_quality) }.
{ achieves(cultural_changes,improved_air_quality) }.
{ achieves(personal_involvement,improved_air_quality) }.
% s398: Some countries have successfully improved outdoor air quality through regulations, resulting in improvements in the lung function of their c
proportion(countries,improved_outdoor_air_quality,some).
improved_by(outdoor_air_quality,regulations).
results_in(regulations,improved_lung_function,country_populations).
% s399: Cities or other organizations may monitor air quality, sometimes sharing data with the public through air quality indices and alerts.
{ monitors(cities,air_quality) }.
{ monitors(organizations,air_quality) }.
{ shares_data(cities,public,air_quality_indices) }.
{ shares_data(cities,public,alerts) }.
% s400: Individuals are often advised to avoid or reduce exposure to irritants in indoor and outdoor pollution through smoking cessation, engaging i
advised(individuals,avoid_irritant_exposure) :- not -advised(individuals,avoid_irritant_exposure).
advised(individuals,reduce_irritant_exposure) :- not -advised(individuals,reduce_irritant_exposure).
advised_through(stopping_smoking).
advised_through(protective_gear).
example_of(n95_mask,protective_gear).
example_of(air_filtration,protective_gear).
advised_through(lower_exposure_activities).
timing(lower_exposure_activities,lower_pollutant_exposure).
location(lower_exposure_activities,lower_pollutant_exposure).
% s401: It is becoming increasingly possible to monitor individual exposures to air pollution and adapt behavior accordingly.
increasingly_possible(monitor_individual_exposure,air_pollution).
increasingly_possible(adapt_behavior,air_pollution).
% s402: In developing countries, a key effort is to reduce exposure to smoke from cooking and heating fuels through improved home ventilation and us
key_effort(developing_countries,reduce_smoke_exposure).
achieved_through(reduce_smoke_exposure,improved_home_ventilation).
achieved_through(reduce_smoke_exposure,cleaner_fuels).
achieved_through(reduce_smoke_exposure,cleaner_stoves).
achieved_through(reduce_smoke_exposure,chimneys).
% s403: Proper stoves may improve indoor air quality by 85%.
{ improves(proper_stoves,indoor_air_quality,85,percent) }.
% s404: Using alternative energy sources such as solar cooking and electrical heating is also effective at reducing exposure to smoke from cooking a
effective(solar_cooking,reduce_smoke_exposure).
effective(electrical_heating,reduce_smoke_exposure).
% s405: However, poverty is often a barrier to the adoption of better fuels.
barrier(poverty,adoption_of_better_fuels) :- not -barrier(poverty,adoption_of_better_fuels).
% s406: Higher-income families may use modern fuels such as natural gas or electricity, which cause less pollution and can lead to better health out
{ uses(higher_income_families,modern_fuel) }.
example_of(natural_gas,modern_fuel).
example_of(electricity,modern_fuel).
pollution(modern_fuel,less).
{ leads_to(modern_fuel,better_health_outcomes) }.
% s407: Electricity supply, however, is often insufficient to meet a family's heating needs.
insufficient(electricity_supply,family_heating_needs) :- not -insufficient(electricity_supply,family_heating_needs).
% s408: If electricity is supplemented with low-quality biofuels, indoor air pollution levels will increase and negatively affect health outcomes.
increases(indoor_air_pollution,supplemented_electricity_with_biofuels).
increases(indoor_air_pollution,low_quality_biofuels) :- supplemented(electricity,low_quality_biofuels).
negative_effect(health_outcomes) :- supplemented(electricity,low_quality_biofuels).
% s409: Chronic obstructive pulmonary disease (COPD) currently has no cure, but the symptoms are treatable and its progression can be delayed, parti
-cure(chronic_obstructive_pulmonary_disease).
treatable(symptoms,chronic_obstructive_pulmonary_disease).
{ delayed(progression,chronic_obstructive_pulmonary_disease) }.
particularly_by(delayed_progression,stopping_smoking).
% s410: If COPD is detected early, while symptoms are still mild, interventions to prevent decline in lung function have a greater effect.
greater_effect(interventions,prevent_lung_function_decline) :- detected_early(chronic_obstructive_pulmonary_disease); symptoms_mild(chronic_obstructive_pulmonary_disease).
% s411: For both individual treatment and public health, early diagnosis and intervention are recommended for COPD.
recommended(early_intervention,chronic_obstructive_pulmonary_disease).
applies_to(early_diagnosis,individual_treatment).
applies_to(early_diagnosis,public_health).
% s412: Early prevention and treatment of COPD may improve quality of life and reduce flare-ups (exacerbations).
{ improves(early_prevention_and_treatment,quality_of_life) }.
{ reduces(early_prevention_and_treatment,flare_up) }.
synonym(flare_up,exacerbation).
% s413: In cases of early, mild COPD, pulmonary rehabilitation may help to improve exercise capacity and quality of life.
{ improves(pulmonary_rehabilitation,exercise_capacity) } :- early_mild(chronic_obstructive_pulmonary_disease).
{ improves(pulmonary_rehabilitation,quality_of_life) } :- early_mild(chronic_obstructive_pulmonary_disease).
% s414: A major goal of COPD management is to reduce exposure to risk factors, including offering non-pharmacological treatments, such as help with 
includes(copd_management,non_pharmacological_treatments).
example_of(help_stopping_smoking,non_pharmacological_treatments).
major_goal(copd_management,reduce_exposure).
target_of(reduce_exposure,risk_factors).
% s415: Stopping smoking can reduce the rate of lung function decline and also reduce mortality from smoking-related diseases such as lung cancer an
{ reduces(stopping_smoking,lung_function_decline_rate) }.
{ reduces(stopping_smoking,mortality_lung_cancer) }.
{ reduces(stopping_smoking,mortality_cardiovascular_disease) }.
% s416: Other recommendations for chronic obstructive pulmonary disease include pneumococcal vaccination and yearly influenza vaccination to help re
recommended(pneumococcal_vaccination,chronic_obstructive_pulmonary_disease).
recommended(yearly_influenza_vaccination,chronic_obstructive_pulmonary_disease).
purpose(pneumococcal_vaccination,reduce_flare_up_risk).
purpose(yearly_influenza_vaccination,reduce_flare_up_risk).
recommends(cdc,rsv_vaccine,individuals,age(above,60,years),2024).
recommends(gold,rsv_vaccine,individuals,age(above,60,years),2024).
% s417: COVID-19 vaccination is recommended in line with national guidelines.
recommended(covid_19_vaccination,national_guidelines).
% s418: Multiple illnesses often need to be managed along with chronic obstructive pulmonary disease (COPD).
needs_management(multiple_illnesses,chronic_obstructive_pulmonary_disease) :- not -needs_management(multiple_illnesses,chronic_obstructive_pulmonary_disease).
% s419: An important approach to managing multiple illnesses along with COPD is the use of an action plan, which is drawn up and reviewed with the p
important_approach(action_plan,managing_multiple_illnesses).
drawn_up_with(action_plan,patient).
drawn_up_with(action_plan,caregivers).
reviewed_with(action_plan,patient).
reviewed_with(action_plan,caregivers).
% s420: Providing people with COPD with a personalized action plan, education, and support for use of their action plan in the event of a flare-up c
{ reduces(personalized_action_plan,hospital_visits) }.
{ encourages(personalized_action_plan,early_treatment_of_exacerbations) }.
component(personalized_action_plan,education).
component(personalized_action_plan,support_for_use).
% s421: When self-management interventions, such as taking corticosteroids and using supplemental oxygen, are combined with action plans, health-rel
example_of(taking_corticosteroids,self_management_intervention).
example_of(supplemental_oxygen,self_management_intervention).
improved_compared_to(self_management_intervention,quality_of_life,health_related,usual_care) :- combined_with(self_management_intervention,action_plan).
% s422: Several medical treatments are used to manage stable COPD and COPD exacerbations.
proportion(medical_treatments,used_for_copd,several).
% s423: Several medical treatments used to manage stable COPD and exacerbations include bronchodilators, corticosteroids and antibiotics.
includes(copd_treatments,bronchodilator).
includes(copd_treatments,corticosteroid).
includes(copd_treatments,antibiotic).
% s424: Non-invasive ventilation may be used to support breathing and also reduce daytime breathlessness in COPD.
{ used_to(non_invasive_ventilation,support_breathing) }.
{ reduces(non_invasive_ventilation,daytime_breathlessness) }.
% s425: Patients with COPD exacerbations can display acute hypercapnic respiratory failure (acutely raised levels of carbon dioxide).
{ displays(copd_exacerbation_patients,acute_hypercapnic_respiratory_failure) }.
definition(acute_hypercapnic_respiratory_failure,acutely_raised_carbon_dioxide).
% s426: Bilevel positive airway pressure (BPAP) is preferred to continuous positive airway pressure (CPAP) in treating cases of cardiogenic pulmonar
preferred_over(bipap,cpap,cardiogenic_pulmonary_edema).
condition_of(cardiogenic_pulmonary_edema,hypercapnia).
% s427: In those with end-stage chronic obstructive pulmonary disease, palliative care is focused on relieving symptoms.
focus(palliative_care,relieving_symptoms,end_stage_copd).
is_a(end_stage_copd,chronic_obstructive_pulmonary_disease).
% s428: Morphine can improve exercise tolerance.
{ improves(morphine,exercise_tolerance) }.
% s429: Inhaled short-acting bronchodilators are the primary medications used on an as needed basis in chronic obstructive pulmonary disease; their 
primary_medication(inhaled_short_acting_bronchodilators,chronic_obstructive_pulmonary_disease).
used_as_needed(inhaled_short_acting_bronchodilators).
-recommended(regular_use,inhaled_short_acting_bronchodilators).
% s430: The two major types of bronchodilators are beta2-adrenergic agonists and anticholinergics; either in long-acting or short-acting forms.
major_type(beta2_adrenergic_agonists,bronchodilator).
major_type(anticholinergics,bronchodilator).
form(bronchodilator,long_acting).
form(bronchodilator,short_acting).
% s431: COPD is heterogeneous, and treatment of COPD must be individualized.
heterogeneous(chronic_obstructive_pulmonary_disease).
must_be(individualized,treatment,chronic_obstructive_pulmonary_disease).
% s432: Beta2–adrenergic agonists target receptors in the smooth muscle cells in bronchioles, causing the smooth muscle cells to relax and allow imp
targets(beta2_adrenergic_agonists,bronchiole_smooth_muscle_receptors).
causes(beta2_adrenergic_agonists,smooth_muscle_relaxation).
causes(smooth_muscle_relaxation,improved_airflow).
% s433: Beta2–adrenergic agonists reduce shortness of breath, tend to reduce dynamic hyperinflation, and improve exercise tolerance.
reduces(beta2_adrenergic_agonists,shortness_of_breath).
reduces(beta2_adrenergic_agonists,dynamic_hyperinflation) :- not -reduces(beta2_adrenergic_agonists,dynamic_hyperinflation).
improves(beta2_adrenergic_agonists,exercise_tolerance).
% s434: Short-acting bronchodilators have an effect for four hours and for maintenance therapy long acting bronchodilators with an effect of over tw
effect_duration(short_acting_bronchodilator,4,hours).
effect_duration(long_acting_bronchodilators,above,12,hours).
used_for(long_acting_bronchodilators,maintenance_therapy).
% s435: In times of more severe symptoms, a short-acting agent may be used in combination.
{ used_in_combination(short_acting_agent) } :- symptoms_severe(chronic_obstructive_pulmonary_disease).
% s436: An inhaled corticosteroid used with a long-acting beta-2 agonist is more effective than either one on its own.
more_effective(inhaled_corticosteroid_with_laba,inhaled_corticosteroid_alone).
more_effective(inhaled_corticosteroid_with_laba,laba_alone).
% s437: The 2018 NICE guideline recommends the use of dual long-acting bronchodilators, with economic modelling suggesting that this approach is pre
recommends(nice_2018,dual_long_acting_bronchodilators).
preferable(dual_long_acting_bronchodilators,sequential_addition).
basis(economic_modelling,dual_bronchodilator_preference).
% s438: The GOLD 2022 report recommends pharmacological treatment with a long-acting muscarinic antagonist (LAMA) such as tiotropium or a long-actin
recommends(gold_2022,lama,initial_monotherapy).
recommends(gold_2022,laba,initial_monotherapy).
example_of(tiotropium,lama).
proportion(patients,initial_monotherapy_recommended,most).
% s439: Dual bronchodilator therapy (LABA+LAMA) is recommended for more severe symptoms.
recommended(dual_bronchodilator_therapy,more_severe_symptoms).
composition(dual_bronchodilator_therapy,laba).
composition(dual_bronchodilator_therapy,lama).
% s440: Other guidelines vary in recommending whether to try LABA or LAMA first.
varies(guidelines,first_choice).
option(first_choice,laba).
option(first_choice,lama).
% s441: The GOLD 2023 report suggests trying either LAMA or LABA for patients in Class A; using combined LAMA+LABA for those in Group B or E; and LA
suggests(gold_2023,lama_or_laba,class_a).
suggests(gold_2023,laba_lama_combination,group_b).
suggests(gold_2023,laba_lama_combination,group_e).
suggests(gold_2023,lama_laba_ics,group_e).
condition_of(group_e,high_eosinophil_count).
% s442: American Thoracic Society guidelines strongly recommend LABA+LAMA combination therapy over LAMA or LABA monotherapy in patients with COPD an
strongly_recommends(american_thoracic_society,laba_lama_combination,over_monotherapy).
applies_to(laba_lama_combination,chronic_obstructive_pulmonary_disease).
applies_to(laba_lama_combination,dyspnea).
applies_to(laba_lama_combination,exercise_intolerance).
% s443: The combination of LABA+LAMA may reduce COPD exacerbations and improve quality-of-life compared to long-acting bronchodilators alone.
{ reduces(laba_lama_combination,copd_exacerbations) }.
{ improves(laba_lama_combination,quality_of_life) }.
compared_with(laba_lama_combination,long_acting_bronchodilators_alone).
% s444: Several short-acting β2 agonists are available for COPD, including salbutamol (albuterol) and terbutaline.
available_for(short_acting_beta2_agonists,chronic_obstructive_pulmonary_disease).
proportion(short_acting_beta2_agonists,available,several).
example_of(salbutamol,short_acting_beta2_agonists).
example_of(albuterol,salbutamol).
example_of(terbutaline,short_acting_beta2_agonists).
% s445: Short-acting β2 agonists provide relief of symptoms for four to six hours.
symptom_relief_duration(short_acting_beta2_agonists,between,4,6,hours).
% s446: A long-acting beta agonist (LABA) such as salmeterol, formoterol, and indacaterol is often used as maintenance therapy for COPD, with a dura
used_for(laba,maintenance_therapy) :- not -used_for(laba,maintenance_therapy).
example_of(salmeterol,laba).
example_of(formoterol,laba).
example_of(indacaterol,laba).
action_duration(laba,between,12,24,hours).
% s447: Indacaterol requires an inhaled dose once a day and is as effective as the other long-acting β2 agonist drugs that require twice-daily dosin
dosing(indacaterol,1,daily).
dosing(other_laba_drugs,2,daily).
as_effective(indacaterol,other_laba_drugs,stable_copd).
% s448: Long-term use of LABAs and LAMAs separately or in combination appear safe for COPD, with combination therapy improving lung function and qua
{ safe_for(laba,chronic_obstructive_pulmonary_disease) }.
{ safe_for(lama,chronic_obstructive_pulmonary_disease) }.
{ safe_for(laba_lama_combination,chronic_obstructive_pulmonary_disease) }.
usage_duration(laba,long_term).
usage_duration(lama,long_term).
improves(laba_lama_combination,lung_function).
improves(laba_lama_combination,quality_of_life).
reduces(laba_lama_combination,copd_symptom).
reduces(laba_lama_combination,rescue_medication_use).
abbreviation(cid,clinically_important_deterioration).
reduces(laba_lama_combination,exacerbation_risk).
risk_type(exacerbation_risk,first_moderate_severe).
reduces(laba_lama_combination,deterioration_risk).
risk_type(deterioration_risk,first_clinically_important).
% s449: In severe cases of COPD, triple therapy of LABA+LAMA with inhaled steroids (ICS) has some evidence of benefits.
treatment_option(triple_inhaled_therapy,chronic_obstructive_pulmonary_disease,severe).
consists_of(triple_inhaled_therapy,laba).
consists_of(triple_inhaled_therapy,lama).
consists_of(triple_inhaled_therapy,inhaled_corticosteroid).
evidence_of_benefit(triple_inhaled_therapy,chronic_obstructive_pulmonary_disease,some).
abbreviation(ics,inhaled_corticosteroid).
% s450: In patients with a high risk of pneumonia, LABA+LAMA may be a safer treatment option than all three together (LABA+LAMA+ICS) since adding IC
{ safer_than(laba_lama_combination,triple_inhaled_therapy) } :- high_risk(P,pneumonia).
increases_risk(inhaled_corticosteroid,pneumonia).
recommended_because(laba_lama_combination,pneumonia_risk_increase).
increases(inhaled_corticosteroid,pneumonia_risk).
% s451: The two main anticholinergics used in COPD are ipratropium and tiotropium.
main_anticholinergic(ipratropium,chronic_obstructive_pulmonary_disease).
main_anticholinergic(tiotropium,chronic_obstructive_pulmonary_disease).
% s452: Ipratropium is a short-acting muscarinic antagonist (SAMA), while tiotropium is a long-acting muscarinic antagonist (LAMA).
is_a(ipratropium,short_acting_muscarinic_antagonist).
abbreviation(sama,short_acting_muscarinic_antagonist).
is_a(tiotropium,long_acting_muscarinic_antagonist).
abbreviation(lama,long_acting_muscarinic_antagonist).
% s453: Tiotropium is associated with improved lung function, quality of life, and exercise endurance, and reduced shortness of breath, hyperinflati
improves(tiotropium,lung_function).
improves(tiotropium,quality_of_life).
improves(tiotropium,exercise_endurance).
reduces(tiotropium,shortness_of_breath).
reduces(tiotropium,hyperinflation).
reduces(tiotropium,exacerbation).
reduces(tiotropium,rescue_medication_use).
reduces(tiotropium,hospitalization_rate).
reduces(tiotropium,mortality).
% s454: Tiotropium provides those benefits better than ipratropium.
better_than(tiotropium,ipratropium,tiotropium_benefit).
% s455: Anticholinergics can cause dry mouth, and urinary tract symptoms (in men) .
{ causes(anticholinergic,dry_mouth) }.
{ causes(anticholinergic,urinary_tract_symptom) }.
applies_to(urinary_tract_symptom,men).
% s456: Long-acting antimuscarinic agents (LAMA) are not associated with increased risk of heart disease.
-associated_with(lama,increased_risk,heart_disease).
% s457: Aclidinium, another long-acting antimuscarinic agent, also shows less shortness of breath, increases in lung function and improved quality o
is_a(aclidinium,long_acting_muscarinic_antagonist).
reduces(aclidinium,shortness_of_breath).
improves(aclidinium,lung_function).
improves(aclidinium,quality_of_life).
% s458: The LAMA umeclidinium bromide is another anticholinergic alternative.
is_a(umeclidinium_bromide,long_acting_muscarinic_antagonist).
anticholinergic_alternative(umeclidinium_bromide).
% s459: When compared to tiotropium, the LAMAs aclidinium, glycopyrronium, and umeclidinium appear to have a similar level of efficacy, with all fou
{ similar_efficacy(aclidinium,tiotropium) }.
{ similar_efficacy(glycopyrronium,tiotropium) }.
{ similar_efficacy(umeclidinium,tiotropium) }.
more_effective_than(aclidinium,placebo).
more_effective_than(glycopyrronium,placebo).
more_effective_than(umeclidinium,placebo).
more_effective_than(tiotropium,placebo).
% s460: Inhaled corticosteroids are anti-inflammatories that are recommended by GOLD as a first-line maintenance treatment in COPD cases with repeat
is_a(inhaled_corticosteroid,anti_inflammatory).
recommended_by(inhaled_corticosteroid,gold,first_line_maintenance_treatment).
recommended_for(inhaled_corticosteroid,copd_patient).
condition(copd_patient,repeated_flare_up).
has_disease(copd_patient,chronic_obstructive_pulmonary_disease).
% s461: Regular use of inhaled corticosteroids increases the risk of pneumonia in severe cases.
increases_risk(inhaled_corticosteroid,pneumonia,severe_cases).
usage_pattern(inhaled_corticosteroid,regular).
% s462: Studies have shown that the risk of pneumonia is associated with all types of corticosteroids: the risk is related to the severity of COPD a
shown_by(studies,associated(corticosteroid_type,pneumonia_risk)).
associated_with(pneumonia_risk,all_corticosteroid_types).
noted(dose_response_relationship,corticosteroid,pneumonia_risk).
related_to(pneumonia_risk,disease_severity).
severity_of(disease_severity,chronic_obstructive_pulmonary_disease).
% s463: Oral glucocorticoids can be effective in treating an acute exacerbation of COPD.
{ effective_for(oral_glucocorticoid,acute_exacerbation) }.
% s464: Oral glucocorticoids appear to have fewer side effects than those given intravenously.
{ fewer_side_effects(oral_glucocorticoid,intravenous_glucocorticoid) }.
% s465: Five days of steroids work as well as ten or fourteen days.
equally_effective(steroid_duration(5,days),steroid_duration(10,days)).
equally_effective(steroid_duration(5,days),steroid_duration(14,days)).
% s466: The use of corticosteroids is associated with a decrease in the number of lymphoid follicles (in the bronchial lymphoid tissue).
associated_with(corticosteroid,decrease,lymphoid_follicle_number).
located_in(lymphoid_follicle,bronchial_lymphoid_tissue).
% s467: A triple inhaled therapy of LABA/LAMA/ICS improves lung function, reduces symptoms and exacerbations and is seen to be more effective than m
improves(triple_inhaled_therapy,lung_function).
reduces(triple_inhaled_therapy,symptom).
reduces(triple_inhaled_therapy,exacerbation).
more_effective_than(triple_inhaled_therapy,monotherapy).
more_effective_than(triple_inhaled_therapy,dual_therapy).
% s468: NICE guidelines recommend the use of ICSs in people with asthmatic features or features suggesting steroid responsiveness.
recommends(nice,inhaled_corticosteroid,people_with_asthmatic_features).
recommends(nice,inhaled_corticosteroid,people_with_steroid_responsiveness).
% s469: Phosphodiesterase-4 inhibitors (PDE4 inhibitors) are anti-inflammatories that improve lung function and reduce exacerbations in moderate-to-
is_a(pde4_inhibitor,anti_inflammatory).
improves(pde4_inhibitor,lung_function,chronic_obstructive_pulmonary_disease).
reduces(pde4_inhibitor,exacerbation,chronic_obstructive_pulmonary_disease).
disease_severity_level(chronic_obstructive_pulmonary_disease,moderate_to_severe).
% s470: Roflumilast is a PDE4 inhibitor used orally once daily to reduce inflammation; roflumilast has no direct bronchodilatory effects.
is_a(roflumilast,pde4_inhibitor).
route(roflumilast,oral).
frequency(roflumilast,daily,1).
used_to(roflumilast,reduce_inflammation).
-has_effect(roflumilast,direct_bronchodilatory).
% s471: Roflumilast is used to treat those with chronic bronchitis, along with systemic corticosteroids.
treats(roflumilast,chronic_bronchitis).
used_with(roflumilast,systemic_corticosteroid).
% s472: Reported adverse effects of roflumilast appear early in treatment, become less with continued treatment, and are reversible.
reported_adverse_effect(roflumilast,early_in_treatment).
decreases_over_time(roflumilast_adverse_effect,continued_treatment).
reversible(roflumilast_adverse_effect).
% s473: One adverse effect of roflumilast is dramatic weight loss, and roflumilast use is to be avoided in underweight people.
adverse_effect(roflumilast,weight_loss,dramatic).
avoid_use(roflumilast,underweight_people).
% s474: Roflumilast is also advised to be used with caution in those who have depression.
caution_use(roflumilast,depression_patients).
% s475: In hospitalized patients and those with a severe exacerbation of chronic obstructive pulmonary disease, antibiotics can improve outcomes.
{ improves(antibiotic,outcomes) } :- hospitalized(P).
{ improves(antibiotic,outcomes) } :- severe_exacerbation(P).
% s476: The macrolide class of antibiotics (e.g. azithromycin) is effective in reducing frequency of exacerbations.
effective_for(macrolide,reducing_exacerbation_frequency).
example_of(azithromycin,macrolide).
% s477: There is no clear evidence of improved outcomes for the use of antibiotics with less severe cases.
-clear_evidence(antibiotic,improved_outcomes,less_severe_cases).
% s478: Routine use of antibiotics is not recommended in mild or outpatient cases without signs of bacterial infection.
-recommended(routine_antibiotic,mild_cases).
-recommended(routine_antibiotic,outpatient_cases).
condition_for_non_recommendation(no_bacterial_infection_signs).
% s479: The FDA recommends against the use of fluoroquinolones when other options are available due to higher risks of serious side effects.
recommends_against(fda,fluoroquinolone,when_other_options_available).
recommended_because(fda_avoid_fluoroquinolone,serious_side_effect).
risk_level(serious_side_effect,higher).
% s480: Long-term preventive use of antibiotics is not recommended in COPD patients with frequent exacerbations.
-recommended(long_term_preventive_antibiotic,copd_exacerbator).
has_disease(copd_exacerbator,chronic_obstructive_pulmonary_disease).
exacerbation_frequency(copd_exacerbator,frequent).
% s481: A major concern with antibiotics is the development of bacterial resistance, which has been shown.
major_concern(antibiotic,bacterial_resistance).
shown(bacterial_resistance,antibiotic).
% s482: Long-term use of antibiotics may also reduce microbial diversity in the respiratory tract.
{ reduces(long_term_antibiotic,microbial_diversity) }.
located_in(microbial_diversity,respiratory_tract).
% s483: Other side effects of long-term antibiotic use include hearing loss, tinnitus and changes to the heart rhythm known as long QT syndrome.
side_effect(long_term_antibiotic,hearing_loss).
side_effect(long_term_antibiotic,tinnitus).
side_effect(long_term_antibiotic,long_qt_syndrome).
known_as(heart_rhythm_change,long_qt_syndrome).
% s484: There is evidence that the macrolide class of antibiotics (e.g., azithromycin, clarithromycin, erythromycin) reduces the frequency of exacer
evidence_of(macrolide,reduces,exacerbation_frequency).
example_of(clarithromycin,macrolide).
example_of(erythromycin,macrolide).
% s485: Whether the reduction in the frequency of exacerbations by the macrolide class of antibiotics is a result of antibacterial or immunomodulant
unclear_mechanism(macrolide,antibacterial_property).
unclear_mechanism(macrolide,immunomodulant_property).
% s486: Effects of macrolide antibiotics on airway inflammation are uncertain, but reductions in neutrophil cell counts are significant.
uncertain_effect(macrolide,airway_inflammation).
significant_reduction(macrolide,neutrophil_cell_count).
% s487: Azithromycin has been suggested as the most promising of the macrolides due to better patient adherence, dose management, and tolerability o
suggested_most_promising(azithromycin,macrolide).
reason(azithromycin,better_patient_adherence).
reason(azithromycin,better_dose_management).
reason(azithromycin,better_side_effect_tolerability).
% s488: However, administration of azithromycin should be very cautious: serious side effects can occur, including increases in antibiotic resistanc
caution_use(azithromycin,very_cautious).
{ causes(azithromycin,serious_side_effect) }.
{ causes(azithromycin,increased_antibiotic_resistance) }.
% s489: Roxithromycin, a macrolide, and moxifloxacin, a quinolone, did not significantly improve exacerbation rates.
is_a(roxithromycin,macrolide).
is_a(moxifloxacin,quinolone).
-improves(roxithromycin,exacerbation_rate).
-improves(moxifloxacin,exacerbation_rate).
% s490: Moxifloxacin and doxycycline may even increase exacerbation rates, suggesting the fluoroquinolone and tetracycline classes (fluoroquinolones
{ increases(moxifloxacin,exacerbation_rate) }.
{ increases(doxycycline,exacerbation_rate) }.
suggests_ineffective(fluoroquinolone).
suggests_ineffective(tetracycline).
% s491: Methylxanthines such as theophylline are widely used.
is_a(theophylline,methylxanthine).
widely_used(methylxanthine).
% s492: Theophylline has a mild bronchodilatory effect in stable COPD.
has_effect(theophylline,bronchodilatory,mild,stable_copd).
has_disease(stable_copd,chronic_obstructive_pulmonary_disease).
disease_state(stable_copd,stable).
% s493: Inspiratory muscle function improves with theophylline, but the causal effect is unclear.
improves(theophylline,inspiratory_muscle_function).
unclear_causal_effect(theophylline,inspiratory_muscle_function).
% s494: Theophylline improves breathlessness when used as an add-on to salmeterol.
improves(theophylline,breathlessness,add_on_to_salmeterol).
% s495: All instances of improvement with theophylline have been reported using sustained-release preparations.
reported_with(theophylline_improvement,sustained_release_preparation,all).
% s496: Methylxanthines are not recommended for use in chronic obstructive pulmonary disease exacerbations due to adverse effects.
recommended_because(methylxanthine_not_recommended,adverse_effect).
-recommended(methylxanthine,copd_exacerbation).
episode_of(copd_exacerbation,chronic_obstructive_pulmonary_disease).
% s497: Mucolytics may help reduce exacerbations in some people with chronic bronchitis, with fewer hospitalizations and fewer days of disability in
{ reduces(mucolytic,exacerbation) }.
proportion(chronic_bronchitis_patient,mucolytic_benefit,some).
reduces(mucolytic,hospitalization,fewer).
reduces(mucolytic,disability_days,fewer,1,month).
% s498: Erdosteine is recommended by NICE.
recommended_by(erdosteine,nice).
% s499: GOLD also supports the use of some mucolytics that are advised against when inhaled corticosteroids are being used and singles out erdostein
supports(gold,mucolytic,some).
advised_against(mucolytic,inhaled_corticosteroid_use).
singles_out(gold,erdosteine,good_effect).
effect_regardless_of(erdosteine,good_effect,corticosteroid_use).
% s500: Erdosteine also has antioxidant properties, but there is not enough evidence to support the general use of antioxidants.
has_property(erdosteine,antioxidant).
-enough_evidence(antioxidant,general_use).
% s501: Erdosteine has been shown to significantly reduce the risk of exacerbations, shorten the duration of exacerbations, and shorten hospital sta
reduces(erdosteine,exacerbation_risk).
shortens(erdosteine,exacerbation_duration).
shortens(erdosteine,hospital_stay).
shown(erdosteine,significant_effect).
% s502: Cough medicines are not recommended for chronic obstructive pulmonary disease.
-recommended(cough_medicine,chronic_obstructive_pulmonary_disease).
% s503: Beta blockers are not contraindicated for those with COPD and should only be used where there is concomitant cardiovascular disease.
-contraindicated(beta_blocker,chronic_obstructive_pulmonary_disease).
recommended_only_if(beta_blocker,concomitant_cardiovascular_disease).
% s504: Metformin is not efficient in people with chronic obstructive pulmonary disease without concurrent type 2 diabetes.
-efficient(metformin,copd_without_diabetes).
has_disease(copd_without_diabetes,chronic_obstructive_pulmonary_disease).
-has_disease(copd_without_diabetes,type_2_diabetes).
% s505: Supplemental oxygen is recommended for those with low oxygen levels in respiratory failure at rest (a partial pressure of oxygen less than 5
defined_as(low_oxygen,partial_pressure_oxygen(below,50,55,mmhg)).
defined_as(low_oxygen,oxygen_saturation(below,88,percent)).
recommended(supplemental_oxygen,respiratory_failure_patient).
has_condition(respiratory_failure_patient,low_oxygen).
has_condition(respiratory_failure_patient,respiratory_failure).
state(respiratory_failure_patient,at_rest).
% s506: When taking into account complications including cor pulmonale and pulmonary hypertension, the partial pressure of oxygen levels involved fo
recommended_oxygen_threshold(complications,partial_pressure_oxygen(between,56,59,mmhg)).
complication(cor_pulmonale).
complication(pulmonary_hypertension).
% s507: Oxygen therapy is to be used for between 15 and 18 hours per day and is said to decrease the risk of heart failure and death.
duration(oxygen_therapy,between,15,18,hours_per_day).
decreases_risk(oxygen_therapy,heart_failure).
decreases_risk(oxygen_therapy,death).
% s508: In those with normal or mildly low oxygen levels, oxygen supplementation (ambulatory) may improve shortness of breath when given during exer
{ improves(ambulatory_oxygen,shortness_of_breath) } :- normal_or_mildly_low_oxygen(P).
condition(ambulatory_oxygen_improvement,during_exercise).
{ -improves(ambulatory_oxygen,breathlessness) } :- normal_or_mildly_low_oxygen(P).
{ -improves(ambulatory_oxygen,quality_of_life) } :- normal_or_mildly_low_oxygen(P).
% s509: During acute exacerbations, many require oxygen therapy; the use of high concentrations of oxygen without taking into account a person's oxy
proportion(acute_exacerbation_patient,requires_oxygen_therapy,many).
{ causes(excessive_oxygen,increased_carbon_dioxide) }.
{ causes(excessive_oxygen,worsened_outcomes) }.
condition(high_oxygen_concentration_risk,ignoring_oxygen_saturation).
% s510: In those at high risk of high carbon dioxide levels, oxygen saturations of 88–92% are recommended, while for those without the risk of high 
recommended(oxygen_saturation(between,88,92,percent),hypercapnia_risk_patient).
risk_of(hypercapnia_risk_patient,high_carbon_dioxide_level,high).
recommended(oxygen_saturation(between,94,98,percent),no_hypercapnia_risk_patient).
-risk_of(no_hypercapnia_risk_patient,high_carbon_dioxide_level,high).
% s511: Once prescribed long-term oxygen therapy, patients should be re-assessed after 60 to 90 days, to determine whether supplemental oxygen is st
reassess_after(long_term_oxygen_therapy,between,60,90,days).
reassess_to_determine(long_term_oxygen_therapy,supplemental_oxygen_still_indicated).
reassess_to_determine(long_term_oxygen_therapy,supplemental_oxygen_effective).
% s512: Pulmonary rehabilitation is a program of exercise, disease management, and counseling, coordinated to benefit the individual.
is_a(pulmonary_rehabilitation,program).
component(pulmonary_rehabilitation,exercise).
component(pulmonary_rehabilitation,disease_management).
component(pulmonary_rehabilitation,counseling).
coordinated_to(pulmonary_rehabilitation,benefit_individual).
% s513: A severe exacerbation of chronic obstructive pulmonary disease leads to hospital admission, high mortality, and a decline in the ability to 
leads_to(severe_exacerbation,chronic_obstructive_pulmonary_disease,hospital_admission).
leads_to(severe_exacerbation,chronic_obstructive_pulmonary_disease,mortality).
mortality(severe_exacerbation,high).
leads_to(severe_exacerbation,chronic_obstructive_pulmonary_disease,decline_in_daily_activities).
ability(daily_activities,decreased).
% s514: Following a hospital admission, pulmonary rehabilitation has been shown to significantly reduce future hospital admissions, mortality, and i
reduces(pulmonary_rehabilitation,future_hospital_admission).
reduces(pulmonary_rehabilitation,mortality).
improves(pulmonary_rehabilitation,quality_of_life).
condition_of_effect(pulmonary_rehabilitation,following_hospital_admission).
shown_effect(pulmonary_rehabilitation,significant).
% s515: The optimal exercise routine, use of noninvasive ventilation during exercise and intensity of exercise suggested for people with COPD, is un
unknown(optimal_exercise_routine,chronic_obstructive_pulmonary_disease).
unknown(optimal_exercise_intensity,chronic_obstructive_pulmonary_disease).
unknown(non_invasive_ventilation,during_exercise,chronic_obstructive_pulmonary_disease).
% s516: Performing endurance arm exercises improves arm movement for people with COPD and may result in a small improvement in breathlessness.
improves(endurance_arm_exercise,arm_movement,chronic_obstructive_pulmonary_disease).
{ improves(endurance_arm_exercise,breathlessness,chronic_obstructive_pulmonary_disease) }.
improvement_size(endurance_arm_exercise,breathlessness,small).
% s517: Performing arm exercises alone does not appear to improve quality of life for people with COPD.
-improves(arm_exercise_alone,quality_of_life,chronic_obstructive_pulmonary_disease).
% s518: Pursed-lip breathing exercises may be useful for people with COPD.
{ useful_for(pursed_lip_breathing,chronic_obstructive_pulmonary_disease) }.
% s519: Tai chi exercises appear to be safe to practice for people with COPD and may be beneficial for pulmonary function and pulmonary capacity whe
safe(tai_chi,chronic_obstructive_pulmonary_disease).
{ beneficial_for(tai_chi,lung_function) }.
{ beneficial_for(tai_chi,pulmonary_capacity) }.
compared_with(tai_chi,regular_treatment_program).
% s520: Tai Chi was not found to be more effective than other exercise intervention programs for people with COPD.
-more_effective(tai_chi,other_exercise_program,chronic_obstructive_pulmonary_disease).
% s521: Inspiratory and expiratory muscle training (IMT, EMT) have been suggested and may provide some improvements when compared to no treatment.
suggested(inspiratory_muscle_training).
suggested(expiratory_muscle_training).
{ improves(inspiratory_muscle_training,outcomes,some) }.
{ improves(expiratory_muscle_training,outcomes,some) }.
compared_with(inspiratory_muscle_training,no_treatment).
compared_with(expiratory_muscle_training,no_treatment).
% s522: A combination of IMT and walking exercises at home may help limit breathlessness in cases of severe COPD.
{ limits(inspiratory_muscle_training,breathlessness,severe_copd_cases) }.
{ limits(home_walking_exercise,breathlessness,severe_copd_cases) }.
combined_with(inspiratory_muscle_training,home_walking_exercise).
severity(severe_copd_cases,severe).
has_condition(severe_copd_cases,chronic_obstructive_pulmonary_disease).
% s523: Additionally, the use of low amplitude high velocity joint mobilization together with exercise improves lung function and exercise capacity.
improves(joint_mobilization_with_exercise,lung_function).
improves(joint_mobilization_with_exercise,exercise_capacity).
type(joint_mobilization,amplitude,low).
type(joint_mobilization,velocity,high).
% s524: The goal of spinal manipulation therapy is to improve thoracic mobility in an effort to reduce the work on the lungs during respiration, how
goal(spinal_manipulation_therapy,improve_thoracic_mobility).
goal(spinal_manipulation_therapy,reduce_work_on_lungs).
evidence_strength(manual_therapy,chronic_obstructive_pulmonary_disease,very_weak).
% s525: Airway clearance techniques (ACTs), such as postural drainage, percussion/vibration, autogenic drainage, hand-held positive expiratory press
is_a(airway_clearance_technique,technique).
example_of(postural_drainage,airway_clearance_technique).
example_of(percussion_vibration,airway_clearance_technique).
example_of(autogenic_drainage,airway_clearance_technique).
example_of(hand_held_pep_device,airway_clearance_technique).
example_of(other_mechanical_device,airway_clearance_technique).
{ reduces(airway_clearance_technique,need_for_ventilatory_assistance,acute_copd_patient) }.
{ reduces(airway_clearance_technique,duration_of_ventilatory_assistance,acute_copd_patient) }.
{ reduces(airway_clearance_technique,hospital_stay_length,acute_copd_patient) }.
has_condition(acute_copd_patient,chronic_obstructive_pulmonary_disease).
phase(acute_copd_patient,acute).
% s526: In people with stable COPD, airway clearance techniques (ACTs) may lead to short-term improvements in health-related quality of life and a r
improvement_duration(airway_clearance_technique,short_term).
reduction_duration(airway_clearance_technique,long_term).
{ improves(airway_clearance_technique,quality_of_life,stable_copd_patient) }.
{ reduces(airway_clearance_technique,respiratory_hospitalization,stable_copd_patient) }.
has_condition(stable_copd_patient,chronic_obstructive_pulmonary_disease).
phase(stable_copd_patient,stable).
quality_of_life_type(quality_of_life,health_related).
% s527: Being either underweight or overweight can affect the symptoms, degree of disability, and prognosis of COPD.
{ affects(underweight,symptoms,chronic_obstructive_pulmonary_disease) }.
{ affects(underweight,disability_degree,chronic_obstructive_pulmonary_disease) }.
{ affects(underweight,prognosis,chronic_obstructive_pulmonary_disease) }.
{ affects(overweight,symptoms,chronic_obstructive_pulmonary_disease) }.
{ affects(overweight,disability_degree,chronic_obstructive_pulmonary_disease) }.
{ affects(overweight,prognosis,chronic_obstructive_pulmonary_disease) }.
% s528: People with COPD who are underweight can improve their breathing muscle strength by increasing their calorie intake.
{ improves(increased_calorie_intake,breathing_muscle_strength,underweight_patient) }.
% s529: When combined with regular exercise or a pulmonary rehabilitation program, increasing calorie intake can lead to improvements in COPD sympto
{ improves(increased_calorie_intake,symptoms,chronic_obstructive_pulmonary_disease) } :- combined_with(increased_calorie_intake,regular_exercise).
{ improves(increased_calorie_intake,symptoms,chronic_obstructive_pulmonary_disease) } :- combined_with(increased_calorie_intake,pulmonary_rehabilitation).
% s530: Supplemental nutrition may be useful in people with COPD who are malnourished.
{ useful_for(supplemental_nutrition,malnourished_copd_patient) }.
has_condition(malnourished_copd_patient,chronic_obstructive_pulmonary_disease).
has_condition(malnourished_copd_patient,malnutrition).
% s531: In those with COPD who are malnourished, supplementation with vitamin C, vitamin E, zinc and selenium can improve weight, strength of respir
{ improves(vitamin_c_supplement,weight,malnourished_patient) }.
{ improves(vitamin_c_supplement,respiratory_muscle_strength,malnourished_patient) }.
{ improves(vitamin_e_supplement,weight,malnourished_patient) }.
{ improves(vitamin_e_supplement,respiratory_muscle_strength,malnourished_patient) }.
{ improves(zinc_supplement,weight,malnourished_patient) }.
{ improves(zinc_supplement,respiratory_muscle_strength,malnourished_patient) }.
{ improves(selenium_supplement,weight,malnourished_patient) }.
{ improves(selenium_supplement,respiratory_muscle_strength,malnourished_patient) }.
{ improves(vitamin_c_supplement,quality_of_life,malnourished_patient) }.
{ improves(vitamin_e_supplement,quality_of_life,malnourished_patient) }.
{ improves(zinc_supplement,quality_of_life,malnourished_patient) }.
{ improves(selenium_supplement,quality_of_life,malnourished_patient) }.
% s532: Significant vitamin D deficiency is common in those with COPD and may cause increased COPD exacerbations.
common(vitamin_d_deficiency,chronic_obstructive_pulmonary_disease).
deficiency_degree(vitamin_d,significant).
{ causes(vitamin_d_deficiency,increased_exacerbation) }.
% s533: Anxiety, depression and fatigue in COPD may be reduced by pulmonary rehabilitation, cognitive behavioral therapy and mind–body interventions
{ reduces(pulmonary_rehabilitation,anxiety) }.
{ reduces(pulmonary_rehabilitation,depression) }.
{ reduces(pulmonary_rehabilitation,fatigue) }.
{ reduces(cognitive_behavioral_therapy,anxiety) }.
{ reduces(cognitive_behavioral_therapy,depression) }.
{ reduces(cognitive_behavioral_therapy,fatigue) }.
{ reduces(mind_body_intervention,anxiety) }.
{ reduces(mind_body_intervention,depression) }.
{ reduces(mind_body_intervention,fatigue) }.
example_of(mindfulness,mind_body_intervention).
% s534: The efficacy of antidepressants in people with COPD is inconclusive.
efficacy(antidepressant,chronic_obstructive_pulmonary_disease,inconclusive).
% s535: People with COPD can experience exacerbations (flare-ups) that commonly start with respiratory tract infections.
synonym(exacerbation,flare_up).
starts_with(exacerbation,respiratory_tract_infection) :- not -starts_with(exacerbation,respiratory_tract_infection).
{ experiences(copd_patient,exacerbation) }.
has_condition(copd_patient,chronic_obstructive_pulmonary_disease).
% s536: The symptoms that worsen during COPD exacerbations are not specific to COPD, and differential diagnoses need to be considered.
-specific_to(exacerbation_symptom,chronic_obstructive_pulmonary_disease).
needs_consideration(differential_diagnosis,exacerbation).
% s537: Acute COPD exacerbations are typically treated by increasing the use of short-acting bronchodilators, including a combination of a short-act
treated_by(acute_exacerbation,increased_short_acting_bronchodilator) :- not -treated_by(acute_exacerbation,increased_short_acting_bronchodilator).
includes(short_acting_bronchodilator,short_acting_anticholinergic).
includes(short_acting_bronchodilator,beta_agonist).
attribute(beta_agonist,short_acting).
attribute(beta_agonist,inhaled).
combination_of(beta_agonist,short_acting_anticholinergic).
% s538: These medications can be given either via a metered-dose inhaler with a spacer or via a nebulizer, with both appearing to be equally effecti
{ given_via(short_acting_bronchodilator,nebulizer) }.
{ given_via(short_acting_bronchodilator,metered_dose_inhaler) }.
used_with(metered_dose_inhaler,spacer).
equally_effective(metered_dose_inhaler,nebulizer).
% s539: Nebulization of short-acting bronchodilators may be easier for those who are more unwell.
{ easier(nebulization,short_acting_bronchodilator,more_unwell_patient) }.
% s540: Oxygen supplementation can be useful.
{ useful(oxygen_therapy) }.
% s541: Excessive oxygen; however, can result in increased CO2 levels and a decreased level of consciousness.
{ causes(excessive_oxygen,increased_co2) }.
{ causes(excessive_oxygen,decreased_consciousness) }.
% s542: Corticosteroids given orally can improve lung function and shorten hospital stays but their use is recommended for only five to seven days; 
improves(oral_corticosteroid,lung_function).
shortens(oral_corticosteroid,hospital_stay).
recommended_duration(oral_corticosteroid,between,5,7,days).
increases_risk(longer_corticosteroid_course,pneumonia).
increases_risk(longer_corticosteroid_course,death).
% s543: The World Health Organization (WHO) recommends indoor temperatures of range between 18 and 24 °C (64 and 75 °F).
recommends(who,indoor_temperature(between,18,24,celsius)).
recommends(who,indoor_temperature(between,64,75,fahrenheit)).
% s544: For people with COPD, the ideal indoor humidity levels are 30–50% RH.
ideal(indoor_humidity(between,30,50,percent_rh),copd_patient).
% s545: Maintaining indoor humidity at 30–50% RH can be difficult in the winter, especially in cold climates where the heating system is constantly 
difficult(maintaining_indoor_humidity(between,30,50,percent_rh)).
difficult_in(maintaining_indoor_humidity,winter).
especially_difficult_in(maintaining_indoor_humidity,cold_climate).
condition(cold_climate,constant_heating).
% s546: There are several procedures to reduce the volume of a lung in cases of severe emphysema with hyperinflation in chronic obstructive pulmonar
has_many(procedure,lung_volume_reduction,several).
used_for(lung_volume_reduction,severe_emphysema_with_hyperinflation).
% s547: For severe emphysema that has proved unresponsive to other therapies lung volume reduction surgery (LVRS) may be an option.
{ option(lung_volume_reduction_surgery,severe_emphysema) }.
condition_of_option(lung_volume_reduction_surgery,unresponsive_to_other_therapy).
% s548: LVRS involves the removal of damaged tissue, which improves lung function by allowing the rest of the lungs to expand.
involves(lung_volume_reduction_surgery,removal_of_damaged_tissue).
improves(removal_of_damaged_tissue,lung_function).
mechanism(removal_of_damaged_tissue,rest_of_lung_expands).
% s549: LVRS is considered when the emphysema is in the upper lobes and when there are no comorbidities.
considered_when(lung_volume_reduction_surgery,emphysema_in_upper_lobes).
considered_when(lung_volume_reduction_surgery,no_comorbidity).
% s550: Minimally invasive bronchoscopic procedures may be carried out to reduce lung volume.
{ used_to(minimally_invasive_bronchoscopic_procedure,reduce_lung_volume) }.
% s551: These minimally invasive bronchoscopic procedures to reduce lung volume include the use of valves, coils, or thermal ablation.
includes(minimally_invasive_bronchoscopic_procedure,valve).
includes(minimally_invasive_bronchoscopic_procedure,coil).
includes(minimally_invasive_bronchoscopic_procedure,thermal_ablation).
% s552: Endobronchial valves are one-way valves that may be used in those with severe hyperinflation resulting from advanced emphysema; a suitable t
is_a(endobronchial_valve,one_way_valve).
requires(endobronchial_valve_procedure,suitable_target_lobe).
requires(endobronchial_valve_procedure,no_collateral_ventilation).
{ used_in(endobronchial_valve,severe_hyperinflation) }.
result_of(severe_hyperinflation,advanced_emphysema).
% s553: The placement of one or more endobronchial valves in the lobe induces a partial collapse of the lobe to reduce residual volume and improve l
induces(endobronchial_valve_placement,partial_lobe_collapse).
reduces(partial_lobe_collapse,residual_volume).
improves(partial_lobe_collapse,lung_function).
improves(partial_lobe_collapse,exercise_capacity).
improves(partial_lobe_collapse,quality_of_life).
% s554: The placement of nitinol coils instead of valves is recommended where there is collateral ventilation that would prevent the use of valves.
recommended_instead_of(nitinol_coil,endobronchial_valve).
recommended_when(nitinol_coil,collateral_ventilation).
prevents_use(collateral_ventilation,endobronchial_valve).
% s555: Nitinol is a biocompatible alloy.
is_a(nitinol,biocompatible_alloy).
% s556: Both of these techniques are associated with adverse effects, including persistent air leaks and cardiovascular complications.
associated_with(endobronchial_valve,persistent_air_leak).
associated_with(endobronchial_valve,cardiovascular_complication).
associated_with(nitinol_coil,persistent_air_leak).
associated_with(nitinol_coil,cardiovascular_complication).
% s557: Thermal vapor ablation has an improved profile.
profile(thermal_vapor_ablation,improved).
% s558: In thermal vapor ablation, heated water vapor is used to target lobe regions, which leads to permanent fibrosis and volume reduction.
uses(thermal_vapor_ablation,heated_water_vapor).
targets(heated_water_vapor,lobe_region).
leads_to(heated_water_vapor,permanent_fibrosis).
leads_to(heated_water_vapor,volume_reduction).
% s559: The procedure can target individual lobe segments, can be carried out regardless of collateral ventilation, and can be repeated with the nat
can_target(thermal_vapor_ablation,lobe_segment).
possible_regardless_of(thermal_vapor_ablation,collateral_ventilation).
can_be_repeated(thermal_vapor_ablation,with_emphysema_advance).
% s560: Targeted lung denervation using a bronchoscopic approach and radio frequency ablation has shown some evidence of success in the treatment of
uses(targeted_lung_denervation,bronchoscopic_approach).
uses(targeted_lung_denervation,radio_frequency_ablation).
evidence_of_success(targeted_lung_denervation,chronic_obstructive_pulmonary_disease,some).
% s561: In very severe cases of COPD, lung transplantation might be considered.
{ considered(lung_transplantation,very_severe_copd_case) }.
has_condition(very_severe_copd_case,chronic_obstructive_pulmonary_disease).
severity(very_severe_copd_case,very_severe).
% s562: A CT scan may be useful in considerations of surgery for COPD.
{ useful_for(ct_scan,surgery_consideration) }.
% s563: Ventilation/perfusion scintigraphy is another imaging method that may be used to evaluate cases for surgical interventions and also to evalu
is_a(ventilation_perfusion_scintigraphy,imaging_method).
{ used_to(ventilation_perfusion_scintigraphy,evaluate_surgical_case) }.
{ used_to(ventilation_perfusion_scintigraphy,evaluate_post_surgery_response) }.
% s564: A bullectomy may be carried out when a giant bulla occupies more than a third of a hemithorax.
{ carried_out(bullectomy,giant_bulla_occupying(above,1,third_hemithorax)) }.
% s565: COPD is progressive and can lead to premature death.
{ leads_to(chronic_obstructive_pulmonary_disease,premature_death) }.
% s566: It is estimated that 3% of all disability is related to COPD.
estimated_share(disability,chronic_obstructive_pulmonary_disease,3,percent).
% s567: The proportion of disability from COPD globally has decreased from 1990 to 2010 due to improved indoor air quality primarily in Asia.
decreased(disability_proportion,chronic_obstructive_pulmonary_disease,globally).
period(disability_proportion,between,1990,2010,year).
caused_by(disability_proportion_decrease,improved_indoor_air_quality).
location(improved_indoor_air_quality,asia,primarily).
% s568: The overall number of years lived with disability from COPD, however, has increased.
increased(years_lived_with_disability,chronic_obstructive_pulmonary_disease).
% s569: There are many variables affecting the long-term outcome in COPD.
has_many(long_term_outcome,variable,many).
affects(variable,long_term_outcome).
% s570: GOLD recommends the use of a composite test (BODE) that includes the main variables of body-mass index, obstruction of airways, dyspnea (bre
recommends(gold,bode).
composite_test(bode).
includes(bode,body_mass_index).
includes(bode,airway_obstruction).
includes(bode,breathlessness).
includes(bode,exercise).
recommends_not_only(gold,spirometry).
% s571: NICE recommends against the use of BODE for the prognosis assessment in stable COPD; factors such as exacerbations and frailty must be consi
must_consider(nice,exacerbation).
must_consider(nice,frailty).
-recommends(nice,bode,prognosis_assessment).
applies_to(prognosis_assessment,stable_copd_patient).
% s572: Other factors that contribute to a poor outcome in COPD include older age, comorbidities such as lung cancer and cardiovascular disease, and
contributes_to_poor_outcome(older_age).
contributes_to_poor_outcome(comorbidity).
example_of(lung_cancer,comorbidity).
example_of(cardiovascular_disease,comorbidity).
contributes_to_poor_outcome(exacerbation_number).
contributes_to_poor_outcome(exacerbation_severity).
requires(exacerbation,hospital_admission).
% s573: Estimates of COPD prevalence vary considerably due to differences in analytical and surveying approaches and the choice of diagnostic criter
varies(prevalence_estimate,chronic_obstructive_pulmonary_disease,considerably).
caused_by(prevalence_variation,analytical_approach_difference).
caused_by(prevalence_variation,surveying_approach_difference).
caused_by(prevalence_variation,diagnostic_criteria_choice).
% s574: An estimated 213 million people had COPD in 2021, corresponding to a global prevalence of 2.7%, whereas epidemiological studies indicated an
estimated_cases(chronic_obstructive_pulmonary_disease,213,million,2021).
prevalence(chronic_obstructive_pulmonary_disease,global,27,tenth_percent,2021).
estimated_cases(chronic_obstructive_pulmonary_disease,384,million,2010).
prevalence(chronic_obstructive_pulmonary_disease,global,12,percent,2010).
% s575: COPD affects both men and women but risk is heavily influenced by age, gender, lifestyle, and socioeconomic factors, and prevalence varies w
affects(chronic_obstructive_pulmonary_disease,men).
affects(chronic_obstructive_pulmonary_disease,women).
risk_influenced_by(chronic_obstructive_pulmonary_disease,age,heavily).
risk_influenced_by(chronic_obstructive_pulmonary_disease,gender,heavily).
risk_influenced_by(chronic_obstructive_pulmonary_disease,lifestyle,heavily).
risk_influenced_by(chronic_obstructive_pulmonary_disease,socioeconomic_factor,heavily).
varies_with(prevalence,country).
varies_with(prevalence,region).
% s576: A higher rate of COPD is found in those over 40 years, and the rate of COPD increases greatly with advancing age, with the highest rate foun
higher_rate(chronic_obstructive_pulmonary_disease,people,age(above,40,years)).
increases_with(rate,chronic_obstructive_pulmonary_disease,advancing_age,greatly).
highest_rate(chronic_obstructive_pulmonary_disease,people,age(above,60,years)).
% s577: When exposure factors are equal, women tend to be at higher risk of COPD, possibly reflecting sex differences in the anatomy of the respirat
higher_risk(women,chronic_obstructive_pulmonary_disease) :- equal_exposure_factors; not -higher_risk(women,chronic_obstructive_pulmonary_disease).
{ reflects(higher_risk_in_women,sex_difference) }.
sex_difference(women,men,respiratory_system_anatomy).
% s578: In never-smokers, COPD is more common in women than men.
more_common(chronic_obstructive_pulmonary_disease,women,men,never_smokers).
% s579: However, men are more likely to smoke, the top risk factor for COPD.
more_likely(men,smoke).
top_risk_factor(smoking,chronic_obstructive_pulmonary_disease).
% s580: A review of data from 201 countries between 1990 and 2021 shows a variety of changes in age-standardized prevalence and death rates of COPD.
reviewed_data(countries,201,1990,2021).
varied_changes(age_standardized_prevalence,chronic_obstructive_pulmonary_disease).
varied_changes(age_standardized_death_rate,chronic_obstructive_pulmonary_disease).
% s581: Age-standardized COPD prevalence and death rates in some countries increased, some were stable, and some decreased.
proportion(countries,age_standardized_copd_rates,some).
trend(countries,age_standardized_copd_rates,increased,some).
trend(countries,age_standardized_copd_rates,stable,some).
trend(countries,age_standardized_copd_rates,decreased,some).
% s582: Changes in COPD prevalence appear to reflect changes in rates of smoking and air pollution.
reflects(copd_prevalence_changes,smoking_rate_changes) :- not -reflects(copd_prevalence_changes,smoking_rate_changes).
reflects(copd_prevalence_changes,air_pollution_changes) :- not -reflects(copd_prevalence_changes,air_pollution_changes).
% s583: In addition, the use of biomass fuels for cooking is related to increased COPD prevalence, particularly in women, while gas cooking is relat
related_to(biomass_fuel_cooking,increased_copd_prevalence).
particularly(biomass_fuel_cooking,women).
related_to(gas_cooking,reduced_copd_prevalence).
% s584: The universal thermal climate index and various climatic conditions also correlate with COPD prevalence.
correlates_with(universal_thermal_climate_index,copd_prevalence).
correlates_with(climatic_conditions,copd_prevalence).
% s585: Globally, COPD incidence and mortality rates declined slightly between 1990 and 2021, but this was not true for all demographics.
declined(copd_incidence,globally,slightly,1990,2021).
declined(copd_mortality,globally,slightly,1990,2021).
-declined_for(copd_rates,all_demographics).
% s586: In 2023, COPD was the third-leading cause of death globally.
leading_cause_of_death(chronic_obstructive_pulmonary_disease,3,globally,2023).
% s587: In low-income countries, COPD does not appear in the top 10 causes of death; in other income groups, COPD is in the top 5.
-top_causes_of_death(chronic_obstructive_pulmonary_disease,low_income_countries,10).
top_causes_of_death(chronic_obstructive_pulmonary_disease,other_income_groups,5).
% s588: Around three million people die of COPD each year.
deaths_per_year(chronic_obstructive_pulmonary_disease,3000000).
% s589: Tobacco use, ambient air pollution, and socioeconomic factors are all associated with higher COPD death rates.
associated_with(smoking,higher_copd_death_rate).
associated_with(ambient_air_pollution,higher_copd_death_rate).
associated_with(socioeconomic_factors,higher_copd_death_rate).
% s590: In some countries, COPD mortality has decreased in men but increased in women.
proportion(countries,copd_mortality_trend,some).
mortality_trend(chronic_obstructive_pulmonary_disease,men,decreased).
mortality_trend(chronic_obstructive_pulmonary_disease,women,increased).
% s591: The decrease in COPD mortality in men and increase in women in some countries may reflect rates of smoking in women and men becoming more si
{ reflects(copd_mortality_trend,smoking_rate_convergence) }.
becoming_more_similar(smoking_rates,women,men).
% s592: In the UK, three million people are reported to be affected by chronic obstructive pulmonary disease (COPD) – two million of these being und
affected_people(united_kingdom,chronic_obstructive_pulmonary_disease,3000000).
undiagnosed_people(united_kingdom,chronic_obstructive_pulmonary_disease,2000000).
% s593: On average, the number of COPD-related deaths in the UK between 2007 and 2016 was 28,600.
average_deaths(united_kingdom,chronic_obstructive_pulmonary_disease,28600,2007,2016).
% s594: The estimated number of COPD-related deaths due to occupational exposure was estimated to be about 15%, at around 4,000.
deaths_due_to(chronic_obstructive_pulmonary_disease,occupational_exposure,15,percent).
deaths_due_to_count(chronic_obstructive_pulmonary_disease,occupational_exposure,4000).
% s595: In the United States in 2018, almost 15.7 million people had been diagnosed with COPD, and it is estimated that millions more have not been 
diagnosed_people(united_states,chronic_obstructive_pulmonary_disease,2018,157,tenth_million).
proportion(united_states_people,undiagnosed_copd,many).
% s596: In the United States in 2021, about 11.7 million insured individuals were identified with COPD.
identified_insured_people(united_states,chronic_obstructive_pulmonary_disease,2021,117,tenth_million).
% s597: In the United States in 2021, there were 1.8 million COPD-related acute inpatient hospitalizations.
hospitalizations(united_states,chronic_obstructive_pulmonary_disease,2021,18,tenth_million).
% s598: Both COPD prevalence and COPD-related hospitalization rates varied widely among states.
varies_widely(copd_prevalence,states).
varies_widely(copd_hospitalization_rate,states).
% s599: The name chronic obstructive pulmonary disease is believed to have first been used in 1965.
first_used_in_year(chronic_obstructive_pulmonary_disease,name,1965).
% s600: Previously, chronic obstructive pulmonary disease has been known by several different names, including chronic obstructive bronchopulmonary 
formerly_known_as(chronic_obstructive_pulmonary_disease,chronic_obstructive_bronchopulmonary_disease).
formerly_known_as(chronic_obstructive_pulmonary_disease,chronic_airflow_obstruction).
formerly_known_as(chronic_obstructive_pulmonary_disease,chronic_obstructive_lung_disease).
formerly_known_as(chronic_obstructive_pulmonary_disease,nonspecific_chronic_pulmonary_disease).
formerly_known_as(chronic_obstructive_pulmonary_disease,diffuse_obstructive_pulmonary_syndrome).
% s601: The terms emphysema and chronic bronchitis were formally defined as components of COPD in 1959 at the CIBA guest symposium and in 1962 at th
defined_component_of(emphysema,chronic_obstructive_pulmonary_disease,1959,ciba_symposium).
defined_component_of(chronic_bronchitis,chronic_obstructive_pulmonary_disease,1959,ciba_symposium).
defined_component_of(emphysema,chronic_obstructive_pulmonary_disease,1962,american_thoracic_society).
defined_component_of(chronic_bronchitis,chronic_obstructive_pulmonary_disease,1962,american_thoracic_society).
% s602: Early descriptions of probable emphysema began in 1679 by T. Bonet of a condition of "voluminous lungs" and in 1769 by Giovanni Morgagni of 
described_in_year(probable_emphysema,t_bonet,1679).
described_as(t_bonet,probable_emphysema,voluminous_lungs).
described_in_year(probable_emphysema,giovanni_morgagni,1769).
described_as(giovanni_morgagni,probable_emphysema,lungs_turgid_from_air).
% s603: In 1721, the first drawings of emphysema were made by Ruysh.
drew_first_in_year(emphysema,ruysh,1721).
% s604: René Laennec, used the term emphysema in his book A Treatise on the Diseases of the Chest and of Mediate Auscultation (1837) to describe lun
used_term(rene_laennec,emphysema,1837).
described_by_term(emphysema,uncollapsed_lungs).
observed_during(uncollapsed_lungs,autopsy).
% s605: René Laennec noted that the lungs did not collapse as usual because they were full of air and the airways were filled with mucus.
noted(rene_laennec,airways_filled_with_mucus).
noted(rene_laennec,lungs_full_of_air).
cause_of(lungs_full_of_air,uncollapsed_lungs).
% s606: In 1842, John Hutchinson invented the spirometer, which allowed the measurement of vital capacity of the lungs.
invented_in_year(spirometer,john_hutchinson,1842).
allows(spirometer,measure_vital_capacity).
% s607: However, his spirometer could only measure volume, not airflow.
can_measure(spirometer,volume).
-can_measure(spirometer,airflow).
% s608: Tiffeneau and Pinelli in 1947 described the principles of measuring airflow.
described_in_year(airflow_measurement_principles,tiffeneau,1947).
described_in_year(airflow_measurement_principles,pinelli,1947).
% s609: Air pollution and the increase in cigarette smoking in Great Britain at the start of the 20th century led to high rates of chronic lung dise
location(air_pollution,great_britain).
received_little_attention_until(chronic_lung_disease,great_smog_of_london).
occurred_in(great_smog_of_london,12,1952).
led_to(air_pollution,chronic_lung_disease_rates,high).
led_to(increased_cigarette_smoking,chronic_lung_disease_rates,high).
% s610: The Great Smog of London in December 1952 spurred epidemiological research in the United Kingdom, the Netherlands, and elsewhere.
spurred(great_smog_of_london,epidemiological_research).
location(epidemiological_research,united_kingdom).
location(epidemiological_research,netherlands).
location(epidemiological_research,elsewhere).
% s611: In 1953, George L. Waldbott, an American allergist, first described a new disease he named smoker's respiratory syndrome in the 1953 Journal
first_described_in_year(smokers_respiratory_syndrome,george_l_waldbott,1953).
profession(george_l_waldbott,allergist).
published_in(smokers_respiratory_syndrome,jama,1953).
% s612: George L. Waldbott's 1953 description of smoker's respiratory syndrome was the first association between tobacco smoking and chronic respira
first_association(smoking,chronic_respiratory_disease,george_l_waldbott,1953).
% s613: Modern treatments for chronic obstructive pulmonary disease were developed during the second half of the 20th century.
developed_in(modern_treatments,chronic_obstructive_pulmonary_disease,second_half_twentieth_century).
% s614: Evidence supporting the use of steroids in COPD was published in the late 1950s.
evidence_published(steroids,chronic_obstructive_pulmonary_disease,late_1950s).
% s615: Bronchodilators came into use in the 1960s for chronic obstructive pulmonary disease following a promising trial of isoprenaline.
came_into_use(bronchodilator,chronic_obstructive_pulmonary_disease,1960).
followed(bronchodilator_use,isoprenaline_trial).
trial_result(isoprenaline,promising).
% s616: Further bronchodilators, such as short-acting salbutamol, were developed in the 1970s and the use of long-acting bronchodilators began in th
developed_in_decade(salbutamol,1970).
is_a(salbutamol,short_acting_bronchodilator).
began_use_in_year(long_acting_bronchodilators,1995).
% s617: Every year since 2002, World chronic obstructive pulmonary disease day (World COPD Day) is observed on the third Wednesday of November to ra
observed_since_year(world_copd_day,2002).
observed_on(world_copd_day,third_wednesday,november).
purpose(world_copd_day,raise_public_awareness).
% s618: It is generally accepted that COPD is widely underdiagnosed, and many people remain untreated.
accepted(copd_underdiagnosed) :- not -accepted(copd_underdiagnosed).
proportion(copd_patient,untreated,many).
% s619: In the US, the NIH has promoted November as COPD Awareness Month to be an annual focus on increasing awareness of COPD.
promoted_by(nih,copd_awareness_month,november).
location(nih,united_states).
purpose(copd_awareness_month,increase_awareness).
% s620: Globally, as of 2010, COPD was estimated to cost $2.1 trillion, half of which occurred in the developing world.
cost(chronic_obstructive_pulmonary_disease,globally,2010,21,tenth_trillion_usd).
share_of_cost(developing_world,chronic_obstructive_pulmonary_disease,half).
% s621: Of this total of $2.1 trillion in estimated global COPD cost as of 2010, an estimated $1.9 trillion are direct costs such as medical care, w
direct_cost(chronic_obstructive_pulmonary_disease,globally,2010,19,tenth_trillion_usd).
example_of(medical_care,direct_cost).
indirect_cost(chronic_obstructive_pulmonary_disease,globally,2010,2,tenth_trillion_usd).
example_of(missed_work,indirect_cost).
% s622: The estimated global cost of COPD is expected to more than double by 2030.
expected_cost_growth(chronic_obstructive_pulmonary_disease,globally,2030,above,2,times).
% s623: In Europe, COPD represents 3% of healthcare spending.
share_of_healthcare_spending(chronic_obstructive_pulmonary_disease,europe,3,percent).
% s624: In the United States, costs of chronic obstructive pulmonary disease were estimated at $50 billion in 2010, most of which is due to exacerba
cost(chronic_obstructive_pulmonary_disease,united_states,2010,50,billion_usd).
main_cause_of_cost(exacerbation,chronic_obstructive_pulmonary_disease,most).
% s625: In the United Kingdom, the cost of chronic obstructive pulmonary disease was in 2021 estimated at £3.8 billion annually.
annual_cost(chronic_obstructive_pulmonary_disease,united_kingdom,2021,38,tenth_billion_gbp).
% s626: Stem-cell therapy using mesenchymal stem cells for chronic obstructive pulmonary disease was in June 2021 studied in eight clinical trials h
clinical_trials(mesenchymal_stem_cell_therapy,chronic_obstructive_pulmonary_disease,completed,8,june_2021).
clinical_trials(mesenchymal_stem_cell_therapy,chronic_obstructive_pulmonary_disease,underway,17,june_2021).
% s627: The effectiveness of alpha-1 antitrypsin augmentation treatment for people who have alpha-1 antitrypsin deficiency is unclear.
effectiveness(alpha_1_antitrypsin_augmentation,alpha_1_antitrypsin_deficiency,unclear).
% s628: Metabolomic approaches to diagnosing and differentiating COPD subtypes are being studied.
under_study(metabolomic_approaches,diagnosing_copd_subtypes).
under_study(metabolomic_approaches,differentiating_copd_subtypes).
% s629: Research continues into the use of telehealthcare to treat people with COPD when they experience episodes of shortness of breath; treating p
{ reduces(remote_treatment,emergency_room_visits) }.
{ improves(remote_treatment,quality_of_life) }.
under_research(telehealthcare,copd_exacerbation_treatment).
% s630: American people with COPD and their caregivers consider the following COPD-related research areas as the most important: family/social/commu
considered_most_important_by(family_social_community_research,american_copd_community).
considered_most_important_by(well_being_research,american_copd_community).
considered_most_important_by(curative_research,american_copd_community).
considered_most_important_by(biomedical_therapies,american_copd_community).
considered_most_important_by(policy,american_copd_community).
considered_most_important_by(holistic_therapies,american_copd_community).
member_of(american_copd_patient,american_copd_community).
member_of(american_copd_caregiver,american_copd_community).
% s631: Chronic obstructive pulmonary disease may occur in several other animals and may be caused by exposure to tobacco smoke.
{ occurs_in(chronic_obstructive_pulmonary_disease,other_animals) }.
proportion(animal_species,copd_occurs,several).
{ caused_by(chronic_obstructive_pulmonary_disease,tobacco_smoke_exposure) }.
% s632: In horses, chronic obstructive pulmonary disease is known as recurrent airway obstruction (RAO) or heaves.
known_as(chronic_obstructive_pulmonary_disease,recurrent_airway_obstruction,horses).
known_as(chronic_obstructive_pulmonary_disease,heaves,horses).
% s633: Recurrent airway obstruction (RAO) can be quite severe and most often is linked to exposure to common allergens.
{ severity(recurrent_airway_obstruction,severe) }.
linked_to(recurrent_airway_obstruction,common_allergen_exposure) :- not -linked_to(recurrent_airway_obstruction,common_allergen_exposure).
% s634: COPD is also commonly found in old dogs.
found_in(chronic_obstructive_pulmonary_disease,old_dogs) :- not -found_in(chronic_obstructive_pulmonary_disease,old_dogs).
