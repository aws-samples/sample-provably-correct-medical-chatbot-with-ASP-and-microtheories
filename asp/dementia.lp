% s0: Dementia is a syndrome, often associated with neurodegenerative diseases such as Alzheimer's, and characterized by a general decline in cogn
is_a(dementia,syndrome).
associated_with(dementia,neurodegenerative_disease) :- not -associated_with(dementia,neurodegenerative_disease).
example_of(alzheimers_disease,neurodegenerative_disease).
characterized_by(dementia,cognitive_decline,general).
affects(cognitive_decline,ability,perform_everyday_activities).
% s1: A general decline in cognitive processes typically involves problems with memory, thinking, behavior, and motor control.
involves(cognitive_decline,memory_problem) :- not -involves(cognitive_decline,memory_problem).
involves(cognitive_decline,thinking_problem) :- not -involves(cognitive_decline,thinking_problem).
involves(cognitive_decline,behavior_problem) :- not -involves(cognitive_decline,behavior_problem).
involves(cognitive_decline,motor_control_problem) :- not -involves(cognitive_decline,motor_control_problem).
% s2: Aside from memory impairment and a disruption in thought patterns, the most common symptoms of dementia include emotional problems, difficul
symptom(memory_impairment,dementia).
symptom(thought_pattern_disruption,dementia).
common_symptom(emotional_problem,dementia).
common_symptom(language_problem,dementia).
symptom_degree(motivation,dementia,decreased).
common_symptom(decreased_motivation,dementia).
% s3: The symptoms of dementia may be described as occurring in a continuum over several stages.
{ described_as(dementia_symptoms,continuum) }.
has_many(dementia_symptoms,stage,several).
% s4: Dementia is an incurable, progressive disorder, with varying degrees of severity (mild to major) and many forms or subtypes.
curable(dementia,false).
-curable(dementia).
is_a(dementia,progressive_disorder).
severity_range(dementia,mild,major).
has_many(dementia,subtype,many).
% s5: Dementia has a significant effect on the individual with dementia, their caregivers, and their social relationships in general.
significant_effect(dementia,individual_with_dementia).
significant_effect(dementia,caregiver).
significant_effect(dementia,social_relationship).
% s6: Dementia is not the same as age-related decline in cognition and memory, with no change in intelligence.
-same_as(dementia,age_related_cognitive_decline).
change(age_related_cognitive_decline,intelligence,none).
% s7: The most common form of dementia is Alzheimer's.
most_common_form(alzheimers_disease,dementia).
% s8: Dementia can be caused by brain injuries and stroke.
{ caused_by(dementia,brain_injury) }.
{ caused_by(dementia,stroke) }.
% s9: Dementia has also been described as a spectrum of disorders, with subtypes of dementia based on which known disorder caused its development,
described_as(dementia,spectrum_of_disorders).
subtype_of(parkinsons_disease_dementia,dementia).
caused_by(parkinsons_disease_dementia,parkinsons_disease).
subtype_of(huntington_dementia,dementia).
caused_by(huntington_dementia,huntingtons_disease).
subtype_of(vascular_dementia,dementia).
caused_by(vascular_dementia,vascular_disease).
subtype_of(hiv_associated_dementia,dementia).
caused_by(hiv_associated_dementia,hiv_infection).
subtype_of(frontotemporal_dementia,dementia).
caused_by(frontotemporal_dementia,frontotemporal_lobar_degeneration).
subtype_of(dementia_with_lewy_bodies,dementia).
caused_by(dementia_with_lewy_bodies,lewy_body_disease).
subtype_of(prion_disease_dementia,dementia).
caused_by(prion_disease_dementia,prion_disease).
% s10: Subtypes of neurodegenerative dementias may also be based on the underlying pathology of misfolded proteins, such as synucleinopathies and t
{ subtype_based_on(neurodegenerative_dementia,misfolded_protein_pathology) }.
example_of(synucleinopathy,misfolded_protein_pathology).
example_of(tauopathy,misfolded_protein_pathology).
% s11: The coexistence of more than one type of dementia is known as mixed dementia.
known_as(coexistence_of_dementia_types,mixed_dementia).
% s12: Diagnosis of dementia is usually based on history of the illness and cognitive testing with imaging.
basis_of_diagnosis(dementia,illness_history) :- not -basis_of_diagnosis(dementia,illness_history).
basis_of_diagnosis(dementia,cognitive_testing) :- not -basis_of_diagnosis(dementia,cognitive_testing).
basis_of_diagnosis(dementia,imaging) :- not -basis_of_diagnosis(dementia,imaging).
% s13: Imaging can help to determine the dementia subtype, and to exclude other causes of dementia.
{ helps_determine(imaging,dementia_subtype) }.
{ helps_exclude(imaging,other_cause_of_dementia) }.
% s14: Blood tests are usually taken to rule out other possible reversible causes of dementia such as hypothyroidism (an underactive thyroid).
used_to_rule_out(blood_test,reversible_cause_of_dementia) :- not -used_to_rule_out(blood_test,reversible_cause_of_dementia).
example_of(hypothyroidism,reversible_cause_of_dementia).
is_a(hypothyroidism,underactive_thyroid).
% s15: Fluid biomarkers detected in cerebrospinal fluid, and in blood can identify Alzheimer's disease.
{ identifies(fluid_biomarker,alzheimers_disease) }.
detected_in(fluid_biomarker,cerebrospinal_fluid).
detected_in(fluid_biomarker,blood).
% s16: PET scans can detect amyloid beta and tau, the two intrinsically disordered proteins that are the hallmark features of Alzheimer's.
{ detects(pet_scan,amyloid_beta) }.
{ detects(pet_scan,tau) }.
hallmark_feature(amyloid_beta,alzheimers_disease).
hallmark_feature(tau,alzheimers_disease).
is_a(amyloid_beta,intrinsically_disordered_protein).
is_a(tau,intrinsically_disordered_protein).
% s17: Although the greatest risk factor for developing dementia is aging, dementia is not a normal part of the aging process; many people aged 90 
greatest_risk_factor(aging,dementia).
-normal_part_of(dementia,aging_process).
proportion(people,show_no_dementia_signs,many).
age_restriction(people,age(at_least,90,years)).
% s18: Dementia risk factors, diagnosis and caregiving practices are influenced by cultural and socio-environmental factors.
influenced_by(dementia_risk_factor,cultural_factor).
influenced_by(dementia_risk_factor,socio_environmental_factor).
influenced_by(dementia_diagnosis,cultural_factor).
influenced_by(dementia_diagnosis,socio_environmental_factor).
influenced_by(caregiving_practice,cultural_factor).
influenced_by(caregiving_practice,socio_environmental_factor).
% s19: Several risk factors for dementia, such as smoking and obesity, are modifiable by lifestyle changes.
risk_factor(smoking,dementia).
risk_factor(obesity,dementia).
modifiable_by(smoking,lifestyle_change).
modifiable_by(obesity,lifestyle_change).
proportion(dementia_risk_factor,modifiable_by_lifestyle,several).
% s20: In addition, women have a higher risk of developing dementia than men.
higher_risk(women,dementia,men).
% s21: In the United States, women make up roughly two-thirds of the people diagnosed with dementia and Alzheimer's.
proportion(people_diagnosed_with_dementia,women,two_thirds).
location(proportion_of_women,united_states).
ratio(people_diagnosed_with_dementia,women,2,3).
% s22: This is driven by a mix of genetics, biology, and longer lifespans.
driven_by(higher_risk_in_women,genetics).
driven_by(higher_risk_in_women,biology).
driven_by(higher_risk_in_women,longer_lifespan).
% s23: As of 2025, dementia is the seventh leading cause of death worldwide and has 10 million new cases reported every year.
leading_cause_of_death(dementia,worldwide,7).
as_of_year(leading_cause_of_death,2025).
new_cases(dementia,10,million,yearly).
% s24: In the UK dementia is the leading cause of death.
leading_cause_of_death(dementia,united_kingdom,1).
% s25: Dementia is one of the main causes of disabilities in those aged over 65.
main_cause_of_disability(dementia,age(above,65,years)).
% s26: There is no known cure for dementia.
-known_cure(dementia).
% s27: Acetylcholinesterase inhibitors such as donepezil are often used in some dementia subtypes and may be beneficial in mild to moderate stages,
used_in(acetylcholinesterase_inhibitor,dementia_subtype) :- not -used_in(acetylcholinesterase_inhibitor,dementia_subtype).
proportion(dementia_subtype,uses_acetylcholinesterase_inhibitor,some).
example_of(donepezil,acetylcholinesterase_inhibitor).
{ beneficial_in(acetylcholinesterase_inhibitor,mild_stage) }.
{ beneficial_in(acetylcholinesterase_inhibitor,moderate_stage) }.
{ overall_benefit(acetylcholinesterase_inhibitor,minor) }.
% s28: There are many measures that can improve the quality of life of a person with dementia and their caregivers.
has_many(dementia,quality_of_life_measure,many).
{ improves(quality_of_life_measure,quality_of_life,patient) }.
{ improves(quality_of_life_measure,quality_of_life,caregiver) }.
% s29: Cognitive behavioral therapy may give some benefit for treating the associated symptoms of depression.
{ benefit(cognitive_behavioral_therapy,depression_symptom,some) }.
% s30: The signs and symptoms of dementia may vary between individuals, and may vary according to the underlying subtype, particularly in the early
{ varies_between(dementia_symptoms,individual) }.
{ varies_by(dementia_symptoms,subtype) }.
varies_most(dementia_symptoms,early_stage).
similar(dementia_symptoms,end_stage,all_types).
% s31: Dementia symptoms may be grouped into three areas: cognitive, neuropsychiatric (behavioral and psychological), and motor.
{ grouped_into(dementia_symptoms,cognitive) }.
{ grouped_into(dementia_symptoms,neuropsychiatric) }.
{ grouped_into(dementia_symptoms,motor) }.
includes(neuropsychiatric,behavioral).
includes(neuropsychiatric,psychological).
% s32: The cognitive symptoms of dementia relate to the area of the brain affected.
relates_to(cognitive_symptom,affected_brain_area).
% s33: Typically the cognitive symptoms of dementia include memory plus one other cognitive region affecting language (commonly), attention, proble
includes(cognitive_symptom,memory) :- not -includes(cognitive_symptom,memory).
includes(cognitive_symptom,language) :- not -includes(cognitive_symptom,language).
common(language_symptom).
includes(cognitive_symptom,attention) :- not -includes(cognitive_symptom,attention).
includes(cognitive_symptom,problem_solving) :- not -includes(cognitive_symptom,problem_solving).
includes(cognitive_symptom,perception_and_orientation) :- not -includes(cognitive_symptom,perception_and_orientation).
% s34: Signs of dementia include wandering, and getting lost in a familiar neighborhood, using unusual words to refer to familiar objects, forgetti
sign(wandering,dementia).
sign(forgetting_close_person_name,dementia).
sign(forgetting_old_memories,dementia).
sign(forgetting_to_pay_bills,dementia).
sign(getting_lost,dementia).
location(getting_lost,familiar_neighborhood).
sign(unusual_word_use,dementia).
refers_to(unusual_word_use,familiar_object).
sign(task_incompletion,dementia).
manner(task_incompletion,independently).
% s35: The symptoms of dementia progress at a continuous rate over several stages.
progression_rate(dementia_symptoms,continuous).
% s36: Most types of dementia are slowly progressive with some deterioration of the brain well established before signs become apparent.
progression_rate(dementia,slow) :- not -progression_rate(dementia,slow).
precedes(brain_deterioration,apparent_signs).
proportion(dementia_type,slowly_progressive,most).
% s37: Neuropsychiatric symptoms (NPS) are a major feature of dementia affecting more than 90% of all dementia cases, at different stages.
major_feature(neuropsychiatric_symptom,dementia).
affects_proportion(neuropsychiatric_symptom,dementia_cases,above,90,percent).
occurs_at(neuropsychiatric_symptom,different_stages).
% s38: Neuropsychiatric symptoms (NPS) often present as first or early symptoms or syndromes of dementia, as mild behavioral impairment (MBI) that 
early_symptom(neuropsychiatric_symptom,dementia) :- not -early_symptom(neuropsychiatric_symptom,dementia).
presents_as(neuropsychiatric_symptom,mild_behavioral_impairment).
{ reflects(mild_behavioral_impairment,dementia_subtype) }.
% s39: For example, a study has found that the first symptoms as neuropsychiatric symptoms (NPS) of personality change, and disinhibition will rela
relates_to_diagnosis(personality_change,frontotemporal_dementia).
relates_to_diagnosis(disinhibition,frontotemporal_dementia).
first_symptom(personality_change,frontotemporal_dementia).
first_symptom(disinhibition,frontotemporal_dementia).
found_by(relation,study).
% s40: The presence of mild behavioral impairment (MBI) on its own is not a cognitive impairment and is not recognized as dementia but may be an in
-cognitive_impairment(mild_behavioral_impairment).
-recognized_as(mild_behavioral_impairment,dementia).
{ indicator_of(mild_behavioral_impairment,mild_cognitive_impairment) }.
is_a(mild_cognitive_impairment,predementia_type).
% s41: Mild behavioral impairment (MBI) may also be seen as a transitional state in the development of dementia.
{ transitional_state(mild_behavioral_impairment,dementia) }.
% s42: The behavioral symptoms of dementia can include agitation, restlessness, inappropriate behavior, disinhibition, and verbal or physical aggre
{ behavioral_symptom(agitation,dementia) }.
{ behavioral_symptom(restlessness,dementia) }.
{ behavioral_symptom(inappropriate_behavior,dementia) }.
{ behavioral_symptom(disinhibition,dementia) }.
{ behavioral_symptom(verbal_aggression,dementia) }.
{ behavioral_symptom(physical_aggression,dementia) }.
% s43: Psychological symptoms of dementia can include depression, hallucinations, delusions, apathy, and anxiety.
{ psychological_symptom(depression,dementia) }.
{ psychological_symptom(hallucination,dementia) }.
{ psychological_symptom(delusion,dementia) }.
{ psychological_symptom(apathy,dementia) }.
{ psychological_symptom(anxiety,dementia) }.
% s44: Also common are personality changes with the progression of dementia, such as increases in neuroticism (negativity), and a decline in consci
common(personality_change_in_dementia).
personality_change(dementia,neuroticism,increased).
personality_change(dementia,conscientiousness,decreased).
% s45: Motor symptoms and signs of dementia may include changes in gait, repetitive movements, parkinsonism, or seizures.
{ motor_symptom(gait_change,dementia) }.
{ motor_symptom(repetitive_movement,dementia) }.
{ motor_symptom(parkinsonism,dementia) }.
{ motor_symptom(seizure,dementia) }.
% s46: Changes in gait in dementia can be responsible for falls.
{ responsible_for(gait_change,fall) }.
% s47: An inability to relax muscles, known as paratonia, is an induced motor dysfunction that affects most people with dementia.
known_as(inability_to_relax_muscles,paratonia).
is_a(paratonia,induced_motor_dysfunction).
proportion(individual_with_dementia,has_paratonia,most).
% s48: Motor impairments are correlated with cognitive impairments, and are a main cause of disability and dependency.
correlated_with(motor_impairment,cognitive_impairment).
main_cause_of(motor_impairment,disability).
main_cause_of(motor_impairment,dependency).
% s49: In advanced dementia paratonia may lead to fixed postures with contracted muscles, which can lead to broken skin, and infection, and also ca
{ leads_to(paratonia,fixed_posture) }.
condition(paratonia,advanced_dementia).
involves(fixed_posture,contracted_muscle).
{ leads_to(fixed_posture,broken_skin) }.
{ leads_to(fixed_posture,infection) }.
{ causes(paratonia,pain_on_movement) }.
% s50: Paratonia, this type of motor disorder, is not the same as the motor disorder found in Lewy body dementias.
-same_as(paratonia,lewy_body_motor_disorder).
% s51: The course of dementia is generally described in three major stages (early or mild, middle or moderate, and late or severe) that show a patt
described_in_stages(dementia,3) :- not -described_in_stages(dementia,3).
stage_of(early,dementia).
stage_of(middle,dementia).
stage_of(late,dementia).
alias(early,mild).
alias(middle,moderate).
alias(late,severe).
pattern(dementia_stages,progressive_impairment).
impairment_type(dementia_stages,cognitive).
impairment_type(dementia_stages,functional).
% s52: Other more detailed scales of the stages of dementia outline five or seven stages.
scale_stages(detailed_scale,dementia,5).
scale_stages(detailed_scale,dementia,7).
% s53: A prodromal stage, or pre-dementia stage may also be included.
{ included_stage(prodromal_stage,dementia) }.
alias(prodromal_stage,pre_dementia_stage).
% s54: With Alzheimer's disease an asymptomatic preclinical stage may precede the onset of symptoms in the prodromal stage.
{ precedes(preclinical_stage,prodromal_stage) }.
condition(preclinical_stage,alzheimers_disease).
% s55: A preclinical stage can be identified by the presence of noted brain changes of Alzheimer's disease but the preclinical stage does not alway
identified_by(preclinical_stage,alzheimers_brain_changes).
{ -develops_into(preclinical_stage,dementia) }.
% s56: As of 2024 the preclinical stage is now classed as Clinical Stage 1.
classed_as(preclinical_stage,clinical_stage_1).
as_of_year(classed_as,2024).
% s57: Different scales used to assess the stage of dementia include the Global Deterioration Scale (GDS) that uses seven stages in the progression
used_to_assess(global_deterioration_scale,dementia_stage).
scale_stages(global_deterioration_scale,dementia,7).
appears_at_stage(mild_dementia,global_deterioration_scale,4).
% s58: Two other scales used in relation to the Global Deterioration Scale (GDS) are the Brief Cognitive Rating Scale (BCRS), and the Functional As
used_in_relation_to(brief_cognitive_rating_scale,global_deterioration_scale).
used_in_relation_to(functional_assessment_staging_tool,global_deterioration_scale).
% s59: The Brief Cognitive Rating Scale (BCRS) is a quick assessment that coincides with the Global Deterioration Scale (GDS).
is_a(brief_cognitive_rating_scale,quick_assessment).
coincides_with(brief_cognitive_rating_scale,global_deterioration_scale).
% s60: The Brief Cognitive Rating Scale (BCRS) uses five axes in assessment – concentration, memory (recent and past), orientation, functioning and
axes_count(brief_cognitive_rating_scale,5).
axis(brief_cognitive_rating_scale,concentration).
axis(brief_cognitive_rating_scale,recent_memory).
axis(brief_cognitive_rating_scale,past_memory).
axis(brief_cognitive_rating_scale,orientation).
axis(brief_cognitive_rating_scale,functioning).
axis(brief_cognitive_rating_scale,self_care).
% s61: The Functional Assessment Staging Tool (FAST) places more emphasis on functioning in daily living.
emphasis(functional_assessment_staging_tool,daily_living_functioning,more).
% s62: Another scale used is the Clinical Dementia Rating (CDR) scale originally designed just for Alzheimer's, that evaluates six main areas inclu
used_to_assess(clinical_dementia_rating,dementia_stage).
originally_designed_for(clinical_dementia_rating,alzheimers_disease).
areas_count(clinical_dementia_rating,6).
evaluates(clinical_dementia_rating,memory).
evaluates(clinical_dementia_rating,judgement).
evaluates(clinical_dementia_rating,problem_solving).
evaluates(clinical_dementia_rating,personal_care).
% s63: A prodromal stage is a mild cognitive impairment (MCI) stage of pre-dementia, and may include mild behavioral impairment.
is_a(prodromal_stage,mild_cognitive_impairment_stage).
stage_of(prodromal_stage,pre_dementia).
{ includes(prodromal_stage,mild_behavioral_impairment) }.
% s64: Signs and symptoms at the prodromal stage of dementia may be subtle, often only becoming apparent in hindsight.
{ subtle(signs_and_symptoms,prodromal_stage,dementia) }.
apparent_only_in_hindsight(signs_and_symptoms,prodromal_stage) :- not -apparent_only_in_hindsight(signs_and_symptoms,prodromal_stage).
% s65: Mild cognitive impairment may progress to a dementia subtype; changes in the person's brain have been happening for a long time, but the sym
{ progresses_to(mild_cognitive_impairment,dementia_subtype) }.
brain_changes(mild_cognitive_impairment,long_duration).
symptoms_stage(mild_cognitive_impairment,just_beginning).
-affects(mild_cognitive_impairment,daily_function).
% s66: If and when the symptoms of mild cognitive impairment progress to a dementia subtype, the diagnosis becomes one of a causative dementia subt
diagnosis_becomes(mild_cognitive_impairment,causative_dementia_subtype) :- progresses_to(mild_cognitive_impairment,dementia_subtype).
example_of(minor_neurocognitive_disorder,causative_dementia_subtype).
subtype_of(minor_neurocognitive_disorder,lewy_body_disease).
% s67: The person with mild cognitive impairment may have some memory problems and trouble finding words, but the person can solve everyday problem
{ has_symptom(mild_cognitive_impairment,memory_problem) }.
{ has_symptom(mild_cognitive_impairment,difficulty_finding_words) }.
can_do(mild_cognitive_impairment,solve_everyday_problems).
can_do(mild_cognitive_impairment,handle_life_affairs).
% s68: Mild cognitive impairment has been relisted in both DSM-5 and ICD-11 as "mild neurocognitive disorder", a milder form of a major neurocognit
relisted_as(mild_cognitive_impairment,mild_neurocognitive_disorder,dsm5).
relisted_as(mild_cognitive_impairment,mild_neurocognitive_disorder,icd_11).
milder_form_of(mild_neurocognitive_disorder,major_neurocognitive_disorder).
is_a(major_neurocognitive_disorder,dementia).
% s69: MCI does not always progress to dementia, as sometimes symptoms resolve.
-always_progresses_to(mild_cognitive_impairment,dementia).
{ resolves(symptoms,mild_cognitive_impairment) }.
% s70: In the early or mild stage of dementia, symptoms become noticeable to other people, and begin to interfere with daily activities, but only s
noticeable_to_others(symptoms,early_stage,dementia).
interferes_with(symptoms,daily_activities,early_stage,dementia).
help_needed(early_stage,dementia,some).
% s71: During the early or mild stage of dementia, it is good practice to ensure that advance care planning including advance directives are discus
good_practice(discuss_advance_care_planning,early_stage,dementia).
good_practice(discuss_advance_directives,early_stage,dementia).
% s72: Dementia subtypes affect different regions of the brain which in the early stage means that the symptoms are varied between individuals.
affects(dementia_subtype,different_brain_regions).
varied_between_individuals(symptoms,early_stage,dementia).
caused_by(varied_between_individuals,affects_different_brain_regions).
% s73: The symptoms of early dementia usually include memory difficulty, but can also include some problems with language.
symptom(memory_problem,early_dementia) :- not -symptom(memory_problem,early_dementia).
{ symptom(language_problem,early_dementia) }.
% s74: In early dementia, managing finances may prove difficult.
{ difficult(managing_finances,early_dementia) }.
% s75: Other signs of early dementia might be getting lost in new places, repeating things, and personality changes.
{ sign(repeating_things,early_dementia) }.
{ sign(personality_changes,early_dementia) }.
{ sign(getting_lost,early_dementia) }.
location(getting_lost,new_places).
% s76: In the middle or moderate stage of dementia, symptoms become more pronounced and more support will be needed with daily activities.
more_pronounced(symptoms,middle_stage,dementia).
more_support_needed(daily_activities,middle_stage,dementia).
% s77: In the middle or moderate stage of dementia, memory impairment worsens and frequent reminders may be needed.
worsens(memory_impairment,middle_stage,dementia).
{ needed(frequent_reminders,middle_stage,dementia) }.
% s78: In the middle or moderate stage of dementia, there may be difficulty in the recognition of familiar people.
{ difficulty(recognizing_familiar_people,middle_stage,dementia) }.
% s79: In the middle or moderate stage of dementia, holding onto new information becomes more difficult, causing questions to be continually repeat
more_difficult(holding_new_information,middle_stage,dementia).
causes(holding_new_information_difficulty,repeated_questions).
% s80: In the middle stage of dementia word retrieval may be a problem; forgetting what they are saying in mid-sentence, and it may be harder to fo
{ problem(word_retrieval,middle_stage,dementia) }.
{ symptom(forgetting_mid_sentence,middle_stage,dementia) }.
{ harder(following_speech,middle_stage,dementia) }.
% s81: In neurodegenerative dementias a lack of insight into having the condition will become evident.
evident(lack_of_insight,neurodegenerative_dementia).
% s82: People with late-stage, or severe, dementia typically turn increasingly inward and need assistance with most or all of their personal care.
turn_inward(late_stage_dementia_patient) :- not -turn_inward(late_stage_dementia_patient).
needs_assistance(late_stage_dementia_patient,personal_care,most_or_all) :- not -needs_assistance(late_stage_dementia_patient,personal_care,most_or_all).
synonym(late_stage,severe_stage).
% s83: 24-hour supervision to meet basic needs and ensure personal safety is usually needed for people with late-stage dementia.
needed(supervision,late_stage_dementia_patient) :- not -needed(supervision,late_stage_dementia_patient).
supervision_duration(supervision,24,hours,daily).
used_to(supervision,meet_basic_needs).
used_to(supervision,ensure_personal_safety).
% s84: If left unsupervised, people with late-stage dementia may wander or fall, fail to recognize common dangers such as a hot stove, or fail to r
{ wander(late_stage_dementia_patient) } :- unsupervised(late_stage_dementia_patient).
{ fall(late_stage_dementia_patient) } :- unsupervised(late_stage_dementia_patient).
{ fails_to_recognize(late_stage_dementia_patient,common_danger) } :- unsupervised(late_stage_dementia_patient).
{ fails_to_realize(late_stage_dementia_patient,need_bathroom) } :- unsupervised(late_stage_dementia_patient).
{ incontinent(late_stage_dementia_patient) } :- unsupervised(late_stage_dementia_patient).
example_of(hot_stove,common_danger).
% s85: Both urinary and fecal incontinence may become prominent features of late-stage dementia that can prove challenging for both the person affe
{ prominent_feature(urinary_incontinence,late_stage_dementia) }.
{ prominent_feature(fecal_incontinence,late_stage_dementia) }.
challenging_for(incontinence,person_affected).
challenging_for(incontinence,caregiver).
% s86: They may not want to get out of bed, or may need assistance doing so.
{ unwilling(late_stage_dementia_patient,getting_out_of_bed) }.
{ needs_assistance(late_stage_dementia_patient,getting_out_of_bed,some) }.
% s87: They may also struggle to walk.
{ struggles_with(late_stage_dementia_patient,walking) }.
% s88: Commonly, the person no longer recognizes familiar faces.
no_longer_recognizes(late_stage_dementia_patient,familiar_faces) :- not -no_longer_recognizes(late_stage_dementia_patient,familiar_faces).
% s89: Sleep disturbances become more common and worsen in this stage.
more_common(sleep_disturbance,late_stage_dementia).
worsens(sleep_disturbance,late_stage_dementia).
% s90: Changes in eating frequently occur.
occurs_in(eating_changes,late_stage_dementia) :- not -occurs_in(eating_changes,late_stage_dementia).
% s91: Cognitive awareness is needed for eating and swallowing and progressive cognitive decline in advanced dementia, can result in eating and swa
needed_for(cognitive_awareness,eating).
needed_for(cognitive_awareness,swallowing).
{ causes(progressive_cognitive_decline,eating_difficulty) }.
{ causes(progressive_cognitive_decline,swallowing_difficulty) }.
% s92: Eating and swallowing difficulties can cause food to be refused, or choked on, and help with feeding will often be required.
{ causes(eating_difficulty,food_refusal) }.
{ causes(eating_difficulty,choking) }.
required(feeding_help,eating_difficulty) :- not -required(feeding_help,eating_difficulty).
% s93: For ease of feeding, food may be liquidized into a thick purée.
{ liquidized_into(food,thick_puree) }.
used_to(liquidizing_food,ease_feeding).
% s94: The use of a feeding tube is not recommended; there are many complications and unwanted consequences associated with tube feeding.
-recommended(feeding_tube,dementia).
has_many(feeding_tube,complication,many).
has_many(feeding_tube,unwanted_consequence,many).
recommended_against_because(feeding_tube,complication).
% s95: Paradoxical lucidity, an unexpected transient recovery of mental clarity, can occur in some cases of dementia.
{ occurs_in(paradoxical_lucidity,dementia) }.
is_a(paradoxical_lucidity,transient_recovery_mental_clarity).
unexpected(paradoxical_lucidity).
proportion(dementia_cases,paradoxical_lucidity,some).
% s96: Terminal lucidity may manifest shortly before death in dementia.
{ manifests_before_death(terminal_lucidity,dementia) }.
% s97: Most types of dementia including Alzheimer's (the most common), Lewy body dementias, and frontotemporal dementia are neurodegenerative disea
proportion(dementia_type,neurodegenerative_disease,most).
is_a(alzheimers_disease,neurodegenerative_disease).
is_a(lewy_body_dementia,neurodegenerative_disease).
is_a(frontotemporal_dementia,neurodegenerative_disease).
most_common(alzheimers_disease,dementia_type).
cardinal_feature(protein_misfolding,neurodegenerative_dementia).
% s98: The next most common type of dementia after Alzheimer's is vascular dementia, a cerebrovascular disease.
next_most_common(vascular_dementia,dementia_type,alzheimers_disease).
is_a(vascular_dementia,cerebrovascular_disease).
% s99: Alzheimer's, Lewy body dementias, frontotemporal dementia, and vascular dementia are the main primary types of dementia.
main_primary_type(alzheimers_disease,dementia).
main_primary_type(lewy_body_dementia,dementia).
main_primary_type(frontotemporal_dementia,dementia).
main_primary_type(vascular_dementia,dementia).
% s100: Secondary types of dementia are secondary to a pre-existing condition, such as Huntington's dementia secondary to Huntington's disease, and 
secondary_to(huntington_dementia,huntingtons_disease).
secondary_to(hiv_associated_dementia,hiv).
secondary_type(huntington_dementia,dementia).
secondary_type(hiv_associated_dementia,dementia).
% s101: Different dementias have different causes and risk factors.
different_causes(dementia_type).
different_risk_factors(dementia_type).
% s102: But all types of dementia are characterized by loss of neurons, and consequent functioning.
characterized_by(dementia,neuron_loss).
characterized_by(dementia,functioning_loss).
caused_by(functioning_loss,neuron_loss).
% s103: Depressive cognitive disorder, formerly pseudodementia, describes dementia-like symptoms as a dementia secondary to a psychiatric condition 
formerly_called(depressive_cognitive_disorder,pseudodementia).
describes(depressive_cognitive_disorder,dementia_like_symptoms).
secondary_to(depressive_cognitive_disorder,psychiatric_condition).
especially_secondary_to(depressive_cognitive_disorder,clinical_depression).
% s104: Secondary dementias are those that develop from another condition, and include chronic traumatic encephalopathy, Huntington's disease dement
develops_from(secondary_dementia,another_condition).
includes(secondary_dementia,chronic_traumatic_encephalopathy).
includes(secondary_dementia,huntington_dementia).
includes(secondary_dementia,hiv_associated_neurocognitive_disorder).
includes(secondary_dementia,prion_disease).
includes(secondary_dementia,alcohol_use_disorder).
% s105: Alzheimer's dementia is caused by Alzheimer's disease, and accounts for 60–70% of cases of dementia worldwide.
caused_by(alzheimers_dementia,alzheimers_disease).
proportion_of_cases(alzheimers_dementia,dementia,between,60,70,percent).
scope(proportion_of_cases,worldwide).
% s106: Alzheimer's is often part of a mixed dementia diagnosis, typically together with vascular dementia, but also with Lewy body dementia.
part_of(alzheimers_disease,mixed_dementia) :- not -part_of(alzheimers_disease,mixed_dementia).
mixed_with(alzheimers_disease,vascular_dementia) :- not -mixed_with(alzheimers_disease,vascular_dementia).
{ mixed_with(alzheimers_disease,lewy_body_dementia) }.
% s107: Mixed dementia has been acknowledged to be the most common type of dementia.
most_common(mixed_dementia,dementia_type).
% s108: A preclinical stage is described for Alzheimer's which is asymptomatic but which shows evidence of Alzheimer's pathology.
has_stage(alzheimers_disease,preclinical_stage).
asymptomatic(preclinical_stage,alzheimers_disease).
shows_evidence_of(preclinical_stage,alzheimers_pathology).
% s109: The preclinical stage of Alzheimer's can precede the prodromal stage where symptoms become apparent.
{ precedes(preclinical_stage,prodromal_stage,alzheimers_disease) }.
symptoms_apparent(prodromal_stage,alzheimers_disease).
% s110: The loss of the sense of smell (anosmia) is recognized as a long prodromal stage in Alzheimer's.
recognized_as(anosmia,long_prodromal_stage,alzheimers_disease).
synonym(anosmia,loss_of_smell).
% s111: Alzheimer's symptoms may vary among individuals.
{ varies_among_individuals(symptoms,alzheimers_disease) }.
% s112: Typically one of the first signs of Alzheimer's is a problem with memory.
first_sign(memory_problem,alzheimers_disease) :- not -first_sign(memory_problem,alzheimers_disease).
% s113: Other cognitive impairments in Alzheimer's can include difficulty in finding the right word, difficulties with visuospatial ability, and imp
{ cognitive_impairment(difficulty_finding_words,alzheimers_disease) }.
{ cognitive_impairment(visuospatial_difficulty,alzheimers_disease) }.
{ cognitive_impairment(impaired_reasoning,alzheimers_disease) }.
{ cognitive_impairment(impaired_judgment,alzheimers_disease) }.
% s114: In the middle stage hallucinations may be a feature.
{ feature(hallucinations,middle_stage,alzheimers_disease) }.
% s115: In later stages the symptoms become more severe, and include greater confusion, and changes in behavior.
more_severe(symptoms,later_stage,alzheimers_disease).
includes(later_stage_symptoms,greater_confusion).
includes(later_stage_symptoms,behavior_change).
% s116: A lack of insight into having a condition will become evident.
evident(lack_of_insight,alzheimers_disease).
% s117: The hallmark features of Alzheimer's disease are the deposits of amyloid beta in extracellular amyloid plaques, and the intracellular neurof
hallmark_feature(amyloid_beta_deposit,alzheimers_disease).
located_in(amyloid_beta_deposit,extracellular_amyloid_plaque).
hallmark_feature(neurofibrillary_tangle,alzheimers_disease).
located_in(neurofibrillary_tangle,intracellular_space).
formed_by(neurofibrillary_tangle,hyperphosphorylated_tau).
% s118: A protein (TREM2) malfunction can affect the microglial role of clearing cellular debris, allowing a build up of debris and plaques.
{ affects(trem2_malfunction,microglia_debris_clearance) }.
allows(trem2_malfunction,debris_buildup).
allows(trem2_malfunction,plaque_buildup).
% s119: Astrocytes another type of glial cell are recruited to help clear the debris but astrocytes too can become faulty as a result of the TREM2 p
is_a(astrocyte,glial_cell).
recruited_to(astrocyte,clear_debris).
{ faulty(astrocyte) } :- trem2_malfunction.
builds_up_around(astrocyte,neuron).
builds_up_around(microglia,neuron).
causes(astrocyte_microglia_buildup,chronic_inflammation).
damages(chronic_inflammation,neuron).
% s120: The amyloid plaques and neurofibrillary tangles of Alzheimer's disease may be detected in a preclinical stage decades before the onset of sy
{ detectable_in(amyloid_plaque,preclinical_stage) }.
{ detectable_in(neurofibrillary_tangle,preclinical_stage) }.
detectable_before_symptom_onset(preclinical_stage,alzheimers_disease,decades).
% s121: Before the early 2000s, only brain tissue at autopsy could definitively diagnose Alzheimer's.
definitive_diagnosis_only_by(alzheimers_disease,autopsy_brain_tissue,before,2000).
% s122: Cerebrospinal fluid (CSF) analysis has since become available for detecting AD biomarkers, but blood-based biomarkers have taken the lead.
available_for(csf_analysis,ad_biomarker_detection).
taken_lead(blood_biomarker,ad_biomarker_detection).
% s123: Flotillin has been proposed as a potential fluid biomarker for detecting early Alzheimers in either CSF or blood.
proposed_biomarker(flotillin,early_alzheimers_disease).
{ detectable_in(flotillin,cerebrospinal_fluid) }.
{ detectable_in(flotillin,blood) }.
% s124: A finger-prick blood sample for the diagnosis of early AD has been developed using p-tau 217 as biomarker.
developed_for(finger_prick_blood_test,early_alzheimers_disease).
biomarker_of(p_tau_217,finger_prick_blood_test).
% s125: Several neuroimaging techniques can help diagnose and differentiate dementia types and show the stage of progression of dementia.
{ helps_diagnose(neuroimaging,dementia) }.
{ helps_differentiate(neuroimaging,dementia_type) }.
{ shows_stage(neuroimaging,dementia) }.
proportion(neuroimaging_technique,helps_diagnose_dementia,several).
% s126: Several neuroimaging techniques include magnetic resonance imaging (MRI), CT scans, and amyloid PET scans using a tracer Pittsburgh compound
is_a(mri,neuroimaging_technique).
is_a(ct,neuroimaging_technique).
is_a(amyloid_pet,neuroimaging_technique).
uses_tracer(amyloid_pet,pittsburgh_compound_b).
uses_tracer(amyloid_pet,florbetapir).
% s127: Amyloid PET imaging has made possible the development of anti-amyloid immunotherapies, such as donanemab, and lecanemab, for use in mild NCI
made_possible(amyloid_pet,anti_amyloid_immunotherapy).
example_of(donanemab,anti_amyloid_immunotherapy).
example_of(lecanemab,anti_amyloid_immunotherapy).
used_for(anti_amyloid_immunotherapy,mild_neurocognitive_impairment_alzheimers).
used_for(anti_amyloid_immunotherapy,mild_alzheimers_disease).
% s128: For detecting tau protein, another PET scan tracer, flortaucipir, was approved for use in the US and Europe in 2024.
is_a(flortaucipir,pet_scan_tracer).
used_for_detecting(flortaucipir,tau_protein).
approved_in(flortaucipir,united_states,2024).
approved_in(flortaucipir,europe,2024).
% s129: The part of the brain most affected by Alzheimer's is the medial temporal lobe which has a vital role in spatial and episodic memory.
most_affected_by(medial_temporal_lobe,alzheimers_disease,brain_part).
has_role(medial_temporal_lobe,spatial_memory,vital).
has_role(medial_temporal_lobe,episodic_memory,vital).
% s130: The medial temporal lobe includes the hippocampus, amygdala, and parahippocampal gyrus, and is the earliest site of atrophy and tau patholog
includes(medial_temporal_lobe,hippocampus).
includes(medial_temporal_lobe,amygdala).
includes(medial_temporal_lobe,parahippocampal_gyrus).
earliest_site_of(medial_temporal_lobe,atrophy).
earliest_site_of(medial_temporal_lobe,tau_pathology).
% s131: NODDI (neurite orientation dispersion and density imaging) is an emerging diffusion MRI technique for examining the microstructure of the gr
is_a(noddi,diffusion_mri_technique).
emerging(noddi).
used_for_examining(noddi,microstructure,grey_matter).
used_for_examining(noddi,microstructure,white_matter).
expansion_of(noddi,neurite_orientation_dispersion).
expansion_of(noddi,density_imaging).
% s132: NODDI can show changes in neurodegeneration in relation to ageing and to Alzheimer's, and is used for investigating links between neurite de
{ shows(noddi,neurodegeneration_changes,ageing) }.
{ shows(noddi,neurodegeneration_changes,alzheimers_disease) }.
used_for_investigating(noddi,link,neurite_density,mild_cognitive_impairment).
used_for_investigating(noddi,link,neurite_density,alzheimers_disease).
% s133: Vascular dementia accounts for at least 20% of dementia cases, making vascular dementia the second most common type of dementia.
proportion_of_cases(vascular_dementia,dementia,at_least,20,percent).
second_most_common(vascular_dementia,dementia_type).
% s134: Vascular dementia is also the most common type of dementia found with Alzheimer's in mixed dementia.
most_common_in(vascular_dementia,mixed_dementia,alongside_alzheimers_disease).
% s135: Vascular dementia is caused by disease or injury affecting the blood supply to the brain, typically involving a series of mini-strokes.
involves(vascular_dementia,series_of_mini_strokes) :- not -involves(vascular_dementia,series_of_mini_strokes).
caused_by(vascular_dementia,disease).
caused_by(vascular_dementia,injury).
affects(disease,blood_supply).
affects(injury,blood_supply).
supplies(blood_supply,brain).
% s136: Vascular dementia symptoms depend on where in the brain the strokes occurred and whether the blood vessels affected were large or small.
depends_on(vascular_dementia_symptoms,stroke_location_in_brain).
depends_on(vascular_dementia_symptoms,affected_vessel_size).
% s137: Hallucinations may also feature in the middle stage.
{ feature_in_stage(hallucinations,middle_stage) }.
% s138: Repeated brain injury can cause progressive dementia over time, while a single injury located in an area critical for cognition such as the 
{ causes(repeated_brain_injury,progressive_dementia) }.
{ causes(single_injury_critical_area,sudden_cognitive_decline) }.
critical_area_for_cognition(hippocampus).
critical_area_for_cognition(thalamus).
% s139: Elements of vascular dementia may be present in all other forms of dementia.
{ present_in(vascular_dementia_elements,other_dementia_forms) }.
% s140: Brain scans may show evidence of multiple strokes of different sizes in various locations.
{ shows(brain_scan,stroke) }.
{ shows(brain_scan,multiple_strokes) }.
{ stroke_size(brain_scan,different) }.
{ stroke_location(brain_scan,various) }.
% s141: Risk factors for vascular dementia include tobacco use, high blood pressure, atrial fibrillation, high cholesterol, diabetes, or other signs
risk_factor(tobacco_use,vascular_dementia).
risk_factor(high_blood_pressure,vascular_dementia).
risk_factor(atrial_fibrillation,vascular_dementia).
risk_factor(high_cholesterol,vascular_dementia).
risk_factor(diabetes_mellitus,vascular_dementia).
risk_factor(vascular_disease_signs,vascular_dementia).
example_of(previous_heart_attack,vascular_disease_signs).
example_of(angina,vascular_disease_signs).
% s142: Lewy body dementias include dementia with Lewy bodies, and Parkinson's disease dementia.
includes(lewy_body_dementia,dementia_with_lewy_bodies).
includes(lewy_body_dementia,parkinsons_disease_dementia).
% s143: Parkinson's disease and dementia with Lewy bodies are synucleinopathies characterized by the presence of Lewy bodies in the brain.
is_a(parkinsons_disease,synucleinopathy).
is_a(dementia_with_lewy_bodies,synucleinopathy).
characterized_by(synucleinopathy,lewy_bodies_in_brain).
% s144: (A Lewy body is an inclusion body as an aggregate of alpha-synuclein a presynaptic protein in neurons).
is_a(lewy_body,inclusion_body).
aggregate_of(lewy_body,alpha_synuclein).
is_a(alpha_synuclein,presynaptic_protein).
located_in(alpha_synuclein,neurons).
% s145: Parkinson's disease dementia, and dementia with Lewy bodies both present with similar signs and symptoms, and the only real difference betwe
similar_signs_and_symptoms(parkinsons_disease_dementia,dementia_with_lewy_bodies).
only_difference(parkinsons_disease_dementia,dementia_with_lewy_bodies,parkinsons_disease_precedes_dementia).
precedes_by(parkinsons_disease,parkinsons_disease_dementia,1,years) :- not -precedes_by(parkinsons_disease,parkinsons_disease_dementia,1,years).
% s146: The prodromal symptoms of dementia with Lewy bodies (DLB) include mild cognitive impairment, and delirium onset.
prodromal_symptom(mild_cognitive_impairment,dementia_with_lewy_bodies).
prodromal_symptom(delirium_onset,dementia_with_lewy_bodies).
% s147: The symptoms of DLB are more frequent, more severe, and earlier presenting than in the other subtypes of dementia.
symptom_frequency(dementia_with_lewy_bodies,other_dementia_subtypes,more_frequent).
symptom_severity(dementia_with_lewy_bodies,other_dementia_subtypes,more_severe).
symptom_onset(dementia_with_lewy_bodies,other_dementia_subtypes,earlier).
% s148: Dementia with Lewy bodies has the primary symptoms of fluctuating cognition, alertness or attention; REM sleep behavior disorder (RBD); one 
primary_symptom(fluctuating_cognition,dementia_with_lewy_bodies).
primary_symptom(fluctuating_alertness,dementia_with_lewy_bodies).
primary_symptom(fluctuating_attention,dementia_with_lewy_bodies).
primary_symptom(rem_sleep_behavior_disorder,dementia_with_lewy_bodies).
primary_symptom(parkinsonism_feature,dementia_with_lewy_bodies).
requires_count(dementia_with_lewy_bodies,parkinsonism_feature,at_least,1).
-due_to(parkinsonism_feature,medication).
-due_to(parkinsonism_feature,stroke).
primary_symptom(repeated_visual_hallucinations,dementia_with_lewy_bodies).
% s149: Up to 80% of cases of dementia with Lewy bodies experience visual hallucinations that are well formed and usually of people, animals, or chi
proportion_of_cases(dementia_with_lewy_bodies,visual_hallucinations,at_most,80,percent).
characteristic(visual_hallucinations,well_formed).
content_of(visual_hallucinations,people) :- not -content_of(visual_hallucinations,people).
content_of(visual_hallucinations,animals) :- not -content_of(visual_hallucinations,animals).
content_of(visual_hallucinations,children) :- not -content_of(visual_hallucinations,children).
% s150: There is also disruption in autonomic bodily functions in dementia with Lewy bodies.
symptom(autonomic_function_disruption,dementia_with_lewy_bodies).
% s151: Abnormal sleep behaviors may begin before cognitive decline is observed and are a core feature of DLB.
{ begins_before(abnormal_sleep_behaviors,cognitive_decline) }.
core_feature(abnormal_sleep_behaviors,dementia_with_lewy_bodies).
% s152: RBD is diagnosed either by sleep study recording or, when sleep studies cannot be performed, by medical history and validated questionnaires
diagnosed_by(rem_sleep_behavior_disorder,sleep_study_recording).
diagnosed_by_when(rem_sleep_behavior_disorder,medical_history,sleep_study_not_possible).
diagnosed_by_when(rem_sleep_behavior_disorder,validated_questionnaire,sleep_study_not_possible).
% s153: Frontotemporal dementias (FTDs) are characterized by drastic personality changes, and language difficulties.
characterized_by(frontotemporal_dementia,personality_change,drastic).
characterized_by(frontotemporal_dementia,language_problem,present).
% s154: In all types of frontotemporal dementia, early social withdrawal and lack of insight are major features but not memory problems.
major_feature(early_social_withdrawal,frontotemporal_dementia).
major_feature(lack_of_insight,frontotemporal_dementia).
-major_feature(memory_problem,frontotemporal_dementia).
% s155: The most common variant of frontotemporal dementia, known as behavioral variant FTD (bv-FTD), presents major symptoms of changes in personal
most_common_variant(behavioral_variant_ftd,frontotemporal_dementia).
known_as(behavioral_variant_ftd,bv_ftd).
major_symptom(personality_change,behavioral_variant_ftd).
major_symptom(behavior_change,behavioral_variant_ftd).
% s156: bv-FTD is a young onset dementia typically affecting those between the ages of 45 and 65.
is_a(bv_ftd,young_onset_dementia).
affects_age(bv_ftd,age(between,45,65,years)) :- not -affects_age(bv_ftd,age(between,45,65,years)).
% s157: In bv-FTD, there is a progressive atrophy of grey matter that in early stages affects areas of executive function responsible for inhibitory
progressive_atrophy(grey_matter,bv_ftd).
early_stage_affects(grey_matter_atrophy,executive_function_areas,bv_ftd).
responsible_for(executive_function_areas,inhibitory_control).
% s158: This early atrophy of grey matter in bv-FTD results in socioemotional disturbances such as impulsive behavior.
results_in(early_grey_matter_atrophy,socioemotional_disturbance).
example_of(impulsivity,socioemotional_disturbance).
% s159: Other rare subtypes of FTD are three variants of primary progressive aphasia – language-led dementias that feature aphasia (language problem
rare(primary_progressive_aphasia_variant).
subtype_of(primary_progressive_aphasia,frontotemporal_dementia).
variant_count(primary_progressive_aphasia,3).
is_a(primary_progressive_aphasia,language_led_dementia).
main_symptom(aphasia,primary_progressive_aphasia).
% s160: One type of primary progressive aphasia is semantic dementia (or semantic PPA) with the main feature of the loss of the meaning of words.
is_a(semantic_dementia,primary_progressive_aphasia).
known_as(semantic_dementia,semantic_ppa).
main_feature(loss_of_word_meaning,semantic_dementia).
% s161: Another type of primary progressive aphasia is called progressive nonfluent aphasia (or agrammatic PPA), mainly a difficulty in producing sp
is_a(progressive_nonfluent_aphasia,primary_progressive_aphasia).
known_as(progressive_nonfluent_aphasia,agrammatic_ppa).
mainly(main_feature(difficulty_producing_speech,progressive_nonfluent_aphasia)).
feature(word_finding_difficulty,progressive_nonfluent_aphasia).
feature(speech_muscle_coordination_problem,progressive_nonfluent_aphasia).
% s162: Eventually the ability to talk at all may be lost in progressive nonfluent aphasia.
{ eventually_lost(ability_to_talk,progressive_nonfluent_aphasia) }.
% s163: The third type is logopenic progressive aphasia (discovered in 2004) and features impairment in the repetition of words or phrases, and impa
is_a(logopenic_progressive_aphasia,primary_progressive_aphasia).
third_type(logopenic_progressive_aphasia,primary_progressive_aphasia).
identified_in_year(logopenic_progressive_aphasia,2004).
feature(repetition_impairment,logopenic_progressive_aphasia).
feature(word_retrieval_impairment,logopenic_progressive_aphasia).
% s164: A frontotemporal dementia (bvFTD) that overlaps with amyotrophic lateral sclerosis (ALS) is known as (FTD-ALS), and includes the symptoms of
overlaps_with(bv_ftd,amyotrophic_lateral_sclerosis).
known_as(bv_ftd_with_als,ftd_als).
includes_symptom(ftd_als,behavior_problem).
includes_symptom(ftd_als,language_problem).
includes_symptom(ftd_als,movement_problem).
includes_symptom(ftd_als,motor_function_decline).
% s165: Two FTD-related disorders are progressive supranuclear palsy, and corticobasal degeneration, both of which are tauopathies.
ftd_related_disorder(progressive_supranuclear_palsy).
ftd_related_disorder(corticobasal_degeneration).
is_a(progressive_supranuclear_palsy,tauopathy).
is_a(corticobasal_degeneration,tauopathy).
% s166: More than one type of dementia, known as mixed dementia, may exist together in at least 10% of dementia cases.
known_as(multiple_dementia_types_together,mixed_dementia).
proportion_of_cases(mixed_dementia,dementia,at_least,10,percent).
% s167: The most common type of mixed dementia is Alzheimer's disease and vascular dementia, and the second most common is Alzheimer's and Lewy body
most_common(mixed_dementia,alzheimers_disease,vascular_dementia).
second_most_common(mixed_dementia,alzheimers_disease,lewy_body_dementia).
% s168: Mixed dementia occurs more frequently in the elderly and seems to progress more rapidly.
more_frequent_in(mixed_dementia,elderly).
progresses(mixed_dementia,more_rapidly) :- not -progresses(mixed_dementia,more_rapidly).
% s169: In 2025 an NIH study reported that mixed dementia has been acknowledged as the most common type of dementia.
reported_by(nih_study,2025,mixed_dementia,most_common_dementia_type).
% s170: Diagnosis of mixed dementia can be difficult, as often only one type of dementia will predominate, which means that many people with mixed d
difficult(diagnosis,mixed_dementia).
predominates(one_dementia_type,mixed_dementia) :- not -predominates(one_dementia_type,mixed_dementia).
reason(diagnosis_difficulty,one_type_predominates).
proportion(mixed_dementia_patient,miss_helpful_treatment,many).
% s171: Mixed dementia can mean that symptoms onset earlier, and worsen more quickly since more parts of the brain will be affected.
{ earlier_onset(symptoms,mixed_dementia) }.
{ faster_worsening(symptoms,mixed_dementia) }.
because(more_brain_parts_affected,mixed_dementia).
% s172: The hippocampus is important in the formation of memories.
important_in(hippocampus,memory_formation).
% s173: In a condition of hippocampal sclerosis, the hippocampal tissue becomes hardened and shrinks.
becomes(hippocampal_tissue,hardened,hippocampal_sclerosis).
shrinks(hippocampal_tissue,hippocampal_sclerosis).
% s174: Brain changes associated with hippocampal sclerosis are often accompanied by accumulated misfolded TDP-43.
accompanied_by(hippocampal_sclerosis,misfolded_tdp_43) :- not -accompanied_by(hippocampal_sclerosis,misfolded_tdp_43).
% s175: This type of dementia typically affects those aged over 85 years.
affects_age(hippocampal_sclerosis_dementia,age(above,85,years)) :- not -affects_age(hippocampal_sclerosis_dementia,age(above,85,years)).
% s176: Cognitive decline due to an autoimmune disease can be mistaken for that of a dementia subtype.
{ mistaken_for(autoimmune_cognitive_decline,dementia_subtype) }.
% s177: The importance of correctly identifying an autoimmune dementia is critical in approved treatments.
critical(correct_identification,autoimmune_dementia,approved_treatments).
% s178: Being treated for dementia rules out immmunotherapy which could treat and reverse the autoimmune dementia.
rules_out(dementia_treatment,immunotherapy).
{ treats(immunotherapy,autoimmune_dementia) }.
{ reverses(immunotherapy,autoimmune_dementia) }.
% s179: Additionally, treatment of Alzheimer's with monoclonal antibodies would be contraindicated if there are unreported autoantibodies present.
contraindicated_if(monoclonal_antibody,alzheimers_disease,unreported_autoantibodies_present).
% s180: There are many childhood dementias, most of which have a genetic cause.
has_many(childhood_dementia,type,many).
proportion(childhood_dementia,genetic_cause,most).
% s181: Around 7% of people over the age of 65 have dementia, with slightly higher rates (up to 10% of those over 65) in places with relatively high
prevalence(dementia,people,age(above,65,years),7,percent).
prevalence(dementia,people,age(above,65,years),at_most,10,percent).
high_life_expectancy(place).
higher_than(prevalence(place),prevalence(general)).
% s182: Dementia can develop before the age of 65 when dementia is known as early onset dementia or young-onset dementia.
{ develops_before_age(dementia,age(below,65,years)) }.
known_as(early_onset_dementia,young_onset_dementia).
% s183: Less than 1% of those with early-onset Alzheimer's dementia have genetic mutations that cause a much earlier onset, around the age of 45.
proportion_of_cases(early_onset_alzheimers_dementia,genetic_mutation_cause,below,1,percent).
onset_age(genetic_mutation_alzheimers,45,years,around).
earlier_onset(genetic_mutation_alzheimers,much).
% s184: A type of dementia has been classified as limbic-predominant age-related TDP-43 encephalopathy (LATE).
is_a(late,dementia_type).
expansion_of(late,limbic_predominant).
expansion_of(late,age_related).
expansion_of(late,tdp_43_encephalopathy).
% s185: Limbic-predominant age-related TDP-43 encephalopathy (LATE) can only be diagnosed on autopsy when clusters of TDP-43 are found in the brain.
diagnosed_only_on(late,autopsy).
diagnosed_when(late,tdp_43_clusters_in_brain).
% s186: Limbic-predominant age-related TDP-43 encephalopathy (LATE) usually has a late onset typically affecting those over 80, and can also be foun
late_onset(late) :- not -late_onset(late).
affects_age(late,age(above,80,years)) :- not -affects_age(late,age(above,80,years)).
{ found_alongside(late,alzheimers_disease) }.
% s187: Huntington's disease is a neurodegenerative disease caused by mutations in a single gene HTT, that encodes for huntingtin protein.
is_a(huntingtons_disease,neurodegenerative_disease).
caused_by(huntingtons_disease,mutation_in_htt).
single_gene(huntingtons_disease,htt).
encodes(htt,huntingtin_protein).
% s188: Symptoms of Huntington's disease include cognitive impairment that usually declines further into dementia.
symptom(cognitive_impairment,huntingtons_disease).
declines_into(cognitive_impairment,dementia) :- not -declines_into(cognitive_impairment,dementia).
% s189: Other symptoms of Huntington's disease include chorea (jerky movements), memory lapses, depression, stumbling and clumsiness, mood swings, a
symptom(chorea,huntingtons_disease).
definition(chorea,jerky_movements).
symptom(memory_lapse,huntingtons_disease).
symptom(depression,huntingtons_disease).
symptom(stumbling,huntingtons_disease).
symptom(clumsiness,huntingtons_disease).
symptom(mood_swings,huntingtons_disease).
symptom(behavior_change,huntingtons_disease).
example_of(impulsivity,behavior_change).
example_of(irritability,behavior_change).
{ becomes_more_aggressive(behavior_change,later_stages) }.
% s190: HIV-associated neurocognitive disorder (HAND) results as a late stage from HIV infection, and mostly affects younger people.
result_of(hiv_associated_neurocognitive_disorder,hiv_infection,late_stage).
stands_for(hand,hiv_associated_neurocognitive_disorder).
mostly_affects(hand,younger_people).
% s191: The essential features of HIV-associated neurocognitive disorder (HAND) are disabling cognitive impairment accompanied by motor dysfunction,
essential_feature(disabling_cognitive_impairment,hand).
essential_feature(motor_dysfunction,hand).
essential_feature(speech_problem,hand).
essential_feature(behavior_change,hand).
% s192: In HIV-associated neurocognitive disorder (HAND), cognitive impairment is characterised by mental slowness, trouble with memory and poor con
is_a(hiv_associated_neurocognitive_disorder,neurocognitive_disorder).
characterized_by(cognitive_impairment,mental_slowness,hiv_associated_neurocognitive_disorder).
characterized_by(cognitive_impairment,memory_trouble,hiv_associated_neurocognitive_disorder).
characterized_by(cognitive_impairment,poor_concentration,hiv_associated_neurocognitive_disorder).
% s193: In HIV-associated neurocognitive disorder (HAND), motor symptoms include a loss of fine motor control leading to clumsiness, poor balance an
motor_symptom(hiv_associated_neurocognitive_disorder,poor_balance).
motor_symptom(hiv_associated_neurocognitive_disorder,tremor).
motor_symptom(hiv_associated_neurocognitive_disorder,fine_motor_control_loss).
leads_to(fine_motor_control_loss,clumsiness).
% s194: Behavioral changes may include apathy, lethargy and diminished emotional responses and spontaneity.
{ behavioral_change(dementia,apathy) }.
{ behavioral_change(dementia,lethargy) }.
{ behavioral_change(dementia,diminished_emotional_response) }.
{ behavioral_change(dementia,diminished_spontaneity) }.
% s195: HAND is the predominant form, and HIV-associated dementia is rare.
predominant_form(hand,hiv_associated_neurocognitive_disorder).
rare(hiv_associated_dementia).
% s196: Prion diseases typically cause dementia that worsens over weeks to months.
causes(prion_disease,dementia) :- not -causes(prion_disease,dementia).
course(dementia,prion_disease,worsens,between,1,3,months).
% s197: Prion diseases are very rare and include Creutzfeldt–Jakob disease, Gerstmann–Sträussler–Scheinker syndrome, and fatal familial insomnia.
rare(prion_disease,very).
includes(prion_disease,creutzfeldt_jakob_disease).
includes(prion_disease,gerstmann_straussler_scheinker_syndrome).
includes(prion_disease,fatal_familial_insomnia).
% s198: Prions are misfolded proteins, that cause other proteins to misfold, and build up in the brain.
is_a(prion,misfolded_protein).
causes(prion,misfolding_of_other_proteins).
builds_up_in(prion,brain).
% s199: Alcohol-related dementia, occurs as a result of alcohol-related brain damage due to alcoholism.
result_of(alcohol_related_dementia,alcohol_related_brain_damage).
due_to(alcohol_related_brain_damage,alcoholism).
% s200: Different factors can be involved in the development of alcohol-related dementia including thiamine deficiency and age vulnerability.
{ involved_in_development(thiamine_deficiency,alcohol_related_dementia) }.
{ involved_in_development(age_vulnerability,alcohol_related_dementia) }.
% s201: A degree of brain damage is seen in more than 70% of cases of alcoholism.
seen_in(brain_damage,alcoholism,above,70,percent).
% s202: Brain regions affected by alcohol-related brain damage are similar to those that are affected by aging, and also by Alzheimer's.
similar_regions(alcohol_related_brain_damage,aging).
similar_regions(alcohol_related_brain_damage,alzheimers_disease).
% s203: Regions showing loss of volume include the frontal, temporal, and parietal lobes, as well as the cerebellum, thalamus, and hippocampus.
volume_loss_region(alcohol_related_brain_damage,frontal_lobe).
volume_loss_region(alcohol_related_brain_damage,temporal_lobe).
volume_loss_region(alcohol_related_brain_damage,parietal_lobe).
volume_loss_region(alcohol_related_brain_damage,cerebellum).
volume_loss_region(alcohol_related_brain_damage,thalamus).
volume_loss_region(alcohol_related_brain_damage,hippocampus).
% s204: This loss can be more notable, with greater cognitive impairments seen in those aged 65 years and over.
more_notable(volume_loss,people,age(at_least,65,years)).
greater_impairment(cognitive_impairment,people,age(at_least,65,years)).
% s205: Autoimmune dementias of autoimmune disorder origin can mimic subtypes of dementia.
{ mimics(autoimmune_dementia,dementia_subtype) }.
origin(autoimmune_dementia,autoimmune_disorder).
% s206: Autoimmune dementias are potentially treatable if recognized and can have a good response to immunotherapy.
potentially_treatable(autoimmune_dementia).
treatable_if(autoimmune_dementia,recognized).
{ good_response(autoimmune_dementia,immunotherapy) }.
% s207: Cases of easily reversible dementia include hormone and vitamin deficiencies, and infections such as Lyme disease, and neurosyphilis.
easily_reversible_cause(dementia,hormone_deficiency).
easily_reversible_cause(dementia,vitamin_deficiency).
easily_reversible_cause(dementia,lyme_disease).
easily_reversible_cause(dementia,neurosyphilis).
is_a(lyme_disease,infection).
is_a(neurosyphilis,infection).
% s208: Congenital genetic disorders that can also cause symptoms of dementia are known as inborn errors of metabolism.
{ causes(congenital_genetic_disorder,dementia_symptoms) }.
known_as(congenital_genetic_disorder,inborn_error_of_metabolism).
% s209: The symptoms of dementia may vary depending on the underlying subtype, and between individuals, particularly in the early stages but at the 
{ varies_with(dementia_symptoms,subtype) }.
{ varies_with(dementia_symptoms,individual) }.
particularly_varies_in(dementia_symptoms,early_stage).
similar(dementia_symptoms,end_stage,all_dementia_types).
% s210: Diagnosis of dementia by symptoms alone is difficult, made more so when there is more than one type of dementia.
difficult(diagnosis,dementia,symptoms_alone).
more_difficult_when(diagnosis,multiple_dementia_types).
% s211: For a dementia diagnosis, a medical history will be taken, and cognitive testing carried out.
part_of_diagnosis(dementia,medical_history).
part_of_diagnosis(dementia,cognitive_testing).
% s212: Blood tests can rule out possible treatable causes of dementia such as vitamin deficiencies and hormone imbalances, or rule in probable Alzh
{ rules_out(blood_test,treatable_cause) }.
treatable_cause_example(dementia,vitamin_deficiency).
treatable_cause_example(dementia,hormone_imbalance).
{ rules_in(blood_test,alzheimers_disease) }.
% s213: One or more types of scan may also be needed to diagnose dementia.
{ needed_for_diagnosis(scan,dementia) }.
number_of_types_needed(scan,at_least,1).
% s214: The DSM5 (2013) published by the American Psychiatric Association gives the diagnostic criteria for a primary dementia as the recognition of
published_by(dsm5,american_psychiatric_association).
identified_in_year(dsm5,2013).
-exclusive_to(cognitive_deficit,delirium).
-explained_by(cognitive_deficit,mental_illness).
example(mental_illness,schizophrenia).
example(mental_illness,major_depressive_disorder).
diagnostic_criterion(primary_dementia,cognitive_decline).
degree(cognitive_decline,significant).
affects_domains(cognitive_decline,at_least,1,cognitive_domain).
interferes_with(cognitive_decline,everyday_activities).
% s215: A number of brief cognitive tests (5–15 minutes) are available that are reasonably reliable but results need to take into account the influe
duration(brief_cognitive_test,between,5,15,minutes).
reasonably_reliable(brief_cognitive_test).
must_consider(brief_cognitive_test_result,educational_level).
% s216: The mini–mental state examination (MMSE) is the best studied and most commonly used cognitive test.
best_studied(mmse,cognitive_test).
most_commonly_used(mmse,cognitive_test).
% s217: The mini–mental state examination (MMSE) is useful in diagnosis if the results are interpreted along with an assessment of a person's person
useful_in_diagnosis_if(mmse,interpreted_with_personality_assessment).
useful_in_diagnosis_if(mmse,interpreted_with_behavior).
useful_in_diagnosis_if(mmse,interpreted_with_daily_activities).
% s218: Other cognitive tests include the abbreviated mental test score (AMTS), the modified mini–mental state examination (3MS), the Cognitive Abil
is_a(amts,cognitive_test).
is_a(casi,cognitive_test).
is_a(trail_making_test,cognitive_test).
is_a(clock_drawing_test,cognitive_test).
is_a(modified_mmse,cognitive_test).
abbreviation(modified_mmse,three_ms).
% s219: The Montreal Cognitive Assessment (MoCA) is a reliable screening test and is freely available online in many languages.
reliable(moca,screening_test).
available_online(moca,freely).
available_in_many_languages(moca).
% s220: The Montreal Cognitive Assessment (MoCA) has also been shown to be somewhat better at detecting mild cognitive impairment than the mini–ment
better_at_detecting(moca,mmse,mild_cognitive_impairment,somewhat).
% s221: An adapted version of the Montreal Cognitive Assessment (MoCA) is available, suitable for those with hearing loss, that avoids the need for 
adapted_version(moca,impaired_hearing).
avoids(adapted_moca,listening_and_responding).
% s222: RUDAS, the Rowland Universal Dementia Assessment Scale, is a short dementia screening test for use in diverse multi-ethnic communities desig
is_a(rudas,dementia_screening_test).
short(rudas).
designed_for(rudas,diverse_multi_ethnic_communities).
designed_to_overcome(rudas,language_difference).
designed_to_overcome(rudas,cultural_difference).
full_name(rudas,rowland_dementia_scale).
named_universal(rudas,rowland_dementia_scale).
% s223: An integrated cognitive assessment (CognICA) is a five-minute test that is highly sensitive to the early stages of dementia, and uses a mobi
full_name(cognica,integrated_cognitive_assessment).
duration(cognica,5,minutes).
sensitive_to(cognica,early_dementia,highly).
uses(cognica,mobile_app).
delivered_on(cognica,ipad).
% s224: Previously in use in the UK, in 2021 CognICA (the integrated cognitive assessment) was given FDA approval for its commercial use as a medica
previously_used_in(cognica,uk).
fda_approved(cognica,medical_device,commercial_use).
identified_in_year(cognica_fda_approval,2021).
% s225: Informant-based questionnaires are also widely used in dementia assessment to gain a better understanding of the types and severity of cogni
widely_used_in(informant_questionnaire,dementia_assessment).
used_to(informant_questionnaire,understand_cognitive_decline_type).
used_to(informant_questionnaire,understand_cognitive_decline_severity).
used_to(informant_questionnaire,understand_behavioral_change).
% s226: Possibly the best known informant-based questionnaire is the Informant Questionnaire on Cognitive Decline in the Elderly.
possibly_best_known(iqcode,informant_questionnaire).
full_name(iqcode,informant_cognitive_decline_questionnaire).
% s227: A well-established one used to capture behavioral changes is the Neuropsychiatric Inventory (NPI).
well_established(npi,behavioral_change_questionnaire).
full_name(npi,neuropsychiatric_inventory).
% s228: A similar scale based on the NPI is the Cambridge Behavioural Inventory, which has been shown to be able to differentiate the neurodegenerat
similar_to(cambridge_behavioural_inventory,npi).
based_on(cambridge_behavioural_inventory,npi).
can_differentiate(cambridge_behavioural_inventory,neurodegenerative_disorder).
differentiates_by(cambridge_behavioural_inventory,grouping_common_behavioral_symptoms).
% s229: The General Practitioner Assessment Of Cognition combines a patient assessment with an informant interview, and is designed for use in the p
combines(gpcog,patient_assessment).
combines(gpcog,informant_interview).
designed_for(gpcog,primary_care).
% s230: The AD-8, an informant assessment for dementia screening questionnaire using eight items, is used to assess changes in function related to c
is_a(ad_8,informant_assessment).
number_of_items(ad_8,8).
potentially_useful(ad_8).
-diagnostic(ad_8).
variable(ad_8).
has_risk_of_bias(ad_8).
used_to_assess(ad_8,function_change).
related_to(function_change,cognitive_decline).
% s231: Depressive cognitive disorders (previously known as pseudodementias) include symptoms of depression, commonly found in dementia, and deliriu
previously_known_as(depressive_cognitive_disorder,pseudodementia).
includes_symptom(depressive_cognitive_disorder,depression).
found_in(depression,dementia) :- not -found_in(depression,dementia).
found_in(depression,delirium) :- not -found_in(depression,delirium).
% s232: In contrast to dementia, cognitive dysfunction in delirium is marked by a sudden onset with a much shorter duration.
onset(cognitive_dysfunction,delirium,sudden).
duration(cognitive_dysfunction,delirium,much_shorter).
contrast_with(delirium,dementia).
% s233: Machine learning and artificial intelligence have the potential to enhance dementia assessment.
{ enhances(machine_learning,dementia_assessment) }.
{ enhances(artificial_intelligence,dementia_assessment) }.
% s234: Individuals diagnosed with dementia, particularly in the early stages, may face an elevated risk of suicide.
{ elevated_risk(dementia_patient,suicide) }.
particularly_in(elevated_risk,early_stage).
% s235: The risk of suicide is significantly higher within the first three months and up to a year after a dementia diagnosis, especially among thos
risk(suicide,dementia_patient,higher,first_three_months).
risk(suicide,dementia_patient,higher,up_to_one_year).
especially_higher(suicide,dementia_diagnosed,age(below,65,years)).
% s236: Neuroimaging techniques are commonly used to rule out reversible causes of dementia such as normal pressure hydrocephalus (a build up of cer
used_to_rule_out(neuroimaging,reversible_cause) :- not -used_to_rule_out(neuroimaging,reversible_cause).
example(reversible_cause,normal_pressure_hydrocephalus).
definition(normal_pressure_hydrocephalus,csf_buildup).
location(csf_buildup,ventricles).
is_a(csf,cerebrospinal_fluid).
% s237: Neuroimaging scans can also show if the cause of dementia is a tumor, or show evidence of a stroke which would indicate vascular dementia.
{ shows(neuroimaging,tumor) }.
{ shows(neuroimaging,stroke) }.
indicates(stroke,vascular_dementia).
% s238: PET-CT scans (functioning and structural, respectively) are useful in differentiating types of dementia.
useful_in_differentiating(pet_ct,dementia_type).
functioning_scan(pet_scan).
structural_scan(ct).
% s239: A PET scan that uses a radiotracer, commonly FDG, can highlight areas of low glucose metabolism in the brain.
uses(pet_scan,radiotracer).
radiotracer_used(pet_scan,fdg) :- not -radiotracer_used(pet_scan,fdg).
can_highlight(pet_scan,low_glucose_metabolism,brain).
% s240: A pattern of reduced glucose metabolism shown in the temporal and parietal lobes is indicative of Alzheimer's, other patterns are particular
particular_pattern(frontotemporal_dementia).
particular_pattern(dementia_with_lewy_bodies).
indicative_of(glucose_metabolism_pattern,alzheimers_disease).
glucose_metabolism(glucose_metabolism_pattern,reduced).
location(glucose_metabolism_pattern,temporal_lobe).
location(glucose_metabolism_pattern,parietal_lobe).
% s241: Amyloid imaging (amyloid PET) uses a radiotracer that binds to amyloid plaques (large numbers of amyloid plaques are a hallmark feature of A
uses(amyloid_pet,radiotracer).
binds_to(radiotracer,amyloid_plaque).
used_to(amyloid_pet,image_amyloid_distribution).
hallmark_feature(alzheimers_disease,amyloid_plaque).
% s242: This can show up years, even decades, before the onset of symptoms.
{ shows_before_symptoms(amyloid_pet,years) }.
{ shows_before_symptoms(amyloid_pet,decades) }.
% s243: Serial amyloid imaging shows amyloid beta deposits firstly in the anterior temporal areas that then spread to the frontal and medial parieta
spread_order(amyloid_beta_deposit,1,anterior_temporal_area).
spread_order(amyloid_beta_deposit,2,frontal_region).
spread_order(amyloid_beta_deposit,2,medial_parietal_region).
spread_order(amyloid_beta_deposit,2,associative_neocortex).
spread_order(amyloid_beta_deposit,3,primary_sensorimotor_area).
spread_order(amyloid_beta_deposit,3,subcortical_region).
% s244: In 2017, nine risk factors for dementia were recognized.
recognized_in_year(dementia_risk_factor,2017).
number_of_risk_factors(dementia,9,2017).
% s245: The nine risk factors for dementia recognized in 2017 were, lower levels of education, high blood pressure, hearing impairment, smoking, obe
risk_factor(dementia,education,lower).
risk_factor(dementia,blood_pressure,high).
risk_factor(dementia,impaired_hearing).
risk_factor(dementia,smoking).
risk_factor(dementia,obesity).
risk_factor(dementia,depression).
risk_factor(dementia,physical_inactivity).
risk_factor(dementia,diabetes).
risk_factor(dementia,social_contact,low).
% s246: In 2020 the reviewed report added three more risk factors for dementia – excessive alcohol use, traumatic brain injury and air pollution.
added_in_year(excessive_alcohol_use,2020).
added_in_year(traumatic_brain_injury,2020).
added_in_year(air_pollution,2020).
number_added(dementia_risk_factor,3,2020).
risk_factor(dementia,alcohol_use,excessive).
risk_factor(dementia,traumatic_brain_injury).
risk_factor(dementia,air_pollution).
% s247: The 2024 report added two more risk factors for dementia of untreated visual impairment, and high LDL cholesterol.
added_in_year(untreated_visual_impairment,2024).
added_in_year(high_ldl_cholesterol,2024).
number_added(dementia_risk_factor,2,2024).
risk_factor(dementia,visual_impairment,untreated).
risk_factor(dementia,ldl_cholesterol,high).
% s248: Other psychological features, including certain personality traits (high neuroticism, and low conscientiousness), low purpose in life, and f
risk_factor(dementia,neuroticism,high).
risk_factor(dementia,conscientiousness,low).
risk_factor(dementia,purpose_in_life,low).
risk_factor(dementia,loneliness).
is_a(personality_trait,psychological_feature).
% s249: For example, based on the English Longitudinal Study of Ageing (ELSA), research found that loneliness (but not social isolation) in older pe
based_on(research,elsa).
{ increases_risk(loneliness,dementia,elderly) }.
increase_amount(loneliness,dementia,1,3,fraction).
-increases_risk(social_isolation,dementia).
% s250: Living alone can double the risk of dementia but this risk may be reduced by having two or more closer relationships.
{ increases_risk(living_alone,dementia) }.
increase_amount(living_alone,dementia,2,times).
{ reduces_risk(close_relationship,living_alone_risk) }.
number_of_relationships(close_relationship,at_least,2).
% s251: Multi-risk factor burden is higher in lower income countries, and in lower socioeconomic groups resulting in earlier development of dementia
risk_factor_burden(lower_income_countries,higher).
risk_factor_burden(lower_socioeconomic_groups,higher).
leads_to(multi_risk_factor_burden,earlier_dementia_development).
% s252: Some of the risk factors for dementia such as diabetes and high blood pressure may also be present as comorbidities.
proportion(dementia_risk_factor,present_as_comorbidity,some).
{ comorbidity(diabetes,dementia) }.
{ comorbidity(high_blood_pressure,dementia) }.
% s253: Many of the risk factors for dementia are potentially modifiable.
proportion(dementia_risk_factor,potentially_modifiable,many).
% s254: The potentially modifiable risk factors for dementia include some that may be only partially causal but if they were all addressed nearly ha
proportion(modifiable_risk_factor,partially_causal,some).
preventable_fraction(dementia,nearly_half).
{ preventable(dementia_case,all_risk_factors_addressed) }.
% s255: And a decreased risk of dementia is also possible for those with a genetic risk.
{ decreased_risk(dementia,genetic_risk_group) }.
% s256: Depression may be seen as a prodromal symptom of dementia or as a modifiable risk factor for dementia.
{ seen_as(depression,prodromal_symptom,dementia) }.
{ modifiable_risk_factor(depression,dementia) }.
% s257: The two most modifiable risk factors for dementia are physical inactivity and lack of cognitive stimulation.
modifiable_risk_factor(physical_inactivity,dementia).
modifiable_risk_factor(lack_of_cognitive_stimulation,dementia).
most_modifiable(physical_inactivity,risk_factor,dementia).
most_modifiable(lack_of_cognitive_stimulation,risk_factor,dementia).
% s258: Physical activity, in particular aerobic exercise, is associated with a reduction in age-related brain tissue loss, and neurotoxic factors.
associated_with(physical_activity,reduction,neurotoxic_factor).
particularly_associated(aerobic_exercise,reduction,neurotoxic_factor).
associated_with(physical_activity,reduction,brain_tissue_loss,age_related).
particularly_associated(aerobic_exercise,reduction,brain_tissue_loss,age_related).
% s259: Cognitive activity strengthens neural plasticity and together cognitive activity and physical activity help to support cognitive reserve.
strengthens(cognitive_activity,neural_plasticity).
supports(cognitive_activity,cognitive_reserve).
supports(physical_activity,cognitive_reserve).
helps_together(cognitive_activity,physical_activity,support_cognitive_reserve).
% s260: Multicomponent therapy (MCT) including aerobics, balance training, and strength training, has been shown to improve independence for activit
includes(multicomponent_therapy,aerobics).
includes(multicomponent_therapy,balance_training).
includes(multicomponent_therapy,strength_training).
shown_to_improve(multicomponent_therapy,independence_in_daily_living).
shown_to_improve(multicomponent_therapy,quality_of_life).
% s261: Multicomponent therapy (MCT) also helps to minimize the risk of falls.
helps_minimize_risk(multicomponent_therapy,falls).
% s262: Impaired vision and hearing in later life, are modifiable risk factors for dementia.
modifiable_risk_factor(impaired_vision,dementia).
modifiable_risk_factor(impaired_hearing,dementia).
occurs_in(impaired_vision,later_life).
occurs_in(impaired_hearing,later_life).
% s263: Impaired vision and hearing may precede cognitive symptoms by many years.
{ precedes(impaired_vision,cognitive_symptom) }.
{ precedes(impaired_hearing,cognitive_symptom) }.
precedes_by(impaired_vision,cognitive_symptom,many,years).
precedes_by(impaired_hearing,cognitive_symptom,many,years).
% s264: Hearing loss may lead to another risk factor of social isolation which negatively affects cognition.
{ leads_to(hearing_loss,social_isolation) }.
risk_factor(social_isolation,dementia).
negatively_affects(social_isolation,cognition).
% s265: Age-related hearing loss is characterised by slowed central processing of auditory information.
characterized_by(age_related_hearing_loss,slowed_central_processing,auditory_information).
% s266: Worldwide, mid-life hearing loss may account for around 9% of dementia cases.
{ accounts_for(mid_life_hearing_loss,dementia_cases,9,percent) }.
scope(accounts_for,worldwide).
% s267: Hearing loss is not a recognised risk factor for vascular dementia.
-risk_factor(hearing_loss,vascular_dementia).
% s268: Sarcopenia (age-related muscle loss) and resulting frailty may increase the risk of cognitive decline, and dementia, and the inverse also ho
{ increases_risk(sarcopenia,cognitive_decline) }.
{ increases_risk(sarcopenia,dementia) }.
{ increases_risk(frailty,cognitive_decline) }.
{ increases_risk(frailty,dementia) }.
causes(sarcopenia,frailty).
is_a(sarcopenia,age_related_muscle_loss).
{ increases_risk(cognitive_impairment,frailty) }.
% s269: Prevention of frailty may help to prevent cognitive decline.
{ prevents(frailty_prevention,cognitive_decline) }.
% s270: There are no medications available that can prevent cognitive decline and dementia.
-available(medication,prevent_cognitive_decline).
-available(medication,prevent_dementia).
% s271: An economic model (of 2024) has proposed that population-level interventions in England that target dementia risk factors such as high blood
proposed_by(economic_model,population_level_intervention).
published_in_year(economic_model,2024).
targets(population_level_intervention,high_blood_pressure).
targets(population_level_intervention,smoking).
targets(population_level_intervention,obesity).
risk_factor(high_blood_pressure,dementia).
applies_in(population_level_intervention,england).
{ saves_money(population_level_intervention) }.
{ gives_extra_years(population_level_intervention,good_health) }.
% s272: For example, reduced salt in food, to address hypertension, could give 39,433 quality-adjusted life-years and save £2.4 billion.
example_of(reduced_salt_in_food,population_level_intervention).
used_to(reduced_salt_in_food,address_hypertension).
{ gives(reduced_salt_in_food,qaly,39433) }.
{ saves(reduced_salt_in_food,24,tenth_billion_pounds) }.
% s273: A modifiable risk factor for dementia is diet.
modifiable_risk_factor(diet,dementia).
% s274: The Mediterranean and DASH diets are both associated with less cognitive decline.
associated_with(mediterranean_diet,less_cognitive_decline).
associated_with(dash_diet,less_cognitive_decline).
% s275: A different approach has been to incorporate elements of both the Mediterranean and DASH diets into one known as the MIND diet.
incorporates(mind_diet,mediterranean_diet).
incorporates(mind_diet,dash_diet).
% s276: The Mediterranean, DASH and MIND diets are generally low in saturated fats while providing a good source of carbohydrates, mainly those of a
low_in(mediterranean_diet,saturated_fat) :- not -low_in(mediterranean_diet,saturated_fat).
low_in(dash_diet,saturated_fat) :- not -low_in(dash_diet,saturated_fat).
low_in(mind_diet,saturated_fat) :- not -low_in(mind_diet,saturated_fat).
source_of(mediterranean_diet,carbohydrate,good).
source_of(dash_diet,carbohydrate,good).
source_of(mind_diet,carbohydrate,good).
mainly(carbohydrate_type,low_glycemic_index).
helps_stabilize(low_glycemic_index_carbohydrate,blood_sugar).
helps_stabilize(low_glycemic_index_carbohydrate,insulin_level).
% s277: The MIND diet may be more protective but further studies are needed.
{ more_protective(mind_diet) }.
needed(further_studies,mind_diet).
% s278: The Mediterranean diet seems to be more protective against Alzheimer's than DASH but there are no consistent findings against dementia in ge
more_protective_than(mediterranean_diet,dash_diet,alzheimers_disease) :- not -more_protective_than(mediterranean_diet,dash_diet,alzheimers_disease).
-consistent_findings(mediterranean_diet,dementia).
% s279: Research has found that adding olive oil (a major component of DASH and Mediterranean), to the diet improves cognitive functioning in the ol
found_by_research(olive_oil,improves,cognitive_function,older_population).
component_of(olive_oil,dash_diet).
component_of(olive_oil,mediterranean_diet).
% s280: And research has found that the regular consumption of olive oil over time has the potential to improve cognitive function, and to lower the
{ improves(regular_olive_oil_consumption,cognitive_function) }.
{ lowers_risk(regular_olive_oil_consumption,cognitive_disorder) }.
{ delays_onset(regular_olive_oil_consumption,cognitive_disorder) }.
{ prevents_onset(regular_olive_oil_consumption,cognitive_disorder) }.
% s281: More studies are needed to give an understanding of how olive oil impacts aspects of cognition.
needed(more_studies,olive_oil_cognition).
% s282: Nutritional factors associated with the proposed diets for reducing dementia risk include unsaturated fatty acids, vitamin E, vitamin C, fla
associated_with(unsaturated_fatty_acid,dementia_risk_reducing_diet).
associated_with(vitamin_e,dementia_risk_reducing_diet).
associated_with(vitamin_c,dementia_risk_reducing_diet).
associated_with(flavonoid,dementia_risk_reducing_diet).
associated_with(vitamin_b,dementia_risk_reducing_diet).
associated_with(vitamin_d,dementia_risk_reducing_diet).
% s283: Omega-3 fatty acids may help in treating depression, a common symptom of dementia and a potential risk factor for dementia.
{ helps_treat(omega_3_fatty_acid,depression) }.
symptom(depression,dementia) :- not -symptom(depression,dementia).
{ risk_factor(depression,dementia) }.
% s284: Poor oral health has not been identified as a known risk factor for dementia but there is evidence for its association with cognitive declin
-known_risk_factor(poor_oral_health,dementia).
evidence_of_association(poor_oral_health,cognitive_decline).
% s285: Different factors have been proposed including inflammatory gum diseases, and tooth loss that impairs proper chewing of food, impacting diet
proposed_factor(inflammatory_gum_disease,oral_health).
proposed_factor(tooth_loss,oral_health).
impairs(tooth_loss,chewing_of_food).
impacts(tooth_loss,diet).
impacts(tooth_loss,quality_of_life).
% s286: Oral health declines with advancing cognitive impairment, due in part to an increased inability to maintain daily self-care, and also barrie
declines_with(oral_health,cognitive_impairment).
caused_by(oral_health_decline,barrier_to_dental_care).
caused_by(oral_health_decline,inability,maintain_self_care).
% s287: Increasing evidence indicates that poor oral health may be more than just a result of dementia and could be a causative factor.
{ causative_factor(poor_oral_health,dementia) }.
evidence(poor_oral_health,causative_factor_possible,increasing).
% s288: There are limited pharmacological options and several non-pharmacological options for treating dementia, and no available options to delay t
options(pharmacological,dementia_treatment,limited).
has_many(dementia_treatment,non_pharmacological_option,several).
-available(option,delay_onset_of_dementia).
-available(option,stop_progression_of_dementia).
% s289: Some types of medication are used to address the symptoms in different subtypes of dementia but the benefit of the medication is small.
proportion(medication_type,used_for_dementia_symptoms,some).
benefit(medication,dementia,small).
% s290: Donepezil is a cholinesterase inhibitor (ChEI) that acts to increase the amount of the neurotransmitter acetylcholine.
is_a(donepezil,cholinesterase_inhibitor).
increases(donepezil,acetylcholine).
is_a(acetylcholine,neurotransmitter).
% s291: In treating the symptoms of Alzheimer's moderate quality evidence shows that donepezil provides small improvements in cognition, daily funct
evidence_quality(donepezil,alzheimers_disease,moderate).
improves(donepezil,cognition,small).
improves(donepezil,daily_functioning,small).
improves(donepezil,global_clinical_state,small).
higher_dose_effect(donepezil,benefit,slightly_increased).
higher_dose_effect(donepezil,adverse_event,increased).
% s292: Rivastigmine another ChEI is recommended for treating symptoms in Parkinson's disease dementia.
is_a(rivastigmine,cholinesterase_inhibitor).
recommended_for(rivastigmine,parkinsons_disease_dementia).
% s293: Memantine provides a small but consistent benefit for moderate-to-severe Alzheimer's disease, and can be used together with a cholinesterase
{ used_with(memantine,cholinesterase_inhibitor) }.
-clear_benefit(memantine,mild_alzheimers_disease).
{ increases(memantine,adverse_event) }.
evidence(memantine,other_dementia,limited).
benefit(memantine,alzheimers_disease,small).
severity_treated(memantine,alzheimers_disease,moderate_to_severe).
consistent_benefit(memantine,alzheimers_disease).
% s294: Medications that have anticholinergic effects increase all-cause mortality in people with dementia, although the effect of medications that 
increases(anticholinergic_medication,all_cause_mortality,dementia).
effect_on_cognition(anticholinergic_medication,uncertain).
source(systematic_review,2021).
% s295: Before prescribing antipsychotic (neuroleptic) medication in the elderly, an assessment for an underlying cause of the behavior is needed.
needed_before(assessment_of_underlying_cause,prescribing_antipsychotic,elderly).
% s296: Severe and life-threatening reactions to antipsychotic (neuroleptic) medication occur in almost half of people with Lewy body dementia, can 
occurs_in(severe_reaction_to_antipsychotic,lewy_body_dementia,almost_half).
{ fatal(antipsychotic,single_dose) }.
{ risk_of(antipsychotic,neuroleptic_malignant_syndrome) }.
rare(neuroleptic_malignant_syndrome).
life_threatening(neuroleptic_malignant_syndrome).
% s297: Antipsychotic drugs are used to treat dementia only if non-drug therapies have not worked, and the person's actions threaten themselves or o
used_only_if(antipsychotic,dementia,non_drug_therapy_failed).
used_only_if(antipsychotic,dementia,person_actions,threaten_self_or_others).
% s298: Aggressive behavior changes in people with dementia are sometimes the result of other solvable problems, that could make treatment with anti
{ result_of(aggressive_behavior_change,solvable_problem) }.
{ makes_unnecessary(solvable_problem,antipsychotic) }.
% s299: Because people with dementia can be aggressive, resistant to their treatment, and otherwise disruptive, sometimes antipsychotic drugs are co
{ aggressive(dementia_patient) }.
{ resistant_to_treatment(dementia_patient) }.
{ disruptive(dementia_patient) }.
{ considered_because(antipsychotic,dementia_patient_behavior) }.
% s300: Antipsychotic drugs have risky adverse effects, including increasing the person's chance of stroke and death.
adverse_effect(antipsychotic,risky).
increases_chance(antipsychotic,stroke).
increases_chance(antipsychotic,death).
% s301: Given the adverse events and small benefit of antipsychotics, antipsychotics are avoided whenever possible.
avoided_because(antipsychotic,adverse_event).
avoided_because(antipsychotic,small_benefit).
avoided(antipsychotic) :- not -avoided(antipsychotic).
% s302: Generally, stopping antipsychotics for people with dementia does not cause problems, even in those who have been on antipsychotics a long ti
-causes_problems(stopping_antipsychotic,dementia) :- not causes_problems(stopping_antipsychotic,dementia).
-causes_problems(stopping_antipsychotic,long_term_users).
% s303: An extract of Ginkgo biloba known as EGb 761 has been widely used for treating mild to moderate dementia and other neuropsychiatric disorder
is_a(egb_761,ginkgo_biloba_extract).
widely_used_for(egb_761,mild_to_moderate_dementia).
widely_used_for(egb_761,neuropsychiatric_disorder).
% s304: The use of the Ginkgo biloba extract EGb 761 is approved throughout Europe.
approved_in(egb_761,europe).
% s305: The World Federation of Biological Psychiatry guidelines lists EGb 761 with the same weight of evidence (level B) given to acetylcholinester
lists(wfbp_guidelines,egb_761,level_b).
lists(wfbp_guidelines,cholinesterase_inhibitor,level_b).
lists(wfbp_guidelines,memantine,level_b).
% s306: EGb 761 is the only one that showed improvement of symptoms in both AD and vascular dementia.
only_improves(egb_761,symptom,alzheimers_disease).
only_improves(egb_761,symptom,vascular_dementia).
% s307: EGb 761 is seen as being able to play an important role either on its own or as an add-on particularly when other therapies prove ineffectiv
{ important_role(egb_761,standalone) }.
{ important_role(egb_761,add_on) }.
particularly_when(egb_761,other_therapy_ineffective).
% s308: EGb 761 is seen to be neuroprotective; EGb 761 is a free radical scavenger, improves mitochondrial function, and modulates serotonin and dop
neuroprotective(egb_761).
is_a(egb_761,free_radical_scavenger).
improves(egb_761,mitochondrial_function).
modulates(egb_761,serotonin).
modulates(egb_761,dopamine).
% s309: Many studies of EGb 761's use in mild to moderate dementia have shown EGb 761 to significantly improve cognitive function, activities of dai
proportion(study,shows_egb_761_improves_outcomes,many).
improves(egb_761,cognitive_function,mild_to_moderate_dementia).
improves(egb_761,daily_living_activity,mild_to_moderate_dementia).
improves(egb_761,neuropsychiatric_symptom,mild_to_moderate_dementia).
improves(egb_761,quality_of_life,mild_to_moderate_dementia).
% s310: There is a complex interplay between the use of antidepressants, the severity of dementia, and the degree of cognitive decline, particularly
interplay(antidepressant,dementia_severity,complex).
interplay(antidepressant,cognitive_decline,complex).
interplay(ssri,dementia_severity,complex).
needed(further_research,ssri).
% s311: The use of antidepressants is associated with a faster rate of cognitive decline.
associated_with(antidepressant,faster_cognitive_decline).
% s312: Greater cognitive decline is in line with the severity of dementia.
in_line_with(cognitive_decline,dementia_severity,greater).
% s313: Also higher doses of antidepressants are associated with greater cognitive decline and with the risk of severe dementia, and fractures.
associated_with(antidepressant_high_dose,greater_cognitive_decline).
associated_with(antidepressant_high_dose,severe_dementia_risk).
associated_with(antidepressant_high_dose,fracture).
% s314: No evidence supports the use of vitamin or mineral supplements including B vitamins to improve cognitive impairment.
-evidence_supports(vitamin_supplement,improve_cognitive_impairment).
-evidence_supports(mineral_supplement,improve_cognitive_impairment).
-evidence_supports(vitamin_b,improve_cognitive_impairment).
% s315: No evidence supports the use of statins to prevent dementia.
-evidence_supports(statin,prevent_dementia).
% s316: There is insufficient evidence for the use of antihypertensives to prevent cognitive decline, and dementia.
evidence(antihypertensive,prevent_cognitive_decline,insufficient).
evidence(antihypertensive,prevent_dementia,insufficient).
% s317: Medications for other health conditions may need to be managed differently for someone with dementia; the MATCH-D tool may be used for manag
{ managed_differently(medication_for_other_condition,dementia) }.
{ used_for(match_d_tool,medication_management,other_condition) }.
% s318: Over 40% of people with dementia report sleep problems.
prevalence(sleep_problem,dementia,above,40,percent).
% s319: Approaches to treating the sleep problems of people with dementia include medications and non-pharmacological approaches.
treatment_approach(sleep_problem,medication).
treatment_approach(sleep_problem,non_pharmacological_approach).
% s320: The use of medications to alleviate sleep disturbances in people with dementia has not been well researched, even for medications that are c
-well_researched(medication_for_sleep_disturbance,dementia).
-well_researched(commonly_prescribed_sleep_medication,dementia).
% s321: In 2012 the American Geriatrics Society recommended that benzodiazepines such as diazepam, and non-benzodiazepine sleeping pills, be avoided
recommended_avoid(american_geriatrics_society,benzodiazepine,dementia).
recommended_avoid(american_geriatrics_society,non_benzodiazepine_sleeping_pill,dementia).
example_of(diazepam,benzodiazepine).
recommendation_year(american_geriatrics_society,avoid_benzodiazepine,2012).
recommended_because(avoid_benzodiazepine,increased_cognitive_impairment).
recommended_because(avoid_benzodiazepine,falls).
% s322: Benzodiazepines are also known to promote delirium.
promotes(benzodiazepine,delirium).
% s323: Additionally, little evidence supports the effectiveness of benzodiazepines in this population.
evidence_level(effectiveness_of_benzodiazepine,dementia,little).
% s324: No clear evidence shows that melatonin or ramelteon improves sleep for people with dementia due to Alzheimer's, but melatonin or ramelteon i
-improves(melatonin,sleep_in_alzheimers_dementia).
-improves(ramelteon,sleep_in_alzheimers_dementia).
evidence_level(melatonin_ramelteon_sleep_effect,alzheimers_dementia,none_clear).
treats(melatonin,rem_sleep_behavior_disorder).
treats(ramelteon,rem_sleep_behavior_disorder).
occurs_in(rem_sleep_behavior_disorder,dementia_with_lewy_bodies).
% s325: Limited evidence suggests that a low dose of trazodone may improve sleep in people with dementia, however more research is needed.
evidence_level(trazodone_low_dose_sleep,dementia,limited).
{ improves(trazodone,sleep_in_dementia) }.
needs_more_research(trazodone,dementia).
% s326: Non-pharmacological approaches have been suggested but there is no strong evidence or firm conclusions on the effectiveness of different typ
suggested(non_pharmacological_approach,dementia).
-strong_evidence(non_pharmacological_approach,effectiveness).
-firm_conclusion(non_pharmacological_approach,effectiveness).
especially_lacking(evidence,institutionalized_dementia_patient).
example_of(nursing_home,institutionalized_setting).
example_of(long_term_care_home,institutionalized_setting).
% s327: A sleep management programme that includes sleep hygiene education, exercise and tailored activities may be useful for people with dementia.
{ useful_for(sleep_management_programme,dementia) }.
includes(sleep_management_programme,sleep_hygiene_education).
includes(sleep_management_programme,exercise).
includes(sleep_management_programme,tailored_activities).
% s328: Pain in those with moderate to severe dementia is often overlooked and poorly assessed since those with moderate to severe dementia become i
overlooked(pain,moderate_to_severe_dementia) :- not -overlooked(pain,moderate_to_severe_dementia).
poorly_assessed(pain,moderate_to_severe_dementia) :- not -poorly_assessed(pain,moderate_to_severe_dementia).
incapable_of(moderate_to_severe_dementia,communicating_pain).
caused_by(poor_pain_assessment,incapable_of_communicating_pain).
% s329: Nearly 80% of those with dementia in nursing homes may experience pain that is difficult to communicate, and the pain may be expressed as a 
ratio_approx(dementia_nursing_home_patient,pain,80,percent).
{ experiences(dementia_nursing_home_patient,pain) }.
difficult_to_communicate(pain,dementia_nursing_home_patient).
{ expressed_as(pain,behavioral_symptom) }.
% s330: Persistent pain has functional implications, and persistent pain can lead to decreased mobility, depression, sleep disturbances, impaired ap
has_implication(persistent_pain,functional).
leads_to(persistent_pain,decreased_mobility).
leads_to(persistent_pain,depression).
leads_to(persistent_pain,sleep_disturbance).
leads_to(persistent_pain,impaired_appetite).
leads_to(persistent_pain,cognitive_impairment_exacerbation).
contributes_to(persistent_pain,falls).
% s331: Caregivers can learn to recognize and assess the pain cues.
{ can_learn(caregiver,recognize_pain_cues) }.
{ can_learn(caregiver,assess_pain_cues) }.
% s332: The use of a Pain Assessment in Advanced Dementia scale, can help healthcare workers in their care of those with advanced dementia.
is_a(pain_assessment_scale,assessment_scale).
used_for(pain_assessment_scale,pain_assessment,advanced_dementia).
{ helps(pain_assessment_scale,healthcare_worker) }.
care_of(healthcare_worker,advanced_dementia).
% s333: The ability of people with dementia to speak or otherwise communicate may become impaired, and people with dementia may seem unable to under
{ impaired(communication_ability,dementia) }.
{ seems_unable_to_understand(dementia_patient) }.
{ trouble_communicating_needs(dementia_patient) }.
% s334: Communication challenges in people with dementia affect not only the administration of pain medication but also hydration, nutrition, and al
affects(communication_challenge,pain_medication_administration).
affects(communication_challenge,hydration).
affects(communication_challenge,nutrition).
affects(communication_challenge,physical_care).
affects(communication_challenge,emotional_care).
% s335: Formal caregivers may also find it hard to form relationships with the people with dementia they care for because of the communication barri
{ hard(relationship_formation,formal_caregiver) }.
caused_by(hard_relationship_formation,communication_barrier).
% s336: For people with dementia who have lost their speech, nonverbal communication can be used.
usable_for(nonverbal_communication,dementia_patient_lost_speech).
% s337: Paying attention to eye movements, facial expressions, and body movements can help caregivers understand people with dementia who have lost 
helps(attention_to_eye_movements,caregiver,understanding_speechless_patient).
helps(attention_to_facial_expressions,caregiver,understanding_speechless_patient).
helps(attention_to_body_movements,caregiver,understanding_speechless_patient).
% s338: As each person is affected by dementia differently, a unique form of communication may need to be established.
{ needed(unique_communication_form,dementia_patient) }.
caused_by(unique_communication_form,individual_variation_in_dementia).
% s339: People with dementia living in long-term care homes typically have high rates of hearing loss which can further impair communication between
impairs(hearing_loss,communication_with_staff).
rate(hearing_loss,dementia_patient,high) :- not -rate(hearing_loss,dementia_patient,high).
lives_in(dementia_patient,long_term_care_home).
% s340: However, various barriers, including a lack of knowledge and time pressure, often prevent staff in long-term care homes from providing adequ
often(prevents(barrier,adequate_hearing_care)).
barrier(lack_of_knowledge).
barrier(time_pressure).
% s341: More than half of people with dementia may experience neuropsychiatric (psychological or behavioral) symptoms such as agitation, sleep probl
proportion(dementia_patient,neuropsychiatric_symptom,majority).
{ has_symptom(dementia,agitation) }.
{ has_symptom(dementia,sleep_problem) }.
{ has_symptom(dementia,aggression) }.
{ has_symptom(dementia,psychosis) }.
is_a(agitation,neuropsychiatric_symptom).
is_a(sleep_problem,neuropsychiatric_symptom).
is_a(aggression,neuropsychiatric_symptom).
is_a(psychosis,neuropsychiatric_symptom).
% s342: Treatment for neuropsychiatric symptoms such as agitation, sleep problems, aggression, and psychosis in dementia is aimed at reducing the pe
aimed_at(treatment_of_neuropsychiatric_symptom,reduce_distress).
aimed_at(treatment_of_neuropsychiatric_symptom,keep_person_safe).
% s343: The most promising non-pharmacological approach for evaluating neuropsychiatric symptoms is the DICE interaction – Describe, Investigate, Cr
most_promising(dice_interaction,non_pharmacological_approach).
used_for(dice_interaction,evaluating_neuropsychiatric_symptom).
followed_by(dice_interaction,caregiver_training).
includes(dice_interaction,describe).
includes(dice_interaction,investigate).
includes(dice_interaction,create).
includes(dice_interaction,evaluate).
% s344: Severe behavioral symptoms of dementia might result in a hospital admission for psychiatric assessment, care and treatment.
{ results_in(severe_behavioral_symptom,hospital_admission) }.
purpose(hospital_admission,psychiatric_assessment).
purpose(hospital_admission,care).
purpose(hospital_admission,treatment).
% s345: Cognitive and behavioral interventions rather than medication appear to be better for agitation and aggression in dementia.
better_than(cognitive_and_behavioral_intervention,medication,agitation).
better_than(cognitive_and_behavioral_intervention,medication,aggression).
% s346: Cognitive rehabilitation may be effective in helping those with mild to moderate dementia in managing their daily activities.
{ effective_for(cognitive_rehabilitation,managing_daily_activities) }.
applies_to(cognitive_rehabilitation,mild_to_moderate_dementia).
% s347: In 2025 and 2026, several meta-analyses suggested that mind–body exercises (including mindfulness-based exercises, yoga, and tai chi, which 
suggested_by(meta_analysis,mind_body_exercise,2025).
suggested_by(meta_analysis,mind_body_exercise,2026).
proportion(meta_analysis,suggested_mind_body_benefit,several).
{ benefits(mind_body_exercise,dementia) }.
includes(mind_body_exercise,mindfulness_based_exercise).
includes(mind_body_exercise,yoga).
includes(mind_body_exercise,tai_chi).
integrates(mind_body_exercise,physical_movement).
integrates(mind_body_exercise,controlled_breathing).
integrates(mind_body_exercise,focused_attention).
% s348: Other non-pharmacological interventions for use in nursing homes include Montessori-based programmes.
used_in(montessori_based_programme,nursing_home).
is_a(montessori_based_programme,non_pharmacological_intervention).
% s349: Indicators for depression in dementia may use a Cornell Scale for Depression in Dementia (CSDD)
{ indicator_for(cornell_depression_scale,depression) }.
used_in(cornell_depression_scale,dementia).
% s350: Exercise programs are beneficial with respect to activities of daily living.
beneficial_for(exercise_program,activities_of_daily_living).
% s351: Many behavioral and psychological symptoms of dementia may be improved by non-pharmacological measures with higher ranking interventions giv
higher_ranking(massage_therapy,non_pharmacological_measure).
higher_ranking(personally_tailored_therapy,non_pharmacological_measure).
higher_ranking(animal_assisted_therapy,non_pharmacological_measure).
higher_ranking(pet_robot_use,non_pharmacological_measure).
{ improved_by(behavioral_psychological_symptom,non_pharmacological_measure) }.
proportion(behavioral_psychological_symptom,improved_by_measure,many).
% s352: Massage and touch therapy may improve agitation and behavioral problems in dementia, with hand, head and foot massage showing a significant 
{ improves(massage_and_touch_therapy,agitation) }.
{ improves(massage_and_touch_therapy,behavioral_problem) }.
significant_improvement(hand_massage,agitation).
significant_improvement(head_massage,agitation).
significant_improvement(foot_massage,agitation).
% s353: There are mixed findings in the use of cannabinoids in treating some of the symptoms of dementia.
findings(cannabinoid,dementia_symptoms,mixed).
% s354: Often overlooked in treating and managing dementia is the role of the caregiver and what is known about how caregivers can support multiple 
often(overlooked(caregiver_role,dementia_management)).
overlooked_in(caregiver_support,dementia_management).
supports(caregiver,multiple_intervention).
% s355: Healthcare workers do not have sufficient tools or clinical guidance for the behavioral and psychological symptoms of dementia along with me
-has(healthcare_worker,sufficient_tool).
-has(healthcare_worker,sufficient_clinical_guidance).
lacks_guidance_for(healthcare_worker,behavioral_psychological_symptom).
lacks_guidance_for(healthcare_worker,medication_use).
% s356: Simple measures like talking to people about their interests can improve the quality of life for care home residents and may reduce symptoms
{ improves(talking_about_interests,quality_of_life,care_home_resident) }.
{ reduces(talking_about_interests,agitation) }.
{ reduces(talking_about_interests,depression) }.
% s357: Care home residents also needed fewer GP visits and hospital admissions, which also meant that the programme was cost-saving.
needed_fewer(care_home_resident,gp_visit).
needed_fewer(care_home_resident,hospital_admission).
cost_saving(programme).
caused_by(cost_saving,fewer_visits_and_admissions).
% s358: Psychological therapies for dementia include some limited evidence for reminiscence therapy (namely, some positive effects in the areas of q
is_a(reminiscence_therapy,psychological_therapy).
evidence_level(reminiscence_therapy,dementia,limited).
positive_effect(reminiscence_therapy,quality_of_life,some).
positive_effect(reminiscence_therapy,cognition,some).
positive_effect(reminiscence_therapy,communication,some).
positive_effect(reminiscence_therapy,mood,some).
particularly_in(positive_effect_on_cognition,care_home).
particularly_in(positive_effect_on_communication,care_home).
benefit(cognitive_reframing,caregiver,some).
evidence_level(validation_therapy,dementia,unclear).
improves(cognitive_stimulation_program,communication,mild_to_moderate_dementia).
improves(cognitive_stimulation_program,social_interaction,mild_to_moderate_dementia).
positive_effect_in(reminiscence_therapy,quality_of_life,care_home).
% s359: Offering personally tailored activities may help reduce challenging behavior and may improve quality of life.
{ reduces(personally_tailored_activity,challenging_behavior) }.
{ improves(personally_tailored_activity,quality_of_life) }.
% s360: Dementia impairs normal communication and agitated behavior is often used to indicate pain, illness, or overstimulation.
impairs(dementia,normal_communication).
indicates(agitated_behavior,pain) :- not -indicates(agitated_behavior,pain).
indicates(agitated_behavior,illness) :- not -indicates(agitated_behavior,illness).
indicates(agitated_behavior,overstimulation) :- not -indicates(agitated_behavior,overstimulation).
% s361: The strongest evidence for non-pharmacological therapies for the management of changed behaviors in dementia is for using non-pharmacologica
strongest_evidence(non_pharmacological_approach,behavior_management,dementia).
% s362: Low quality evidence suggests that regular (at least five sessions of) music therapy may help care home residents.
evidence_quality(music_therapy,care_home_resident,low).
{ helps(music_therapy,care_home_resident) }.
regular_sessions(music_therapy,at_least,5,sessions).
% s363: Music therapy may reduce depressive symptoms and improve overall behaviors.
{ reduces(music_therapy,depressive_symptoms) }.
{ improves(music_therapy,overall_behavior) }.
% s364: Music therapy may also supply a beneficial effect on emotional well-being and quality of life, as well as reduce anxiety.
{ improves(music_therapy,emotional_well_being) }.
{ improves(music_therapy,quality_of_life) }.
{ reduces(music_therapy,anxiety) }.
% s365: In 2003, The Alzheimer's Society in the UK introduced 'Singing for the Brain', establishing a model for group singing of well-known songs (f
introduced_in_year(singing_for_the_brain,2003).
introduced_by(singing_for_the_brain,alzheimers_society_uk).
is_a(singing_for_the_brain,group_singing_model).
used_by(singing_for_the_brain,dementia_patient).
used_by(singing_for_the_brain,caregiver).
includes(singing_for_the_brain,vocal_exercise).
aimed_at(vocal_exercise,improved_brain_activity).
aimed_at(vocal_exercise,improved_well_being).
% s366: Some London hospitals found that using color, designs, pictures and lights helped people with dementia adjust to being at the hospital.
found_helpful(color_designs_pictures_lights,dementia_adjusting_to_hospital,some_london_hospitals).
% s367: The adjustments using color, designs, pictures and lights to the layout of the dementia wings at the London hospitals helped patients by pre
is_a(layout_adjustment,environmental_change).
location(layout_adjustment,dementia_wing,london_hospital).
uses(layout_adjustment,color).
uses(layout_adjustment,design).
uses(layout_adjustment,picture).
uses(layout_adjustment,light).
helps(layout_adjustment,patient).
prevents(layout_adjustment,confusion).
% s368: Life story work as part of reminiscence therapy, and video biographies have been found to address the needs of clients and their caregivers 
addresses_needs(life_story_work,client).
addresses_needs(life_story_work,caregiver).
part_of(life_story_work,reminiscence_therapy).
addresses_needs(video_biography,client).
addresses_needs(video_biography,caregiver).
offers(life_story_work,legacy_opportunity).
enhances(life_story_work,personhood).
benefits(life_story_work,youth).
% s369: Such interventions can be more beneficial when undertaken at a relatively early stage of dementia.
more_beneficial_at(life_story_work,early_stage_dementia).
more_beneficial_at(video_biography,early_stage_dementia).
% s370: Life story work as part of reminiscence therapy and video biographies may also be problematic in those who have difficulties in processing p
{ problematic(life_story_work,difficulty_processing_past_experiences) }.
{ problematic(video_biography,difficulty_processing_past_experiences) }.
% s371: Animal-assisted therapy particularly with the use of dogs, has been found to be helpful.
helpful(animal_assisted_therapy).
particularly_helpful(dog,animal_assisted_therapy).
% s372: Occupational therapy also addresses psychological and psychosocial needs of patients with dementia through improving daily occupational perf
addresses(occupational_therapy,psychological_need).
addresses(occupational_therapy,psychosocial_need).
achieved_by(occupational_therapy,improved_daily_occupational_performance).
achieved_by(occupational_therapy,improved_caregiver_competence).
% s373: When compensatory intervention strategies are added to the daily routine of patients with dementia, the level of performance is enhanced and
enhances(compensatory_intervention_strategy,performance_level).
reduces(compensatory_intervention_strategy,caregiver_burden).
condition_of(compensatory_intervention_strategy,added_to_daily_routine).
% s374: Person-centered care (different from patient participation), takes into account the individual's needs, preferences, experiences, and values
takes_into_account(person_centered_care,need).
takes_into_account(person_centered_care,preference).
takes_into_account(person_centered_care,experience).
takes_into_account(person_centered_care,value).
works_by(person_centered_care,building_personal_relationship).
-same_as(person_centered_care,patient_participation).
% s375: Person-centered care is especially important as the approach aims to maintain the dignity of people with dementia and sense of identity thro
especially_important(person_centered_care).
aimed_at(person_centered_care,maintaining_dignity).
aimed_at(person_centered_care,maintaining_sense_of_identity).
% s376: Person-centered care interventions could not only reduce agitation, neuropsychiatric symptoms, and depression but also help improve the qual
{ reduces(person_centered_care,agitation) }.
{ reduces(person_centered_care,neuropsychiatric_symptom) }.
{ reduces(person_centered_care,depression) }.
{ improves(person_centered_care,quality_of_life) }.
% s377: Moreover, the potential benefits of a person-centered care approach for dementia care workers have been reported, indicating the effectivene
reported_benefit(person_centered_care,dementia_care_worker).
reduces(person_centered_care,stress).
reduces(person_centered_care,burnout).
reduces(person_centered_care,job_dissatisfaction).
% s378: Person-centered outcome measures (PCOMs) are standardized, validated questionnaires that measure people's opinions of their own health and w
is_a(pcom,standardized_questionnaire).
is_a(pcom,validated_questionnaire).
measures(pcom,opinion,own_health).
measures(pcom,opinion,own_wellbeing).
% s379: PCOMs emphasize person-centered care by focusing on the symptoms and concerns that are most important to people and their families.
emphasizes(pcom,person_centered_care).
focuses_on(pcom,symptom,most_important).
focuses_on(pcom,concern,most_important).
% s380: PCOMs may be self-reported (when the person with dementia completes the questionnaire) or proxy-reported (when the questionnaire is complete
{ type_of(pcom,self_reported) }.
{ type_of(pcom,proxy_reported) }.
completed_by(self_reported_pcom,people_with_dementia).
completed_by(proxy_reported_pcom,person_who_knows_patient).
% s381: Proxy-reported PCOMs are used in more advanced stages of dementia when the person with dementia is no longer able to self report.
used_in(proxy_reported_pcom,advanced_dementia).
used_because(proxy_reported_pcom,unable_to_self_report).
% s382: Used in routine care, PCOMs support systematic assessment and monitoring of an individual's health and wellbeing, enable shared decision-mak
supports(pcom,systematic_assessment).
enables(pcom,shared_decision_making).
enables(pcom,change_in_care_provision).
example_of(improved_communication,change_in_care_provision).
example_of(referral_to_other_services,change_in_care_provision).
improves(pcom,outcomes).
example_of(improved_symptom_management,outcomes).
enables(pcom,evaluation_of_care_provision).
used_in(pcom,routine_care).
supports(pcom,health_monitoring).
supports(pcom,wellbeing_monitoring).
supports(pcom,health_assessment).
supports(pcom,wellbeing_assessment).
% s383: The Integrated Palliative Care Outcome Scale for Dementia (IPOS-Dem) is a comprehensive palliative dementia PCOM, used to measure symptoms a
is_a(ipos_dem,pcom).
is_a(ipos_dem,palliative_dementia_pcom).
comprehensive(ipos_dem).
measures(ipos_dem,symptom).
measures(ipos_dem,concern).
used_for(ipos_dem,dementia_patient).
used_for(ipos_dem,family).
% s384: Adult daycare centers as well as special care units in nursing homes often provide specialized care.
provides(adult_daycare_center,specialized_care) :- not -provides(adult_daycare_center,specialized_care).
provides(special_care_unit,specialized_care) :- not -provides(special_care_unit,specialized_care).
located_in(special_care_unit,nursing_home).
% s385: Adult daycare centers offer supervision, recreation, meals, and limited health care to participants, as well as providing respite for caregi
offers(adult_daycare_center,supervision,participant).
offers(adult_daycare_center,recreation,participant).
offers(adult_daycare_center,meals,participant).
offers(adult_daycare_center,health_care,participant).
extent(health_care,adult_daycare_center,limited).
provides(adult_daycare_center,respite,caregiver).
% s386: In addition, home care can provide one-to-one support and care in the home allowing for more individualized attention that is needed as deme
can_provide(home_care,one_to_one_support,dementia).
{ provides(home_care,one_to_one_support,dementia) }.
allows(home_care,individualized_attention,more).
needed_as(individualized_attention,dementia_progresses).
% s387: Exercise programs may improve the ability of people with dementia to perform daily activities, but the best type of exercise is still unclea
{ improves(exercise_program,daily_activity_ability,dementia) }.
unclear(best_exercise_type,dementia).
% s388: Assistive technologies may be used to improve the quality of life for individuals with dementia, support their independence, and assist care
{ improves(assistive_technology,quality_of_life,dementia) }.
{ supports(assistive_technology,independence,dementia) }.
{ assists(assistive_technology,caregiver,dementia) }.
% s389: These assistive technologies include home automation systems, digital assistive tools, and wearable sensors.
includes(assistive_technology,home_automation_system).
includes(assistive_technology,digital_assistive_tool).
includes(assistive_technology,wearable_sensor).
% s390: Virtual reality is also being explored as a powerful technology to elicit memories and to improve wellbeing in people with dementia.
explored_for(virtual_reality,elicit_memories,dementia).
explored_for(virtual_reality,improve_wellbeing,dementia).
powerful(virtual_reality).
% s391: Technology has the potential to be a valuable intervention for alleviating loneliness and promoting social connections.
potential_intervention(technology,alleviate_loneliness).
potential_intervention(technology,promote_social_connection).
valuable(technology).
% s392: Technology could facilitate activities of daily living, and provide ways to connect people that are geographically distant.
{ facilitates(technology,daily_living_activity) }.
{ connects(technology,geographically_distant_people) }.
% s393: Other types of developed technologies to aid services for people with dementia include telehealth or telemedicine services, using digital co
aids_services(telemedicine,dementia).
uses(telemedicine,digital_communication).
delivers(telemedicine,health_related_service).
delivers(telemedicine,information).
delivered_via(telemedicine,phone_call).
delivered_via(telemedicine,mobile_app).
delivered_via(telemedicine,video_conferencing).
% s394: Telemedicine has given results for cognitive assessment and diagnosis that are similar to in-person visits, and telemedicine has also helped
similar_results(telemedicine,in_person_visit,cognitive_assessment).
similar_results(telemedicine,in_person_visit,diagnosis).
improves(telemedicine,outcome,rehabilitation).
% s395: Telemedicine is often well received by people affected by dementia who can rely on the support of staff and family to navigate the technolog
well_received(telemedicine,dementia) :- not -well_received(telemedicine,dementia).
can_rely_on(dementia,staff_support,navigate_technology).
can_rely_on(dementia,family_support,navigate_technology).
% s396: While telemedicine has potential to widen access to services, those with sensory impairment may be excluded.
potential(telemedicine,widen_access).
{ excluded_from(sensory_impairment,telemedicine) }.
% s397: Digital health interventions can play a role in supporting family caregivers of people with dementia, by offering a source of support from c
{ supports(digital_health_intervention,family_caregiver,dementia) }.
offers(digital_health_intervention,connective_platform_support,family_caregiver).
offers(digital_health_intervention,remote_monitoring,family_caregiver).
accessibility(digital_health_intervention,24,hours,daily).
accessibility(digital_health_intervention,7,days,weekly).
% s398: However, challenges such as the digital divide, privacy concerns and the need for greater personalisation for individual users are recognise
recognised_issue(digital_health_intervention,digital_divide).
recognised_issue(digital_health_intervention,privacy_concern).
recognised_issue(digital_health_intervention,need_for_personalisation).
% s399: Remotely delivered interventions including support, training and information may reduce the burden for the informal caregiver and improve th
{ reduces(remote_intervention,burden,informal_caregiver) }.
{ improves(remote_intervention,depressive_symptoms,informal_caregiver) }.
includes(remote_intervention,support).
includes(remote_intervention,training).
includes(remote_intervention,information).
% s400: In several localities in Japan, digital surveillance may be made available to family members, if a person with dementia is prone to wanderin
{ available_to(digital_surveillance,family_member) } :- prone_to(dementia,wandering).
{ available_to(digital_surveillance,family_member) } :- prone_to(dementia,going_missing).
located_in(digital_surveillance,japan).
has_many(japan,locality,several).
% s401: People living with dementia can have co‑existing mental health problems, but these comorbidities are often underdiagnosed.
{ coexists_with(dementia,mental_health_problem) }.
underdiagnosed(mental_health_problem,dementia) :- not -underdiagnosed(mental_health_problem,dementia).
% s402: Behavioural and psychological symptoms of dementia (BPSD) which can include agitation, aggression, irritability and apathy are very common.
includes(bpsd,agitation).
includes(bpsd,aggression).
includes(bpsd,irritability).
includes(bpsd,apathy).
common(bpsd).
very_common(bpsd,dementia).
% s403: Behavioural and psychological symptoms of dementia (BPSD) can escalate rapidly and lead to crisis situations and a breakdown of care at home
{ escalates_rapidly(bpsd) }.
{ leads_to(bpsd,crisis_situation) }.
{ leads_to(bpsd,care_breakdown) }.
prompts(bpsd,specialist_assessment).
prompts(bpsd,specialist_support).
% s404: It is therefore important for people living with dementia to seek support early for emerging mental health problems as the mental health pro
important(seek_support_early,dementia).
{ worsens(mental_health_problem,without_timely_assessment) }.
important_because(seek_support_early,mental_health_problem_worsens).
% s405: Palliative care, the total care given by a team of health care providers can be helpful to both the individual with dementia and the caregiv
{ helpful(palliative_care,dementia) }.
{ helpful(palliative_care,caregiver) }.
is_a(palliative_care,total_care).
given_by(palliative_care,health_care_team).
% s406: Palliative care aims to improve quality of life, at all stages.
aims_to(palliative_care,improve_quality_of_life).
applies_at(palliative_care,all_stages).
% s407: Palliative care can help people with dementia and their caregivers to understand what to expect, deal with loss of physical and mental abili
{ helps(palliative_care,understand_what_to_expect) }.
{ helps(palliative_care,support_wishes_and_goals) }.
includes(support_wishes_and_goals,surrogate_decision_making).
{ helps(palliative_care,discuss_cpr_wishes) }.
{ helps(palliative_care,discuss_life_support_wishes) }.
{ helps(palliative_care,deal_with_loss) }.
loss_type(deal_with_loss,physical_ability).
loss_type(deal_with_loss,mental_ability).
% s408: Palliative care interventions may lead to improvements in the quality of life, management of symptoms, and comfort in dying, but it is not y
{ improves(palliative_care,quality_of_life) }.
{ improves(palliative_care,symptom_management) }.
{ improves(palliative_care,comfort_in_dying) }.
unknown(best_use,palliative_care).
supports(best_use,advanced_dementia_patient).
supports(best_use,advanced_dementia_family).
% s409: Because there is uncertainty around how and when people with dementia decline, and because most people prefer to allow the person with demen
recommended(palliative_care,before_late_stages).
recommended_because(palliative_care,uncertain_decline).
recommended_because(palliative_care,preference_for_own_decisions).
proportion(people,prefer_own_decisions,most).
decision_maker(prefer_own_decisions,people_with_dementia).
% s410: In the early stages of dementia, palliative care can involve advocacy around establishing goals of care in the future, reassurance of contin
involves(palliative_care,advocacy_for_future_goals,early_stage).
involves(palliative_care,reassurance_of_support,early_stage).
involves(palliative_care,planning_future_care,early_stage).
involves(palliative_care,long_term_relationships,early_stage).
% s411: In later stages, a palliative approach to dementia care may have specific benefit to goals of care and end-of-life conversations, symptom ma
{ benefits(palliative_care,goals_of_care,later_stage) }.
{ benefits(palliative_care,end_of_life_conversations,later_stage) }.
{ benefits(palliative_care,symptom_management,later_stage) }.
{ benefits(palliative_care,prescribing_practices,later_stage) }.
{ benefits(palliative_care,emergency_department_visits,later_stage) }.
% s412: Towards the end of life, without palliative care, people with dementia often present to the emergency department.
presents_to(dementia,emergency_department) :- end_of_life; -receives(dementia,palliative_care); not -presents_to(dementia,emergency_department).
% s413: Community palliative care is associated without the need to present to the emergency department.
associated_with(community_palliative_care,-emergency_department_presentation).
% s414: End-of-life care outcomes at home, such as neuropsychiatric symptoms may be improved by community palliative care.
{ improves(community_palliative_care,neuropsychiatric_symptom) }.
setting(end_of_life_outcomes,home).
% s415: People with advanced dementia may not readily receive specialist palliative care input.
{ -receives(advanced_dementia,specialist_palliative_care) }.
% s416: Reasons why people with advanced dementia may not readily receive specialist palliative care input are varied but may include lack of agreem
{ reason(lack_of_referral_agreement,no_specialist_palliative_care) }.
{ reason(lack_of_care_coordination,no_specialist_palliative_care) }.
{ reason(communication_challenge,no_specialist_palliative_care) }.
{ reason(limited_staff_training,no_specialist_palliative_care) }.
{ reason(dementia_considered_life_limiting,no_specialist_palliative_care) }.
% s417: Dementia is often thought to be a normal ageing process and not recognized as a terminal condition.
thought_to_be(dementia,normal_ageing) :- not -thought_to_be(dementia,normal_ageing).
-recognized_as(dementia,terminal_condition) :- not recognized_as(dementia,terminal_condition).
% s418: Further research is needed to determine the appropriate palliative care interventions for people with dementia and how the interventions can
research_needed(palliative_care_intervention,dementia).
research_needed(intervention_implementation,dementia).
% s419: The number of cases of dementia worldwide in 2021 was estimated at 57 million, with close to 10 million new cases each year.
number_of_cases(dementia,world,2021,57,million).
new_cases_per_year(dementia,close_to,10,million).
% s420: The number of cases of dementia worldwide is estimated to double every 20 years.
doubles_every(dementia_cases,20,years).
% s421: Another estimate gives the number of people worldwide with dementia to reach over 150 million by 2050.
estimate(dementia_cases,2050,above,150,million).
% s422: Over 60% of people with dementia live in low and middle income countries, with women being more impacted.
more_impacted(women,dementia).
proportion_living_in(dementia,lmic,above,60,percent).
is_a(lmic,low_middle_income_country).
% s423: Globally, the fastest increase in serious health-related suffering by 2060 is expected to occur among people with dementia.
fastest_increase(serious_health_suffering,dementia,2060).
% s424: In 2021 there were 1.8 million deaths from dementia making dementia the seventh leading cause of death.
deaths(dementia,2021,18,tenth_million).
leading_cause_of_death(dementia,7).
% s425: This is expected to increase to 4.91 million by 2050.
expected_deaths(dementia,2050,491,hundredth_million).
% s426: In Europe, Finland has the highest mortality rate from dementia in the world.
highest_mortality_rate(finland,dementia,world).
located_in(finland,europe).
% s427: Around 7% of people over the age of 65 have dementia, with rates up to 10%, in places with relatively high life expectancy.
prevalence(dementia,people,age(above,65,years),7,percent,around).
prevalence(dementia,high_life_expectancy_places,up_to,10,percent).
% s428: The prevalence of dementia differs in different world regions; in 2015, there were an estimated 10.4 million cases in Europe; 9.4 million ca
cases(dementia,europe,2015,104,tenth_million).
cases(dementia,americas,2015,94,tenth_million).
cases(dementia,africa,2015,4,million).
cases(dementia,asia,2015,229,tenth_million).
differs_by(prevalence,dementia,world_region).
% s429: Almost half of new dementia cases occur in Asia, followed by Europe (25%), the Americas (18%) and Africa (8%).
almost_half_of_new_cases(dementia,asia).
share_new_cases(dementia,europe,25,percent).
share_new_cases(dementia,americas,18,percent).
share_new_cases(dementia,africa,8,percent).
% s430: The incidence of dementia increases exponentially with age, doubling with every 6.3-year increase in age.
increases_exponentially_with(incidence,dementia,age).
doubles_with(incidence,dementia,age_increase,63,tenth_years).
% s431: The dementia trajectory is varied and the median time from diagnosis to death depends strongly on age at diagnosis, from 6.7 years for peopl
varied(dementia_trajectory).
depends_strongly_on(median_survival,age_at_diagnosis).
median_time_to_death(dementia,age(between,60,69,years),67,tenth_years).
median_time_to_death(dementia,age(at_least,90,years),19,tenth_years).
% s432: Inequalities are observed in the risk of developing dementia, in the timely diagnosis of dementia, in access to dementia care, and in suppor
inequality(dementia,risk).
inequality(dementia,timely_diagnosis).
inequality(dementia,care_access).
inequality(dementia,support).
% s433: There is also less funding available for dementia research, and less support for the carers of people with dementia.
less(funding,dementia_research).
less(support,dementia_carer).
% s434: On a global level, people in low-and middle-income countries have fewer available facilities and services for dementia, and have greater dif
fewer(facilities_and_services,lmic,dementia).
greater_difficulty(access,lmic,high_income_country).
% s435: Low socioeconomic status has a greater risk burden for the development of dementia and is also associated with earlier cognitive decline.
greater_risk_burden(low_socioeconomic_status,dementia).
associated_with(low_socioeconomic_status,earlier_cognitive_decline).
% s436: In the most deprived areas of a country more hospitalisations, and emergency department visits are noted among people with dementia.
more_noted(hospitalisation,dementia,most_deprived_areas).
more_noted(emergency_department_visits,dementia,most_deprived_areas).
% s437: In the most deprived areas of a country, inappropriate medications may be prescribed to people with dementia and there is a higher one year 
{ prescribed(inappropriate_medication,dementia,most_deprived_areas) }.
higher(one_year_mortality_rate,dementia,most_deprived_areas).
% s438: On a national level, people with dementia might have unequal access to care based on where they live.
{ unequal_access(dementia,care,location) }.
% s439: Unequal access to dementia care based on where people live can manifest on a regional level, with people in rural areas facing more difficul
{ manifests_at(unequal_access,regional_level) }.
more_difficulties(rural_areas,urban_areas,dementia_care).
% s440: Inequalities in dementia care can also affect smaller local units as well, for example people living in the same city might receive differen
{ affects(inequality,small_local_units) }.
{ different_care(same_city_residents,postcode) }.
{ less_frequent_care(same_city_residents,street) }.
% s441: A diagnosis of dementia is difficult for the individual and the carers, and post-diagnostic support is often variable, and care options diff
difficult(diagnosis,dementia,individual).
difficult(diagnosis,dementia,caregiver).
variable(post_diagnostic_support) :- not -variable(post_diagnostic_support).
difficult_to_navigate(care_options).
% s442: There is often a perceived disparity in care between dementia and other life-limiting conditions.
perceived_disparity(dementia,other_life_limiting_conditions) :- not -perceived_disparity(dementia,other_life_limiting_conditions).
% s443: Social stigma is commonly perceived by those with dementia, and also by their caregivers.
perceived(social_stigma,dementia) :- not -perceived(social_stigma,dementia).
perceived(social_stigma,caregiver) :- not -perceived(social_stigma,caregiver).
% s444: Significant differences in dementia incidence, risk, and care exist in racial and ethnic minorities.
differences(dementia_incidence,racial_and_ethnic_minorities).
differences(dementia_risk,racial_and_ethnic_minorities).
differences(dementia_care,racial_and_ethnic_minorities).
% s445: Racial and ethnic minority groups are often more affected by dementia risk factors, for example having high blood pressure.
more_affected_by(racial_and_ethnic_minorities,dementia_risk_factor) :- not -more_affected_by(racial_and_ethnic_minorities,dementia_risk_factor).
example(dementia_risk_factor,blood_pressure,high).
% s446: Those coming from a minority background often receive lower quality dementia care, they are less likely to get anti-dementia medications com
quality(dementia_care,minority_background,lower) :- not -quality(dementia_care,minority_background,lower).
less_likely(anti_dementia_medication,minority_background,white_people).
% s447: Furthermore, when they are prescribed medication, they are less likely to adhere to the treatment due to various factors and barriers such a
less_likely(adherence,minority_background,prescribed_medication).
reason(adherence_barrier,interaction_quality_with_providers).
reason(adherence_barrier,distrust_in_doctors).
reason(adherence_barrier,worry_about_autonomy).
reason(adherence_barrier,stigma).
reason(adherence_barrier,different_beliefs).
% s448: Globally, women are much more impacted by dementia than men.
more_impacted_by(women,dementia,men,globally).
% s449: Two in three people with dementia are women.
ratio(dementia_patient,women,2,3).
% s450: Yet, medical data from women are lacking compared to men.
lacking(medical_data,women).
-lacking(medical_data,men).
more_lacking(medical_data,women,men).
% s451: Women are more likely to care for another person with dementia (in the workforce and informally).
caregiving_setting(women,workforce).
caregiving_setting(women,informal_care).
more_likely(women,caregiver,people_with_dementia,men).
% s452: The proportion of women caregivers for people with dementia in low and middle income countries is higher.
higher_proportion(women,caregiver,dementia).
setting(low_income_countries).
setting(middle_income_countries).
higher_proportion_in(women,caregiver,low_income_countries).
higher_proportion_in(women,caregiver,middle_income_countries).
% s453: Gender disparities exist towards the end-of-life in dementia caregiving experiences.
exists(gender_disparity,end_of_life,dementia_caregiving).
% s454: Estimates show that in 2024 there were nearly a million people living with dementia in the UK, with more than 800 000 in England.
estimate(dementia,uk,2024,almost,1,million).
estimate(dementia,england,2024,above,800000,people).
% s455: The number of people living with dementia in the UK is expected to rise to 1.4 million by 2040, with numbers doubling in England.
expected_to_rise(dementia,uk,2040,14,tenth_million).
expected_to_double(dementia,england,2040).
% s456: In 2022 and 2023, dementia was the leading cause of death in England and Wales.
leading_cause_of_death(dementia,england,2022).
leading_cause_of_death(dementia,england,2023).
leading_cause_of_death(dementia,wales,2022).
leading_cause_of_death(dementia,wales,2023).
% s457: Deaths from dementia in the U.S. tripled in the period from 1999-2020, rising from around 150,000 in 1999 to over 450,000 in 2020, and the l
deaths(dementia,united_states,1999,at_least,150000).
deaths(dementia,united_states,2020,above,450000).
tripled(deaths,dementia,united_states,1999,2020).
increased(likelihood_of_dying,dementia,all_demographic_groups).
% s458: In 2024 dementia was the fifth leading cause of death in the U.S.
leading_cause_of_death_rank(dementia,united_states,2024,5).
% s459: The genetic and environmental risk factors for dementia disorders vary by ethnicity.
varies_by(risk_factor,dementia,ethnicity).
risk_factor_type(genetic,dementia).
risk_factor_type(environmental,dementia).
% s460: For instance, Alzheimer's disease among Hispanic/Latino and African American subjects exhibit lower risks associated with gene changes in th
lower_risk(hispanic_latino,alzheimers_disease,apolipoprotein_e_gene,non_hispanic_white).
lower_risk(african_american,alzheimers_disease,apolipoprotein_e_gene,non_hispanic_white).
% s461: In the United States in 2017, over 37% of dementia cases were associated with cardiometabolic conditions, though the risk varies across regi
associated_with(dementia_cases,cardiometabolic_condition,united_states,2017,above,37,percent).
varies_by(risk,region).
% s462: The eight key cardiometabolic contributors to dementia cases were diabetes, heart failure, atrial fibrillation, coronary artery disease, hea
key_contributor(diabetes_mellitus,dementia).
key_contributor(heart_failure,dementia).
key_contributor(atrial_fibrillation,dementia).
key_contributor(coronary_artery_disease,dementia).
key_contributor(heart_attack,dementia).
key_contributor(stroke,dementia).
key_contributor(hypertension,dementia).
key_contributor(high_cholesterol,dementia).
has_count(key_cardiometabolic_contributor,8).
% s463: Among the eight key cardiometabolic contributors (diabetes, heart failure, atrial fibrillation, coronary artery disease, heart attacks, stro
most_significant_contributor(stroke,dementia).
risk_ratio(stroke,dementia,22,tenths).
risk_ratio(heart_failure,dementia,21,tenths).
increased_risk(hypertension,dementia,78,percent).
followed_closely(heart_failure,stroke).
% s464: In contrast, high cholesterol had the weakest correlation with dementia among the eight key contributors, associated with a 27% increased ri
weakest_correlation(high_cholesterol,dementia).
increased_risk(high_cholesterol,dementia,27,percent).
% s465: However, there were also geographic disparities, and individuals living in the U.S. South faced a higher likelihood of dementia related to c
exists(geographic_disparity,dementia).
higher_likelihood(us_south_residents,dementia,cardiovascular_condition).
higher_likelihood(us_south_residents,dementia,diabetes_mellitus).
% s466: In Australia in 2024 there were an estimated 425,000 cases of dementia.
estimate(dementia,australia,2024,425000,cases).
% s467: In 2023 dementia was the leading cause of death for women, and the second leading for men.
leading_cause_of_death_for(dementia,women,2023).
second_leading_cause_of_death_for(dementia,men,2023).
% s468: In 2023 there were 17,400 deaths from dementia which rose to 17,847 in 2024.
deaths(dementia,2023,17400).
deaths(dementia,2024,17847).
rose(deaths,dementia,2023,2024).
% s469: Japan's Basic Act on Dementia to Promote an Inclusive Society took effect on January 1, 2024.
took_effect(basic_act_on_dementia,japan,2024,1,1).
% s470: The Cabinet approved a Basic Plan for the Promotion of Policies on Dementia on December 3, 2024; the plan sets out measures under the Basic 
approved(cabinet,basic_plan,dementia,2024,12,3).
sets_out(basic_plan,measures,basic_act_on_dementia).
has_many(basic_plan,priority_goal,4).
priority_goal_for(basic_plan,first_phase).
% s471: Until the end of the 19th century, dementia was a much broader clinical concept.
broader_concept(dementia,until_end_19th_century).
% s472: Dementia, as a broader clinical concept until the end of the 19th century, included mental illness and any type of psychosocial incapacity, 
included(dementia,mental_illness,until_end_19th_century).
included(dementia,psychosocial_incapacity,until_end_19th_century).
included(dementia,reversible_condition,until_end_19th_century).
% s473: Dementia at this time simply referred to anyone who had lost the ability to reason, and was applied equally to psychosis, organic brain dise
applied_to(dementia,psychosis).
applied_to(dementia,neurosyphilis).
applied_to(dementia,senile_dementia).
is_a(neurosyphilis,organic_brain_disease).
associated_with(senile_dementia,old_age).
referred_to(dementia,lost_reasoning_ability).
applied_equally(dementia,psychosis).
% s474: Dementia has been referred to in medical texts since antiquity.
referred_to_in(dementia,medical_texts,since_antiquity).
% s475: One of the earliest known allusions to dementia is attributed to the 7th-century BC Greek philosopher Pythagoras, who divided the human life
earliest_allusion(dementia,pythagoras).
is_a(pythagoras,greek_philosopher).
lived_in(pythagoras,seventh_century_bc).
divided_into_phases(pythagoras,human_lifespan,5).
described_as(last_two_phases,senium).
defined_as(senium,mental_physical_decay_period).
% s476: In 550 BC, the Athenian statesman and poet Solon argued that the terms of a man's will might be invalidated if he exhibited loss of judgemen
year_bc(solon,550).
is_a(solon,athenian_statesman).
is_a(solon,poet).
argued(solon,will,invalidated_if_judgement_lost).
cause(judgement_loss,advanced_age).
% s477: Chinese medical texts made allusions to dementia as well, and the characters for "dementia" translate literally to "foolish old person".
alluded_to(chinese_medical_texts,dementia).
translates_literally(dementia_characters,foolish_old_person).
% s478: Athenian philosophers Aristotle and Plato discussed the mental decline that can come with old age and predicted that this mental decline aff
discussed(aristotle,mental_decline,old_age).
discussed(plato,mental_decline,old_age).
predicted(aristotle,mental_decline,affects_everyone_old).
predicted(plato,mental_decline,affects_everyone_old).
predicted(aristotle,mental_decline,cannot_be_stopped).
predicted(plato,mental_decline,cannot_be_stopped).
is_a(aristotle,athenian_philosopher).
is_a(plato,athenian_philosopher).
% s479: Plato specifically talked about how the elderly should not be in positions that require responsibility because, "There is not much acumen of
argued(plato,elderly,not_in_responsible_positions).
reason(plato,elderly_lack_acumen).
lacks(elderly,judgement).
lacks(elderly,imagination).
lacks(elderly,reasoning_power).
lacks(elderly,memory).
% s480: Aristotle and Plato see the judgement, imagination, power of reasoning, and memory of the elderly gradually blunted by deterioration, and th
believed(aristotle,elderly_faculties_blunted).
believed(plato,elderly_faculties_blunted).
believed(aristotle,elderly,hardly_fulfill_function).
believed(plato,elderly,hardly_fulfill_function).
% s481: For comparison, the Roman statesman Cicero held a view much more in line with modern-day medical wisdom that loss of mental function was not
held_view(cicero,mental_loss_not_inevitable).
is_a(cicero,roman_statesman).
consistent_with(cicero_views,modern_medical_wisdom).
held_view(cicero,mental_loss,not_inevitable).
can_be_staved_off(mental_loss,mental_activity).
can_be_staved_off(mental_loss,eagerness_to_learn).
% s482: However, Cicero's views on aging, although progressive, were largely ignored in a world that would be dominated for centuries by Aristotle's
largely_ignored(cicero_views,aging).
dominated(aristotle_medical_writings,medicine,centuries).
progressive(cicero_views).
% s483: Physicians during the Roman Empire, such as Galen and Celsus, simply repeated the beliefs of Aristotle while adding few new contributions to
repeated_beliefs(galen,aristotle).
repeated_beliefs(celsus,aristotle).
added_few(galen,contributions).
added_few(celsus,contributions).
% s484: Byzantine physicians sometimes wrote of dementia.
{ wrote_of(byzantine_physicians,dementia) }.
% s485: It is recorded that at least seven Byzantine emperors whose lifespans exceeded 70 years displayed signs of cognitive decline.
recorded(byzantine_emperors,cognitive_decline_signs,at_least,7).
lifespan(byzantine_emperors,above,70,years).
% s486: In Constantinople, special hospitals housed those diagnosed with dementia or insanity, but these hospitals did not apply to the emperors, wh
housed(constantinople_hospitals,dementia_patient).
housed(constantinople_hospitals,insane_patients).
-applied_to(constantinople_hospitals,emperors).
reason(emperors_exempt,above_the_law).
reason(emperors_exempt,health_not_publicly_acknowledged).
% s487: Poets, playwrights, and other writers made frequent allusions to the loss of mental function in old age.
is_a(poet,writer).
is_a(playwright,writer).
alluded_to(writer,mental_function_loss,old_age) :- not -alluded_to(writer,mental_function_loss,old_age).
% s488: William Shakespeare notably mentions the loss of mental function in old age in the plays Hamlet and King Lear.
mentioned_in(shakespeare,hamlet).
mentioned_in(shakespeare,king_lear).
mentions(shakespeare,mental_function_loss,old_age).
% s489: During the 19th century, doctors generally came to believe that elderly dementia was the result of cerebral atherosclerosis, although opinio
fluctuated(opinion,arterial_blockage,small_strokes_cerebral_cortex).
believed(doctors,cerebral_atherosclerosis,cause_of_elderly_dementia) :- not -believed(doctors,cerebral_atherosclerosis,cause_of_elderly_dementia).
century_of_belief(nineteenth_century).
% s490: In 1907, Bavarian psychiatrist Alois Alzheimer was the first to identify and describe the characteristics of progressive dementia in the bra
first_to_describe(alois_alzheimer,progressive_dementia,1907).
age(auguste_deter,51,years).
is_a(alois_alzheimer,bavarian_psychiatrist).
% s491: Auguste Deter had begun to behave uncharacteristically, including accusing her husband of adultery, neglecting household chores, exhibiting 
behaved_uncharacteristically(auguste_deter).
symptom(accusing_husband_of_adultery,auguste_deter).
symptom(neglecting_household_chores,auguste_deter).
symptom(writing_difficulty,auguste_deter).
symptom(conversation_difficulty,auguste_deter).
symptom(insomnia,auguste_deter,heightened).
symptom(loss_of_directional_sense,auguste_deter).
% s492: At one point, Auguste Deter was reported to have "dragged a bed sheet outside, wandered around wildly, and cried for hours at midnight".
reported(auguste_deter,dragged_bed_sheet_outside).
reported(auguste_deter,wandered_wildly).
reported(auguste_deter,cried_for_hours).
reported_time(auguste_deter,cried_for_hours,midnight).
% s493: Alois Alzheimer began treating Auguste Deter when she entered a Frankfurt mental hospital on November 25, 1901.
began_treating(alois_alzheimer,auguste_deter).
entered(auguste_deter,frankfurt_mental_hospital,1901,11,25).
% s494: During her ongoing treatment, Deter and her husband struggled to afford the cost of the medical care, and Alzheimer agreed to continue her t
struggled_to_afford(auguste_deter,medical_care).
struggled_to_afford(deter_husband,medical_care).
agreed_to_continue_treatment(alois_alzheimer,auguste_deter).
exchange_for(treatment,medical_records).
exchange_for(treatment,brain_donation_upon_death).
% s495: Deter died on April 8, 1906, after succumbing to sepsis and pneumonia.
died(auguste_deter,1906,4,8).
cause_of_death(auguste_deter,sepsis).
cause_of_death(auguste_deter,pneumonia).
% s496: Alzheimer conducted the brain biopsy of Deter using the Bielschowsky stain method, which was a new development at the time, and Alzheimer ob
conducted_biopsy(alois_alzheimer,auguste_deter).
used_method(biopsy,bielschowsky_stain).
new_development(bielschowsky_stain).
observed(alois_alzheimer,senile_plaque).
observed(alois_alzheimer,neurofibrillary_tangle).
observed(alois_alzheimer,atherosclerotic_alteration).
% s497: At the time of Alzheimer's brain biopsy of Deter, the consensus among medical doctors had been that senile plaques were generally found in o
consensus(senile_plaque,found_in_older_patients).
new_observation(neurofibrillary_tangle).
% s498: Alzheimer presented his findings at the 37th psychiatry conference of southwestern Germany in Tübingen on April 11, 1906; however, the infor
presented(alois_alzheimer,findings,psychiatry_conference_southwestern_germany,tubingen,1906,4,11).
is_a(psychiatry_conference_southwestern_germany,conference).
poorly_received(findings,peers).
% s499: By 1910, Alois Alzheimer's teacher, Emil Kraepelin, published a book in which he coined the term "Alzheimer's disease" in an attempt to ackn
coined_term(emil_kraepelin,alzheimers_disease,1910).
teacher_of(emil_kraepelin,alois_alzheimer).
used_to(coining,acknowledge_alzheimer_discovery).
% s500: By the 1960s, the link between neurodegenerative diseases and age-related cognitive decline had become more established.
more_established(link,neurodegenerative_disease,age_related_cognitive_decline,1960).
% s501: By the 1970s, the medical community maintained that vascular dementia was rarer than previously thought and Alzheimer's disease caused the v
maintained(medical_community,vascular_dementia_rarer,1970).
maintained(medical_community,alzheimers_disease,main_cause_of_impairment,1970).
proportion(old_age_mental_impairment,caused_by_alzheimers_disease,majority).
% s502: More recently however, dementia is believed to often be a mixture of conditions.
mixture_of_conditions(dementia) :- not -mixture_of_conditions(dementia).
% s503: In 1976, neurologist Robert Katzmann suggested a link between senile dementia and Alzheimer's disease.
suggested_link(robert_katzmann,senile_dementia,alzheimers_disease,1976).
is_a(robert_katzmann,neurologist).
% s504: Katzmann suggested that much of the senile dementia occurring (by definition) after the age of 65, was pathologically identical with Alzheim
defined_as(senile_dementia,dementia_onset_age(above,65,years)).
defined_as(early_alzheimers_disease,onset_age(below,65,years)).
suggested(katzmann,not_treated_differently).
suggested(katzmann,senile_dementia,identical_to,alzheimers_disease).
% s505: Katzmann proposed that Alzheimer's disease, if taken to occur over age 65, is actually common, not rare, and was the fourth- or fifth leadin
-rare(alzheimers_disease).
common(alzheimers_disease).
rarely_reported(alzheimers_disease,death_certificates,1976).
proposed(katzmann,alzheimers_disease,common).
occurs_over_age(alzheimers_disease,age(above,65,years)).
leading_cause_of_death(alzheimers_disease,fourth_or_fifth,1976).
% s506: A helpful finding was that although the incidence of Alzheimer's disease increased with age (from 5–10% of 75-year-olds to as many as 40–50%
incidence(alzheimers_disease,age(between,5,10,percent),75,years).
incidence(alzheimers_disease,age(between,40,50,percent),90,years).
increases_with(incidence,alzheimers_disease,age).
helpful(finding).
-exists(age_threshold,universal_alzheimers_disease).
% s507: This is shown by documented supercentenarians (people living to 110 or more) who experienced no substantial cognitive impairment.
shown_by(no_age_threshold,supercentenarians).
defined_as(supercentenarians,lifespan(at_least,110,years)).
-experienced(supercentenarians,substantial_cognitive_impairment).
% s508: Some evidence suggests that dementia is most likely to develop between ages 80 and 84 and individuals who pass that point without being affe
most_likely_onset(dementia,age(between,80,84,years)).
lower_chance(individuals_past_age_80_84_unaffected,dementia).
{ most_likely_onset(dementia,age(between,80,84,years)) }.
% s509: Women account for a larger percentage of dementia cases than men.
larger_percentage(women,dementia_cases,men).
% s510: Women accounting for a larger percentage of dementia cases than men can be attributed in part to women's longer overall lifespan and greater
attributed_in_part(larger_percentage_women,longer_lifespan).
attributed_in_part(larger_percentage_women,greater_odds,attaining_dementia_age).
% s511: Much like other diseases associated with aging, dementia was comparatively rare before the 20th century, because few people lived past 80.
comparatively_rare(dementia,before_20th_century).
similar_to(dementia,age_associated_diseases).
reason(dementia_rarity,few_people_past_80).
rare_before(dementia,twentieth_century).
% s512: Conversely, syphilitic dementia was widespread in the developed world until syphilitic dementia was largely eradicated by the use of penicil
widespread_in(syphilitic_dementia,developed_world).
eradicated_by(syphilitic_dementia,penicillin,largely).
eradicated_after(syphilitic_dementia,world_war_ii).
eradicated_until(widespread_in(syphilitic_dementia,developed_world),penicillin_use).
% s513: With significant increases in life expectancy thereafter, the number of people over 65 started rapidly climbing.
increase(life_expectancy,significant).
started_climbing(people,age(above,65,years),rapidly).
happened_after(started_climbing(people,age(above,65,years),rapidly),increase(life_expectancy,significant)).
% s514: While elderly persons constituted an average of 3–5% of the population prior to 1945, by 2010 many countries reached 10–14% and in Germany a
population_share(elderly_persons,before_year(1945),between,3,5,percent).
population_share(many_countries,year(2010),between,10,14,percent).
population_share(germany,year(2010),above,20,percent).
population_share(japan,year(2010),above,20,percent).
% s515: Public awareness of Alzheimer's Disease greatly increased in 1994 when former US president Ronald Reagan announced that he had been diagnose
increased_awareness(alzheimers_disease,public,greatly).
identified_in_year(awareness_increase,1994).
announced_diagnosis(ronald_reagan,alzheimers_disease).
is_a(ronald_reagan,former_us_president).
caused_by(awareness_increase,announced_diagnosis).
% s516: In the 21st century, other types of dementia were differentiated from Alzheimer's disease and vascular dementias (the most common types).
differentiated_from(other_dementia_types,alzheimers_disease).
differentiated_from(other_dementia_types,vascular_dementia).
time_period(differentiation,twenty_first_century).
most_common_type(alzheimers_disease,dementia).
most_common_type(vascular_dementia,dementia).
% s517: The differentiation of other types of dementia from Alzheimer's disease and vascular dementias is on the basis of pathological examination o
differentiation_basis(other_dementia_types,symptomatology).
differentiation_basis(other_dementia_types,brain_metabolic_activity_patterns).
observed_by(brain_metabolic_activity_patterns,nuclear_medical_imaging).
is_a(spect,nuclear_medical_imaging).
is_a(pet_scan,nuclear_medical_imaging).
differentiation_basis(other_dementia_types,pathological_examination).
examined_tissue(pathological_examination,brain).
% s518: The various forms of dementia have differing prognoses and differing epidemiologic risk factors.
differing(dementia_forms,prognosis).
differing(dementia_forms,epidemiologic_risk_factor).
% s519: Dementia derives from demens meaning out of mind.
derives_from(dementia,demens).
meaning(demens,out_of_mind).
% s520: In the elderly dementia was once called senile dementia or senility which are now outdated terms.
formerly_called(dementia,senile_dementia).
formerly_called(dementia,senility).
outdated_term(senile_dementia).
outdated_term(senility).
applies_to(senile_dementia,elderly).
% s521: Dementia in the elderly was viewed as a normal and somewhat inevitable aspect of aging.
viewed_as(dementia,normal_aspect_of_aging,elderly).
formerly(viewed_as(dementia,normal_aspect_of_aging,elderly)).
viewed_as(dementia,inevitable_aspect_of_aging,elderly).
degree(inevitable_aspect_of_aging,somewhat).
% s522: By 1913–20 the term dementia praecox was introduced to suggest the development of senile-type dementia at a younger age.
introduced_in_period(dementia_praecox,between,1913,1920,year).
introduced_to_suggest(dementia_praecox,senile_dementia).
suggests_onset_age(dementia_praecox,younger).
% s523: Eventually the two terms senile dementia and dementia praecox fused, so that until 1952 physicians used the terms dementia praecox (precocio
fused(senile_dementia,dementia_praecox,eventually).
used_interchangeably(dementia_praecox,schizophrenia,until,1952).
synonym(dementia_praecox,precocious_dementia).
users(used_interchangeably,physicians).
% s524: Since 1952, science has determined that dementia and schizophrenia are two different disorders, though dementia and schizophrenia share some
different_disorders(dementia,schizophrenia).
determined_since_year(different_disorders,1952).
shares_similarities(dementia,schizophrenia).
% s525: The term precocious dementia for a mental illness suggested that a type of mental illness like schizophrenia (including paranoia and decreas
includes(schizophrenia,paranoia).
includes(schizophrenia,decreased_cognitive_capacity).
expected_in(schizophrenia,all_persons,greater_age).
see_also(dementia_praecox,paraphrenia).
suggested_by(dementia_praecox,schizophrenia_expected_with_age).
arrives(schizophrenia,all_persons,normally).
% s526: After about 1920, the beginning use of dementia for what is now understood as schizophrenia and senile dementia helped limit the word dement
helped_limit_meaning(dementia,permanent_irreversible_mental_deterioration).
use_beginning_after_year(dementia_for_schizophrenia,1920).
use_beginning_after_year(dementia_for_senile_dementia,1920).
% s527: The beginning use of dementia for what is now understood as schizophrenia and senile dementia began the change to the later use of the term 
connection_seen(schizophrenia,dementia).
correlation(schizophrenia,dementia,positive).
observed_by(correlation,researchers).
began_change(dementia_for_schizophrenia,later_use_of_dementia).
began_change(dementia_for_senile_dementia,later_use_of_dementia).
% s528: The view that dementia must always be the result of a particular disease process led for a time to the proposed diagnosis of "senile dementi
proposed_diagnosis(senile_dementia_alzheimers_type,persons,age(above,65,years)).
proposed_diagnosis(alzheimers_disease,persons,age(below,65,years)).
duration_of_view(proposed_diagnosis,for_a_time).
viewed(dementia,result_of_disease_process).
degree(view_of_dementia,always).
has_same_pathology(persons,age(below,65,years),persons,age(above,65,years)).
% s529: Eventually, however, it was agreed that the age limit was artificial, and that Alzheimer's disease was the appropriate term for persons with
agreed(age_limit,artificial).
appropriate_term(alzheimers_disease,persons_with_alzheimers_pathology,regardless_of_age).
% s530: After 1952, mental illnesses including schizophrenia were removed from the category of organic brain syndromes, and thus (by definition) rem
removed_from(schizophrenia,organic_brain_syndrome).
removed_from(mental_illness,organic_brain_syndrome).
removed_from_causes_of(mental_illness,dementia).
after_year(organic_brain_syndrome_removal,1952).
% s531: At the same time, however, the traditional cause of senile dementia – "hardening of the arteries" – now returned as a set of dementias of va
returned_as(hardening_of_arteries,vascular_dementia).
traditional_cause_of(hardening_of_arteries,senile_dementia).
cause_of(small_strokes,vascular_dementia).
% s532: The dementias of vascular cause (small strokes) were now termed multi-infarct dementias or vascular dementias.
termed(vascular_dementia,multi_infarct_dementia).
termed(vascular_dementia,vascular_dementias).
% s533: The societal cost of dementia is high, especially for caregivers.
societal_cost(dementia,high).
societal_cost_especially(dementia,caregiver).
% s534: Research conducted in the UK shows that almost two out of three carers of people with dementia feel lonely.
located_in(uk_study,uk).
ratio(carers_of_dementia,feel_lonely,2,3).
almost(ratio(carers_of_dementia,feel_lonely,2,3)).
% s535: Most of the carers of people with dementia in the UK study were family members or friends.
proportion(uk_study_carers,family_members_or_friends,most).
% s536: Informal carers of people with dementia are at higher risk of developing psychological and physical conditions.
higher_risk(informal_carers_of_dementia,psychological_conditions).
higher_risk(informal_carers_of_dementia,physical_conditions).
% s537: Among people aged 60 years and over, dementia was ranked in 2010 as the 9th most burdensome condition.
burden_rank(dementia,9,people_aged,at_least,60,years).
identified_in_year(burden_rank,2010).
% s538: The World Health Organization's (WHO) global action plan on the public health response to dementia (2017–2025) set a target for 75% of WHO M
number_of(who_member_states,194).
target_year(who_global_action_plan,2025).
period(who_global_action_plan,between,2017,2025,year).
set_target(who_global_action_plan,who_member_states,75,percent).
target_content(who_global_action_plan,dementia_policy_or_plan).
% s539: The policies or plans for dementia recognize that people can live well with dementia for years, as long as the right support and timely acce
condition_for(right_support,live_well_with_dementia).
condition_for(timely_diagnosis_access,live_well_with_dementia).
recognizes(dementia_policies,live_well_with_dementia).
duration(live_well_with_dementia,years).
% s540: However, in 2025, only 23% of WHO Member States (45 countries) have a national policy for dementia.
member_states_with_policy(who,23,percent).
number_of(member_states_with_policy,45).
identified_in_year(member_states_with_policy,2025).
% s541: The financial costs of care in people with dementia are high and increase over the stages reached.
financial_cost(care_of_dementia,high).
increases_with(financial_cost,stage_reached).
% s542: Nursing home care, and informal care costs are among the highest cost components of the financial costs of care in people with dementia.
highest_cost_component(nursing_home_care,dementia_care).
highest_cost_component(informal_care,dementia_care).
% s543: The estimated costs of dementia care in low- and middle-income countries are lower than those in high-income countries with 42% met by direc
cost_share(direct_care,low_middle_income,42,percent).
cost_share(informal_care,low_middle_income,58,percent).
lower_than(dementia_care_cost,low_middle_income,high_income).
% s544: These estimates of the costs of care in low- and middle-income countries are likely an under-representation, as there have been limited rese
limited_research(low_middle_income).
limited_research_particularly(low_income_countries).
caused_by(under_representation,limited_research).
under_representation(care_cost_estimates) :- not -under_representation(care_cost_estimates).
applies_to(care_cost_estimates,low_middle_income).
% s545: The global cost of dementia was around US$1.3 trillion in 2021.
global_cost(dementia,13,tenth_trillion_usd).
identified_in_year(global_cost,2021).
approximate(global_cost).
% s546: In the USA total costs of dementia in 2025 was around US$384 billion not including the estimated US$413 billion in informal care costs.
total_cost(dementia,united_states,384,billion_usd).
identified_in_year(total_cost_usa,2025).
informal_care_cost(dementia,united_states,413,billion_usd).
excluded_from(informal_care_cost,total_cost).
% s547: The lifetime cost of dementia care in 2024 was estimated at US$405,262.
lifetime_cost(dementia_care,405262,usd).
identified_in_year(lifetime_cost,2024).
estimated(lifetime_cost).
% s548: In 2024 the annual cost per person with dementia in the United Kingdom ranged from £28,700 at the mild stage rising to £80,500 at the modera
annual_cost_per_person(dementia,united_kingdom,mild,28700,gbp).
annual_cost_per_person(dementia,united_kingdom,moderate,80500,gbp).
identified_in_year(annual_cost_per_person,2024).
% s549: For the total population the annual estimated cost of dementia in the United Kingdom in 2024 was £42.5 billion which is expected to reach £9
annual_cost(dementia,united_kingdom,425,tenth_billion_gbp).
identified_in_year(annual_cost_uk,2024).
expected_cost(dementia,united_kingdom,903,tenth_billion_gbp).
expected_in_year(expected_cost,2040).
% s550: More than 60% of these dementia costs in the United Kingdom are paid by people with dementia and their family caregivers.
paid_by(dementia_costs_uk,people_with_dementia,above,60,percent).
paid_by(dementia_costs_uk,family_caregiver,above,60,percent).
% s551: People with dementia spend an average of £100,000 on their own care over their lifetime.
lifetime_spending(people_with_dementia,own_care,100000,gbp).
average(lifetime_spending).
% s552: A worldwide study in 2019 showed that about 66% of the general public believe that dementia is a normal part of aging, and not a disorder, a
about(belief_general_public).
identified_in_year(worldwide_study,2019).
belief(general_public,dementia_normal_aging,66,percent).
belief(healthcare_professionals,dementia_normal_aging,62,percent).
% s553: A follow-up study in 2024 showed that the figure for believing dementia is a normal part of aging had increased to 80% in the general public
identified_in_year(follow_up_study,2024).
belief(general_public,dementia_normal_aging,80,percent).
belief(healthcare_worker,dementia_normal_aging,65,percent).
increased(belief,dementia_normal_aging).
% s554: In 2022, only 42% of surveyed public in England knew that dementia is a terminal condition, and over 90% were unaware that dementia was the 
knew(public_england,dementia_terminal_condition,42,percent).
identified_in_year(england_survey,2022).
unaware(public_england,dementia_leading_death_cause,above,90,percent).
% s555: There is also persistent stigma about dementia, which can be a barrier for people seeking help for dementia and accessing care.
persistent(stigma_about_dementia).
{ barrier(stigma_about_dementia,seeking_help) }.
{ barrier(stigma_about_dementia,accessing_care) }.
% s556: In 2024 88% of people living with dementia reported experiencing discrimination, an increase of 5% from 2019.
reported_discrimination(people_with_dementia,88,percent).
identified_in_year(reported_discrimination,2024).
increase_since(reported_discrimination,2019,5,percent).
% s557: Over 64% of the general public believe people with dementia are impulsive and unpredictable.
belief(general_public,dementia_impulsive_unpredictable,above,64,percent).
% s558: Many celebrities have used their platforms to champion awareness for Alzheimer's disease including actor Samuel L. Jackson, and editor-in-ch
champion_awareness(samuel_l_jackson,alzheimers_disease).
champion_awareness(nina_garcia,alzheimers_disease).
is_a(samuel_l_jackson,actor).
has_many(celebrity,platform_use,many).
used_for(platform_use,alzheimers_awareness).
is_a(nina_garcia,editor_in_chief).
editor_in_chief_of(nina_garcia,elle_magazine).
% s559: The former First Lady of California Maria Shriver is also an Alzheimer's champion.
champion_awareness(maria_shriver,alzheimers_disease).
is_a(maria_shriver,former_first_lady).
first_lady_of(maria_shriver,california).
% s560: Additional dementia awareness has been raised through the diagnoses of high-profile persons, including actors Bruce Willis, diagnosed with f
raised_awareness_through_diagnosis(dementia,high_profile_persons).
diagnosed_with(bruce_willis,frontotemporal_dementia).
diagnosed_with(robin_williams,dementia_with_lewy_bodies).
diagnosed_with(rita_hayworth,dementia).
diagnosed_with(rosa_parks,dementia).
diagnosed_with(ronald_reagan,alzheimers_disease).
diagnosed_with(wendy_williams,frontotemporal_dementia).
diagnosed_with(tony_bennett,alzheimers_disease).
diagnosed_with(maureen_mcgovern,alzheimers_disease).
is_a(bruce_willis,actor).
is_a(robin_williams,actor).
is_a(rita_hayworth,actress).
is_a(rosa_parks,activist).
is_a(wendy_williams,tv_host).
is_a(tony_bennett,musician).
is_a(maureen_mcgovern,musician).
% s561: In 2015, Atlantic Philanthropies announced a $177 million gift aimed at understanding and reducing dementia.
announced_gift(atlantic_philanthropies,177,million_usd).
identified_in_year(gift_announcement,2015).
aimed_at(gift,understanding_dementia).
aimed_at(gift,reducing_dementia).
% s562: The recipient of Atlantic Philanthropies' 2015 $177 million gift was the Global Brain Health Institute, a program co-led by the University o
recipient_of(global_brain_health_institute,atlantic_philanthropies_gift).
is_a(global_brain_health_institute,program).
co_led_by(global_brain_health_institute,trinity_college_dublin).
co_led_by(global_brain_health_institute,ucsf).
% s563: In October 2020, the Caretaker's (James Leyland Kirby) last music release, Everywhere at the End of Time, was popularized by TikTok users fo
same_person(the_caretaker,james_leyland_kirby).
identified_in_month(popularization,october,2020).
popularized_by(everywhere_end_of_time,tiktok_users).
last_release_of(everywhere_end_of_time,the_caretaker).
depicts(everywhere_end_of_time,dementia_stages).
% s564: James Leyland Kirby said that the use of the recordings of Everywhere at the End of Time could cause empathy among a younger public.
{ causes(use_of_recordings,empathy_among_younger_public) }.
said_by(james_leyland_kirby,recordings_cause_empathy).
% s565: On November 2, 2020, Scottish billionaire Tom Hunter donated £1 million, split between Alzheimer's society, and Music for dementia.
donated(tom_hunter,1,million_gbp).
split_between(donation,alzheimers_society).
split_between(donation,music_for_dementia).
identified_on_date(donation,2,november,2020).
is_a(tom_hunter,scottish_billionaire).
% s566: Tom Hunter's donation was prompted after watching a former music teacher with dementia, Paul Harvey, playing one of his own compositions on 
prompted_by(donation,watching_paul_harvey_video).
is_a(paul_harvey,former_music_teacher).
has_condition(paul_harvey,dementia).
playing(paul_harvey,own_composition,piano).
% s567: Efforts to facilitate research into people living with dementia include the development of the Dementia Enquirers Gold Standards for Co-Rese
facilitates_research(dementia_enquirers_standards,people_with_dementia).
standard_for(dementia_enquirers_standards,co_research).
facilitates_research(dementia_enquirers_ethical_standards,people_with_dementia).
standard_for(dementia_enquirers_ethical_standards,ethical_research).
% s568: Evidence-informed guidelines to involve people with impaired mental capacity nearing the end of life in research have also been published.
published(evidence_informed_guidelines,research_involvement).
applies_to(research_involvement,impaired_capacity_people).
stage(impaired_capacity_people,end_of_life).
% s569: And there are dedicated networks such as the UK-based EMPOWER Dementia Network+, which uses a co-productive approach to engage and include p
is_a(empower_dementia_network_plus,dedicated_network).
based_in(empower_dementia_network_plus,uk).
uses(empower_dementia_network_plus,co_productive_approach).
used_to(co_productive_approach,engage_under_represented_communities).
used_to(co_productive_approach,tackle_care_inequalities).
used_to(co_productive_approach,tackle_research_inequalities).
about(care_inequalities,dementia).
about(research_inequalities,dementia).
% s570: A 2026 Dementia Care and Caregiving Research Summit, hosted by the National Institute of Aging will review progress made in dementia researc
identified_in_year(research_summit,2026).
will_review(research_summit,progress_in_dementia_research).
will_identify(research_summit,unmet_research_needs).
will_highlight(research_summit,promising_innovative_research).
hosted_by(research_summit,national_institute_aging).
% s571: Artificial intelligence, and machine learning algorithms have the potential to improve early diagnosis and treatment planning for dementia.
{ improves(artificial_intelligence,early_diagnosis,dementia) }.
{ improves(machine_learning_algorithms,early_diagnosis,dementia) }.
{ improves(artificial_intelligence,treatment_planning,dementia) }.
{ improves(machine_learning_algorithms,treatment_planning,dementia) }.
% s572: Kynurenine is a metabolite of tryptophan that regulates microbiome signaling, immune cell response, and neuronal excitation.
is_a(kynurenine,metabolite_of_tryptophan).
regulates(kynurenine,microbiome_signaling).
regulates(kynurenine,immune_cell_response).
regulates(kynurenine,neuronal_excitation).
% s573: A disruption in the kynurenine pathway may be associated with the neuropsychiatric symptoms and cognitive prognosis in mild AD dementia; low
{ associated_with(kynurenine_pathway_disruption,neuropsychiatric_symptom,mild_ad_dementia) }.
{ associated_with(kynurenine_pathway_disruption,cognitive_prognosis,mild_ad_dementia) }.
level(kynurenines,alzheimers_disease,lower).
% s574: But more research is called for on the kynurenine pathway's association with mild AD dementia.
more_research_needed(kynurenine_pathway,mild_ad_dementia_association).
