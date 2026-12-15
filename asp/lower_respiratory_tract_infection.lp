% s0: Lower respiratory tract infection (LRTI) is a term often used as a synonym for pneumonia but can also be applied to other types of infection
synonym_of(lower_respiratory_tract_infection,pneumonia).
abbreviation_of(lrti,lower_respiratory_tract_infection).
used_as_synonym(lower_respiratory_tract_infection,pneumonia) :- not -used_as_synonym(lower_respiratory_tract_infection,pneumonia).
{ applies_to(lower_respiratory_tract_infection,lung_abscess) }.
{ applies_to(lower_respiratory_tract_infection,acute_bronchitis) }.
% s1: Lower respiratory tract infection symptoms include shortness of breath, weakness, fever, coughing and fatigue.
symptom(shortness_of_breath,lower_respiratory_tract_infection).
symptom(weakness,lower_respiratory_tract_infection).
symptom(fever,lower_respiratory_tract_infection).
symptom(coughing,lower_respiratory_tract_infection).
symptom(fatigue,lower_respiratory_tract_infection).
% s2: A routine chest X-ray is not always necessary for people who have symptoms of a lower respiratory tract infection.
-necessary(routine_chest_x_ray,people_with_lrti_symptoms).
{ necessary(routine_chest_x_ray,people_with_lrti_symptoms) }.
% s3: Influenza affects both the upper and lower respiratory tracts.
affects(influenza,upper_respiratory_tract).
affects(influenza,lower_respiratory_tract).
% s4: Antibiotics are the first line treatment for pneumonia; however, antibiotics are neither effective nor indicated for parasitic or viral infe
first_line_treatment(antibiotics,pneumonia).
-effective(antibiotics,parasitic_infection).
-effective(antibiotics,viral_infection).
-indicated(antibiotics,parasitic_infection).
-indicated(antibiotics,viral_infection).
% s5: Acute bronchitis typically resolves on its own with time.
resolves_on_its_own(acute_bronchitis) :- not -resolves_on_its_own(acute_bronchitis).
% s6: In 2015 there were about 291 million cases of lower respiratory tract infection.
cases(lower_respiratory_tract_infection,2015,291,million).
% s7: These 291 million cases of lower respiratory tract infection in 2015 resulted in 2.74 million deaths down from 3.4 million deaths in 1990.
deaths(lower_respiratory_tract_infection,2015,274,hundredth_million).
deaths(lower_respiratory_tract_infection,1990,34,tenth_million).
higher_than(deaths_1990,deaths_2015).
resulted_in(cases_2015,deaths_2015).
% s8: The 2.74 million deaths from lower respiratory tract infection was 4.8% of all deaths in 2013.
deaths(lower_respiratory_tract_infection,2013,274,hundredth_million).
share_of_deaths(lower_respiratory_tract_infection,2013,48,tenth_percent).
% s9: The World Health Organization has reported that, in 2021, "Lower respiratory infections remained the world's most deadly communicable diseas
reported_by(lower_respiratory_infection_ranking,who).
most_deadly_communicable_disease(lower_respiratory_infection,2021,excluding_covid_19).
leading_cause_of_death(lower_respiratory_infection,2021,5).
% s10: However, the number of deaths caused by lower respiratory infections has decreased by around 13% from 2000 to 2021.
decreased(deaths(lower_respiratory_infection),13,percent,2000,2021).
% s11: Bronchitis describes the swelling or inflammation of the bronchial tubes.
describes(bronchitis,bronchial_tube_inflammation).
describes(bronchitis,bronchial_tube_swelling).
% s12: Additionally, bronchitis is described as either acute or chronic depending on its presentation and is also further described by the causativ
classified_as(bronchitis,acute).
classified_as(bronchitis,chronic).
depends_on(bronchitis_classification,presentation).
described_by(bronchitis,causative_agent).
% s13: Acute bronchitis can be defined as acute bacterial or viral infection of the larger airways in healthy patients with no history of recurrent
occurs_in(acute_bronchitis,healthy_patient).
-history_of(healthy_patient,recurrent_disease).
defined_as(acute_bronchitis,infection).
infection_type(acute_bronchitis,bacterial).
infection_type(acute_bronchitis,viral).
affects(acute_bronchitis,larger_airways).
% s14: Acute bronchitis affects over 40 adults per 1000 each year and consists of transient inflammation of the major bronchi and trachea.
incidence(acute_bronchitis,adults,above,40,per_1000,yearly).
consists_of(acute_bronchitis,transient_inflammation,major_bronchi).
consists_of(acute_bronchitis,transient_inflammation,trachea).
% s15: Most often acute bronchitis is caused by viral infection and hence antibiotic therapy is not indicated in immunocompetent individuals.
caused_by(acute_bronchitis,viral_infection) :- not -caused_by(acute_bronchitis,viral_infection).
-indicated(antibiotic_therapy,immunocompetent_individual) :- caused_by(acute_bronchitis,viral_infection).
recommended_because(no_antibiotic_therapy,viral_cause).
% s16: Viral bronchitis can sometimes be treated using antiviral medications depending on the virus causing the infection, and medications such as 
{ treated_with(viral_bronchitis,antiviral_medication) }.
depends_on(antiviral_treatment,causative_virus).
{ mitigates(anti_inflammatory_drug,symptom) }.
{ mitigates(expectorant,symptom) }.
% s17: Treatment of acute bronchitis with antibiotics is common but controversial as the antibiotics' use has only moderate benefit weighted agains
common(antibiotic_treatment,acute_bronchitis).
controversial(antibiotic_treatment,acute_bronchitis).
benefit(antibiotics,acute_bronchitis,moderate).
weighed_against(antibiotic_benefit,side_effect).
{ side_effect(antibiotics,nausea) }.
{ side_effect(antibiotics,vomiting) }.
weighed_against(antibiotic_benefit,increased_resistance).
weighed_against(antibiotic_benefit,treatment_cost).
self_limiting(acute_bronchitis).
% s18: Beta2 agonists are sometimes used to relieve the cough associated with acute bronchitis.
{ used_to_relieve(beta2_agonist,cough_in_acute_bronchitis) }.
% s19: In a recent systematic review it was found there was no evidence to support the use of beta2 agonists to relieve the cough associated with a
found_in(systematic_review,recent).
-evidence_supports(beta2_agonist,cough_in_acute_bronchitis).
% s20: Acute exacerbations of chronic bronchitis (AECB) are frequently due to non-infective causes along with viral ones.
caused_by(aecb,non_infective_cause) :- not -caused_by(aecb,non_infective_cause).
caused_by(aecb,viral_infection).
% s21: 50% of patients with acute exacerbations of chronic bronchitis (AECB) are colonised with Haemophilus influenzae, Streptococcus pneumoniae, o
proportion(aecb_patient,colonised_with_haemophilus_influenzae,half).
proportion(aecb_patient,colonised_with_streptococcus_pneumoniae,half).
proportion(aecb_patient,colonised_with_moraxella_catarrhalis,half).
% s22: Antibiotics have only been shown to be effective in acute exacerbations of chronic bronchitis (AECB) if all three of the following symptoms 
effective_only_if(antibiotics,aecb,increased_dyspnea).
effective_only_if(antibiotics,aecb,increased_sputum_volume).
effective_only_if(antibiotics,aecb,purulence).
requires_all(antibiotic_effectiveness,aecb).
% s23: In cases of acute exacerbations of chronic bronchitis (AECB) with all three symptoms of increased dyspnea, increased sputum volume, and puru
should_use(aecb_three_symptoms,amoxicillin,500,mg,orally,8,hours,5,days).
should_use(aecb_three_symptoms,doxycycline,100,mg,orally,5,days).
has_symptom(aecb_three_symptoms,increased_dyspnea).
has_symptom(aecb_three_symptoms,increased_sputum_volume).
has_symptom(aecb_three_symptoms,purulence).
% s24: Pneumonia occurs in a variety of situations and treatment must vary according to the situation.
occurs_in_situations(pneumonia,variety).
varies_with(pneumonia_treatment,situation).
% s25: Pneumonia is classified as either community or hospital acquired depending on where the patient contracted the infection.
classified_as(pneumonia,community_acquired).
classified_as(pneumonia,hospital_acquired).
depends_on(pneumonia_classification,infection_location).
% s26: Pneumonia is life-threatening in the elderly or those who are immunocompromised.
life_threatening(pneumonia,elderly).
life_threatening(pneumonia,immunocompromised_patient).
% s27: The most common treatment for pneumonia is antibiotics and these vary in their adverse effects and their effectiveness.
most_common_treatment(antibiotics,pneumonia).
varies_in(antibiotics,adverse_effect).
varies_in(antibiotics,effectiveness).
% s28: Pneumonia is also the leading cause of death in children less than five years of age in low income countries.
leading_cause_of_death(pneumonia,children,age(below,5,years),low_income_country).
% s29: The most common cause of pneumonia is pneumococcal bacteria, Streptococcus pneumoniae accounts for 2/3 of bacteremic pneumonias.
most_common_cause(streptococcus_pneumoniae,pneumonia).
fraction(streptococcus_pneumoniae,bacteremic_pneumonia,2,3).
% s30: Invasive pneumococcal pneumonia has a mortality rate of around 20%.
mortality_rate(invasive_pneumococcal_pneumonia,20,percent,around).
% s31: For optimal management of a pneumonia patient, the following must be assessed: pneumonia severity (including treatment location, e.g., home,
must_assess(pneumonia_patient,pneumonia_severity).
includes(pneumonia_severity,treatment_location).
treatment_location_option(home).
treatment_location_option(hospital).
treatment_location_option(intensive_care).
must_assess(pneumonia_patient,causative_organism).
must_assess(pneumonia_patient,chest_pain_analgesia).
must_assess(pneumonia_patient,supplemental_oxygen_need).
must_assess(pneumonia_patient,physiotherapy).
must_assess(pneumonia_patient,hydration).
must_assess(pneumonia_patient,bronchodilator).
must_assess(pneumonia_patient,possible_complication).
{ complication(pneumonia,emphysema) }.
{ complication(pneumonia,lung_abscess) }.
% s37: Vaccination helps prevent bronchopneumonia, mostly against influenza viruses, adenoviruses, measles, rubella, streptococcus pneumoniae, haem
prevents(vaccination,bronchopneumonia).
mostly_against(vaccination,influenza_virus).
mostly_against(vaccination,adenovirus).
mostly_against(vaccination,measles).
mostly_against(vaccination,rubella).
mostly_against(vaccination,streptococcus_pneumoniae).
mostly_against(vaccination,haemophilus_influenzae).
mostly_against(vaccination,diphtheria).
mostly_against(vaccination,bacillus_anthracis).
mostly_against(vaccination,chickenpox).
mostly_against(vaccination,bordetella_pertussis).
% s38: Specifically for the children with low serum retinol or who are suffering from malnutrition, vitamin A supplements are recommended as a prev
recommended_for(vitamin_a_supplement,children_low_retinol).
recommended_for(vitamin_a_supplement,children_malnourished).
preventive_against(vitamin_a_supplement,acute_lrti).
% s39: Antibiotics do not help the many lower respiratory infections which are caused by parasites or viruses.
-helps(antibiotics,lower_respiratory_infection_parasitic).
-helps(antibiotics,lower_respiratory_infection_viral).
caused_by(lower_respiratory_infection,parasite).
caused_by(lower_respiratory_infection,virus).
proportion(lower_respiratory_infection,caused_by_parasite,many).
proportion(lower_respiratory_infection,caused_by_virus,many).
% s40: While acute bronchitis often does not require antibiotic therapy, antibiotics can be given to patients with acute exacerbations of chronic b
-requires(acute_bronchitis,antibiotic_therapy) :- not requires(acute_bronchitis,antibiotic_therapy).
{ given(antibiotics,aecb_patient) }.
% s41: The indications for antibiotic treatment of acute exacerbations of chronic bronchitis are increased dyspnoea, and an increase in the volume 
indication(antibiotic_treatment,aecb,increased_dyspnea).
indication(antibiotic_treatment,aecb,increased_sputum_volume).
indication(antibiotic_treatment,aecb,increased_sputum_purulence).
% s42: The treatment of bacterial pneumonia is selected by considering the age of the patient, the severity of the illness and the presence of unde
selected_by(bacterial_pneumonia_treatment,patient_age).
selected_by(bacterial_pneumonia_treatment,illness_severity).
selected_by(bacterial_pneumonia_treatment,underlying_disease).
% s43: A systematic review of 32 randomised controlled trials with 6,078 participants with acute respiratory infections compared procalcitonin (a b
systematic_review(trials,32,participants,6078).
population(systematic_review,acute_respiratory_infection).
compared(procalcitonin_guided_antibiotics,no_procalcitonin).
used_to(procalcitonin,guide_antibiotic_initiation).
used_to(procalcitonin,guide_antibiotic_duration).
is_a(procalcitonin,blood_marker).
marker_for(procalcitonin,bacterial_infection).
% s44: Among 3,336 people receiving procalcitonin-guided antibiotic therapy in the systematic review, there were 236 deaths, compared to 336 deaths
deaths(procalcitonin_group,236,participants,3336).
deaths(control_group,336,participants,3372).
% s45: Procalcitonin-guided antibiotic therapy also reduced the antibiotic use duration by 2.4 days, and there were fewer antibiotic side effects.
reduced(procalcitonin_guided_therapy,antibiotic_duration,24,tenth_days).
fewer(antibiotic_side_effect,procalcitonin_guided_therapy).
% s46: This means that procalcitonin is useful for guiding whether to use antibiotics for acute respiratory infections and the duration of the anti
useful_for(procalcitonin,guiding_antibiotic_use).
useful_for(procalcitonin,guide_antibiotic_duration).
% s47: Amoxicillin and doxycycline are suitable for many of the lower respiratory tract infections seen in general practice.
suitable_for(amoxicillin,lower_respiratory_tract_infection).
suitable_for(doxycycline,lower_respiratory_tract_infection).
seen_in(lower_respiratory_tract_infection,general_practice).
proportion(lower_respiratory_tract_infection,suitable_for_amoxicillin,many).
proportion(lower_respiratory_tract_infection,suitable_for_doxycycline,many).
% s48: Another cochrane review suggests that new studies are needed to confirm that azithromycin may lead to less treatment failure and lower side 
needed(new_studies,azithromycin_comparison).
{ less_treatment_failure(azithromycin,amoxicillin) }.
{ lower_side_effect(azithromycin,amoxicillin) }.
suggested_by(cochrane_review,new_studies_needed).
% s49: On the other hand, there is no sufficient evidence to consider the antibiotics as a prophylaxis for the high risk children under 12 years.
-sufficient_evidence(antibiotic_prophylaxis,high_risk_children,age(below,12,years)).
% s50: Oxygen supplementation is often recommended for people with severe lower respiratory tract infections.
recommended(oxygen_supplementation,lower_respiratory_tract_infection,severe) :- not -recommended(oxygen_supplementation,lower_respiratory_tract_infection,severe).
% s51: Oxygen can be provided in a non-invasive manner using nasal prongs, face masks, a head box or hood, a nasal catheter, or a nasopharyngeal ca
{ provided_by(oxygen,nasal_prongs) }.
{ provided_by(oxygen,face_mask) }.
{ provided_by(oxygen,head_box) }.
{ provided_by(oxygen,hood) }.
{ provided_by(oxygen,nasal_catheter) }.
{ provided_by(oxygen,nasopharyngeal_catheter) }.
non_invasive(oxygen_provision).
% s52: For children younger than 15 years old, nasopharyngel catheters or nasal prongs are recommended over a face mask or head box for providing o
recommended_over(nasopharyngeal_catheter,face_mask,children,age(below,15,years)).
recommended_over(nasopharyngeal_catheter,head_box,children,age(below,15,years)).
recommended_over(nasal_prongs,face_mask,children,age(below,15,years)).
recommended_over(nasal_prongs,head_box,children,age(below,15,years)).
% s53: A Cochrane review in 2014 presented a summary to identify children complaining of severe LRTI, however; further research is required to dete
published_in_year(cochrane_review,2014).
identifies(cochrane_review,children_severe_lrti).
further_research_needed(supplemental_oxygen,effectiveness).
further_research_needed(supplemental_oxygen,best_delivery_method).
% s54: Lower respiratory infectious disease is the fifth-leading cause of death and the combined leading infectious cause of death, being responsib
leading_cause_of_death(lower_respiratory_infectious_disease,5).
combined_leading_infectious_cause_of_death(lower_respiratory_infectious_disease).
deaths_worldwide(lower_respiratory_infectious_disease,274,hundredth_million).
% s55: The estimate that lower respiratory infectious disease is responsible for 2.74 million deaths worldwide is generally similar to estimates in
similar_to(deaths_estimate,global_burden_of_disease_2010).
similar_to(deaths_estimate,global_burden_of_disease_2010) :- not -similar_to(deaths_estimate,global_burden_of_disease_2010).
% s56: The total of 2.74 million deaths worldwide from lower respiratory infectious disease only accounts for Streptococcus pneumoniae and Haemophi
accounts_for_only(deaths_estimate,streptococcus_pneumoniae).
accounts_for_only(deaths_estimate,haemophilus_influenzae).
-accounts_for(deaths_estimate,atypical_cause).
-accounts_for(deaths_estimate,nosocomial_cause).
underestimates(deaths_estimate,total_disease_burden).
% s57: Lower respiratory tract infections place a considerable strain on the health budget and are generally more serious than upper respiratory tr
strain(lower_respiratory_tract_infection,health_budget,considerable).
more_serious(lower_respiratory_tract_infection,upper_respiratory_tract_infection) :- not -more_serious(lower_respiratory_tract_infection,upper_respiratory_tract_infection).
% s58: Workplace burdens arise from the acquisition of a lower respiratory tract infection, with factors such as total per person expenditures and 
burden(lower_respiratory_tract_infection,workplace).
greater(per_person_expenditure,lrti_patient).
greater(medical_service_utilisation,lrti_patient).
% s59: Pan-national data collection indicates that childhood nutrition plays a significant role in determining the acquisition of a lower respirato
plays_role(childhood_nutrition,lrti_acquisition,significant).
indicated_by(childhood_nutrition_role,pan_national_data).
promotes(nutrition_program,affected_country).
promotes(policy_guideline,affected_country).
