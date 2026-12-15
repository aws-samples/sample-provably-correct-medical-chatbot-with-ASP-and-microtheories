% s0: A stroke, also referred to as a cerebrovascular accident, is a medical condition in which blood flow to a part of the brain is reduced or bl
is_a(stroke,medical_condition).
also_called(stroke,cerebrovascular_accident).
reduced(blood_flow,brain_part) :- stroke_occurs(stroke).
blocked(blood_flow,brain_part) :- stroke_occurs(stroke).
causes(stroke,cell_death).
% s1: There are two main types of stroke: ischemic, due to lack of blood flow, and hemorrhagic, due to bleeding.
has_type(stroke,ischemic_stroke).
has_type(stroke,hemorrhagic_stroke).
main_type(stroke,ischemic_stroke).
main_type(stroke,hemorrhagic_stroke).
due_to(ischemic_stroke,blood_supply_loss).
due_to(hemorrhagic_stroke,bleeding).
% s2: Both ischemic stroke and hemorrhagic stroke cause parts of the brain to stop functioning properly.
causes(ischemic_stroke,brain_part_stops_functioning).
causes(hemorrhagic_stroke,brain_part_stops_functioning).
% s3: Signs and symptoms of a stroke may include facial drooping, inability to walk, move, or feel on one side of the body; problems understanding
{ symptom(facial_droop,stroke) }.
{ symptom(problems_understanding,stroke) }.
{ symptom(problems_speaking,stroke) }.
{ symptom(dizziness,stroke) }.
{ symptom(vision_loss_one_side,stroke) }.
{ symptom(inability_to_walk,stroke) }.
{ symptom(inability_to_move,stroke) }.
{ symptom(inability_to_feel,stroke) }.
affected_side(inability_to_walk,one_side).
affected_side(inability_to_move,one_side).
affected_side(inability_to_feel,one_side).
% s4: Signs and symptoms of a stroke often appear soon after the stroke has occurred.
appears_soon_after(symptom,stroke) :- not -appears_soon_after(symptom,stroke).
% s5: If stroke symptoms last less than 24 hours, the stroke is a transient ischemic attack (TIA), also called a mini-stroke.
also_called(transient_ischemic_attack,tia).
also_called(transient_ischemic_attack,mini_stroke).
defined_as(transient_ischemic_attack,symptom_duration(below,24,hours)).
is_a(transient_ischemic_attack,stroke).
% s6: A hemorrhagic stroke may also be associated with a severe headache.
{ associated_with(hemorrhagic_stroke,severe_headache) }.
% s7: The symptoms of a stroke can be permanent.
{ permanent(symptom,stroke) }.
% s8: Long-term complications of stroke may include pneumonia and loss of bladder control.
{ long_term_complication(pneumonia,stroke) }.
{ long_term_complication(loss_of_bladder_control,stroke) }.
% s9: The biggest risk factor for a stroke is high blood pressure.
risk_factor(high_blood_pressure,stroke).
biggest_risk_factor(high_blood_pressure,stroke).
% s10: Other risk factors for stroke include high cholesterol, smoking, obesity, diabetes, a previous TIA, atrial fibrillation, and air pollution.
risk_factor(high_cholesterol,stroke).
risk_factor(smoking,stroke).
risk_factor(obesity,stroke).
risk_factor(diabetes_mellitus,stroke).
risk_factor(transient_ischemic_attack,stroke).
risk_factor(atrial_fibrillation,stroke).
risk_factor(air_pollution,stroke).
% s11: An ischemic stroke is typically caused by blockage of a blood vessel, though there are also less common causes.
due_to(ischemic_stroke,blood_vessel_blockage) :- not -due_to(ischemic_stroke,blood_vessel_blockage).
has_less_common_cause(ischemic_stroke).
% s12: A hemorrhagic stroke is caused by either bleeding directly into the brain or into the space between the brain's membranes.
due_to(hemorrhagic_stroke,bleeding_into_brain).
due_to(hemorrhagic_stroke,bleeding_between_brain_membranes).
% s13: Bleeding that causes a hemorrhagic stroke may occur due to a ruptured brain aneurysm.
{ due_to(bleeding,ruptured_brain_aneurysm) }.
causes(bleeding,hemorrhagic_stroke).
% s14: Diagnosis of stroke is typically based on a physical exam and supported by medical imaging such as a CT scan or MRI scan.
diagnosed_by(stroke,physical_examination) :- not -diagnosed_by(stroke,physical_examination).
supported_by(diagnosis,medical_imaging).
example_of(ct_scan,medical_imaging).
example_of(mri_scan,medical_imaging).
% s15: A CT scan can rule out bleeding, but may not necessarily rule out ischemia, which early on typically does not show up on a CT scan.
can_rule_out(ct_scan,bleeding).
{ -can_rule_out(ct_scan,ischemia) }.
-shows_up_on(early_ischemia,ct_scan) :- not shows_up_on(early_ischemia,ct_scan).
% s16: Low blood sugar may cause symptoms similar to those of stroke.
{ causes(low_blood_sugar,symptoms_similar_to_stroke) }.
% s17: Stroke prevention includes decreasing risk factors, surgery to open up the arteries to the brain in those with problematic carotid narrowing
prevention(stroke,decreasing_risk_factors).
prevention(stroke,carotid_surgery).
prevention(stroke,anticoagulant).
used_when(carotid_surgery,problematic_carotid_narrowing).
used_when(anticoagulant,atrial_fibrillation).
% s18: Aspirin or statins may be recommended by physicians for stroke prevention.
{ recommended_for(aspirin,stroke_prevention) }.
{ recommended_for(statin,stroke_prevention) }.
% s19: A stroke is a medical emergency.
is_a(stroke,emergency).
% s20: Ischemic strokes, if detected within three to four and a half hours, may be treatable with medication that can break down the clot, while he
sometimes_benefits_from(hemorrhagic_stroke,surgery).
{ benefits_from(hemorrhagic_stroke,surgery) }.
{ treatable_by(ischemic_stroke,clot_breaking_drug) }.
treatable_when(ischemic_stroke,clot_breaking_drug,detected_within(between,3,45,tenth_hours)).
% s21: Treatment to attempt recovery of lost function is called stroke rehabilitation, and ideally takes place in a stroke unit; however, these are
called(recovery_treatment,stroke_rehabilitation).
ideally_takes_place_in(stroke_rehabilitation,stroke_unit).
-available(stroke_unit,much_of_world).
% s22: In 2023, 13.2 million strokes were recorded worldwide, of which 3.2 million were fatal ischemic strokes and 3.5 million were fatal hemorrhag
recorded_cases(stroke,worldwide,132,tenth_million,2023).
fatal_cases(ischemic_stroke,worldwide,32,tenth_million,2023).
fatal_cases(hemorrhagic_stroke,worldwide,35,tenth_million,2023).
% s23: Strokes were the second biggest cause of death worldwide, after ischemic heart diseases, but some 105 million people remained alive after su
cause_of_death_rank(stroke,2,worldwide).
ranked_after(stroke,ischemic_heart_disease).
survivors(stroke,worldwide,105,million).
% s24: Overall, two-thirds of cases of stroke occurred in those over 65 years old.
ratio(stroke,age(above,65,years),2,3).
% s26: An ischemic stroke is caused by interruption of the blood supply to the brain, while a hemorrhagic stroke results from the rupture of a bloo
due_to(ischemic_stroke,interrupted_blood_supply).
due_to(hemorrhagic_stroke,blood_vessel_rupture).
due_to(hemorrhagic_stroke,abnormal_vascular_structure).
% s27: About 87% of strokes are ischemic, with the rest being hemorrhagic.
share(ischemic_stroke,stroke,87,percent).
share(hemorrhagic_stroke,stroke,13,percent).
% s28: Bleeding can develop inside areas of ischemia, a condition known as "hemorrhagic transformation".
{ develops_in(bleeding,ischemia) }.
called(bleeding_in_ischemia,hemorrhagic_transformation).
% s29: It is unknown how many cases of hemorrhagic stroke actually start as an ischemic stroke.
unknown(proportion,hemorrhagic_stroke,starts_as,ischemic_stroke).
% s30: In the 1970s, the World Health Organization defined a "stroke" as a "neurological deficit of cerebrovascular cause that persists beyond 24 h
defined_by_in_year(who,stroke,1970).
defined_as(stroke,neurological_deficit_cerebrovascular_cause,persists_beyond(24,hours)).
defined_as(stroke,neurological_deficit_cerebrovascular_cause,interrupted_by_death(within,24,hours)).
old_word(stroke,centuries).
% s31: The World Health Organization's 1970s definition of "stroke" was supposed to reflect the reversibility of tissue damage and was devised for 
intended_to_reflect(who_definition,reversibility_of_tissue_damage).
time_frame_chosen(who_definition,24,hours,arbitrarily).
% s32: The 24-hour limit divides a stroke from a transient ischemic attack, which is a related syndrome of stroke symptoms that resolve completely 
divides(time_limit(24,hours),stroke,transient_ischemic_attack).
is_a(transient_ischemic_attack,related_syndrome).
resolves_completely(transient_ischemic_attack,within,24,hours).
% s33: With the availability of treatments that can reduce the severity of a stroke when given early, many now prefer alternative terminology, such
available(early_treatment,reduce_severity).
prefer_term(many,brain_attack).
prefer_term(many,acute_ischemic_cerebrovascular_syndrome).
modeled_after(brain_attack,heart_attack).
modeled_after(acute_ischemic_cerebrovascular_syndrome,acute_coronary_syndrome).
used_to_reflect(alternative_terminology,urgency_of_symptoms).
used_to_reflect(alternative_terminology,need_to_act_swiftly).
% s34: During an ischemic stroke, blood supply to part of the brain is decreased, leading to dysfunction of the brain tissue in that area.
decreased(blood_supply,brain_part) :- stroke_occurs(ischemic_stroke).
leads_to(decreased_blood_supply,brain_tissue_dysfunction).
% s35: There are four reasons why decreased blood supply to part of the brain during an ischemic stroke might happen:
has_many(decreased_blood_supply,reason,4).
% s36: A stroke without an obvious explanation is termed a cryptogenic stroke (idiopathic);
is_a(cryptogenic_stroke,stroke).
also_called(cryptogenic_stroke,idiopathic_stroke).
lacks(cryptogenic_stroke,obvious_explanation).
% s37: cryptogenic stroke constitutes 30–40% of all cases of ischemic stroke.
share(cryptogenic_stroke,ischemic_stroke,between,30,40,percent).
% s38: There are classification systems for acute ischemic stroke.
exists(classification_system,acute_ischemic_stroke).
% s39: The Oxford Community Stroke Project classification (OCSP, also known as the Bamford or Oxford classification) relies primarily on the initia
also_called(ocsp,bamford_classification).
also_called(ocsp,oxford_classification).
relies_on(ocsp,initial_symptoms,primarily).
% s40: based on the extent of the symptoms, the stroke episode is classified as a total anterior circulation infarct (TACI), partial anterior circu
classified_as(ischemic_stroke,tacI) :- extent_symptoms(total_anterior).
class_of(tacI,ocsp).
class_of(paci,ocsp).
class_of(laci,ocsp).
class_of(poci,ocsp).
based_on(ocsp,symptom_extent).
% s41: These four entities (TACI, PACI, LACI and POCI) predict the extent of the stroke, the area of the brain that is affected, the underlying cau
predicts(ocsp_class,stroke_extent).
predicts(ocsp_class,affected_brain_area).
predicts(ocsp_class,underlying_cause).
predicts(ocsp_class,prognosis).
% s42: The TOAST (Trial of Org 10172 in Acute Stroke Treatment) classification is based on clinical symptoms as well as results of further investig
based_on(toast,clinical_symptoms).
based_on(toast,further_investigations).
% s43: on the basis of clinical symptoms and results of further investigations, a stroke is classified by the TOAST classification as being due to
classifies_by(toast,stroke,cause).
% s44: (1) thrombosis or embolism due to atherosclerosis of a large artery,
cause(stroke,large_artery_atherosclerosis).
cause_type(large_artery_atherosclerosis,thrombosis).
cause_type(large_artery_atherosclerosis,embolism).
% s45: (2) an embolism originating in the heart,
toast_cause(cardioembolism).
% s46: (3) complete blockage of a small blood vessel,
toast_cause(small_vessel_blockage).
% s47: (4) other determined cause,
toast_cause(other_determined_cause).
% s48: (5) undetermined cause (two possible causes, no cause identified, or incomplete investigation).
toast_cause(undetermined_cause).
includes(undetermined_cause,two_possible_causes).
includes(undetermined_cause,no_cause_identified).
includes(undetermined_cause,incomplete_investigation).
% s49: Users of stimulants such as cocaine and methamphetamine are at a high risk for an ischemic stroke.
high_risk(stimulant_user,ischemic_stroke).
example_of(cocaine,stimulant).
example_of(methamphetamine,stimulant).
% s50: There are two main types of hemorrhagic stroke:
main_type_count(hemorrhagic_stroke,2).
% s51: The above two main types of hemorrhagic stroke are also two different forms of intracranial hemorrhage, which is the accumulation of blood a
is_a(hemorrhagic_stroke,intracranial_hemorrhage).
-is_a(epidural_hematoma,hemorrhagic_stroke).
-is_a(subdural_hematoma,hemorrhagic_stroke).
is_a(epidural_hematoma,intracranial_hemorrhage).
is_a(subdural_hematoma,intracranial_hemorrhage).
is_a(dura_mater,meninges_outer_layer).
location(subdural_hematoma,subdural_space).
defined_as(intracranial_hemorrhage,blood_accumulation).
location(blood_accumulation,cranial_vault).
location(epidural_hematoma,skull_dura_mater_gap).
bleeding_between(epidural_hematoma,skull,dura_mater).
% s52: A hemorrhagic stroke may occur on the background of alterations to the blood vessels in the brain, such as cerebral amyloid angiopathy, cere
{ background_of(hemorrhagic_stroke,amyloid_angiopathy) }.
{ background_of(hemorrhagic_stroke,arteriovenous_malformation) }.
{ background_of(hemorrhagic_stroke,intracranial_aneurysm) }.
{ causes(vessel_alteration,intraparenchymal_hemorrhage) }.
{ causes(vessel_alteration,subarachnoid_hemorrhage) }.
% s53: In addition to neurological impairment, a hemorrhagic stroke usually causes specific symptoms (for instance, subarachnoid hemorrhage classic
causes(hemorrhagic_stroke,specific_symptoms) :- not -causes(hemorrhagic_stroke,specific_symptoms).
reveals(hemorrhagic_stroke,previous_head_injury) :- not -reveals(hemorrhagic_stroke,previous_head_injury).
causes(subarachnoid_hemorrhage,thunderclap_headache).
severity(thunderclap_headache,severe).
% s54: Systems have been proposed to increase recognition of a stroke.
proposed(recognition_systems,stroke).
% s55: Sudden-onset face weakness, arm drift (i.e., if a person, when asked to raise both arms, involuntarily lets one arm drift downward), and abn
likely_identifies(face_weakness,stroke).
likely_identifies(arm_drift,stroke).
likely_identifies(abnormal_speech,stroke).
likelihood_ratio(stroke,55,tenths,at_least_one_finding).
% s56: Similarly, when all three of these are absent, the likelihood of a stroke is decreased (– likelihood ratio of 0.39).
likelihood_ratio(stroke,39,hundredths,no_findings,decreased).
% s57: While sudden-onset face weakness, arm drift, and abnormal speech are not perfect findings for diagnosing a stroke, the fact that they can be
-perfect_finding(face_weakness,stroke).
-perfect_finding(arm_drift,stroke).
-perfect_finding(abnormal_speech,stroke).
evaluated(findings,rapidly_and_easily).
valuable(findings,acute_setting,very).
% s58: A mnemonic to remember the warning signs of stroke is FAST (facial droop, arm weakness, speech difficulty, and time to call emergency servic
mnemonic(fast,stroke_warning_signs).
component(fast,facial_droop).
component(fast,arm_weakness).
component(fast,speech_difficulty).
advocated_by(fast,department_of_health_uk).
advocated_by(fast,stroke_association).
advocated_by(fast,american_stroke_association).
advocated_by(fast,national_stroke_association).
component(fast,time).
purpose(time,call_emergency_services).
% s59: FAST is less reliable in the recognition of a posterior circulation stroke.
reliability(fast,posterior_circulation_stroke,lower).
% s60: The revised mnemonic BE FAST, which adds balance (sudden trouble keeping balance while walking or standing) and eyesight (new onset of blurr
adds(be_fast,balance).
adds(be_fast,eyesight).
is_a(be_fast,revised_mnemonic).
proposed_to(be_fast,address_shortcoming_of_fast).
proposed_to(be_fast,improve_early_detection).
% s61: Other scales for prehospital detection of stroke include the Los Angeles Prehospital Stroke Screen (LAPSS) and the Cincinnati Prehospital St
scale_for(lapss,prehospital_stroke_detection).
scale_for(cpss,prehospital_stroke_detection).
based_on(fast,cpss).
% s62: Use of the Los Angeles Prehospital Stroke Screen (LAPSS), the Cincinnati Prehospital Stroke Scale (CPSS), and the FAST method for prehospita
recommended_by(lapss,professional_guidelines).
recommended_by(cpss,professional_guidelines).
recommended_by(fast,professional_guidelines).
% s63: For people referred to the emergency room, early recognition of a stroke is important, as early recognition of a stroke can expedite diagnos
important(early_recognition,stroke,emergency_room_patients).
expedites(early_recognition,diagnostic_testing).
expedites(early_recognition,treatment).
% s64: A scoring system called ROSIER (recognition of stroke in the emergency room) is recommended for this purpose; it is based on features from t
recommended_for(rosier,stroke_recognition).
is_a(rosier,scoring_system).
based_on(rosier,medical_history_feature).
based_on(rosier,physical_examination_feature).
stands_for(rosier,stroke_recognition).
setting(rosier,emergency_room).
% s65: Loss of consciousness, headache, and vomiting usually occur more often in a hemorrhagic stroke than in thrombosis because of the increased i
more_frequent_in(loss_of_consciousness,hemorrhagic_stroke,thrombosis) :- not -more_frequent_in(loss_of_consciousness,hemorrhagic_stroke,thrombosis).
more_frequent_in(headache,hemorrhagic_stroke,thrombosis) :- not -more_frequent_in(headache,hemorrhagic_stroke,thrombosis).
more_frequent_in(vomiting,hemorrhagic_stroke,thrombosis) :- not -more_frequent_in(vomiting,hemorrhagic_stroke,thrombosis).
due_to(increased_intracranial_pressure,leaking_blood_compressing_brain).
reason_for(increased_intracranial_pressure,symptom_frequency).
more_frequent_in(symptom,hemorrhagic_stroke,thrombosis).
% s66: If stroke symptoms are maximal at onset, the cause is more likely to be a subarachnoid hemorrhage or an embolic stroke.
more_likely_cause(stroke,subarachnoid_hemorrhage) :- symptom_onset(stroke,maximal).
more_likely_cause(stroke,embolic_stroke) :- symptom_onset(stroke,maximal).
% s67: If the area of the brain affected by a stroke includes one of the three prominent central nervous system pathways—the spinothalamic tract, c
{ symptom_of(stroke,symptom_list) } :- affected_area(stroke,spinothalamic_tract).
{ symptom_of(stroke,symptom_list) } :- affected_area(stroke,corticospinal_tract).
central_nervous_system_pathway(spinothalamic_tract).
central_nervous_system_pathway(corticospinal_tract).
{ symptom_of(stroke,symptom_list) } :- affected_area(stroke,dorsal_column_pathway).
central_nervous_system_pathway(dorsal_column_pathway).
also_called(dorsal_column_pathway,medial_lemniscus_pathway).
% s68: In most cases, the stroke symptoms affect only one side of the body (unilateral).
proportion(stroke,symptoms_unilateral,most).
% s69: The defect in the brain caused by a stroke is usually on the opposite side of the body from the symptoms.
location(brain_defect,opposite_side_from_symptoms) :- due_to(brain_defect,stroke); not -location(brain_defect,opposite_side_from_symptoms).
% s70: However, since the spinothalamic tract, corticospinal tract, and dorsal column–medial lemniscus pathway also travel in the spinal cord and a
travels_in(spinothalamic_tract,spinal_cord).
travels_in(corticospinal_tract,spinal_cord).
{ produces(spinal_cord_lesion,pathway_symptom) }.
-necessarily_indicates(pathway_symptom,stroke).
travels_in(dorsal_column_pathway,spinal_cord).
% s71: In addition to the above central nervous system pathways, the brainstem gives rise to most of the twelve cranial nerves.
gives_rise_to(brainstem,cranial_nerve,most).
has_many(brainstem,cranial_nerve,twelve).
% s72: A brainstem stroke affecting the brainstem and brain, therefore, can produce symptoms relating to deficits in the cranial nerves that the br
{ produces(brainstem_stroke,cranial_nerve_deficit_symptoms) }.
affects(brainstem_stroke,brainstem).
affects(brainstem_stroke,brain).
gives_rise_to(brainstem,cranial_nerve).
reason_for(brainstem_origin,cranial_nerve_deficit).
% s73: If the cerebral cortex is involved in a stroke, the central nervous system pathways can again be affected, but can also produce the followin
{ affected(central_nervous_system_pathway,stroke) } :- involved_in(cerebral_cortex,stroke).
{ produces(stroke,cortical_symptoms) } :- involved_in(cerebral_cortex,stroke).
% s74: If the cerebellum is involved in a stroke, ataxia might be present and ataxia includes:
{ present(ataxia,stroke) } :- involved_in(cerebellum,stroke).
includes(ataxia,ataxia_feature).
% s75: In the days before a stroke (generally in the previous seven days, even the previous day), a considerable proportion of patients have a "sen
time_before_stroke(sentinel_headache,7,days,generally).
time_before_stroke(sentinel_headache,1,days,even).
proportion(stroke_patient,sentinel_headache,considerable).
is_a(sentinel_headache,headache).
severity(sentinel_headache,severe).
unusual(sentinel_headache).
indicates(sentinel_headache,problem).
% s76: The appearance of a sentinel headache makes it advisable to seek medical review and to consider prevention against a stroke.
advisable(seek_medical_review) :- appears(sentinel_headache).
advisable(consider_stroke_prevention) :- appears(sentinel_headache).
% s77: A silent stroke is a stroke that does not have any outward symptoms, and people are typically unaware they had experienced a stroke.
is_a(silent_stroke,stroke).
-has(silent_stroke,outward_symptom).
unaware_of(person,silent_stroke) :- not -unaware_of(person,silent_stroke).
% s78: Despite not causing identifiable symptoms, a silent stroke still damages the brain and places the person at increased risk for both a transi
-causes(silent_stroke,identifiable_symptom).
damages(silent_stroke,brain).
increased_risk(person_with_silent_stroke,transient_ischemic_attack).
increased_risk(person_with_silent_stroke,major_stroke).
% s79: Conversely, those who have had a major stroke are also at risk of having a silent stroke.
at_risk_of(person_with_major_stroke,silent_stroke).
% s80: In a broad study in 1998, more than 11 million people were estimated to have experienced a stroke in the United States.
estimated_stroke_cases(united_states,1998,above,11,million).
study_year(broad_study,1998).
% s81: Approximately 770,000 of these 11 million people estimated to have experienced a stroke in the United States were symptomatic, and 11 millio
symptomatic_stroke_cases(united_states,770000).
first_ever_silent_infarct_or_hemorrhage_cases(united_states,11,million).
approximately(symptomatic_stroke_cases).
% s82: A silent stroke typically causes lesions that are detectable via the use of neuroimaging such as MRI.
causes(silent_stroke,lesion) :- not -causes(silent_stroke,lesion).
detectable_via(lesion,neuroimaging).
example_of(mri,neuroimaging).
% s83: A silent stroke is estimated to occur at five times the rate of a symptomatic stroke.
rate_ratio(silent_stroke,symptomatic_stroke,5).
estimated(rate_ratio).
% s84: The risk of a silent stroke increases with age, but a silent stroke may also affect younger adults and children, especially those with acute
risk_increases_with(silent_stroke,age).
{ affects(silent_stroke,younger_adult) }.
{ affects(silent_stroke,child) }.
especially_in(silent_stroke,acute_anemia).
% s85: In a thrombotic stroke, a thrombus (blood clot) usually forms around atherosclerotic plaques.
forms_around(thrombus,atherosclerotic_plaque) :- thrombotic_stroke(stroke); not -forms_around(thrombus,atherosclerotic_plaque).
synonym_of(thrombus,blood_clot).
% s86: Since blockage of the artery is gradual in a thrombotic stroke, the onset of a symptomatic thrombotic stroke is slower than that of a hemorr
gradual(blockage,thrombotic_stroke).
slower_onset(symptomatic_thrombotic_stroke,hemorrhagic_stroke).
reason_for(gradual_blockage,slower_onset).
% s87: A thrombus itself (even if it does not completely block the blood vessel) can lead to an embolic stroke (see below) if the thrombus breaks o
leads_to(thrombus,embolic_stroke) :- breaks_off(thrombus); travels_in_bloodstream(thrombus).
called(thrombus,embolus) :- travels_in_bloodstream(thrombus).
{ leads_to(thrombus,embolic_stroke) } :- -blocks_completely(thrombus,blood_vessel).
% s88: Two types of thrombosis can cause stroke:
causes(thrombosis,stroke).
has_many(thrombosis,type,two).
% s89: Anemia causes increased blood flow in the blood circulatory system.
causes(anemia,blood_flow,increased).
% s90: The increased blood flow caused by anemia causes the endothelial cells of the blood vessels to express adhesion factors, which encourage the
causes(increased_blood_flow,endothelial_cell_expression,adhesion_factor).
due_to(increased_blood_flow,anemia).
encourages(adhesion_factor,blood_clotting).
encourages(adhesion_factor,thrombus_formation).
% s91: Sickle-cell anemia, which can cause blood cells to clump up and block blood vessels, can also lead to a stroke.
{ causes(sickle_cell_anemia,blood_cell_clumping) }.
{ blocks(blood_cell_clumping,blood_vessel) }.
{ leads_to(sickle_cell_anemia,stroke) }.
% s92: A stroke is the second leading cause of death in people under 20 with sickle-cell anemia.
leading_cause_of_death(stroke,sickle_cell_anemia_patient,second).
age(sickle_cell_anemia_patient,below,20,years).
% s93: An embolic stroke refers to an arterial embolism (a blockage of an artery) by an embolus, a traveling particle or debris in the arterial blo
refers_to(embolic_stroke,arterial_embolism).
is_a(arterial_embolism,artery_blockage).
due_to(arterial_embolism,embolus).
is_a(embolus,traveling_particle_or_debris).
located_in(embolus,arterial_bloodstream).
originates_from(embolus,elsewhere).
% s94: An embolus is most frequently a thrombus, but an embolus can also be a number of other substances, including fat (e.g., from bone marrow in 
is_a(embolus,thrombus) :- not -is_a(embolus,thrombus).
{ is_a(embolus,fat) }.
{ is_a(embolus,air) }.
{ is_a(embolus,cancer_cell) }.
{ is_a(embolus,bacteria_clump) }.
source_of(bone_marrow,fat).
source_of(infectious_endocarditis,bacteria_clump) :- not -source_of(infectious_endocarditis,bacteria_clump).
% s95: Because an embolus arises from elsewhere, local therapy solves the problem of an embolic stroke only temporarily.
solves_only_temporarily(local_therapy,embolic_stroke).
reason_for(embolus_origin_elsewhere,temporary_effect).
effect_of(temporary_effect,local_therapy).
% s96: Thus, the source of the embolus in an embolic stroke must be identified.
must_be_identified(embolus_source,embolic_stroke).
% s97: Because the embolic blockage is sudden in onset, symptoms of an embolic stroke are usually maximal at the start.
symptom_onset(embolic_stroke,maximal) :- not -symptom_onset(embolic_stroke,maximal).
sudden_onset(embolic_blockage).
reason_for(sudden_onset,maximal_symptoms_at_start).
% s98: Also, symptoms of an embolic stroke may be transient as the embolus is partially resorbed and moves to a different location or dissipates al
{ transient(embolic_stroke_symptom) }.
reason_for(embolus_partially_resorbed,transient_symptoms).
{ moves_to_different_location(embolus) }.
{ dissipates(embolus) }.
% s99: Emboli most commonly arise from the heart (especially in atrial fibrillation) but may originate from elsewhere in the arterial tree.
arises_from(embolus,heart) :- not -arises_from(embolus,heart).
especially_in(embolus_from_heart,atrial_fibrillation).
{ arises_from(embolus,arterial_tree) }.
% s100: In a paradoxical embolism, a deep vein thrombosis embolizes through an atrial or ventricular septal defect in the heart into the brain.
embolizes_through(deep_vein_thrombosis,septal_defect,paradoxical_embolism).
goes_to(deep_vein_thrombosis_embolus,brain).
location(septal_defect,atrium).
location(septal_defect,ventricle).
located_in(septal_defect,heart).
% s101: Causes of a stroke related to the heart can be distinguished between high- and low-risk:
distinguished_between(heart_related_stroke_cause,high_risk,low_risk).
% s102: Among those who have a complete blockage of one of the carotid arteries, the risk of a stroke on that side is about one percent per year.
annual_risk(stroke_same_side,carotid_artery_complete_blockage,1,percent,yearly).
% s103: A special form of embolic stroke is the embolic stroke of undetermined source (ESUS).
is_a(esus,embolic_stroke).
special_form(esus).
% s104: The embolic stroke of undetermined source (ESUS), a subset of cryptogenic stroke, is defined as a non-lacunar brain infarct without proximal
is_a(esus,cryptogenic_stroke).
subset_of(esus,cryptogenic_stroke).
defined_as(esus,non_lacunar_brain_infarct).
-has(esus,proximal_arterial_stenosis).
-has(esus,cardioembolic_source).
% s105: About one out of six cases of ischemic stroke could be classified as embolic stroke of undetermined source (ESUS).
ratio(ischemic_stroke,esus,1,6).
approximately(ratio_esus).
% s106: Cerebral hypoperfusion is the reduction of blood flow to all parts of the brain.
reduces(cerebral_hypoperfusion,blood_flow,all_brain_parts).
% s107: The reduction in blood flow in cerebral hypoperfusion could be to a particular part of the brain depending on the cause.
{ reduces(cerebral_hypoperfusion,blood_flow,particular_brain_part) }.
depends_on(affected_brain_part,cause).
% s108: Cerebral hypoperfusion is most commonly due to heart failure from cardiac arrest or arrhythmias, or from reduced cardiac output as a result 
due_to(cerebral_hypoperfusion,heart_failure) :- not -due_to(cerebral_hypoperfusion,heart_failure).
due_to(heart_failure,cardiac_arrest).
due_to(heart_failure,arrhythmia).
due_to(cerebral_hypoperfusion,reduced_cardiac_output) :- not -due_to(cerebral_hypoperfusion,reduced_cardiac_output).
due_to(reduced_cardiac_output,myocardial_infarction).
due_to(reduced_cardiac_output,pulmonary_embolism).
due_to(reduced_cardiac_output,pericardial_effusion).
due_to(reduced_cardiac_output,bleeding).
% s109: Hypoxemia (low blood oxygen content) may precipitate the cerebral hypoperfusion.
{ precipitates(hypoxemia,cerebral_hypoperfusion) }.
synonym_of(hypoxemia,low_blood_oxygen_content).
% s110: Because the reduction in blood flow is global in cerebral hypoperfusion, all parts of the brain may be affected, especially vulnerable "wate
global(blood_flow_reduction,cerebral_hypoperfusion).
{ affects(cerebral_hypoperfusion,all_brain_parts) }.
especially_vulnerable(watershed_area).
is_a(watershed_area,border_zone_region).
supplied_by(watershed_area,major_cerebral_artery).
reason_for(global_blood_flow_reduction,all_parts_affected).
% s111: A watershed stroke refers to the condition when the blood supply to the "watershed" areas, the border zone regions supplied by the major cer
refers_to(watershed_stroke,compromised_blood_supply).
affects(watershed_stroke,watershed_area).
% s112: Blood flow to the watershed areas does not necessarily stop, but instead it may lessen to the point where brain damage can occur.
-necessarily_stops(blood_flow,watershed_area).
{ lessens(blood_flow,watershed_area) }.
{ causes(blood_flow_lessening,brain_damage) }.
% s113: Cerebral venous sinus thrombosis leads to a stroke due to locally increased venous pressure, which exceeds the pressure generated by the art
leads_to(cerebral_venous_sinus_thrombosis,stroke).
due_to(stroke,increased_venous_pressure).
exceeds(venous_pressure,arterial_pressure).
local(increased_venous_pressure).
% s114: Infarcts are more likely to undergo hemorrhagic transformation (leaking of blood into the damaged area) than other types of ischemic stroke.
more_likely(infarct,hemorrhagic_transformation,other_ischemic_stroke).
defined_as(hemorrhagic_transformation,blood_leak).
location(blood_leak,damaged_area).
% s115: It generally occurs in small arteries or arterioles and is commonly due to hypertension, intracranial vascular malformations (including cave
generally(occurs_in(intracerebral_hemorrhage,small_artery)).
generally(occurs_in(intracerebral_hemorrhage,arteriole)).
due_to(intracerebral_hemorrhage,hypertension) :- not -due_to(intracerebral_hemorrhage,hypertension).
due_to(intracerebral_hemorrhage,intracranial_vascular_malformation) :- not -due_to(intracerebral_hemorrhage,intracranial_vascular_malformation).
includes(intracranial_vascular_malformation,cavernous_angioma).
includes(intracranial_vascular_malformation,arteriovenous_malformation).
due_to(intracerebral_hemorrhage,amyloid_angiopathy) :- not -due_to(intracerebral_hemorrhage,amyloid_angiopathy).
due_to(intracerebral_hemorrhage,infarct_with_secondary_hemorrhage) :- not -due_to(intracerebral_hemorrhage,infarct_with_secondary_hemorrhage).
% s116: Other potential causes of intracerebral hemorrhage are trauma, bleeding disorders, amyloid angiopathy, illicit drug use (e.g., amphetamines 
{ due_to(intracerebral_hemorrhage,trauma) }.
{ due_to(intracerebral_hemorrhage,bleeding_disorder) }.
{ due_to(intracerebral_hemorrhage,amyloid_angiopathy) }.
{ due_to(intracerebral_hemorrhage,illicit_drug_use) }.
example_of(amphetamine,illicit_drug).
example_of(cocaine,illicit_drug).
% s117: The hematoma enlarges until pressure from surrounding tissue limits the hematoma's growth, or until it decompresses by emptying into the ven
enlarges(hematoma,until,pressure_from_surrounding_tissue).
enlarges(hematoma,until,decompression_into_ventricular_system).
enlarges(hematoma,until,decompression_into_csf).
enlarges(hematoma,until,decompression_into_pial_surface).
% s118: A third of intracerebral bleed is into the brain's ventricles.
ratio(intracerebral_bleed,ventricle,1,3).
% s119: Intracerebral hemorrhage (ICH) has a mortality rate of 44 percent after 30 days, higher than an ischemic stroke or subarachnoid hemorrhage (
mortality_rate(intracerebral_hemorrhage,44,percent,30,days).
higher_than(mortality_intracerebral_hemorrhage,mortality_ischemic_stroke).
higher_than(mortality_intracerebral_hemorrhage,mortality_subarachnoid_hemorrhage).
{ is_a(subarachnoid_hemorrhage,stroke) }.
% s120: Other causes of intracerebral hemorrhage may include the spasm of an artery.
{ due_to(intracerebral_hemorrhage,artery_spasm) }.
% s121: The spasm of an artery may occur due to cocaine.
{ due_to(artery_spasm,cocaine) }.
% s122: Cancer is also another well recognized potential cause of a stroke.
{ causes(cancer,stroke) }.
well_recognized(cancer_as_stroke_cause).
% s123: Although, malignancy in general can increase the risk of a stroke, certain types of cancer such as pancreatic, lung and gastric are typicall
{ increases_risk(malignancy,stroke) }.
associated_with(pancreatic_cancer,higher_thromboembolism_risk) :- not -associated_with(pancreatic_cancer,higher_thromboembolism_risk).
associated_with(lung_cancer,higher_thromboembolism_risk) :- not -associated_with(lung_cancer,higher_thromboembolism_risk).
associated_with(gastric_cancer,higher_thromboembolism_risk) :- not -associated_with(gastric_cancer,higher_thromboembolism_risk).
% s124: The mechanism with which cancer increases the stroke risk is thought to be secondary to an acquired hypercoagulability.
mechanism(cancer,increased_stroke_risk,acquired_hypercoagulability).
thought(mechanism,cancer_stroke_risk).
secondary_to(cancer_stroke_risk,acquired_hypercoagulability).
% s125: Air pollution is responsible for around 27% of deaths from strokes worldwide, according to the Global Burden of Disease Study.
responsible_for(air_pollution,stroke_death,27,percent,worldwide).
approximately(air_pollution_share).
source(air_pollution_share,global_burden_study).
% s126: An ischemic stroke occurs because of a loss of blood supply to part of the brain, initiating the ischemic cascade.
initiates(loss_of_blood_supply,ischemic_cascade).
location(blood_supply_loss,brain_part).
% s127: Atherosclerosis may disrupt the blood supply to part of the brain by narrowing the lumen of blood vessels leading to a reduction of blood fl
{ narrows(atherosclerosis,blood_vessel_lumen) }.
{ reduces(lumen_narrowing,blood_flow) }.
{ causes(atherosclerosis,blood_clot_formation) }.
{ releases(atherosclerotic_plaque_disintegration,small_emboli) }.
{ disrupts(atherosclerosis,blood_supply) }.
location(blood_supply,brain_part).
% s128: Embolic infarction occurs when emboli formed elsewhere in the circulatory system, typically in the heart as a consequence of atrial fibrilla
occurs_when(embolic_infarction,emboli_formed_elsewhere).
located_in(emboli_formed_elsewhere,circulatory_system).
formed_in(embolus,heart) :- not -formed_in(embolus,heart).
consequence_of(emboli_formation_in_heart,atrial_fibrillation).
{ formed_in(embolus,carotid_artery) }.
breaks_off(embolus,source_site).
enters(embolus,cerebral_circulation).
lodges_in(embolus,brain_blood_vessel).
blocks(embolus,brain_blood_vessel).
% s129: Since blood vessels in the brain are now blocked, the brain becomes low in energy, and thus the brain resorts to using anaerobic metabolism 
blocked(brain_blood_vessel,stroke).
energy_level(brain,low).
due_to(low_energy_level,blocked_brain_blood_vessel).
uses(brain,anaerobic_metabolism).
location(anaerobic_metabolism,ischemic_brain_tissue).
due_to(anaerobic_metabolism_use,low_energy_level).
% s130: Anaerobic metabolism produces less adenosine triphosphate (ATP) but releases a by-product called lactic acid.
produces(anaerobic_metabolism,atp,less).
releases(anaerobic_metabolism,lactic_acid).
by_product_of(lactic_acid,anaerobic_metabolism).
% s131: Lactic acid is an irritant which could potentially destroy cells since lactic acid is an acid and disrupts the normal acid-base balance in t
is_a(lactic_acid,irritant).
{ destroys(lactic_acid,cell) }.
is_a(lactic_acid,acid).
disrupts(lactic_acid,acid_base_balance_brain).
reason_for(destroys_cells,acid_nature_and_disruption).
% s132: The ischemia area is referred to as the "ischemic penumbra".
referred_to_as(ischemic_area,ischemic_penumbra).
% s133: After the initial ischemic event the ischemic penumbra transitions from a tissue remodeling characterized by damage to a remodeling characte
transitions(ischemic_penumbra,tissue_remodeling_damage,tissue_remodeling_repair).
occurs_after(transition,initial_ischemic_event).
% s134: As oxygen or glucose becomes depleted in ischemic brain tissue, the production of high energy phosphate compounds such as adenosine triphosp
depleted_in(oxygen,ischemic_brain_tissue).
depleted_in(glucose,ischemic_brain_tissue).
fails(production,high_energy_phosphate_compound).
example_of(atp,high_energy_phosphate_compound).
example_of(ion_pumping,energy_dependent_process).
necessary_for(energy_dependent_process,tissue_cell_survival).
leads_to(depletion,failure,production,high_energy_phosphate_compound).
depleted(oxygen_or_glucose).
leads_to(production_failure,energy_dependent_process_failure).
% s135: The failure of ATP production and of energy-dependent processes necessary for tissue cell survival sets off a series of interrelated events 
sets_off(failure_atp_production,interrelated_events).
sets_off(failure_energy_dependent_process,interrelated_events).
leads_to(interrelated_events,cellular_injury).
leads_to(interrelated_events,cell_death).
% s136: A major cause of neuronal injury in ischemic stroke is the release of the excitatory neurotransmitter glutamate.
major_cause(glutamate_release,neuronal_injury,ischemic_stroke).
is_a(glutamate,excitatory_neurotransmitter).
% s137: The concentration of glutamate outside the cells of the nervous system is normally kept low by so-called uptake carriers, which are powered 
concentration(glutamate,outside_nervous_system_cells,low).
normally(kept_by(glutamate_concentration,uptake_carrier)).
powered_by(uptake_carrier,ion_concentration_gradient).
across(ion_concentration_gradient,cell_membrane).
regulated_by(ion_concentration_gradient,sodium_ion,mainly).
% s138: However, stroke cuts off the supply of oxygen and glucose which powers the ion pumps maintaining the ion concentration gradients across the 
cuts_off(stroke,oxygen_supply).
cuts_off(stroke,glucose_supply).
powers(oxygen_and_glucose,ion_pump).
maintains(ion_pump,ion_concentration_gradient).
% s139: As a result, the transmembrane ion gradients run down, and glutamate transporters reverse their direction, releasing glutamate into the extr
runs_down(ion_concentration_gradient,stroke).
reverses(glutamate_transporter,direction).
releases(glutamate_transporter,glutamate,extracellular_space).
result_of(reversal_glutamate_transporter,gradient_run_down).
% s140: Glutamate acts on receptors in nerve cells (especially NMDA receptors), producing an influx of calcium which activates enzymes that digest t
acts_on(glutamate,receptor_nerve_cell).
acts_on(glutamate,nmda_receptor,especially).
produces(glutamate,calcium_influx).
activates(calcium_influx,enzyme).
digests(enzyme,protein).
digests(enzyme,lipid).
digests(enzyme,nuclear_material).
% s141: Calcium influx can also lead to the failure of mitochondria, which can lead further toward energy depletion and may trigger cell death due t
{ leads_to(calcium_influx,mitochondrial_failure) }.
{ leads_to(mitochondrial_failure,energy_depletion) }.
{ triggers(mitochondrial_failure,programmed_cell_death) }.
% s142: Ischemia also induces production of oxygen free radicals and other reactive oxygen species.
induces(ischemia,oxygen_free_radical).
induces(ischemia,reactive_oxygen_species).
% s143: Oxygen free radicals and other reactive oxygen species react with and damage a number of cellular and extracellular elements.
damages(oxygen_free_radical,cellular_element).
damages(oxygen_free_radical,extracellular_element).
damages(reactive_oxygen_species,cellular_element).
damages(reactive_oxygen_species,extracellular_element).
% s144: Damage to the blood vessel lining or endothelium by oxygen free radicals and other reactive oxygen species may occur.
{ damages(oxygen_free_radical,endothelium) }.
{ damages(reactive_oxygen_species,endothelium) }.
% s145: These processes are the same for any type of ischemic tissue and are referred to collectively as the ischemic cascade.
same_for(ischemic_cascade,any_ischemic_tissue).
referred_to_as(ischemic_processes,ischemic_cascade).
% s146: However, brain tissue is especially vulnerable to ischemia since brain tissue has little respiratory reserve and is completely dependent on 
vulnerability(brain_tissue,ischemia,especially_high).
respiratory_reserve(brain_tissue,little).
dependent_on(brain_tissue,aerobic_metabolism,completely).
-dependent_on(most_other_organs,aerobic_metabolism,completely).
reason_for(brain_vulnerability,little_respiratory_reserve).
reason_for(brain_vulnerability,aerobic_dependence).
% s147: The brain can compensate for inadequate blood flow in a single artery by the collateral system.
possesses(brain,collateral_system).
compensates(collateral_system,inadequate_flow,single_artery).
% s148: The collateral system relies on the efficient connection between the carotid and vertebral arteries through the circle of Willis and, to a l
relies_on(collateral_system,connection_carotid_vertebral_arteries).
connection_via(carotid_artery,vertebral_artery,circle_of_willis).
relies_on(collateral_system,major_cerebral_hemisphere_arteries,lesser_extent).
% s149: However, variations in the circle of Willis, caliber of collateral vessels, and acquired arterial lesions such as atherosclerosis can disrup
{ disrupts(circle_of_willis_variation,collateral_system) }.
{ disrupts(collateral_vessel_caliber,collateral_system) }.
{ disrupts(atherosclerosis,collateral_system) }.
example_of(atherosclerosis,acquired_arterial_lesion).
{ disrupts(acquired_arterial_lesion,collateral_system) }.
increases_risk(collateral_system_disruption,brain_ischemia).
% s150: The extent of brain damage depends on the duration and severity of the ischemia.
depends_on(brain_damage_extent,ischemia_duration).
depends_on(brain_damage_extent,ischemia_severity).
% s151: If brain ischemia persists for more than 5 minutes with perfusion below 5% of normal, some neurons will die.
causes(brain_ischemia_condition,neuron_death,some).
duration(brain_ischemia,above,5,minutes).
perfusion(brain,below,5,percent_of_normal).
% s152: However, if ischemia is mild, the damage will occur slowly and may take up to 6 hours to completely destroy the brain tissue.
damage_speed(mild_ischemia,slow).
{ time_to_destroy(brain_tissue,at_most,6,hours,mild_ischemia) }.
% s153: In case of severe ischemia lasting more than 15 to 30 minutes, all of the affected brain tissue will die, leading to infarction.
severity(ischemia,severe).
duration(severe_ischemia,above,15,30,minutes).
dies(affected_brain_tissue,all).
leads_to(severe_ischemia,infarction).
% s154: The rate of brain damage from ischemia is affected by temperature, with hyperthermia accelerating damage and hypothermia slowing it down and
affects(temperature,rate_brain_damage).
accelerates(hyperthermia,brain_damage).
slows(hypothermia,brain_damage).
affects(other_factor,rate_brain_damage).
% s155: Prompt restoration of blood flow to ischemic tissues can reduce or reverse injury, especially if the tissues are not yet irreversibly damage
{ reduces(blood_flow_restoration,injury) }.
{ reverses(blood_flow_restoration,injury) }.
especially_effective(blood_flow_restoration,tissue_not_irreversibly_damaged).
timing(blood_flow_restoration,prompt).
% s156: Prompt restoration of blood flow is particularly important for the moderately ischemic areas (penumbras) surrounding areas of severe ischemi
important(blood_flow_restoration,penumbra,particularly).
severity(penumbra,moderate).
surrounds(penumbra,severe_ischemia_area).
{ salvageable(penumbra) }.
reason_for(salvageable_penumbra,collateral_flow).
% s157: A hemorrhagic stroke is classified based on the underlying pathology.
classified_by(hemorrhagic_stroke,underlying_pathology).
% s158: Some causes of hemorrhagic strokes are hypertensive hemorrhage, a ruptured aneurysm, ruptured AV fistula, transformation of prior ischemic i
proportion(hemorrhagic_stroke_cause,listed_cause,some).
causes(hypertensive_hemorrhage,hemorrhagic_stroke).
causes(ruptured_aneurysm,hemorrhagic_stroke).
causes(ruptured_av_fistula,hemorrhagic_stroke).
causes(transformation_prior_ischemic_infarction,hemorrhagic_stroke).
causes(drug_induced_bleeding,hemorrhagic_stroke).
% s159: Hemorrhagic strokes result in tissue injury by causing compression of tissue from an expanding hematoma or hematomas.
causes(hemorrhagic_stroke,tissue_injury).
mechanism(tissue_injury,tissue_compression).
due_to(tissue_compression,expanding_hematoma).
% s160: In addition, the pressure from an expanding hematoma or hematomas may lead to a loss of blood supply to affected tissue with resulting infar
{ leads_to(hematoma_pressure,blood_supply_loss) }.
{ leads_to(blood_supply_loss,infarction) }.
has_effect(brain_hemorrhage_blood,direct_toxic_effect_vasculature) :- not -has_effect(brain_hemorrhage_blood,direct_toxic_effect_vasculature).
has_effect(brain_hemorrhage_blood,direct_toxic_effect,brain_tissue) :- not -has_effect(brain_hemorrhage_blood,direct_toxic_effect,brain_tissue).
% s161: Inflammation contributes to the secondary brain injury after hemorrhage.
contributes_to(inflammation,secondary_brain_injury).
occurs_after(secondary_brain_injury,hemorrhage).
% s162: A stroke is diagnosed through several techniques: a neurological examination (such as the NIHSS), CT scans (most often without contrast enha
diagnosed_by(stroke,neurological_examination).
example_of(nih_stroke_scale,neurological_examination).
diagnosed_by(stroke,ct_scan).
performed_without(ct_scan,contrast_enhancement) :- not -performed_without(ct_scan,contrast_enhancement).
diagnosed_by(stroke,mri_scan).
diagnosed_by(stroke,doppler_ultrasound).
diagnosed_by(stroke,arteriography).
% s163: The diagnosis of stroke is clinical, with assistance from the imaging techniques.
diagnosis_basis(stroke,clinical).
assists(imaging_technique,stroke_diagnosis).
% s164: Imaging techniques also assist in determining the subtypes and cause of a stroke.
assists(imaging_technique,subtype_determination).
assists(imaging_technique,cause_determination).
% s165: There is yet no commonly used blood test for the stroke diagnosis itself, though blood tests may be of help in finding out the likely cause.
-used_commonly(blood_test,stroke_diagnosis).
{ helps_find(blood_test,likely_cause) }.
% s166: After death, an autopsy may help to establish the time between the stroke onset and death.
{ helps_establish(autopsy,time_onset_to_death) }.
% s167: A physical examination, including taking a medical history of the symptoms and a neurological status, helps to evaluate the location and sev
helps_evaluate(physical_examination,stroke_location).
helps_evaluate(physical_examination,stroke_severity).
includes(physical_examination,medical_history_of_symptoms).
includes(physical_examination,neurological_status).
% s168: A physical examination can give a standard score for example on the NIH stroke scale.
{ gives_score(physical_examination,nih_stroke_scale) }.
% s169: For diagnosing an ischemic (blockage) stroke in the emergency setting:
context(diagnosis_ischemic_stroke,emergency_setting).
% s170: For diagnosing hemorrhagic stroke in the emergency setting:
context(diagnosis_hemorrhagic_stroke,emergency_setting).
% s171: For detecting chronic hemorrhages, an MRI scan is more sensitive.
more_sensitive(mri_scan,chronic_hemorrhage).
% s172: For the assessment of a stable stroke, nuclear medicine scans such as single-photon emission computed tomography (SPECT) and positron emissi
{ helpful_for(spect,stable_stroke_assessment) }.
{ helpful_for(pet_ct,stable_stroke_assessment) }.
is_a(spect,nuclear_medicine_scan).
is_a(pet_ct,nuclear_medicine_scan).
% s173: SPECT documents cerebral blood flow, whereas PET with an FDG isotope shows cerebral glucose metabolism.
documents(spect,cerebral_blood_flow).
shows(pet_fdg,cerebral_glucose_metabolism).
% s174: CT scans may not detect an ischemic stroke, especially if the ischemic stroke is small, of recent onset, or in the brainstem or cerebellum (
{ -detects(ct_scan,ischemic_stroke) }.
especially_when(ct_scan_misses,small_stroke).
especially_when(ct_scan_misses,recent_onset).
especially_when(ct_scan_misses,brainstem_or_cerebellum).
same_as(brainstem_or_cerebellum_stroke,posterior_circulation_infarct).
% s175: MRI is better than CT scans at detecting a posterior circulation infarct with diffusion-weighted imaging.
better_at_detecting(mri,ct_scan,posterior_circulation_infarct).
uses(mri,diffusion_weighted_imaging).
% s176: A CT scan is used more to rule out certain stroke mimics and detect bleeding.
used_more_for(ct_scan,ruling_out_stroke_mimic).
used_more_for(ct_scan,detecting_bleeding).
% s177: The presence of leptomeningeal collateral circulation in the brain is associated with better clinical outcomes after recanalization treatmen
associated_with(leptomeningeal_collateral_circulation,better_outcome,recanalization_treatment).
% s178: Cerebrovascular reserve capacity is another factor that affects the outcome of a stroke – cerebrovascular reserve capacity is the amount of 
affects(cerebrovascular_reserve_capacity,stroke_outcome).
defined_as_increase(cerebrovascular_reserve_capacity,cerebral_blood_flow,purposeful_stimulation).
example_of(inhaled_carbon_dioxide,purposeful_stimulation).
example_of(intravenous_acetazolamide,purposeful_stimulation).
% s179: The increase in cerebral blood flow after purposeful stimulation can be measured by PET scan or transcranial doppler sonography.
measured_by(cerebral_blood_flow_increase,pet_scan).
measured_by(cerebral_blood_flow_increase,transcranial_doppler_sonography).
% s180: However, in people with obstruction of the internal carotid artery of one side, the presence of leptomeningeal collateral circulation is ass
associated_with(leptomeningeal_collateral_circulation,reduced_reserve_capacity,cerebrovascular).
condition_of(leptomeningeal_collateral_circulation,internal_carotid_obstruction,one_side).
% s181: When a stroke has been diagnosed, other studies may be performed to determine the underlying cause of the stroke.
{ performed(other_studies,cause_determination) } :- diagnosed(stroke).
% s182: With the stroke treatment and diagnosis options available, it is of particular importance to determine whether there is a peripheral source 
important(determine_peripheral_embolic_source,particularly).
reason_for(importance,stroke_treatment).
reason_for(importance,stroke_diagnosis).
% s183: Test selection may vary since the cause of a stroke varies with age, comorbidity and the clinical presentation.
{ varies(test_selection) }.
reason_for(test_selection_variation,cause_variation).
varies_with(cause,stroke,age).
varies_with(cause,stroke,comorbidity).
varies_with(cause,stroke,clinical_presentation).
% s184: The following are commonly used techniques for determining the underlying cause of a stroke:
used_for(listed_technique,cause_determination) :- not -used_for(listed_technique,cause_determination).
% s185: For a hemorrhagic stroke, a CT or MRI scan with intravascular contrast may be able to identify abnormalities in the brain arteries (such as 
{ identifies(ct_or_mri_contrast,brain_artery_abnormality) } :- hemorrhagic_stroke.
example_of(aneurysm,brain_artery_abnormality).
{ identifies(ct_or_mri_contrast,other_bleeding_source) } :- hemorrhagic_stroke.
used_if_no_cause(structural_mri,ct_or_mri_contrast).
% s186: If this too does not identify an underlying reason for the bleeding, invasive cerebral angiography could be performed but this requires acce
{ performed(cerebral_angiography) } :- no_reason_identified.
requires(cerebral_angiography,intravascular_catheter_access).
{ causes(cerebral_angiography,stroke) }.
{ causes(cerebral_angiography,insertion_site_complication) }.
reserved_for(cerebral_angiography,specific_situation).
reason_for(reserved,risks).
% s187: If there are symptoms suggesting that the hemorrhage might have occurred as a result of venous thrombosis, CT or MRI venography can be used 
{ used_for(ct_or_mri_venography,cerebral_vein_examination) } :- suspected_venous_thrombosis.
% s188: Among people with an ischemic stroke, misdiagnosis occurs 2–26% of the time.
misdiagnosis_rate(ischemic_stroke,between,2,26,percent).
% s189: A "stroke chameleon" (SC) is a stroke which is diagnosed as something else.
defined_as(stroke_chameleon,stroke_diagnosed_as_other).
% s190: People not having a stroke may also be misdiagnosed with stroke.
{ misdiagnosed_with(person_without_stroke,stroke) }.
% s191: Giving thrombolytics (clot-busting) in such cases causes intracerebral bleeding 1-2% of the time, which is less than that of people with a s
bleeding_rate(thrombolytic,intracerebral,between,1,2,percent).
lower_than(bleeding_rate_misdiagnosed,bleeding_rate_stroke_patient).
% s192: Giving thrombolytics to people who are not having a stroke is unnecessary treatment that adds to health care costs.
treatment(thrombolytic,non_stroke_patient,unnecessary).
adds_to(thrombolytic_in_non_stroke,health_care_cost).
unnecessary_treatment(thrombolytic,non_stroke_patient).
increases(thrombolytic_in_non_stroke,health_care_cost).
% s193: Even so, the AHA/ASA guidelines state that starting intravenous tPA in possible stroke mimics is preferred to delaying treatment for additio
states(aha_asa_guidelines,preferred(start_intravenous_tpa,stroke_mimic,over_delaying_for_testing)).
preferred_over(start_intravenous_tpa,over_delaying_for_testing,stroke_mimic).
% s194: Women, African-Americans, Hispanic-Americans, Asian and Pacific Islanders are more often misdiagnosed for a condition other than a stroke wh
more_often_misdiagnosed(women,stroke).
more_often_misdiagnosed(african_americans,stroke).
more_often_misdiagnosed(hispanic_americans,stroke).
more_often_misdiagnosed(asian_and_pacific_islanders,stroke).
% s195: In addition, adults under 44 years of age are seven times more likely to have a missed stroke than are adults over 75 years of age.
likelihood_ratio(missed_stroke,adults,age(below,44,years),adults,age(above,75,years),7,times).
% s196: Being misdiagnosed when having a stroke is especially the case for younger people with posterior circulation infarcts.
especially_misdiagnosed(younger_people,stroke).
misdiagnosed_in(stroke,posterior_circulation_infarct,younger_people).
% s197: Some medical centers have used hyperacute MRI in experimental studies for people initially thought to have a low likelihood of a stroke, and
used_in_experimental_studies(hyperacute_mri,people_low_stroke_likelihood).
proportion(medical_center,used_hyperacute_mri,some).
proportion(people_low_stroke_likelihood,stroke_found,some).
treated_with(stroke_found_by_mri,thrombolytic).
% s198: Given the disease burden of a stroke, prevention of stroke is an important public health concern.
important(stroke_prevention,public_health_concern).
reason(stroke_prevention_important,stroke_disease_burden).
% s199: Primary prevention is less effective than secondary prevention (as judged by the number needed to treat to prevent one stroke per year).
less_effective(primary_prevention,secondary_prevention).
measured_by(effectiveness,number_needed_to_treat,stroke_per_year).
% s200: Recent guidelines detail the evidence for primary prevention in stroke.
details_evidence(recent_guidelines,primary_prevention,stroke).
% s201: In healthy people aspirin does not appear beneficial and thus is not recommended as a preventive measure, but in people with high cardiovasc
-beneficial(aspirin,healthy_people).
-recommended(aspirin,healthy_people).
reason(aspirin_not_recommended,not_beneficial).
protects_against(aspirin,first_stroke,high_cardiovascular_risk_people).
protects_against(aspirin,first_stroke,myocardial_infarction_history_people).
proportion(aspirin_protection,some,some).
% s202: In those who have previously had a stroke, treatment with medications such as aspirin, clopidogrel, and dipyridamole may be beneficial.
{ beneficial(aspirin,previous_stroke_patients) }.
{ beneficial(clopidogrel,previous_stroke_patients) }.
{ beneficial(dipyridamole,previous_stroke_patients) }.
% s203: The U.S. Preventive Services Task Force (USPSTF) recommends against screening for carotid artery stenosis in those without symptoms.
recommends_against(uspstf,screening_carotid_artery_stenosis,asymptomatic_people).
% s204: The most important modifiable risk factors for a stroke are chronic uncontrolled hypertension and atrial fibrillation, although the size of 
most_important_modifiable_risk_factor(chronic_uncontrolled_hypertension,stroke).
most_important_modifiable_risk_factor(atrial_fibrillation,stroke).
effect_size(these_risk_factors,small).
number_needed_to_treat(stroke,833,people,1,years).
% s205: Other modifiable risk factors for stroke include high blood cholesterol levels, diabetes mellitus, end-stage kidney disease, cigarette smoki
modifiable_risk_factor(high_cholesterol,stroke).
modifiable_risk_factor(diabetes_mellitus,stroke).
modifiable_risk_factor(end_stage_kidney_disease,stroke).
modifiable_risk_factor(active_smoking,stroke).
modifiable_risk_factor(passive_smoking,stroke).
modifiable_risk_factor(heavy_alcohol_use,stroke).
modifiable_risk_factor(drug_use,stroke).
modifiable_risk_factor(physical_inactivity,stroke).
modifiable_risk_factor(obesity,stroke).
modifiable_risk_factor(processed_red_meat_consumption,stroke).
modifiable_risk_factor(unhealthy_diet,stroke).
% s206: Smoking just one cigarette per day increases the risk of stroke more than 30%.
increases_risk(smoking_cigarettes(1,daily),stroke,above,30,percent).
% s207: Alcohol use could predispose to an ischemic stroke, as well as intracerebral and subarachnoid hemorrhage via multiple mechanisms (for exampl
{ predisposes_to(alcohol_use,ischemic_stroke) }.
{ predisposes_to(alcohol_use,intracerebral_hemorrhage) }.
{ predisposes_to(alcohol_use,subarachnoid_hemorrhage) }.
{ mechanism(alcohol_use,hypertension) }.
{ mechanism(alcohol_use,atrial_fibrillation) }.
{ mechanism(alcohol_use,rebound_thrombocytosis) }.
{ mechanism(alcohol_use,platelet_aggregation) }.
{ mechanism(alcohol_use,clotting_disturbance) }.
% s208: Drug abuse, most commonly involving amphetamines and cocaine, can induce a stroke through damage to the blood vessels in the brain and acute
{ induces(drug_abuse,stroke) }.
most_commonly_involves(drug_abuse,amphetamine).
most_commonly_involves(drug_abuse,cocaine).
mechanism(drug_abuse,brain_blood_vessel_damage).
mechanism(drug_abuse,acute_hypertension).
% s209: Migraine with aura doubles a person's risk for an ischemic stroke.
risk_multiplier(migraine_with_aura,ischemic_stroke,2,times).
% s210: Untreated, celiac disease regardless of the presence of symptoms can be an underlying cause of a stroke, both in children and adults.
{ underlying_cause(celiac_disease,stroke) } :- untreated(celiac_disease).
applies_regardless_of(celiac_disease,symptoms).
{ underlying_cause(celiac_disease,stroke) } :- child_patient(celiac_disease).
{ underlying_cause(celiac_disease,stroke) } :- adult_patient(celiac_disease).
% s211: According to a 2021 WHO study, working 55+ hours a week raises the stroke risk by 35% and the risk of dying from heart conditions by 17%, wh
reported_by(who,study,2021).
increases_risk(working_hours(at_least,55,hours_per_week),stroke,35,percent,compared_to,working_hours(between,35,40,hours_per_week)).
increases_risk(working_hours(at_least,55,hours_per_week),death_from_heart_condition,17,percent,compared_to,working_hours(between,35,40,hours_per_week)).
% s212: High levels of physical activity reduce stroke risk by about 26%.
reduces_risk(high_physical_activity,stroke,26,percent,about).
% s213: There is a lack of high quality studies looking at promotional efforts to improve lifestyle factors.
lacking(high_quality_studies,lifestyle_promotion_efforts).
% s214: Nonetheless, given the large body of circumstantial evidence, best medical management of stroke risk includes advice on diet, exercise, smok
includes(best_medical_management,advice_on_diet).
includes(best_medical_management,advice_on_exercise).
includes(best_medical_management,advice_on_smoking).
includes(best_medical_management,advice_on_alcohol_use).
reason(best_management_includes_advice,large_circumstantial_evidence).
% s215: Medication is the most common method of stroke prevention; carotid endarterectomy can be a useful surgical method of stroke prevention.
most_common(medication,stroke_prevention_method).
{ useful_for(carotid_endarterectomy,stroke_prevention) }.
% s216: A 2025 study reported that women under 50 with a history of pregnancy complications face a higher risk of an ischemic stroke.
reported_in_year(study,2025).
higher_risk(women,age(below,50,years),ischemic_stroke).
history_of(women,pregnancy_complication).
% s217: Conditions such as hypertensive disorders of pregnancy, gestational diabetes, preterm birth, small-for-gestational-age infants, stillbirth, 
more_common_in(hypertensive_disorders_of_pregnancy,stroke_patient,non_stroke_people).
more_common_in(gestational_diabetes,stroke_patient,non_stroke_people).
more_common_in(preterm_birth,stroke_patient,non_stroke_people).
more_common_in(stillbirth,stroke_patient,non_stroke_people).
more_common_in(miscarriage,stroke_patient,non_stroke_people).
more_common_in(small_for_gestational_age,stroke_patient,non_stroke_people).
is_a(small_for_gestational_age,infant_condition).
% s218: The risk of ischemic stroke was especially elevated for strokes linked to large artery disease in women with prior hypertensive disorders, p
especially_elevated_risk(ischemic_stroke,large_artery_disease_stroke,women).
prior_condition(women,hypertensive_disorders).
prior_condition(women,preterm_birth).
prior_condition(women,small_for_gestational_age).
% s219: High blood pressure accounts for 35–50% of stroke risk.
accounts_for(high_blood_pressure,stroke_risk,between,35,50,percent).
% s220: Blood pressure reduction of 10 mmHg systolic or 5 mmHg diastolic reduces the risk of stroke by ~40%.
reduces_risk(blood_pressure_reduction(10,mmhg,systolic),stroke,40,percent,about).
reduces_risk(blood_pressure_reduction(5,mmhg,diastolic),stroke,40,percent,about).
% s221: Lowering blood pressure has been conclusively shown to prevent both ischemic and hemorrhagic strokes.
prevents(lowering_blood_pressure,ischemic_stroke).
prevents(lowering_blood_pressure,hemorrhagic_stroke).
conclusively_shown(lowering_blood_pressure,prevents_stroke).
% s222: Lowering blood pressure is equally important in secondary prevention of stroke.
equally_important(lowering_blood_pressure,secondary_prevention,stroke).
% s223: Even people older than 80 years and those with isolated systolic hypertension benefit from antihypertensive therapy.
benefits_from(people,age(above,80,years),antihypertensive_therapy).
benefits_from(isolated_systolic_hypertension_patients,none,antihypertensive_therapy).
% s224: The available evidence does not show large differences in stroke prevention between antihypertensive drugs—therefore, other factors such as 
-large_differences(antihypertensive_drugs,stroke_prevention).
should_consider(cost,antihypertensive_choice).
should_consider(cardiovascular_protection,antihypertensive_choice).
scope(cardiovascular_protection,other_cardiovascular_disease).
% s225: The routine use of beta-blockers following a stroke or TIA has not been shown to result in benefits.
-shown_beneficial(routine_beta_blocker,stroke_or_tia_patients).
% s226: High cholesterol levels have been inconsistently associated with (ischemic) strokes.
inconsistently_associated(high_cholesterol,ischemic_stroke).
% s227: Statins have been shown to reduce the risk of a stroke by about 15%.
reduces_risk(statin,stroke,15,percent,about).
% s228: Since earlier meta-analyses of other lipid-lowering drugs did not show a decreased risk, statins might exert their effect on stroke risk thr
{ mechanism_other_than_lipid_lowering(statin,stroke_risk) }.
-decreased_risk(lipid_lowering_drug,stroke).
recommended_because(statin_other_mechanism,earlier_meta_analysis).
meta_analysis_of(earlier_meta_analysis,lipid_lowering_drug).
-showed_decreased_risk(earlier_meta_analysis,stroke).
% s229: Diabetes mellitus increases the risk of a stroke by about two times, with a more pronounced effect on ischemic than hemorrhagic stroke.
risk_multiplier(diabetes_mellitus,stroke,2,times).
more_pronounced_effect(diabetes_mellitus,ischemic_stroke,hemorrhagic_stroke).
% s230: While intensive blood sugar control has been shown to reduce small blood vessel complications such as kidney damage and damage to the retina
reduces(intensive_blood_sugar_control,kidney_damage).
reduces(intensive_blood_sugar_control,retinal_damage).
-reduces(intensive_blood_sugar_control,stroke).
% s231: Oral anticoagulants such as warfarin have been the mainstay of stroke prevention for over 50 years.
mainstay(oral_anticoagulant,stroke_prevention,above,50,years).
example_of(warfarin,oral_anticoagulant).
% s232: However, several studies have shown that aspirin and other antiplatelets are highly effective in secondary prevention after a stroke or tran
proportion(studies,show_antiplatelet_effective,several).
highly_effective(aspirin,secondary_prevention,after_stroke).
highly_effective(aspirin,secondary_prevention,after_tia).
highly_effective(antiplatelet,secondary_prevention,after_stroke).
highly_effective(antiplatelet,secondary_prevention,after_tia).
% s233: Low doses of aspirin (for example 75–150 mg) are as effective as high doses but have fewer side effects; the lowest effective dose of aspiri
effective_equally(aspirin_dose(between,75,150,mg),aspirin_dose(above,150,mg)).
fewer_side_effects(aspirin_dose(between,75,150,mg),high_dose_aspirin).
unknown(lowest_effective_dose,aspirin).
% s234: Thienopyridines (clopidogrel, ticlopidine) might be slightly more effective than aspirin and have a decreased risk of gastrointestinal bleed
{ more_effective(thienopyridine,aspirin,slightly) }.
lower_risk(thienopyridine,gastrointestinal_bleeding,aspirin).
more_expensive(thienopyridine,aspirin).
example_of(clopidogrel,thienopyridine).
example_of(ticlopidine,thienopyridine).
% s235: Both aspirin and clopidogrel may be useful in the first few weeks after a minor stroke or high-risk TIA.
{ useful_for(aspirin,minor_stroke_first_weeks) }.
{ useful_for(clopidogrel,minor_stroke_first_weeks) }.
{ useful(aspirin,high_risk_tia,first_weeks) }.
{ useful(clopidogrel,high_risk_tia,first_weeks) }.
% s236: Clopidogrel has less side effects than ticlopidine.
fewer_side_effects(clopidogrel,ticlopidine).
% s237: Dipyridamole can be added to aspirin therapy to provide a small additional benefit, even though headache is a common side effect.
{ adds_small_benefit(dipyridamole,aspirin_therapy) }.
common_side_effect(dipyridamole,headache).
% s238: Low-dose aspirin is also effective for stroke prevention after having a myocardial infarction.
effective(low_dose_aspirin,stroke_prevention,after_myocardial_infarction).
% s239: Those with atrial fibrillation have a 5% a year risk of having a stroke, and those with valvular atrial fibrillation have an even higher ris
annual_risk(atrial_fibrillation_patients,stroke,5,percent).
higher_risk(valvular_atrial_fibrillation_patients,stroke,atrial_fibrillation_patients).
% s240: Depending on the stroke risk, anticoagulation with medications such as warfarin or aspirin is useful for stroke prevention with various leve
useful_for(anticoagulation,stroke_prevention).
example_of(warfarin,anticoagulation_medication).
example_of(aspirin,anticoagulation_medication).
varies_with(comparative_effectiveness,treatment_type).
depends_on(anticoagulation_usefulness,stroke_risk).
% s241: Oral anticoagulants, especially Xa (apixaban) and thrombin (dabigatran) inhibitors, have been shown to be superior to warfarin in stroke red
superior_to(xa_inhibitor,warfarin,stroke_reduction).
superior_to(thrombin_inhibitor,warfarin,stroke_reduction).
example_of(apixaban,xa_inhibitor).
example_of(dabigatran,thrombin_inhibitor).
bleeding_risk(oral_anticoagulant,atrial_fibrillation_patients,lower_or_similar).
% s242: Except in people with atrial fibrillation, oral anticoagulants are not advised for stroke prevention—any benefit of oral anticoagulants is o
-advised(oral_anticoagulant,stroke_prevention) :- not atrial_fibrillation_patient.
reason(oral_anticoagulant_not_advised,bleeding_risk_offsets_benefit).
% s243: In primary prevention of stroke, however, antiplatelet drugs did not reduce the risk of an ischemic stroke but increased the risk of major b
-reduces_risk(antiplatelet,ischemic_stroke,primary_prevention).
increases_risk(antiplatelet,major_bleeding,primary_prevention).
% s244: Further studies are needed to investigate a possible protective effect of aspirin against ischemic strokes in women.
needed(further_studies,aspirin_protection_ischemic_stroke,women).
% s245: Carotid endarterectomy or carotid angioplasty can be used to remove atherosclerotic narrowing of the carotid artery.
used_to_remove(carotid_endarterectomy,carotid_atherosclerotic_narrowing).
used_to_remove(carotid_angioplasty,carotid_atherosclerotic_narrowing).
% s246: There is evidence supporting this procedure in selected cases.
evidence_supports(carotid_procedure,selected_cases).
% s247: Endarterectomy for a significant stenosis has been shown to be useful in preventing further a stroke in those who have already had a stroke.
useful(endarterectomy,preventing_further_stroke,significant_stenosis).
% s248: Carotid artery stenting has not been shown to be equally useful.
-shown_equally_useful(carotid_artery_stenting,endarterectomy).
% s249: People are selected for carotid endarterectomy surgery based on age, gender, degree of stenosis, time since symptoms and the person's prefer
selection_criterion(carotid_endarterectomy,age).
selection_criterion(carotid_endarterectomy,gender).
selection_criterion(carotid_endarterectomy,degree_of_stenosis).
selection_criterion(carotid_endarterectomy,time_since_symptoms).
selection_criterion(carotid_endarterectomy,patient_preference).
% s250: Carotid endarterectomy surgery is most efficient when not delayed too long—the risk of recurrent stroke in a person who has a 50% or greater
most_efficient_when_not_delayed(carotid_endarterectomy).
recurrent_stroke_risk(stenosis(at_least,50,percent),5,years,at_most,20,percent).
recurrent_stroke_risk_after_endarterectomy(5,years,about,5,percent).
% s251: The number of carotid endarterectomy procedures needed to cure one person was 5 for early surgery (within two weeks after the initial stroke
number_needed_to_cure(carotid_endarterectomy,early_surgery,5,within,2,weeks).
number_needed_to_cure(carotid_endarterectomy,delayed_surgery,125,above,12,weeks).
% s252: Screening for carotid artery narrowing has not been shown to be a useful test for stroke in the general population.
-useful_test(screening_carotid_artery_stenosis,stroke,general_population).
% s253: Studies of surgical intervention for carotid artery stenosis without symptoms have shown only a small decrease in the risk of a stroke.
small_decrease(risk_of_stroke,surgery_asymptomatic_carotid_stenosis).
% s254: To be beneficial, the complication rate of surgery for carotid artery stenosis should be kept below 4%.
should_keep(surgery_complication_rate(below,4,percent),carotid_stenosis_surgery,beneficial).
% s255: Even with a complication rate below 4%, for 100 surgeries for carotid artery stenosis, five people will benefit by avoiding stroke, three wi
outcome(carotid_surgery,100,surgeries,5,benefit_avoid_stroke).
outcome(carotid_surgery,100,surgeries,3,stroke_despite_surgery).
outcome(carotid_surgery,100,surgeries,89,stroke_free_without_intervention).
outcome(carotid_surgery,100,surgeries,3,stroke_from_surgery).
outcome(carotid_surgery,100,surgeries,3,death_from_surgery).
% s256: Nutrition, specifically the Mediterranean-style diet, has the potential to decrease the risk of having a stroke by more than half.
potential_effect(mediterranean_diet,stroke,decrease_risk).
risk_reduction(mediterranean_diet,stroke,above,50,percent).
is_a(mediterranean_diet,nutrition).
% s257: It does not appear that lowering levels of homocysteine with folic acid affects the risk of a stroke.
-affects(folic_acid_homocysteine_lowering,stroke_risk).
% s258: A number of specific recommendations have been made for women including taking aspirin after the 11th week of pregnancy if there is a histor
has_many(women,specific_recommendation,many).
recommended(aspirin,women,pregnancy_week(above,11,weeks)).
recommended_when(aspirin,women,history_of(chronic_hypertension)).
recommended_when(blood_pressure_medication,pregnant_women,systolic_blood_pressure(above,150,mmhg)).
recommended_when(blood_pressure_medication,pregnant_women,diastolic_blood_pressure(above,100,mmhg)).
% s259: In women who have previously had preeclampsia, other stroke risk factors should be treated more aggressively.
treat_more_aggressively(stroke_risk_factor,W) :- history_of(W,preeclampsia); woman(W).
% s260: Keeping blood pressure below 140/90 mmHg is recommended.
recommended_target(blood_pressure(below,140,90,mmhg),people).
% s261: Anticoagulation can prevent a recurrent ischemic stroke.
prevents(anticoagulation,recurrent_ischemic_stroke).
{ prevents(anticoagulation,recurrent_ischemic_stroke) }.
% s262: Among people with nonvalvular atrial fibrillation, anticoagulation can reduce a stroke by 60% while antiplatelets can reduce a stroke by 20%
{ reduces(anticoagulation,stroke,nonvalvular_atrial_fibrillation) }.
reduction(anticoagulation,stroke,nonvalvular_atrial_fibrillation,60,percent).
{ reduces(antiplatelet,stroke,nonvalvular_atrial_fibrillation) }.
reduction(antiplatelet,stroke,nonvalvular_atrial_fibrillation,20,percent).
% s263: However, a 2007 meta-analysis suggested harm from anticoagulation started early after an embolic stroke.
identified_in_year(meta_analysis,2007).
suggested_harm(meta_analysis,anticoagulation).
harm_timing(anticoagulation,early,embolic_stroke).
% s264: Stroke prevention treatment for atrial fibrillation is determined according to the CHA2DS2–VASc score.
determined_by(stroke_prevention_treatment,cha2ds2_vasc_score,atrial_fibrillation).
% s265: The most widely used anticoagulant to prevent a thromboembolic stroke in people with nonvalvular atrial fibrillation is the oral agent warfa
most_widely_used(warfarin,anticoagulant).
route(warfarin,oral).
used_to_prevent(warfarin,thromboembolic_stroke,nonvalvular_atrial_fibrillation).
has_many(newer_anticoagulant,agent,many).
alternative_to(newer_anticoagulant,warfarin).
alternative_to(dabigatran,warfarin).
is_a(dabigatran,newer_anticoagulant).
-requires(newer_anticoagulant,prothrombin_time_monitoring).
% s266: Anticoagulants, when used following stroke, should not be stopped for dental procedures.
-stopped_for(anticoagulant,dental_procedure) :- used_following(anticoagulant,stroke).
% s267: If studies show carotid artery stenosis, and the person has a degree of residual function on the affected side, carotid endarterectomy (surg
{ decreases_risk(carotid_endarterectomy,stroke_recurrence) } :- finding(carotid_artery_stenosis); residual_function(person,affected_side); performed_rapidly_after_stroke.
is_a(carotid_endarterectomy,surgical_removal_of_stenosis).
% s268: Stroke, whether ischemic or hemorrhagic, is an emergency that warrants immediate medical attention.
warrants(stroke,immediate_medical_attention).
type_of(ischemic_stroke,stroke).
type_of(hemorrhagic_stroke,stroke).
% s269: The specific stroke treatment will depend on the type of stroke, the time elapsed since the onset of symptoms, and the underlying cause or p
depends_on(stroke_treatment,stroke_type).
depends_on(stroke_treatment,time_since_onset).
depends_on(stroke_treatment,underlying_cause).
depends_on(stroke_treatment,comorbidity).
% s270: Aspirin reduces the overall risk of stroke recurrence by 13% with greater benefit early on.
reduction(aspirin,stroke_recurrence,13,percent).
greater_benefit(aspirin,early).
% s271: Definitive stroke therapy within the first few hours is aimed at removing the blockage by breaking the clot down (thrombolysis), or by remov
aimed_at(definitive_stroke_therapy,remove_blockage).
time_window(definitive_stroke_therapy,first_few_hours).
method(remove_blockage,thrombolysis).
method(remove_blockage,thrombectomy).
defined_as(thrombolysis,breaking_clot_down).
defined_as(thrombectomy,removing_clot_mechanically).
% s272: The philosophical premise underlying the importance of rapid stroke intervention was summed up as Time is Brain! in the early 1990s.
summed_up_as(rapid_stroke_intervention_premise,time_is_brain).
identified_in_year(time_is_brain,1990).
decade(time_is_brain,early_1990s).
% s273: Years later, the same idea as Time is Brain!, that rapid cerebral blood flow restoration results in fewer brain cells dying, has been proved
proved(time_is_brain).
quantified(time_is_brain).
results_in(cerebral_blood_flow_restoration,brain_cell_death,fewer).
speed(cerebral_blood_flow_restoration,rapid).
% s274: Tight blood sugar control in the first few hours of stroke does not improve outcomes and may cause harm.
-improves(tight_blood_sugar_control,stroke_outcome).
time_window(tight_blood_sugar_control,first_few_hours).
{ causes_harm(tight_blood_sugar_control,stroke_patient) }.
% s275: High blood pressure is also not typically lowered in stroke, as lowering it has not been found to be helpful.
-lowered(high_blood_pressure,stroke) :- not lowered(high_blood_pressure,stroke).
-found_helpful(lowering_blood_pressure,stroke).
% s276: Cerebrolysin, a mixture of pig brain-derived neurotrophic factors used widely to treat acute ischemic stroke in China, Eastern Europe, Russi
is_a(cerebrolysin,mixture_of_neurotrophic_factors).
derived_from(cerebrolysin,pig_brain).
widely_used_to_treat(cerebrolysin,acute_ischemic_stroke).
used_in(cerebrolysin,china).
used_in(cerebrolysin,eastern_europe).
used_in(cerebrolysin,russia).
used_in(cerebrolysin,post_soviet_countries).
used_in(cerebrolysin,other_asian_countries).
-improves(cerebrolysin,outcome).
-prevents(cerebrolysin,death).
{ increases_risk(cerebrolysin,severe_adverse_event) }.
% s277: There is also no evidence that cerebrolysin‐like peptide mixtures which are extracted from cattle brain is helpful in treating acute ischemi
-evidence_helpful(cerebrolysin_like_peptide_mixture,acute_ischemic_stroke).
extracted_from(cerebrolysin_like_peptide_mixture,cattle_brain).
% s278: Thrombolysis, such as with recombinant tissue plasminogen activator (rtPA), in acute ischemic stroke, when given within three hours of sympt
example_of(tpa,thrombolysis).
benefit(thrombolysis,acute_ischemic_stroke,living_without_disability,10,percent).
condition_time(thrombolysis,given_within(3,hours)).
% s279: Thrombolysis does not, however, improve chances of survival.
-improves(thrombolysis,survival).
% s280: The benefit of thrombolysis is greater the earlier thrombolysis is used.
greater_benefit(thrombolysis,earlier_use).
% s281: Between three and four and a half hours after symptom onset the effects of thrombolysis are less clear.
effect_clarity(thrombolysis,time_since_onset(between,3,45,hours_tenths),less_clear).
% s282: The AHA/ASA recommend it for certain people in this time frame.
recommends(aha_asa,thrombolysis,certain_people,time_since_onset(between,3,45,hours_tenths)).
% s283: A 2014 review found a 5% increase in the number of people living without disability at three to six months; however, there was a 2% increase
identified_in_year(review,2014).
increase(thrombolysis,people_living_without_disability,5,percent,between_months,3,6).
increased_risk(thrombolysis,death,2,percent,short_term).
% s284: After four and a half hours thrombolysis worsens outcomes.
worsens(thrombolysis,outcome,time_since_onset(above,45,hours_tenths)).
% s285: These benefits or lack of benefits of thrombolysis occurred regardless of the age of the person treated.
-depends_on(thrombolysis_effect,age).
% s286: There is no reliable way to determine who will have an intracranial bleed post-treatment versus who will not.
-reliable_way(determine,intracranial_bleed_post_treatment).
% s287: In those with findings of savable tissue on medical imaging between 4.5 hours and 9 hours or who wake up with stroke, alteplase results in s
some_benefit(alteplase,savable_tissue_patients,time_since_onset(between,45,90,hours_tenths)).
some_benefit(alteplase,wake_up_stroke_patients,none).
% s288: Alteplase's use is endorsed by the American Heart Association, the American College of Emergency Physicians and the American Academy of Neur
endorsed_by(alteplase,american_heart_association).
endorsed_by(alteplase,american_college_emergency_physicians).
endorsed_by(alteplase,american_academy_neurology).
recommended_treatment(alteplase,acute_stroke,time_since_onset(below,3,hours)).
condition(alteplase,no_contraindication).
example_of(abnormal_lab_values,contraindication).
example_of(high_blood_pressure,contraindication).
example_of(recent_surgery,contraindication).
% s289: The position of the American Heart Association, the American College of Emergency Physicians and the American Academy of Neurology on tPA is
based_on(position_on_tpa,two_studies).
held_by(position_on_tpa,american_heart_association).
held_by(position_on_tpa,american_college_emergency_physicians).
held_by(position_on_tpa,american_academy_neurology).
conducted_by(two_studies,one_group).
improves(tpa,good_neurological_outcome_chance).
% s290: When administered within the first three hours thrombolysis with tPA improves functional outcome without affecting mortality.
improves(thrombolysis_tpa,functional_outcome).
-affects(thrombolysis_tpa,mortality).
time_window(thrombolysis_tpa,within,3,hours).
% s291: 6.4% of people with large stroke developed substantial brain bleeding as a complication from being given tPA, thus part of the reason for in
proportion_percent(large_stroke_patients,brain_bleeding_from_tpa,64,tenth_percent).
reason_for(brain_bleeding_from_tpa,increased_short_term_mortality).
% s292: The American Academy of Emergency Medicine had previously stated that objective evidence regarding the applicability of tPA for acute ischem
stated_previously(american_academy_emergency_medicine,tpa_evidence_insufficient).
% s293: In 2013 the American College of Emergency Medicine refuted the American Academy of Emergency Medicine's position that objective evidence reg
identified_in_year(refutation,2013).
acknowledged(american_college_emergency_medicine,evidence_for_tpa).
debate_continues(tpa_ischemic_stroke).
refuted(american_college_emergency_medicine,aaem_position).
position(american_academy_emergency_medicine,tpa_evidence_insufficient).
% s294: Intra-arterial fibrinolysis, where a catheter is passed up an artery into the brain and the medication is injected at the site of thrombosis
improves(intra_arterial_fibrinolysis,acute_ischemic_stroke_outcome).
method(intra_arterial_fibrinolysis,catheter_injection).
injection_site(intra_arterial_fibrinolysis,thrombosis_site).
% s295: Mechanical removal of the blood clot causing the ischemic stroke, called mechanical thrombectomy, is a potential treatment for occlusion of 
{ treats(mechanical_thrombectomy,large_artery_occlusion) }.
example_of(middle_cerebral_artery,large_artery).
removes(mechanical_thrombectomy,thrombus).
% s296: In 2015, one review demonstrated the safety and efficacy of this procedure if performed within 12 hours of the onset of symptoms.
identified_in_year(review,2015).
demonstrated(review,safety_and_efficacy,mechanical_thrombectomy,time_since_onset(below,12,hours)).
% s297: Mechanical thrombectomy did not change the risk of death but did reduce disability compared to the use of intravenous thrombolysis, which is
-affects(mechanical_thrombectomy,death_risk).
reduces(mechanical_thrombectomy,disability).
compared_with(mechanical_thrombectomy,intravenous_thrombolysis).
used_in(intravenous_thrombolysis,thrombectomy_evaluated_patient) :- not -used_in(intravenous_thrombolysis,thrombectomy_evaluated_patient).
% s298: Certain stroke cases may benefit from thrombectomy up to 24 hours after the onset of symptoms.
{ benefits(certain_stroke_case,thrombectomy,time_since_onset(at_most,24,hours)) }.
% s299: Stroke affecting large portions of the brain can cause significant brain swelling with secondary brain injury in surrounding tissue.
{ causes(large_stroke,brain_swelling) }.
{ causes(brain_swelling,secondary_brain_injury) }.
% s300: This phenomenon is mainly encountered in stroke affecting brain tissue dependent upon the middle cerebral artery for blood supply and is als
mainly_encountered_in(brain_swelling,middle_cerebral_artery_stroke).
also_called(brain_swelling,malignant_cerebral_infarction).
carries(malignant_cerebral_infarction,dismal_prognosis).
% s301: Relief of the pressure may be attempted with medication, but some require hemicraniectomy, the temporary surgical removal of the skull on on
{ attempted(medication,pressure_relief) }.
proportion(malignant_cerebral_infarction_patient,require_hemicraniectomy,some).
defined_as(hemicraniectomy,skull_removal).
duration(hemicraniectomy,temporary).
extent(hemicraniectomy,one_side_of_head).
% s302: Hemicraniectomy decreases the risk of death, although some people – who would otherwise have died – survive with disability.
decreases_risk(hemicraniectomy,death).
proportion(hemicraniectomy_survivor,survive_with_disability,some).
% s303: People with intracerebral hemorrhage require supportive care, including blood pressure control if required.
requires(intracerebral_hemorrhage,supportive_care).
requires_if_needed(intracerebral_hemorrhage,blood_pressure_control).
% s304: People with intracerebral hemorrhage are monitored for changes in the level of consciousness, and their blood sugar and oxygenation are kept
monitored(intracerebral_hemorrhage,consciousness_level).
kept_optimal(intracerebral_hemorrhage,blood_sugar).
kept_optimal(intracerebral_hemorrhage,oxygenation).
% s305: Anticoagulants and antithrombotics can make bleeding worse and are generally discontinued (and reversed if possible) in people with intracer
{ worsens(anticoagulant,bleeding) }.
{ worsens(antithrombotic,bleeding) }.
discontinued(anticoagulant,intracerebral_hemorrhage) :- not -discontinued(anticoagulant,intracerebral_hemorrhage).
discontinued(antithrombotic,intracerebral_hemorrhage) :- not -discontinued(antithrombotic,intracerebral_hemorrhage).
{ reversed(anticoagulant,intracerebral_hemorrhage) }.
% s306: Bundled implementation of these supportive measures for intracerebral hemorrhage — including early blood pressure control, glucose and tempe
improves(bundled_supportive_measures,functional_outcome,intracerebral_hemorrhage).
part_of(early_blood_pressure_control,bundled_supportive_measures).
part_of(glucose_management,bundled_supportive_measures).
part_of(temperature_management,bundled_supportive_measures).
part_of(anticoagulation_reversal,bundled_supportive_measures).
shown_in(bundled_supportive_measures,randomised_trial).
shown_in(bundled_supportive_measures,real_world_data).
source_type(real_world_data,population_based).
% s307: A proportion of people with intracerebral hemorrhage may benefit from neurosurgical intervention to remove the blood and treat the underlyin
proportion(intracerebral_hemorrhage_patient,benefit_from_neurosurgery,some).
purpose(neurosurgery,remove_blood).
purpose(neurosurgery,treat_underlying_cause).
depends_on(neurosurgery_benefit,hemorrhage_location).
depends_on(neurosurgery_benefit,hemorrhage_size).
depends_on(neurosurgery_benefit,patient_factor).
ongoing_research(neurosurgery_benefit).
% s308: In subarachnoid hemorrhage, early treatment for underlying cerebral aneurysms may reduce the risk of further hemorrhages.
{ reduces_risk(early_aneurysm_treatment,further_hemorrhage,subarachnoid_hemorrhage) }.
% s309: Depending on the site of the aneurysm, early treatment of the aneurysm may be by surgery that involves opening the skull or endovascularly (
depends_on(aneurysm_treatment_method,aneurysm_site).
{ method(early_aneurysm_treatment,open_skull_surgery) }.
{ method(early_aneurysm_treatment,endovascular) }.
% s310: Ideally, people who have had stroke are admitted to a "stroke unit", a ward or dedicated area in a hospital staffed by nurses and therapists
ideally_admitted(stroke_patient,stroke_unit).
is_a(stroke_unit,ward).
staffed_by(stroke_unit,nurse).
staffed_by(stroke_unit,therapist).
experienced_in(stroke_unit_staff,stroke_treatment).
% s311: It has been shown that people with stroke admitted to stroke units have a higher chance of surviving than those admitted elsewhere in hospit
higher_chance_survival(stroke_unit,other_hospital_ward).
shown(higher_chance_survival).
holds_even_if(higher_chance_survival,doctors_without_stroke_experience).
% s312: Nursing care is fundamental in maintaining skin care, feeding, hydration, positioning, and monitoring vital signs such as temperature, pulse
fundamental_in(nursing_care,skin_care).
fundamental_in(nursing_care,feeding).
fundamental_in(nursing_care,hydration).
fundamental_in(nursing_care,positioning).
fundamental_in(nursing_care,vital_signs_monitoring).
example_of(temperature,vital_sign).
example_of(pulse,vital_sign).
example_of(blood_pressure,vital_sign).
% s313: Stroke rehabilitation is the process by which those with disabling stroke undergo treatment to help them return to normal life as much as po
process_for(stroke_rehabilitation,disabling_stroke_patient).
aims_to(stroke_rehabilitation,return_to_normal_life).
method(stroke_rehabilitation,regain_skills).
method(stroke_rehabilitation,relearn_skills).
% s314: Stroke rehabilitation also aims to help the survivor understand and adapt to difficulties, prevent secondary complications, and educate fami
aims_to(stroke_rehabilitation,help_survivor_understand_difficulties).
aims_to(stroke_rehabilitation,help_survivor_adapt).
aims_to(stroke_rehabilitation,prevent_secondary_complications).
aims_to(stroke_rehabilitation,educate_family_supporting_role).
% s315: Stroke rehabilitation should begin almost immediately with a multidisciplinary approach.
should_begin(stroke_rehabilitation,almost_immediately).
approach(stroke_rehabilitation,multidisciplinary).
% s316: The stroke rehabilitation team may involve physicians trained in rehabilitation medicine, neurologists, clinical pharmacists, nursing staff,
{ team_member(stroke_rehabilitation,rehabilitation_physician) }.
{ team_member(stroke_rehabilitation,neurologist) }.
{ team_member(stroke_rehabilitation,clinical_pharmacist) }.
{ team_member(stroke_rehabilitation,nursing_staff) }.
{ team_member(stroke_rehabilitation,physiotherapist) }.
{ team_member(stroke_rehabilitation,occupational_therapist) }.
{ team_member(stroke_rehabilitation,speech_language_pathologist) }.
{ team_member(stroke_rehabilitation,orthotist) }.
% s317: Some stroke rehabilitation teams may also include psychologists and social workers, since at least one-third of people affected by stroke ma
{ team_member(stroke_rehabilitation,psychologist) }.
{ team_member(stroke_rehabilitation,social_worker) }.
proportion_ratio(stroke_patient,post_stroke_depression,at_least,1,3).
reason_for(post_stroke_depression,psychologist).
reason_for(post_stroke_depression,social_worker).
% s318: Validated instruments such as the Barthel scale may be used to assess the likelihood of a person who has had stroke being able to manage at 
{ used_to_assess(barthel_scale,home_management_after_discharge) }.
is_a(barthel_scale,validated_instrument).
% s319: Stroke rehabilitation should be started as quickly as possible and can last anywhere from a few days to over a year.
should_start(stroke_rehabilitation,as_quickly_as_possible).
{ duration(stroke_rehabilitation,between,few_days,over_year) }.
% s320: Most return of function after stroke is seen in the first few months, and then improvement falls off with the "window" considered officially
proportion(function_return_after_stroke,seen_in_first_months,most).
occurs_in(function_return_after_stroke,first_few_months).
falls_off(improvement,after_first_months) :- not -falls_off(improvement,after_first_months).
considered_closed(rehabilitation_window,after,6,months).
considered_by(rehabilitation_window_closed,us_state_rehabilitation_units).
considered_by(rehabilitation_window_closed,others).
chance(further_improvement,after_window,little).
% s321: However, some people who have had stroke have reported that they continue to improve for years, regaining and strengthening abilities like w
reported_by(stroke_patient,continued_improvement_for_years).
regains(stroke_patient,writing).
regains(stroke_patient,walking).
regains(stroke_patient,running).
regains(stroke_patient,talking).
strengthens(stroke_patient,writing).
strengthens(stroke_patient,walking).
strengthens(stroke_patient,running).
strengthens(stroke_patient,talking).
proportion(stroke_patient,continue_improving,some).
improvement_duration(stroke_patient,years).
% s322: Daily rehabilitation exercises should continue to be part of the daily routine for people who have had stroke.
should_continue(stroke_patient,daily_rehabilitation_exercise,daily).
part_of(daily_rehabilitation_exercise,daily_routine).
% s323: Complete recovery from stroke is unusual but not impossible and most people will improve to some extent: proper diet and exercise are known 
-complete_recovery(stroke) :- not complete_recovery(stroke).
{ complete_recovery(stroke) }.
proportion(stroke_patient,improve_to_some_extent,most).
helps(proper_diet,brain_recovery).
helps(exercise,brain_recovery).
known(helps(proper_diet,brain_recovery)).
known(helps(exercise,brain_recovery)).
% s324: The body of evidence is uncertain on the efficacy of cognitive rehabilitation for reducing the disabling effects of neglect and increasing i
unproven(cognitive_rehabilitation,increasing_independence).
evidence_certainty(cognitive_rehabilitation,neglect_disabling_effect,uncertain).
purpose(cognitive_rehabilitation,reduce_neglect_effect).
% s325: However, there is limited evidence that cognitive rehabilitation may have an immediate beneficial effect on tests of neglect.
{ beneficial_effect(cognitive_rehabilitation,neglect_tests,immediate) }.
evidence_level(cognitive_rehabilitation,neglect_test_benefit,limited).
% s326: Overall, no rehabilitation approach can be supported by evidence for spatial neglect.
-supported_by_evidence(rehabilitation_approach,spatial_neglect).
% s327: The body of evidence is uncertain whether the use of rehabilitation can improve on-road driving skills following stroke.
evidence_certainty(rehabilitation,driving_skill,uncertain).
setting(driving_skill,on_road).
condition_of(driving_skill,stroke).
% s328: There is limited evidence that training on a driving simulator will improve performance on recognizing road signs after training.
evidence_level(driving_simulator_training,improving_road_sign_recognition,limited).
improves(driving_simulator_training,road_sign_recognition).
% s329: The findings on rehabilitation and driving skills after stroke are based on low-quality evidence as further research is needed involving lar
evidence_quality(rehabilitation_and_driving_skills,low).
requires_further_research(rehabilitation_and_driving_skills,large_participant_numbers).
% s330: Based on low quality evidence, it is uncertain whether yoga has a significant benefit for stroke rehabilitation on measures of quality of li
evidence_certainty(yoga,significant_benefit_in_balance,uncertain).
evidence_certainty(yoga,significant_benefit_in_strength,uncertain).
evidence_certainty(yoga,significant_benefit_in_endurance,uncertain).
evidence_certainty(yoga,significant_benefit_in_pain,uncertain).
evidence_quality(yoga,low).
evidence_certainty(yoga,quality_of_life_benefit,uncertain).
evidence_certainty(yoga,disability_score_benefit,uncertain).
% s331: Yoga may reduce anxiety and could be included as part of patient-centred stroke rehabilitation.
{ reduces(yoga,anxiety) }.
{ included_in(yoga,patient_centred_stroke_rehabilitation) }.
% s332: Further research is needed assessing the benefits and safety of yoga in stroke rehabilitation.
requires_further_research(yoga,benefits_in_stroke_rehabilitation).
requires_further_research(yoga,safety_in_stroke_rehabilitation).
% s333: Low-quality evidence suggests that action observation (a type of physiotherapy that is meant to improve neural plasticity through the mirror
evidence_quality(action_observation,low).
is_a(action_observation,physiotherapy).
intended_to(action_observation,improve_neural_plasticity).
acts_through(action_observation,mirror_neuron_system).
{ benefit(action_observation,some) }.
-has_effect(action_observation,significant_adverse_effect).
{ -clinically_significant(benefit_of_action_observation) }.
requires_further_research(action_observation,benefit).
% s334: The body of scientific evidence is uncertain on the effectiveness of cognitive rehabilitation for attention deficits in patients following s
evidence_certainty(cognitive_rehabilitation,effectiveness_for_attention_deficit,uncertain).
% s335: While there may be an immediate effect of cognitive rehabilitation after treatment on attention, the findings are based on low to moderate q
{ immediate_effect(cognitive_rehabilitation,attention) }.
evidence_quality(cognitive_rehabilitation_attention_findings,low_to_moderate).
study_number(cognitive_rehabilitation_attention_findings,small).
% s336: Further research is needed to assess whether the effect of cognitive rehabilitation on attention can be sustained in day-to-day tasks requir
requires_further_research(cognitive_rehabilitation,attention_effect).
sustained_in(attention_effect,daily_task).
% s337: The latest evidence supports the short-term benefits of motor imagery (MI) on walking speed in individuals who have had stroke, in compariso
compared_with(motor_imagery,other_therapy).
supports_evidence(latest_evidence,motor_imagery,walking_speed_benefit).
duration_of_benefit(walking_speed_benefit,short_term).
% s338: MI does not improve motor function after stroke and does not seem to cause significant adverse events.
-improves(motor_imagery,motor_function_after_stroke).
-causes(motor_imagery,significant_adverse_effect) :- not causes(motor_imagery,significant_adverse_effect).
% s339: The findings on motor imagery (MI) are based on low-quality evidence as further research is needed to estimate the effect of MI on walking e
evidence_quality(motor_imagery,low).
requires_further_research(motor_imagery,effect_on_walking_endurance).
requires_further_research(motor_imagery,personal_assistance_dependence).
% s340: Physical and occupational therapy have overlapping areas of expertise; however, physical therapy focuses on joint range of motion and streng
overlapping_expertise(physical_therapy,occupational_therapy).
focuses_on(physical_therapy,joint_range_of_motion).
focuses_on(physical_therapy,strength).
method(physical_therapy,exercise).
method(physical_therapy,relearning_functional_tasks).
functional_task(bed_mobility).
functional_task(transferring).
functional_task(walking).
functional_task(other_gross_motor_function).
relearned_in(functional_task,physical_therapy).
% s341: Physiotherapists can also work with people who have had stroke to improve awareness and use of the hemiplegic side.
{ improves(physiotherapist,awareness_of_hemiplegic_side) }.
{ improves(physiotherapist,use_of_hemiplegic_side) }.
% s342: Stroke rehabilitation involves working on the ability to produce strong movements or the ability to perform tasks using normal patterns.
involves(stroke_rehabilitation,strong_movement_ability).
involves(stroke_rehabilitation,task_performance_ability).
pattern_of(task_performance_ability,normal).
% s343: In stroke rehabilitation, emphasis is often concentrated on functional tasks and people's goals.
emphasis(stroke_rehabilitation,functional_task) :- not -emphasis(stroke_rehabilitation,functional_task).
emphasis(stroke_rehabilitation,patient_goal) :- not -emphasis(stroke_rehabilitation,patient_goal).
% s344: One example physiotherapists employ to promote motor learning involves constraint-induced movement therapy.
employs(physiotherapist,constraint_induced_movement_therapy).
used_to(constraint_induced_movement_therapy,promote_motor_learning).
% s345: Through continuous practice during constraint-induced movement therapy, the person relearns to use and adapt the hemiplegic limb during func
relearns(stroke_patient,use_of_hemiplegic_limb,through_continuous_practice).
adapts(stroke_patient,hemiplegic_limb,through_continuous_practice).
creates(constraint_induced_movement_therapy,lasting_change).
% s346: Physical therapy is effective for recovery of function and mobility after stroke.
effective_for(physical_therapy,function_recovery_after_stroke).
effective_for(physical_therapy,mobility_recovery_after_stroke).
% s347: Occupational therapy is involved in training to help relearn everyday activities known as the activities of daily living (ADLs) such as eati
is_a(eating,activity_of_daily_living).
is_a(drinking,activity_of_daily_living).
is_a(dressing,activity_of_daily_living).
is_a(bathing,activity_of_daily_living).
is_a(cooking,activity_of_daily_living).
is_a(reading,activity_of_daily_living).
is_a(writing,activity_of_daily_living).
is_a(toileting,activity_of_daily_living).
involved_in(occupational_therapy,training,activity_of_daily_living).
used_to(training,relearn,activity_of_daily_living).
% s348: Many times stroke survivors suffer from a motor decline on both arms, although one is usually more impaired.
motor_decline(stroke_survivor,both_arms) :- not -motor_decline(stroke_survivor,both_arms).
more_impaired(stroke_survivor,one_arm) :- not -more_impaired(stroke_survivor,one_arm).
% s349: The question of whether stroke survivors should focus on the more impaired arm or instead strengthen the arm that is less impaired is being 
under_study(stroke_survivor,strengthen_less_impaired_arm).
under_study(stroke_survivor,impaired_arm_focus).
% s350: Approaches to helping people with urinary incontinence include physical therapy, cognitive therapy, and specialized interventions with exper
approach_for(physical_therapy,urinary_incontinence).
approach_for(cognitive_therapy,urinary_incontinence).
approach_for(specialized_intervention,urinary_incontinence).
effectiveness(approaches,urinary_incontinence_after_stroke,unclear).
% s351: Treatment of spasticity related to stroke often involves early mobilizations, commonly performed by a physiotherapist, combined with elongat
involves(spasticity_treatment,early_mobilization) :- not -involves(spasticity_treatment,early_mobilization).
performed_by(early_mobilization,physiotherapist) :- not -performed_by(early_mobilization,physiotherapist).
combined_with(early_mobilization,elongation_of_spastic_muscles).
combined_with(early_mobilization,sustained_stretching).
performed_in(sustained_stretching,different_position).
% s352: Gaining initial improvement in range of motion in spasticity related to stroke is often achieved through rhythmic rotational patterns associ
associated_with(rhythmic_rotational_pattern,affected_limb).
achieves(rhythmic_rotational_pattern,range_motion_improvement) :- not -achieves(rhythmic_rotational_pattern,range_motion_improvement).
stage_of(range_motion_improvement,initial).
% s353: After full range of motion has been achieved by the therapist, the affected limb should be positioned in the lengthened positions to prevent
used_to(lengthened_positioning,prevent_contracture).
used_to(lengthened_positioning,prevent_skin_breakdown).
used_to(lengthened_positioning,prevent_limb_disuse).
used_with(lengthened_positioning,splint).
used_to(splint,stabilize_joint).
should_be(affected_limb,lengthened_position).
applies_after(lengthened_position,full_range_motion).
performed_after(lengthened_position,therapist_achievement).
% s354: Cold ice wraps or ice packs may briefly relieve spasticity by temporarily reducing neural firing rates.
{ relieves(cold_ice_wrap,spasticity,briefly) }.
{ relieves(ice_pack,spasticity,briefly) }.
reduces(cold_ice_wrap,neural_firing_rate,temporarily).
reduces(ice_pack,neural_firing_rate,temporarily).
% s355: Physical therapy is sometimes suggested for people who experience sexual dysfunction following stroke.
{ suggested_for(physical_therapy,sexual_dysfunction_after_stroke) }.
% s356: Electrical stimulation to the antagonist muscles or vibrations has also been used with some success.
used_with_success(vibration,spasticity,some).
used_with_success(antagonist_muscle_stimulation,spasticity,some).
% s357: Evidence suggests that electrical stimulation can improve muscle strength after stroke.
improves(electrical_stimulation,muscle_strength_after_stroke).
% s358: Cyclical electrical stimulation has shown moderate benefits for increasing strength compared with no treatment, while functional electrical 
benefit(cyclical_electrical_stimulation,increasing_strength,moderate).
compared_with(cyclical_electrical_stimulation,no_treatment).
{ additional_benefit(functional_electrical_stimulation,task_practice,small) }.
% s359: With the prevalence of vision problems increasing with age in stroke patients, the overall effect of interventions for age-related visual pr
increases_with_age(vision_problem_prevalence,stroke_patient).
effect_certainty(intervention,age_related_visual_problem,uncertain).
% s360: It is also not sure whether people with stroke respond differently from the general population when treating eye problems.
uncertain(stroke_patient_response,eye_problem_treatment).
compared_with(stroke_patient_response,general_population).
% s361: Further research in this area is needed as the body of evidence is very low quality.
requires_further_research(eye_problem_treatment,evidence).
evidence_quality(eye_problem_treatment,very_low).
% s362: Speech and language therapy is appropriate for people with the speech production disorders: dysarthria and apraxia of speech, aphasia, cogni
appropriate_for(speech_and_language_therapy,dysarthria).
appropriate_for(speech_and_language_therapy,apraxia_of_speech).
appropriate_for(speech_and_language_therapy,aphasia).
appropriate_for(speech_and_language_therapy,cognitive_communication_impairment).
appropriate_for(speech_and_language_therapy,dysphagia).
% s363: Speech and language therapy for aphasia following stroke improves functional communication, reading, writing and expressive language.
improves(speech_and_language_therapy,functional_communication_in_aphasia).
improves(speech_and_language_therapy,reading_in_aphasia).
improves(speech_and_language_therapy,writing_in_aphasia).
improves(speech_and_language_therapy,expressive_language_in_aphasia).
% s364: Speech and language therapy that is higher intensity, higher dose or provided over a long duration of time leads to significantly better fun
leads_to(higher_intensity_therapy,better_functional_communication,significantly).
leads_to(higher_dose_therapy,better_functional_communication,significantly).
leads_to(longer_duration_therapy,better_functional_communication,significantly).
{ more_likely_dropout(high_intensity_therapy) }.
therapy_intensity(high_intensity_therapy,up_to,15,hours,weekly).
% s365: A total of 20–50 hours of speech and language therapy is necessary for the best recovery.
necessary_for(speech_and_language_therapy,best_recovery,between,20,50,hours).
% s366: The most improvement happens when 2–5 hours of speech and language therapy is provided each week over 4–5 days.
most_improvement(speech_and_language_therapy,weekly_dose,between,2,5,hours).
most_improvement(speech_and_language_therapy,days_per_week,between,4,5,days).
% s367: Recovery is further improved when besides the speech and language therapy people practice tasks at home.
improves_further(home_task_practice,recovery).
combined_with(home_task_practice,speech_and_language_therapy).
% s368: Speech and language therapy is also effective if the therapy is delivered online through video or by a family member who has been trained by
effective(speech_and_language_therapy,online_video_delivery).
effective(speech_and_language_therapy,trained_family_delivery).
% s369: Recovery with therapy for aphasia is also dependent on the recency of stroke and the age of the person.
depends_on(aphasia_therapy_recovery,recency_of_stroke).
depends_on(aphasia_therapy_recovery,age_of_person).
% s370: Receiving therapy for aphasia within a month after the stroke leads to the greatest improvements.
greatest_improvement(aphasia_therapy,start_within,1,months).
% s371: 3 or 6 months after the stroke more therapy for aphasia will be needed but symptoms can still be improved.
needed_more(aphasia_therapy,start_after,3,months).
needed_more(aphasia_therapy,start_after,6,months).
{ improves(aphasia_therapy,symptom,late_start) }.
% s372: People with aphasia who are younger than 55 years are the most likely to improve but people older than 75 years can still get better with th
most_likely_to_improve(aphasia_patient,age(below,55,years)).
{ improves_with_therapy(aphasia_patient,age(above,75,years)) }.
% s373: People who have had a stroke may have particular problems, such as dysphagia, which can cause swallowed material to pass into the lungs and 
{ problem(stroke_patient,dysphagia) }.
{ causes(dysphagia,swallowed_material_in_lungs) }.
{ causes(dysphagia,aspiration_pneumonia) }.
% s374: Dysphagia may improve with time, but in the interim, a nasogastric tube may be inserted, enabling liquid food to be given directly into the 
{ improves_with_time(dysphagia) }.
{ inserted(nasogastric_tube,during_interim) }.
enables(nasogastric_tube,liquid_food_into_stomach).
% s375: If swallowing is still deemed unsafe, then a percutaneous endoscopic gastrostomy (PEG) tube is passed, and the PEG tube can remain indefinit
passed_if(peg_tube,swallowing_unsafe).
{ remains_indefinitely(peg_tube) }.
% s376: Swallowing therapy has mixed results as of 2018.
results(swallowing_therapy,mixed,2018).
% s377: Often, assistive technology such as wheelchairs, walkers and canes may be beneficial.
is_a(wheelchair,assistive_technology).
is_a(walker,assistive_technology).
is_a(cane,assistive_technology).
{ beneficial(assistive_technology) }.
beneficial(assistive_technology) :- not -beneficial(assistive_technology).
% s378: Many mobility problems after stroke can be improved by the use of ankle-foot orthoses.
proportion(mobility_problem_after_stroke,improved_by_orthosis,many).
% s379: Stroke can also reduce people's general fitness.
{ reduces(stroke,general_fitness) }.
% s380: Reduced fitness after stroke can reduce capacity for rehabilitation as well as general health.
{ reduces(reduced_fitness,rehabilitation_capacity) }.
{ reduces(reduced_fitness,general_health) }.
% s381: Physical exercises as part of a rehabilitation program following stroke appear safe.
safe(physical_exercise,stroke_rehabilitation).
% s382: Cardiorespiratory fitness training that involves walking in rehabilitation after stroke can improve speed, tolerance and independence during
{ improves(cardiorespiratory_fitness_training,walking_speed) }.
{ improves(cardiorespiratory_fitness_training,walking_tolerance) }.
{ improves(cardiorespiratory_fitness_training,walking_independence) }.
{ improves(cardiorespiratory_fitness_training,balance) }.
% s383: There are inadequate long-term data about the effects of exercise and training on death, dependence and disability after stroke.
evidence_amount(exercise_death_data,inadequate).
evidence_amount(exercise_dependence_data,inadequate).
evidence_amount(exercise_disability_data,inadequate).
% s384: The future areas of research on exercise after stroke may concentrate on the optimal exercise prescription and long-term health benefits of 
{ future_research_area(exercise_after_stroke,optimal_exercise_prescription) }.
{ future_research_area(exercise_after_stroke,long_term_health_benefit) }.
% s385: The effect of physical training on cognition after stroke also may be studied further.
{ further_study(physical_training,cognition_after_stroke) }.
% s386: The ability to walk independently in their community, indoors or outdoors, is important following stroke.
important_following(independent_walking_in_community,stroke).
location(independent_walking,indoors).
location(independent_walking,outdoors).
% s387: Although no negative effects have been reported, it is unclear if outcomes can improve with these walking programs when compared to usual tr
-reported(negative_effect,walking_program).
unclear(improves(walking_program,outcome,usual_treatment)).
% s388: Some current and future therapy methods for stroke include the use of virtual reality and video games for rehabilitation.
includes_method(stroke_therapy,virtual_reality,rehabilitation).
includes_method(stroke_therapy,video_game,rehabilitation).
status(virtual_reality,current_and_future).
status(video_game,current_and_future).
% s389: Virtual reality and video games as forms of rehabilitation offer potential for motivating people to perform specific therapy tasks that many
{ motivates(virtual_reality,people,specific_therapy_task) }.
{ motivates(video_game,people,specific_therapy_task) }.
-motivates(other_rehabilitation_form,people,specific_therapy_task) :- proportion_note(other_rehabilitation_form,many).
proportion(other_rehabilitation_form,not_motivating,many).
-motivates(other_rehabilitation_form,people,therapy_task).
% s390: A 2025 systematic review update found moderate to low-certainty evidence supporting the benefits of virtual reality and interactive video ga
found_in_year(systematic_review_update,2025).
evidence_certainty(virtual_reality,gait_speed,moderate_to_low).
evidence_certainty(virtual_reality,balance,moderate_to_low).
evidence_certainty(virtual_reality,participation,moderate_to_low).
evidence_certainty(virtual_reality,quality_of_life,moderate_to_low).
evidence_certainty(video_game,gait_speed,moderate_to_low).
evidence_certainty(video_game,balance,moderate_to_low).
evidence_certainty(video_game,participation,moderate_to_low).
evidence_certainty(video_game,quality_of_life,moderate_to_low).
improves(virtual_reality,gait_speed).
improves(virtual_reality,balance).
improves(virtual_reality,participation).
improves(virtual_reality,quality_of_life).
improves(video_game,gait_speed).
improves(video_game,balance).
improves(video_game,participation).
improves(video_game,quality_of_life).
% s391: Many clinics and hospitals are adopting the use of these off-the-shelf virtual reality and video gaming devices for exercise, social interac
used_for(virtual_reality,exercise).
used_for(virtual_reality,social_interaction).
used_for(virtual_reality,rehabilitation).
used_for(video_game,exercise).
used_for(video_game,social_interaction).
used_for(video_game,rehabilitation).
adopted_because(virtual_reality,affordable).
adopted_because(virtual_reality,accessible).
adopted_because(video_game,affordable).
adopted_because(video_game,accessible).
usable_in(virtual_reality,clinic).
usable_in(virtual_reality,home).
has_many(clinic,adopter,many).
adopts(clinic,virtual_reality).
adopts(clinic,video_game).
has_many(hospital,adopter,many).
adopts(hospital,virtual_reality).
adopts(hospital,video_game).
adopted_because(virtual_reality,usable_in_clinic).
adopted_because(virtual_reality,usable_at_home).
adopted_because(video_game,usable_in_clinic).
adopted_because(video_game,usable_at_home).
% s392: Mirror therapy is associated with improved motor function of the upper extremity in people who have had a stroke.
associated_with(mirror_therapy,improved_function,upper_extremity_motor).
applies_to(mirror_therapy,stroke_survivor).
% s393: Other non-invasive rehabilitation methods used to augment physical therapy of motor function in people recovering from stroke include neurot
used_to_augment(neurotherapy,physical_therapy,motor_function,stroke).
is_a(neurotherapy,non_invasive_rehabilitation_method).
example_of(transcranial_magnetic_stimulation,neurotherapy).
example_of(transcranial_direct_current_stimulation,neurotherapy).
% s394: and robotic therapies.
used_to_augment(robotic_therapy,physical_therapy,motor_function,stroke).
is_a(robotic_therapy,non_invasive_rehabilitation_method).
% s395: Constraint‐induced movement therapy (CIMT), mental practice, mirror therapy, interventions for sensory impairment, virtual reality and a rel
{ effective_for(constraint_induced_movement_therapy,upper_limb_function) }.
{ effective_for(mental_practice,upper_limb_function) }.
{ effective_for(mirror_therapy,upper_limb_function) }.
{ effective_for(sensory_impairment_intervention,upper_limb_function) }.
{ effective_for(virtual_reality,upper_limb_function) }.
{ effective_for(repetitive_task_practice,upper_limb_function) }.
dose(repetitive_task_practice,relatively_high).
% s396: However, further primary research, specifically on CIMT, mental practice, mirror therapy, and virtual reality, is needed.
needed(further_primary_research,constraint_induced_movement_therapy).
needed(further_primary_research,mental_practice).
needed(further_primary_research,mirror_therapy).
needed(further_primary_research,virtual_reality).
% s397: Clinical studies confirm the importance of orthoses in stroke rehabilitation.
confirms_importance(clinical_study,orthosis,stroke_rehabilitation).
% s398: The orthosis supports the therapeutic applications and also helps to mobilize the stroke patient at an early stage.
supports(orthosis,therapeutic_application).
helps_mobilize(orthosis,stroke_patient,early_stage).
% s399: With the help of an orthosis, physiological standing and walking can be learned again after stroke, and late health consequences caused by a
{ learned_again(physiological_standing,stroke) } :- uses(stroke_patient,orthosis).
{ learned_again(physiological_walking,stroke) } :- uses(stroke_patient,orthosis).
{ prevented(late_health_consequence,orthosis) }.
due_to(late_health_consequence,wrong_gait_pattern).
% s400: A treatment with an orthosis can therefore be used to support stroke therapy.
{ used_to_support(orthosis_treatment,stroke_therapy) }.
% s401: Stroke can affect the ability to live independently and with quality.
{ affects(stroke,ability_to_live_independently) }.
{ affects(stroke,quality_of_life) }.
% s402: Self-management programs are a special training that educates stroke survivors about stroke and its consequences, helps them acquire skills 
is_a(self_management_program,special_training).
educates(self_management_program,stroke_survivor,stroke).
educates(self_management_program,stroke_survivor,stroke_consequence).
helps(self_management_program,stroke_survivor,acquire_coping_skill).
helps(self_management_program,stroke_survivor,set_own_goal).
helps(self_management_program,stroke_survivor,meet_own_goal).
during(self_management_program,recovery_process).
% s403: Self-management programs are tailored to the target audience and led by someone trained and expert in stroke and its consequences (most comm
tailored_to(self_management_program,target_audience).
led_by(self_management_program,stroke_expert).
trained_in(stroke_expert,stroke).
is_a(stroke_expert,professional) :- not -is_a(stroke_expert,professional).
{ is_a(stroke_expert,stroke_survivor) }.
{ is_a(stroke_expert,peer) }.
% s404: A 2016 review reported that self-management programs improve the quality of life after stroke, without negative effects.
reported_in_year(review,2016).
-has_effect(self_management_program,negative).
improves(self_management_program,quality_of_life).
after(quality_of_life,stroke).
% s405: People with stroke felt more empowered, happy, and satisfied with life after participating in self-management program training.
feels(people_with_stroke,empowered,more) :- participated(people_with_stroke,self_management_program).
feels(people_with_stroke,happy,more) :- participated(people_with_stroke,self_management_program).
feels(people_with_stroke,satisfied_with_life,more) :- participated(people_with_stroke,self_management_program).
% s406: Disability affects 75% of stroke survivors enough to decrease their ability to work.
proportion_percent(stroke_survivor,disability_decreasing_work_ability,75,percent).
% s407: Stroke can affect people physically, mentally, emotionally, or a combination of the three.
{ affects(stroke,people,physically) }.
{ affects(stroke,people,mentally) }.
{ affects(stroke,people,emotionally) }.
% s408: The results of stroke vary widely depending on the size and location of the lesion.
varies_with(stroke_result,lesion_size).
varies_with(stroke_result,lesion_location).
varies(stroke_result,widely).
% s409: Some of the physical disabilities that can result from stroke include muscle weakness, numbness, pressure sores, pneumonia, incontinence, ap
{ result_of(muscle_weakness,stroke) }.
{ result_of(numbness,stroke) }.
{ result_of(pressure_sore,stroke) }.
{ result_of(pneumonia,stroke) }.
{ result_of(incontinence,stroke) }.
{ result_of(apraxia,stroke) }.
{ result_of(difficulty_in_daily_activities,stroke) }.
{ result_of(appetite_loss,stroke) }.
{ result_of(speech_loss,stroke) }.
{ result_of(vision_loss,stroke) }.
{ result_of(pain,stroke) }.
is_a(muscle_weakness,physical_disability).
defined_as(apraxia,inability_to_move).
inability_object(apraxia,learned_movement).
% s410: If the stroke is severe enough, or in a certain location such as parts of the brainstem, coma or death can result.
result(coma,stroke) :- severe(stroke).
result(death,stroke) :- severe(stroke).
result(coma,stroke) :- location(stroke,brainstem).
result(death,stroke) :- location(stroke,brainstem).
% s411: Up to 10% of people following stroke develop seizures, most commonly in the week subsequent to the event; the severity of the stroke increas
max_proportion(stroke_patient,seizure,10,percent).
timing(seizure,first_week_after_stroke) :- not -timing(seizure,first_week_after_stroke).
increases_likelihood(stroke_severity,seizure).
% s412: An estimated 15% of people experience urinary incontinence for more than a year following stroke.
duration_proportion(stroke_patient,urinary_incontinence,15,percent,above,1,years).
estimated(duration_proportion).
% s413: 50% of people have a decline in sexual function (sexual dysfunction) following stroke.
proportion_percent(stroke_patient,sexual_dysfunction,50,percent).
is_a(sexual_dysfunction,decline_in_sexual_function).
% s414: Emotional and mental dysfunctions after stroke correspond to areas in the brain that have been damaged.
corresponds_to(emotional_dysfunction_after_stroke,damaged_brain_area).
corresponds_to(mental_dysfunction_after_stroke,damaged_brain_area).
% s415: Emotional problems following stroke can be due to direct damage to emotional centers in the brain or from frustration and difficulty adaptin
{ due_to(emotional_problem,frustration) }.
{ due_to(emotional_problem,difficulty_adapting_to_limitations) }.
{ due_to(emotional_problem,direct_damage) }.
{ damaged_part(emotional_problem,emotional_center) }.
% s416: Post-stroke emotional difficulties include anxiety, panic attacks, flat affect (failure to express emotions), mania, apathy, and psychosis.
includes(post_stroke_emotional_difficulty,anxiety).
includes(post_stroke_emotional_difficulty,panic_attack).
includes(post_stroke_emotional_difficulty,flat_affect).
includes(post_stroke_emotional_difficulty,mania).
includes(post_stroke_emotional_difficulty,apathy).
includes(post_stroke_emotional_difficulty,psychosis).
defined_as(flat_affect,failure_to_express_emotions).
% s417: Other post-stroke emotional difficulties may include a decreased ability to communicate emotions through facial expression, body language, a
{ includes(post_stroke_emotional_difficulty,decreased_emotional_communication) }.
communicated_through(emotion,facial_expression).
communicated_through(emotion,body_language).
communicated_through(emotion,voice).
% s418: Disruption in self-identity, relationships with others, and emotional well-being can lead to social consequences after stroke due to the lac
leads_to(disruption_in_self_identity,social_consequence).
leads_to(disruption_in_relationships,social_consequence).
due_to(social_consequence,lack_of_communication_ability).
leads_to(disruption_in_wellbeing,social_consequence).
aspect_of(wellbeing,emotional).
% s419: Many people who experience communication impairments after stroke find it more difficult to cope with the social issues rather than physical
proportion(people_with_communication_impairment,harder_social_coping,many).
harder_to_cope(social_issue,physical_impairment).
% s420: Broader aspects of care must address the emotional impact speech impairment has on those who experience difficulties with speech after strok
must_address(broader_care,emotional_impact).
impact_of(emotional_impact,speech_impairment).
% s421: Those who experience a stroke are at risk of paralysis, which could result in a self-disturbed body image, which may also lead to other soci
risk_of(stroke_survivor,paralysis).
{ leads_to(paralysis,disturbed_body_image) }.
{ leads_to(disturbed_body_image,social_issue) }.
% s422: 30-50% of stroke survivors develop post-stroke depression, which is characterized by lethargy, irritability, sleep disturbances, lowered sel
proportion_percent(stroke_survivor,post_stroke_depression,between,30,50,percent).
characterized_by(post_stroke_depression,lethargy).
characterized_by(post_stroke_depression,irritability).
characterized_by(post_stroke_depression,sleep_disturbance).
characterized_by(post_stroke_depression,lowered_self_esteem).
characterized_by(post_stroke_depression,withdrawal).
% s423: Post-stroke depression is most common in those with a stroke affecting the anterior parts of the brain or the basal ganglia, particularly on
most_common_in(post_stroke_depression,anterior_brain_stroke) :- not -most_common_in(post_stroke_depression,anterior_brain_stroke).
most_common_in(post_stroke_depression,basal_ganglia_stroke) :- not -most_common_in(post_stroke_depression,basal_ganglia_stroke).
particularly(most_common_in(post_stroke_depression,left_side)).
% s424: Post-stroke depression can reduce motivation and worsen outcomes, but can be treated with social and family support, psychotherapy, and, in 
{ reduces(post_stroke_depression,motivation) }.
{ worsens(post_stroke_depression,outcome) }.
{ treated_with(post_stroke_depression,social_support) }.
{ treated_with(post_stroke_depression,family_support) }.
{ treated_with(post_stroke_depression,psychotherapy) }.
{ treated_with(post_stroke_depression,antidepressant) } :- severe(post_stroke_depression).
% s425: Psychotherapy sessions may have a small effect on improving mood and preventing depression after stroke.
{ improves(psychotherapy,mood_after_stroke,small) }.
{ prevents(psychotherapy,depression_after_stroke,small) }.
% s426: Antidepressant medications may be useful for treating depression after stroke but are associated with central nervous system and gastrointes
{ useful_for(antidepressant,depression_after_stroke) }.
associated_with(antidepressant,gastrointestinal_adverse_event).
associated_with(antidepressant,adverse_event_cns).
% s427: Emotional lability, another consequence of stroke, causes the person to switch quickly between emotional highs and lows and to express emoti
consequence_of(emotional_lability,stroke).
causes(emotional_lability,inappropriate_emotional_expression).
causes(emotional_lability,quick_mood_switching).
switches_between(emotional_lability,emotional_high,emotional_low).
example(inappropriate_emotional_expression,excess_laughing).
example(inappropriate_emotional_expression,excess_crying).
provocation(inappropriate_emotional_expression,little_or_none).
% s428: While these expressions of emotion usually correspond to the person's actual emotions, a more severe form of emotional lability causes the a
corresponds_to(emotional_lability_expression,actual_emotion) :- not -corresponds_to(emotional_lability_expression,actual_emotion).
causes(severe_emotional_lability,pathological_laughing_and_crying).
independent_of(pathological_laughing_and_crying,context).
independent_of(pathological_laughing_and_crying,emotion).
% s429: Some people with emotional lability after stroke show the opposite of what they feel, for example crying when they are happy.
proportion(emotional_lability_patient,shows_opposite_of_feeling,some).
example(shows_opposite_of_feeling,crying_when_happy).
% s430: Emotional lability occurs in about 20% of those who have had a stroke.
proportion_percent(stroke_survivor,emotional_lability,20,percent).
approximately(proportion_percent).
% s431: Those with a right hemisphere stroke are more likely to have empathy problems, which can make communication harder.
more_likely(right_hemisphere_stroke,empathy_problem).
{ makes_harder(empathy_problem,communication) }.
% s432: Cognitive deficits resulting from stroke include perceptual disorders, aphasia, dementia, and problems with attention and memory.
includes(cognitive_deficit_from_stroke,perceptual_disorder).
includes(cognitive_deficit_from_stroke,aphasia).
includes(cognitive_deficit_from_stroke,dementia).
includes(cognitive_deficit_from_stroke,attention_problem).
includes(cognitive_deficit_from_stroke,memory_problem).
% s433: Stroke survivors may be unaware of their own disabilities, a condition called anosognosia.
{ unaware_of_disability(stroke_survivor) }.
is_a(unawareness_of_disability,anosognosia).
% s434: In a condition called hemispatial neglect, the affected person is unable to attend to anything on the side of space opposite to the damaged 
unable_to_attend(hemispatial_neglect,opposite_side_of_space).
opposite_to(side_of_space,damaged_hemisphere).
% s435: Cognitive and psychological outcomes after stroke can be affected by the age at which the stroke happened, pre-stroke baseline intellectual 
affected_by(cognitive_outcome_after_stroke,age_at_stroke).
affected_by(cognitive_outcome_after_stroke,baseline_intellectual_functioning).
affected_by(cognitive_outcome_after_stroke,psychiatric_history).
affected_by(cognitive_outcome_after_stroke,pre_existing_brain_pathology).
affected_by(psychological_outcome_after_stroke,age_at_stroke).
affected_by(psychological_outcome_after_stroke,baseline_intellectual_functioning).
affected_by(psychological_outcome_after_stroke,psychiatric_history).
affected_by(psychological_outcome_after_stroke,pre_existing_brain_pathology).
% s436: Stroke was the second most frequent cause of death worldwide in 2011, accounting for 6.2 million deaths (~11% of the total).
cause_of_death_rank(stroke,worldwide,2,2011).
deaths(stroke,worldwide,62,tenth_million,2011).
proportion_percent(stroke,total_deaths,11,percent).
% s437: Approximately 17 million people suffered a stroke in 2010, and 33 million living people had survived a previous stroke.
people_with_stroke(2010,17,million).
approximately(people_with_stroke).
stroke_survivors(2010,33,million).
% s438: Between 1990 and 2010, the incidence of stroke decreased by approximately 10% in the developed world and increased by 10% in the developing 
incidence_change(stroke,developed_world,decrease,10,percent,1990,2010).
incidence_change(stroke,developing_world,increase,10,percent,1990,2010).
% s440: South Asians are at particularly high risk of stroke, accounting for 40% of global stroke deaths.
high_risk(south_asians,stroke).
proportion_percent(south_asians,global_stroke_deaths,40,percent).
% s441: Incidence of ischemic stroke is ten times more frequent than haemorrhagic stroke.
incidence_ratio(ischemic_stroke,haemorrhagic_stroke,10).
higher_than(incidence_ischemic_stroke,incidence_haemorrhagic_stroke).
% s442: Stroke is ranked after heart disease and before cancer.
ranked_after(stroke,heart_disease).
ranked_before(stroke,cancer).
% s443: In the United States, stroke is a leading cause of disability, and recently declined from the third leading to the fourth leading cause of d
leading_cause(stroke,disability,united_states).
declined_rank(stroke,cause_of_death,united_states,3,4).
% s444: Geographic disparities in stroke incidence have been observed, including the existence of a "stroke belt" in the southeastern United States;
observed(geographic_disparity,stroke_incidence).
exists(stroke_belt,southeastern_united_states).
linked_to(stroke_belt,lower_socioeconomic_status).
-fully_explained(stroke_belt).
linked_to(stroke_belt,higher_prevalence).
prevalence_of(higher_prevalence,traditional_risk_factor).
linked_to(stroke_belt,larger_proportion).
proportion_of(larger_proportion,black_residents).
% s445: The risk of stroke increases exponentially from 30 years of age, and the cause of stroke varies by age.
risk_increases(stroke,exponentially,age(at_least,30,years)).
varies_with(stroke_cause,age).
% s446: Advanced age is one of the most significant stroke risk factors.
significant_risk_factor(advanced_age,stroke).
% s447: 95% of strokes occur in people aged 45 and older, and two-thirds of strokes occur in those over the age of 65.
proportion_percent(stroke,age(at_least,45,years),95,percent).
% s448: A person's risk of dying from stroke also increases with age.
increases_risk(age,dying_from_stroke).
% s449: However, stroke can occur at any age, including in childhood.
{ occurs_at_age(stroke,any_age) }.
{ occurs_in(stroke,childhood) }.
% s450: Family members may have a genetic tendency for stroke or share a lifestyle that contributes to stroke.
{ genetic_tendency(family_members,stroke) }.
{ shares_lifestyle(family_members,stroke_contributing_lifestyle) }.
contributes_to(stroke_contributing_lifestyle,stroke).
% s451: Higher levels of Von Willebrand factor are more common amongst people who have had ischemic stroke for the first time.
higher_level(von_willebrand_factor,first_ischemic_stroke_patients).
higher_level(von_willebrand_factor,first_ischemic_stroke_patients) :- not -higher_level(von_willebrand_factor,first_ischemic_stroke_patients).
% s452: The results of the study on genetic factors in stroke found that the only significant genetic factor was the person's blood type.
finding(genetic_factors_study,only_significant_genetic_factor,blood_type).
significant_genetic_factor(stroke,blood_type).
-significant_genetic_factor(stroke,other_genetic_factor).
% s453: Having stroke in the past greatly increases one's risk of future stroke.
increases_risk(stroke_history,future_stroke,greatly).
% s454: Men are 25% more likely to develop stroke than women, yet 60% of deaths from stroke occur in women.
more_likely(men,women,stroke,25,percent).
share_of_deaths(stroke,women,60,percent).
% s455: Since women live longer, women are older on average when they have stroke and thus more often killed by stroke.
lives_longer(women,men).
older_on_average(women,stroke_onset).
more_often_killed_by(women,stroke).
due_to(more_often_killed_by(women,stroke),older_on_average(women,stroke_onset)).
due_to(older_on_average(women,stroke_onset),lives_longer(women,men)).
% s456: Some risk factors for stroke apply only to women.
proportion(stroke_risk_factor,applies_only_to_women,some).
% s457: Primary among the risk factors for stroke that apply only to women are pregnancy, childbirth, menopause, and the treatment thereof (HRT).
primary_risk_factor(pregnancy,stroke,women_only).
primary_risk_factor(childbirth,stroke,women_only).
primary_risk_factor(menopause,stroke,women_only).
primary_risk_factor(hrt,stroke,women_only).
treatment_of(hrt,menopause).
% s458: Episodes of stroke and familial stroke have been reported from the 2nd millennium BC onward in ancient Mesopotamia and Persia.
reported_from(stroke_episodes,second_millennium_bc,ancient_mesopotamia).
reported_from(stroke_episodes,second_millennium_bc,persia).
reported_from(familial_stroke,second_millennium_bc,ancient_mesopotamia).
reported_from(familial_stroke,second_millennium_bc,persia).
% s459: Hippocrates (460 to 370 BC) was the first to describe the phenomenon of sudden paralysis that is often associated with ischemia.
first_to_describe(hippocrates,sudden_paralysis).
lived(hippocrates,460,370,bc).
associated_with(sudden_paralysis,ischemia) :- not -associated_with(sudden_paralysis,ischemia).
% s460: Apoplexy, from the Greek word meaning "struck down with violence", first appeared in Hippocratic writings to describe the phenomenon of sudd
first_appeared_in(apoplexy,hippocratic_writings).
describes(apoplexy,sudden_paralysis).
origin_language(apoplexy,greek).
meaning(apoplexy,struck_down_with_violence).
% s461: The word stroke was used as a synonym for apoplectic seizure as early as 1599, and is a fairly literal translation of the Greek term apoplex
synonym_of(stroke,apoplexy).
used_since_year(stroke,apoplexy,1599).
translation_of(stroke,apoplexy,fairly_literal).
% s462: The term apoplectic stroke is an archaic, nonspecific term for a cerebrovascular accident accompanied by hemorrhage, or hemorrhagic stroke.
archaic(apoplectic_stroke).
nonspecific(apoplectic_stroke).
term_for(apoplectic_stroke,cerebrovascular_accident_with_hemorrhage).
synonym_of(apoplectic_stroke,hemorrhagic_stroke).
% s463: Martin Luther was described as having an apoplectic stroke that deprived him of his speech shortly before his death in 1546.
described_as_having(martin_luther,apoplectic_stroke).
deprived_of(apoplectic_stroke,martin_luther,speech).
died_in_year(martin_luther,1546).
% s464: In 1658, in his Apoplexia, Johann Jacob Wepfer (1620–1695) identified the cause of hemorrhagic stroke when he suggested that people who had 
identified_cause(johann_jacob_wepfer,hemorrhagic_stroke,brain_bleeding).
identified_in_year(wepfer_apoplexia,1658).
lived(johann_jacob_wepfer,1620,1695,ce).
suggested(johann_jacob_wepfer,apoplexy_death,brain_bleeding).
% s465: Johann Jacob Wepfer also identified the main arteries supplying the brain, the vertebral and carotid arteries, and identified the cause of a
identified(johann_jacob_wepfer,vertebral_artery,brain_supply).
identified(johann_jacob_wepfer,carotid_artery,brain_supply).
identified_cause(johann_jacob_wepfer,cerebral_infarction,vessel_blockage).
is_a(cerebral_infarction,ischemic_stroke).
suggested(johann_jacob_wepfer,apoplexy,vessel_blockage).
{ due_to(apoplexy,vessel_blockage) }.
% s466: Rudolf Virchow first described the mechanism of thromboembolism as a major factor in stroke.
first_described(rudolf_virchow,thromboembolism,stroke_mechanism).
major_factor(thromboembolism,stroke).
% s467: The term cerebrovascular accident was introduced in 1927, reflecting a "growing awareness and acceptance of vascular theories and (...) reco
introduced_in_year(cerebrovascular_accident,1927).
reflects(cerebrovascular_accident,awareness_of_vascular_theories).
reflects(cerebrovascular_accident,recognition_of_vascular_theories).
reflects(cerebrovascular_accident,recognition_of_disruption_consequences).
disruption(vascular_supply_of_brain,sudden).
% s468: The use of the term cerebrovascular accident is now discouraged by a number of neurology textbooks, reasoning that the connotation of fortui
discouraged_by(cerebrovascular_accident,neurology_textbooks).
proportion(neurology_textbooks,discourage_cerebrovascular_accident,several).
discouraged_because(cerebrovascular_accident,accident_connotation_fortuitousness).
insufficiently_highlights(accident_connotation_fortuitousness,modifiability_of_risk_factors).
% s469: Cerebrovascular insult may be used interchangeably with cerebrovascular accident.
{ interchangeable(cerebrovascular_insult,cerebrovascular_accident) }.
% s470: The term brain attack was introduced for use to underline the acute nature of stroke according to the American Stroke Association, which has
used_since_year(american_stroke_association,brain_attack,1990).
colloquial_term_for(brain_attack,ischemic_stroke).
colloquial_term_for(brain_attack,hemorrhagic_stroke).
introduced_to_underline(brain_attack,acute_nature,stroke).
% s471: As of 2017, angioplasty and stents were under preliminary clinical research to determine the possible therapeutic advantages of these proced
under_research(angioplasty,preliminary,2017).
under_research(stents,preliminary,2017).
compared_with(angioplasty,statins).
compared_with(angioplasty,antithrombotics).
compared_with(angioplasty,antihypertensive_drugs).
compared_with(stents,statins).
compared_with(stents,antithrombotics).
compared_with(stents,antihypertensive_drugs).
% s472: A 2014 Cochrane review found insufficient evidence to support the use of hyperbaric oxygen therapy in acute ischemic stroke, with no signifi
review_finding(cochrane_review,2014,insufficient_evidence,hyperbaric_oxygen_therapy,acute_ischemic_stroke).
-reduces(hyperbaric_oxygen_therapy,case_fatality_significantly,acute_ischemic_stroke).
follow_up(case_fatality,6,months).
% s473: While mailuoning is widely used in China, there is no good evidence for the effectiveness of mailuoning following stroke.
widely_used_in(mailuoning,china).
-good_evidence_effective(mailuoning,stroke).
