% s0: Lung cancer is a malignant tumor that originates in the tissues of the lungs.
is_a(lung_cancer,malignant_tumor).
originates_in(lung_cancer,lung_tissue).
% s1: Lung cancer is caused by genetic damage to the DNA of cells in the airways, often caused by cigarette smoking or inhaling damaging chemicals
caused_by(lung_cancer,dna_damage).
damaged(dna,airway_cells).
caused_by(dna_damage,cigarette_smoking) :- not -caused_by(dna_damage,cigarette_smoking).
caused_by(dna_damage,inhaling_damaging_chemicals) :- not -caused_by(dna_damage,inhaling_damaging_chemicals).
% s2: Damaged airway cells gain the ability to multiply unchecked, causing the growth of a tumor.
gain_ability(damaged_airway_cells,unchecked_multiplication).
causes(unchecked_multiplication,tumor_growth).
% s3: Without treatment, lung tumors spread throughout the lung, damaging lung function.
spreads_throughout(lung_tumor,lung) :- untreated(lung_tumor).
damages(lung_tumor,lung_function) :- untreated(lung_tumor).
% s4: Eventually lung tumors metastasize, spreading to other parts of the body.
eventually(metastasizes(lung_tumor)).
spreads_to(lung_tumor,other_body_parts).
% s5: Early lung cancer often has no symptoms and can only be detected by medical imaging.
has_no_symptoms(early_lung_cancer) :- not -has_no_symptoms(early_lung_cancer).
{ detected_by(early_lung_cancer,medical_imaging) }.
only_detected_by(early_lung_cancer,medical_imaging).
% s6: As lung cancer progresses, most people with lung cancer experience nonspecific respiratory problems: coughing, shortness of breath, or chest
proportion(lung_cancer_patient,nonspecific_respiratory_problems,most).
occurs_when(nonspecific_respiratory_problems,lung_cancer_progression).
symptom(coughing,lung_cancer).
symptom(shortness_of_breath,lung_cancer).
symptom(chest_pain,lung_cancer).
% s7: Other lung cancer symptoms depend on the location and size of the tumor.
depends_on(other_lung_cancer_symptoms,tumor_location).
depends_on(other_lung_cancer_symptoms,tumor_size).
% s8: People suspected of having lung cancer typically undergo a series of imaging tests to determine the location and extent of any tumors.
undergo(suspected_lung_cancer_patient,imaging_tests) :- not -undergo(suspected_lung_cancer_patient,imaging_tests).
used_to(imaging_tests,determine_tumor_location).
used_to(imaging_tests,determine_tumor_extent).
% s9: Definitive diagnosis of lung cancer requires a biopsy of the suspected tumor be examined by a pathologist under a microscope.
requires(definitive_diagnosis,biopsy).
examined_by(biopsy,pathologist).
examined_under(biopsy,microscope).
% s10: In addition to recognizing cancerous cells, a pathologist can classify the lung tumor according to the type of cells the tumor originates fr
{ recognizes(pathologist,cancer_cells) }.
{ classifies(pathologist,lung_tumor,cell_of_origin) }.
% s11: Around 15% of lung cancer cases are small-cell lung cancer (SCLC), and the remaining 85% (the non-small-cell lung cancers or NSCLC) are aden
share_of_cases(small_cell_lung_cancer,lung_cancer,15,percent).
is_a(small_cell_lung_cancer,lung_cancer).
share_of_cases(nsclc,lung_cancer,85,percent).
is_a(nsclc,lung_cancer).
is_a(adenocarcinoma,nsclc).
is_a(squamous_cell_carcinoma,nsclc).
is_a(large_cell_carcinoma,nsclc).
% s12: After lung cancer diagnosis, further imaging and biopsies are done to determine the lung cancer's stage based on how far the cancer has spre
done_after(further_imaging,lung_cancer_diagnosis).
done_after(further_biopsy,lung_cancer_diagnosis).
used_to(further_imaging,determine_stage).
used_to(further_biopsy,determine_stage).
based_on(stage,cancer_spread).
% s13: Treatment for early stage lung cancer includes surgery to remove the tumor, sometimes followed by radiation therapy and chemotherapy to kill
treats(surgery,early_stage_lung_cancer).
used_to(surgery,remove_tumor).
{ followed_by(surgery,radiation_therapy) }.
{ followed_by(surgery,chemotherapy) }.
used_to(radiation_therapy,kill_remaining_cancer_cells).
used_to(chemotherapy,kill_remaining_cancer_cells).
% s14: Later stage lung cancer is treated with radiation therapy and chemotherapy alongside drug treatments that target specific cancer subtypes.
treats(radiation_therapy,later_stage_lung_cancer).
treats(chemotherapy,later_stage_lung_cancer).
treats(targeted_drug_treatment,later_stage_lung_cancer).
targets(targeted_drug_treatment,cancer_subtype).
% s15: Even with treatment, only around 20% of people with lung cancer survive five years on from their diagnosis.
survival(lung_cancer_patient,5,years,20,percent).
holds_despite(survival_low,treatment).
% s16: Lung cancer survival rates are higher in those diagnosed at an earlier stage, diagnosed at a younger age, and in women compared to men.
higher_survival(early_stage_diagnosis,lung_cancer).
higher_survival(younger_age_diagnosis,lung_cancer).
higher_survival(women,lung_cancer,men).
% s17: Most lung cancer cases are caused by tobacco smoking.
proportion(lung_cancer_cases,caused_by_tobacco_smoking,most).
% s18: The remainder of lung cancer cases are caused by exposure to hazardous substances like asbestos and radon gas, or by genetic mutations that 
caused_by(lung_cancer_remainder,hazardous_substance_exposure).
example_of(asbestos,hazardous_substance).
example_of(radon,hazardous_substance).
caused_by(lung_cancer_remainder,chance_genetic_mutation).
% s19: Consequently, lung cancer prevention efforts encourage people to avoid hazardous chemicals and quit smoking.
encourages(lung_cancer_prevention,avoid_hazardous_chemicals).
encourages(lung_cancer_prevention,smoking_cessation).
because_of(lung_cancer_prevention_advice,lung_cancer_causes).
% s20: Quitting smoking both reduces one's chance of developing lung cancer and improves treatment outcomes in those already diagnosed with lung ca
reduces(smoking_cessation,lung_cancer_risk).
improves(smoking_cessation,treatment_outcome).
applies_in(smoking_cessation,lung_cancer).
% s21: Lung cancer is the most diagnosed and deadliest cancer worldwide, with 2.2 million cases in 2020 resulting in 1.8 million deaths.
most_diagnosed(lung_cancer,cancer).
deadliest(lung_cancer,cancer).
cases(lung_cancer,2020,22,tenth_million).
deaths(lung_cancer,2020,18,tenth_million).
results_in(lung_cancer_cases,lung_cancer_deaths).
% s22: Lung cancer is rare in those younger than 40; the average age at diagnosis of lung cancer is 70 years, and the average age at death from lun
rare(lung_cancer,age(below,40,years)).
average_age_at_diagnosis(lung_cancer,70,years).
average_age_at_death(lung_cancer,72,years).
% s23: Lung cancer incidence and outcomes vary widely across the world, depending on patterns of tobacco use.
varies_widely(lung_cancer_incidence,world).
varies_widely(lung_cancer_outcomes,world).
depends_on(lung_cancer_incidence,tobacco_use_patterns).
depends_on(lung_cancer_outcomes,tobacco_use_patterns).
% s24: Prior to the advent of cigarette smoking in the 20th century, lung cancer was a rare disease.
rare(lung_cancer,before_cigarette_smoking).
advent_of(cigarette_smoking,twentieth_century).
% s25: In the 1950s and 1960s, increasing evidence linked lung cancer and tobacco use, culminating in declarations by most large national health bo
linked_by_evidence(lung_cancer,tobacco_use,increasing).
period(evidence_link,1950,1969).
discouraged_by(tobacco_use,national_health_bodies,most).
% s27: When lung cancer symptoms do arise they are often nonspecific respiratory problems – coughing, shortness of breath, or chest pain – that can
nonspecific_respiratory_problems(lung_cancer_symptoms) :- not -nonspecific_respiratory_problems(lung_cancer_symptoms).
{ differs_between_persons(lung_cancer_symptoms) }.
% s28: Those with lung cancer who experience coughing tend to report either a new cough, or an increase in the frequency or strength of a pre-exist
reports(lung_cancer_cough_patient,new_cough) :- not -reports(lung_cancer_cough_patient,new_cough).
reports(lung_cancer_cough_patient,increased_cough_frequency) :- not -reports(lung_cancer_cough_patient,increased_cough_frequency).
reports(lung_cancer_cough_patient,increased_cough_strength) :- not -reports(lung_cancer_cough_patient,increased_cough_strength).
% s29: Around one in four of those with lung cancer who experience coughing cough up blood, ranging from small streaks in the sputum to large amoun
ratio(lung_cancer_cough_patient,cough_up_blood,1,4).
range(cough_up_blood,small_streaks,large_amounts).
% s30: Around half of those diagnosed with lung cancer experience shortness of breath, while 25–50% experience a dull, persistent chest pain that r
ratio(lung_cancer_patient,shortness_of_breath,1,2).
proportion_range(lung_cancer_patient,chest_pain,between,25,50,percent).
characteristic(chest_pain,dull_persistent_same_location).
% s31: In addition to respiratory symptoms, some experience systemic symptoms including loss of appetite, weight loss, general weakness, fever, and
proportion(lung_cancer_patient,systemic_symptoms,some).
symptom(loss_of_appetite,lung_cancer).
symptom(weight_loss,lung_cancer).
symptom(general_weakness,lung_cancer).
symptom(fever,lung_cancer).
symptom(night_sweats,lung_cancer).
% s32: Some less common lung cancer symptoms suggest tumors in particular locations.
less_common(location_specific_symptoms,lung_cancer).
suggests(location_specific_symptoms,tumor_location).
% s33: Tumors in the thorax can cause breathing problems by obstructing the trachea or disrupting the nerve to the diaphragm; difficulty swallowing
{ causes(thorax_tumor,breathing_problems) }.
caused_by(breathing_problems,trachea_obstruction).
caused_by(breathing_problems,diaphragm_nerve_disruption).
{ causes(thorax_tumor,difficulty_swallowing) }.
caused_by(difficulty_swallowing,esophagus_compression).
{ causes(thorax_tumor,hoarseness) }.
caused_by(hoarseness,larynx_nerve_disruption).
{ causes(thorax_tumor,horners_syndrome) }.
caused_by(horners_syndrome,sympathetic_nervous_system_disruption).
% s34: Horner's syndrome is also common in tumors at the top of the lung, known as Pancoast tumors, which also cause shoulder pain that radiates do
common_in(horners_syndrome,pancoast_tumor).
located_at(pancoast_tumor,lung_top).
causes(pancoast_tumor,shoulder_pain).
causes(pancoast_tumor,topmost_rib_destruction).
radiates_to(shoulder_pain,little_finger_side).
part_of(little_finger_side,arm).
% s35: Swollen lymph nodes above the collarbone can indicate a lung tumor that has spread within the chest.
{ indicates(swollen_lymph_nodes,lung_tumor_spread) }.
located_at(swollen_lymph_nodes,above_collarbone).
spread_within(lung_tumor_spread,chest).
% s36: Tumors obstructing bloodflow to the heart can cause superior vena cava syndrome (swelling of the upper body and shortness of breath), while 
{ causes(blood_flow_obstructing_tumor,superior_vena_cava_syndrome) }.
manifests_as(superior_vena_cava_syndrome,upper_body_swelling).
manifests_as(superior_vena_cava_syndrome,shortness_of_breath).
{ causes(heart_infiltrating_tumor,pericardial_fluid_buildup) }.
{ causes(heart_infiltrating_tumor,arrhythmia) }.
{ causes(heart_infiltrating_tumor,heart_failure) }.
is_a(arrhythmia,irregular_heartbeat).
% s37: About one in three people diagnosed with lung cancer have symptoms caused by metastases in sites other than the lungs.
ratio(lung_cancer_patient,metastasis_symptoms,1,3).
located_outside(metastasis_symptoms,lung).
% s38: Lung cancer can metastasize anywhere in the body, with different symptoms depending on the location.
{ metastasizes_to(lung_cancer,any_body_site) }.
depends_on(metastasis_symptoms,location).
% s39: Lung cancer brain metastases can cause headache, nausea, vomiting, seizures, and neurological deficits.
{ causes(brain_metastasis,headache) }.
{ causes(brain_metastasis,nausea) }.
{ causes(brain_metastasis,vomiting) }.
{ causes(brain_metastasis,seizure) }.
{ causes(brain_metastasis,neurological_deficit) }.
% s40: Lung cancer bone metastases can cause pain, bone fractures, and compression of the spinal cord.
{ causes(bone_metastasis,pain) }.
{ causes(bone_metastasis,bone_fracture) }.
{ causes(bone_metastasis,spinal_cord_compression) }.
% s41: Lung cancer metastasis into the bone marrow can deplete blood cells and cause leukoerythroblastosis (immature cells in the blood).
{ causes(bone_marrow_metastasis,blood_cell_depletion) }.
{ causes(bone_marrow_metastasis,leukoerythroblastosis) }.
is_a(leukoerythroblastosis,immature_cells_in_blood).
% s42: Lung cancer liver metastases can cause liver enlargement, pain in the right upper quadrant of the abdomen, fever, and weight loss.
{ causes(liver_metastasis,liver_enlargement) }.
{ causes(liver_metastasis,right_upper_quadrant_pain) }.
{ causes(liver_metastasis,fever) }.
{ causes(liver_metastasis,weight_loss) }.
% s43: Lung tumors often cause the release of body-altering hormones, which cause unusual symptoms, called paraneoplastic syndromes.
causes(lung_tumor,hormone_release) :- not -causes(lung_tumor,hormone_release).
causes(hormone_release,paraneoplastic_syndrome).
alters(hormone_release,body).
unusual(paraneoplastic_syndrome,symptoms).
% s44: Inappropriate hormone release caused by lung tumors can cause dramatic shifts in concentrations of blood minerals.
{ causes(inappropriate_hormone_release,blood_mineral_concentration_shift) }.
degree(blood_mineral_concentration_shift,dramatic).
% s45: Most common among paraneoplastic syndromes is hypercalcemia (high blood calcium) caused by over-production of parathyroid hormone-related pr
most_common(hypercalcemia,paraneoplastic_syndrome).
is_a(hypercalcemia,high_blood_calcium).
caused_by(hypercalcemia,pthrp_overproduction).
caused_by(hypercalcemia,parathyroid_hormone_overproduction).
% s46: Hypercalcemia can manifest as nausea, vomiting, abdominal pain, constipation, increased thirst, frequent urination, and altered mental statu
{ manifests_as(hypercalcemia,nausea) }.
{ manifests_as(hypercalcemia,vomiting) }.
{ manifests_as(hypercalcemia,abdominal_pain) }.
{ manifests_as(hypercalcemia,constipation) }.
{ manifests_as(hypercalcemia,increased_thirst) }.
{ manifests_as(hypercalcemia,frequent_urination) }.
{ manifests_as(hypercalcemia,altered_mental_status) }.
% s47: Those with lung cancer also commonly experience hypokalemia (low potassium) due to inappropriate secretion of adrenocorticotropic hormone, a
common(hypokalemia,lung_cancer).
is_a(hypokalemia,low_potassium).
caused_by(hypokalemia,inappropriate_acth_secretion).
common(hyponatremia,lung_cancer).
is_a(hyponatremia,low_sodium).
caused_by(hyponatremia,antidiuretic_hormone_overproduction).
caused_by(hyponatremia,atrial_natriuretic_peptide_overproduction).
% s48: About one of three people with lung cancer develop nail clubbing, while up to one in ten people with lung cancer experience hypertrophic pul
ratio(lung_cancer_patient,nail_clubbing,1,3).
ratio_at_most(lung_cancer_patient,hypertrophic_pulmonary_osteoarthropathy,1,10).
manifests_as(hypertrophic_pulmonary_osteoarthropathy,nail_clubbing).
manifests_as(hypertrophic_pulmonary_osteoarthropathy,joint_soreness).
manifests_as(hypertrophic_pulmonary_osteoarthropathy,skin_thickening).
% s49: A variety of autoimmune disorders can arise as paraneoplastic syndromes in those with lung cancer, including Lambert–Eaton myasthenic syndro
{ arises_as(autoimmune_disorder,paraneoplastic_syndrome) }.
includes(autoimmune_paraneoplastic_syndrome,lambert_eaton_myasthenic_syndrome).
causes(lambert_eaton_myasthenic_syndrome,muscle_weakness).
includes(autoimmune_paraneoplastic_syndrome,sensory_neuropathy).
includes(autoimmune_paraneoplastic_syndrome,muscle_inflammation).
includes(autoimmune_paraneoplastic_syndrome,brain_swelling).
includes(autoimmune_paraneoplastic_syndrome,cerebellum_autoimmune_deterioration).
includes(autoimmune_paraneoplastic_syndrome,limbic_system_autoimmune_deterioration).
includes(autoimmune_paraneoplastic_syndrome,brainstem_autoimmune_deterioration).
% s50: Up to one in twelve people with lung cancer have paraneoplastic blood clotting, including migratory venous thrombophlebitis, clots in the he
ratio_at_most(lung_cancer_patient,paraneoplastic_blood_clotting,1,12).
includes(paraneoplastic_blood_clotting,migratory_venous_thrombophlebitis).
includes(paraneoplastic_blood_clotting,heart_clot).
includes(paraneoplastic_blood_clotting,disseminated_intravascular_coagulation).
is_a(disseminated_intravascular_coagulation,clots_throughout_body).
% s51: Paraneoplastic syndromes involving the skin and kidneys are rare, each occurring in up to 1% of those with lung cancer.
involves(paraneoplastic_syndrome,skin).
involves(paraneoplastic_syndrome,kidney).
rare(skin_paraneoplastic_syndrome,lung_cancer).
rare(kidney_paraneoplastic_syndrome,lung_cancer).
proportion_at_most(lung_cancer_patient,skin_paraneoplastic_syndrome,1,percent).
proportion_at_most(lung_cancer_patient,kidney_paraneoplastic_syndrome,1,percent).
% s52: A person suspected of having lung cancer will have imaging tests done to evaluate the presence, extent, and location of tumors.
undergo(suspected_lung_cancer_patient,imaging_tests).
used_to(imaging_tests,evaluate_tumor_presence).
used_to(imaging_tests,evaluate_tumor_extent).
used_to(imaging_tests,evaluate_tumor_location).
% s53: First, in evaluating a person suspected of having lung cancer, many primary care providers perform a chest X-ray to look for a mass inside t
first_step(chest_x_ray,suspected_lung_cancer_evaluation).
has_many(primary_care_provider,chest_x_ray_performance,many).
performed_by(chest_x_ray,primary_care_provider).
used_to(chest_x_ray,look_for_lung_mass).
% s54: The chest X-ray may reveal an obvious mass, the widening of the mediastinum (suggestive of spread to lymph nodes there), atelectasis (lung c
{ reveals(chest_x_ray,obvious_mass) }.
{ reveals(chest_x_ray,mediastinum_widening) }.
suggests(mediastinum_widening,lymph_node_spread).
{ reveals(chest_x_ray,atelectasis) }.
is_a(atelectasis,lung_collapse).
{ reveals(chest_x_ray,consolidation) }.
is_a(consolidation,pneumonia).
{ reveals(chest_x_ray,pleural_effusion) }.
proportion(lung_tumor,invisible_on_x_ray,some).
% s55: Next, many undergo computed tomography (CT) scanning, which can reveal the sizes and locations of tumors.
next_step(ct_scan,suspected_lung_cancer_evaluation).
proportion(suspected_lung_cancer_patient,undergo_ct_scan,many).
{ reveals(ct_scan,tumor_size) }.
{ reveals(ct_scan,tumor_location) }.
% s56: A definitive diagnosis of lung cancer requires a biopsy of the suspected tissue be histologically examined for cancer cells.
examined_histologically_for(biopsy,cancer_cells).
% s57: Given the location of lung cancer tumors, biopsies can often be obtained by minimally invasive techniques: a fiberoptic bronchoscope that ca
obtained_by(biopsy,minimally_invasive_technique) :- not -obtained_by(biopsy,minimally_invasive_technique).
because_of(minimally_invasive_biopsy,tumor_location).
technique(minimally_invasive_biopsy,fiberoptic_bronchoscope).
{ guided_by(fiberoptic_bronchoscope,endobronchial_ultrasound) }.
used_to(fiberoptic_bronchoscope,retrieve_tissue).
technique(minimally_invasive_biopsy,fine_needle_aspiration).
technique(minimally_invasive_biopsy,imaging_guided_percutaneous_biopsy).
% s58: Those who cannot undergo a typical biopsy procedure may instead have a liquid biopsy taken (that is, a sample of some body fluid) which may 
{ undergo(patient_unable_typical_biopsy,liquid_biopsy) }.
is_a(liquid_biopsy,body_fluid_sample).
{ contains(liquid_biopsy,circulating_tumor_dna) }.
{ detectable(circulating_tumor_dna) }.
% s59: Imaging is also used to assess the extent of lung cancer spread.
used_to(imaging,assess_cancer_spread).
% s60: Positron emission tomography (PET) scanning or combined PET-CT scanning is often used to locate metastases in the body.
used_to(pet_scan,locate_metastasis) :- not -used_to(pet_scan,locate_metastasis).
used_to(pet_ct_scan,locate_metastasis) :- not -used_to(pet_ct_scan,locate_metastasis).
% s61: Since PET scanning is less sensitive in the brain, the National Comprehensive Cancer Network recommends magnetic resonance imaging (MRI) – o
less_sensitive(pet_scan,brain).
recommends(nccn,mri,brain_metastasis_scan).
recommends_if_unavailable(nccn,ct,mri,brain_metastasis_scan).
applies_to(nccn_recommendation,nsclc_with_large_tumor).
applies_to(nccn_recommendation,nsclc_with_nodal_spread).
recommended_because(brain_scan_mri,pet_less_sensitive).
% s62: When imaging suggests the lung tumor has spread, the suspected metastasis is often biopsied to confirm that the metastasis is cancerous.
biopsied(suspected_metastasis) :- suggests(imaging,tumor_spread); not -biopsied(suspected_metastasis).
used_to(metastasis_biopsy,confirm_cancerous).
% s63: Lung cancer most commonly metastasizes to the brain, bones, liver, and adrenal glands.
metastasizes_to(lung_cancer,brain) :- not -metastasizes_to(lung_cancer,brain).
metastasizes_to(lung_cancer,bone) :- not -metastasizes_to(lung_cancer,bone).
metastasizes_to(lung_cancer,liver) :- not -metastasizes_to(lung_cancer,liver).
metastasizes_to(lung_cancer,adrenal_gland) :- not -metastasizes_to(lung_cancer,adrenal_gland).
% s64: Lung cancer can often appear as a solitary pulmonary nodule on a chest radiograph or CT scan.
{ appears_as(lung_cancer,solitary_pulmonary_nodule) }.
appears_as(lung_cancer,solitary_pulmonary_nodule) :- not -appears_as(lung_cancer,solitary_pulmonary_nodule).
seen_on(solitary_pulmonary_nodule,chest_radiograph).
seen_on(solitary_pulmonary_nodule,ct_scan).
% s65: In lung cancer screening studies as many as 30% of those screened have a lung nodule, the majority of which turn out to be benign.
screening_study(lung_cancer_screening).
proportion_of_screened(lung_cancer_screening,lung_nodule,at_most,30,percent).
proportion(lung_nodule,benign,majority).
% s66: Besides lung cancer many other diseases can also give the appearance of a solitary pulmonary nodule, including hamartomas, and infectious gr
{ appears_as(hamartoma,solitary_pulmonary_nodule) }.
{ appears_as(infectious_granuloma,solitary_pulmonary_nodule) }.
{ appears_as(other_disease,solitary_pulmonary_nodule) }.
caused_by(infectious_granuloma,tuberculosis).
caused_by(infectious_granuloma,histoplasmosis).
caused_by(infectious_granuloma,coccidioidomycosis).
% s67: At diagnosis, lung cancer is classified based on the type of cells the tumor is derived from; tumors derived from different cells progress a
classified_at(lung_cancer,diagnosis).
classified_based_on(lung_cancer,cell_type_of_origin).
differs(tumor,progression,cell_origin).
differs(tumor,treatment_response,cell_origin).
% s68: There are two main types of lung cancer, categorized by the size and appearance of the malignant cells seen by a histopathologist under a mi
main_type(lung_cancer,small_cell_lung_cancer).
number_of_main_types(lung_cancer,2).
categorized_by(main_type,cell_size).
categorized_by(main_type,cell_appearance).
observed_by(malignant_cell,histopathologist).
observed_under(malignant_cell,microscope).
main_type(lung_cancer,nsclc).
% s69: SCLC tumors are often found near the center of the lungs, in the major airways.
located_in(small_cell_lung_cancer,lung_center) :- not -located_in(small_cell_lung_cancer,lung_center).
located_in(small_cell_lung_cancer,major_airway) :- not -located_in(small_cell_lung_cancer,major_airway).
% s70: The cells of SCLC tumors appear small with ill-defined boundaries, not much cytoplasm, many mitochondria, and have distinctive nuclei with g
cell_appearance(small_cell_lung_cancer,small_size).
cell_appearance(small_cell_lung_cancer,ill_defined_boundary).
cell_appearance(small_cell_lung_cancer,cytoplasm,little).
has_many(sclc_cell,mitochondrion,many).
has_feature(sclc_cell,distinctive_nucleus).
has_feature(sclc_cell,granular_chromatin).
-has_feature(sclc_cell,visible_nucleolus).
% s71: NSCLCs comprise a group of three cancer types: adenocarcinoma, squamous-cell carcinoma, and large-cell carcinoma.
comprises(nsclc,adenocarcinoma).
comprises(nsclc,squamous_cell_carcinoma).
comprises(nsclc,large_cell_carcinoma).
number_of_types(nsclc,3).
% s72: Around 10% of lung cancers are rarer types.
share_of_cases(rarer_lung_cancer_type,lung_cancer,10,percent).
% s73: The rarer types of lung cancer include mixes of the above subtypes like adenosquamous carcinoma, and rare subtypes such as carcinoid tumors,
includes(rarer_lung_cancer_type,adenosquamous_carcinoma).
mixed_subtype(adenosquamous_carcinoma).
includes(rarer_lung_cancer_type,carcinoid_tumor).
includes(rarer_lung_cancer_type,sarcomatoid_carcinoma).
% s74: Several lung cancer types are subclassified based on the growth characteristics of the cancer cells.
proportion(lung_cancer_type,subclassified_by_growth,several).
% s75: Adenocarcinomas are classified as lepidic (growing along the surface of intact alveolar walls), acinar and papillary, or micropapillary and 
subtype(adenocarcinoma,lepidic_adenocarcinoma).
subtype(adenocarcinoma,acinar_adenocarcinoma).
subtype(adenocarcinoma,papillary_adenocarcinoma).
subtype(adenocarcinoma,micropapillary_adenocarcinoma).
subtype(adenocarcinoma,solid_pattern_adenocarcinoma).
growth_pattern(lepidic_adenocarcinoma,along_alveolar_wall_surface).
% s76: Lepidic adenocarcinomas tend to be least aggressive, while micropapillary and solid pattern adenocarcinomas are most aggressive.
aggressiveness(lepidic_adenocarcinoma,least) :- not -aggressiveness(lepidic_adenocarcinoma,least).
aggressiveness(micropapillary_adenocarcinoma,most).
aggressiveness(solid_pattern_adenocarcinoma,most).
% s77: In addition to examining cell morphology, biopsies are often stained by immunohistochemistry to confirm lung cancer classification.
stained_by(biopsy,immunohistochemistry) :- not -stained_by(biopsy,immunohistochemistry).
used_to(immunohistochemistry,confirm_lung_cancer_classification).
examined_for(biopsy,cell_morphology).
% s78: SCLCs bear the markers of neuroendocrine cells, such as chromogranin, synaptophysin, and CD56.
bears_marker(small_cell_lung_cancer,chromogranin).
bears_marker(small_cell_lung_cancer,synaptophysin).
bears_marker(small_cell_lung_cancer,cd56).
marker_of(chromogranin,neuroendocrine_cell).
marker_of(synaptophysin,neuroendocrine_cell).
marker_of(cd56,neuroendocrine_cell).
% s79: Adenocarcinomas tend to express Napsin-A and TTF-1; squamous cell carcinomas lack Napsin-A and TTF-1, but express p63 and its cancer-specifi
expresses(adenocarcinoma,napsin_a) :- not -expresses(adenocarcinoma,napsin_a).
expresses(adenocarcinoma,ttf_1) :- not -expresses(adenocarcinoma,ttf_1).
-expresses(squamous_cell_carcinoma,napsin_a).
-expresses(squamous_cell_carcinoma,ttf_1).
expresses(squamous_cell_carcinoma,p63).
expresses(squamous_cell_carcinoma,p40).
cancer_specific_isoform(p40,p63).
% s80: CK7 and CK20 are also commonly used to differentiate lung cancers.
used_to_differentiate(ck7,lung_cancer) :- not -used_to_differentiate(ck7,lung_cancer).
used_to_differentiate(ck20,lung_cancer) :- not -used_to_differentiate(ck20,lung_cancer).
% s81: CK20 is found in several cancers, but typically absent from lung cancer.
proportion(cancer,expresses_ck20,several).
-expresses(lung_cancer,ck20) :- not expresses(lung_cancer,ck20).
% s82: CK7 is present in many lung cancers, but absent from squamous cell carcinomas.
proportion(lung_cancer,expresses_ck7,many).
-expresses(squamous_cell_carcinoma,ck7).
% s83: Lung cancer staging is an assessment of the degree of spread of the cancer from its original source.
definition(lung_cancer_staging,spread_degree).
spread_from(cancer,original_source).
% s84: Lung cancer staging is one of the factors affecting both the prognosis and the treatment of lung cancer.
affects(lung_cancer_staging,prognosis).
affects(lung_cancer_staging,treatment).
% s85: SCLC is typically staged with a relatively simple system: limited stage or extensive stage.
staged_with(small_cell_lung_cancer,limited_extensive_system) :- not -staged_with(small_cell_lung_cancer,limited_extensive_system).
stage_of(small_cell_lung_cancer,limited_stage).
stage_of(small_cell_lung_cancer,extensive_stage).
simple(limited_extensive_system,relatively).
% s86: Around a third of people with SCLC are diagnosed at the limited stage, meaning cancer is confined to one side of the chest, within the scope
ratio(small_cell_lung_cancer,limited_stage_at_diagnosis,1,3).
definition(limited_stage,within_single_radiotherapy_field).
confined_to(limited_stage,one_side_of_chest).
% s87: The other two thirds of people with SCLC are diagnosed at the extensive stage, with cancer spread to both sides of the chest, or to other pa
ratio(small_cell_lung_cancer,extensive_stage_at_diagnosis,2,3).
spreads_to(extensive_stage,both_sides_of_chest).
spreads_to(extensive_stage,other_body_part).
% s88: NSCLC – and sometimes SCLC – is typically staged with the American Joint Committee on Cancer's Tumor, Node, Metastasis (TNM) staging system.
{ staged_with(small_cell_lung_cancer,tnm) }.
staged_with(nsclc,tnm) :- not -staged_with(nsclc,tnm).
developed_by(tnm,ajcc).
% s89: The size and extent of the tumor (T), spread to regional lymph nodes (N), and distant metastases (M) are scored individually, and combined t
scored_in(tnm,tumor_size_extent).
scored_in(tnm,regional_lymph_node_spread).
scored_in(tnm,distant_metastasis).
component_of(t,tnm).
component_of(n,tnm).
component_of(m,tnm).
scored_individually(t).
scored_individually(n).
scored_individually(m).
combined_into(tnm_scores,stage_group).
% s90: Relatively small tumors are designated T1 in the TNM staging system, and T1 tumors are subdivided by size:
designated(small_tumor,t1).
subdivided_by(t1,size).
% s91: tumors ≤ 1 centimeter (cm) across are T1a; 1–2 cm T1b; 2–3 cm T1c.
t_category(t1a,tumor_size(at_most,1,cm)).
t_category(t1b,tumor_size(between,1,2,cm)).
t_category(t1c,tumor_size(between,2,3,cm)).
% s92: Tumors up to 5 cm across, or those that have spread to the visceral pleura (tissue covering the lung) or main bronchi, are designated T2.
t_category(t2,tumor_size(at_most,5,cm)).
t_category_if_spread(t2,visceral_pleura).
t_category_if_spread(t2,main_bronchus).
definition(visceral_pleura,tissue_covering_lung).
% s93: T2a designates 3–4 cm tumors; T2b 4–5 cm tumors.
t_category(t2a,tumor_size(between,3,4,cm)).
t_category(t2b,tumor_size(between,4,5,cm)).
% s94: T3 tumors are up to 7 cm across, have multiple nodules in the same lobe of the lung, or invade the chest wall, diaphragm (or the nerve that 
t_category(t3,tumor_size(at_most,7,cm)).
t_category_if_feature(t3,multiple_nodules_same_lobe).
t_category_if_invades(t3,chest_wall).
t_category_if_invades(t3,diaphragm).
t_category_if_invades(t3,diaphragm_nerve).
t_category_if_invades(t3,area_around_heart).
% s95: Tumors that are larger than 7 cm, have nodules spread in different lobes of a lung, or invade the mediastinum (center of the chest cavity), 
t_category(t4,tumor_size(above,7,cm)).
t_category_if_feature(t4,nodules_in_different_lobes).
t_category_if_invades(t4,mediastinum).
t_category_if_invades(t4,heart).
t_category_if_invades(t4,great_vessel).
t_category_if_invades(t4,trachea).
t_category_if_invades(t4,esophagus).
t_category_if_invades(t4,spine).
definition(mediastinum,center_of_chest_cavity).
% s96: Lung cancer lymph node staging depends on the extent of local spread: with the cancer metastasized to no lymph nodes (N0), pulmonary or hila
n_category(n0,no_lymph_nodes).
n_category(n2,mediastinal_or_subcarinal_nodes).
n_category(n3,lymph_nodes_opposite_side).
definition(hilar_node,along_bronchi).
definition(subcarinal_node,middle_of_lungs).
depends_on(lymph_node_staging,local_spread_extent).
n_category(n1,pulmonary_node,same_side_as_tumor).
n_category(n1,hilar_node,same_side_as_tumor).
% s97: Lung cancer metastases are staged as no metastases (M0), nearby metastases (M1a; the space around the lung or the heart, or the opposite lun
m_category(m0,no_metastasis).
m_category(m1a,nearby_metastasis).
m_category(m1b,single_distant_metastasis).
m_category(m1c,multiple_metastases).
location(m1a,space_around_lung).
location(m1a,space_around_heart).
location(m1a,opposite_lung).
% s99: Lung cancer limited to smaller tumors is designated stage I.
stage_of(lung_cancer,stage_i,smaller_tumor).
% s100: Lung cancer with larger tumors or spread to the nearest lymph nodes is stage II.
stage_of(lung_cancer,stage_ii,larger_tumor).
stage_of(lung_cancer,stage_ii,nearest_lymph_node_spread).
% s101: Lung cancer with the largest tumors or extensive lymph node spread is stage III.
stage_of(lung_cancer,stage_iii,largest_tumor).
stage_of(lung_cancer,stage_iii,extensive_lymph_node_spread).
% s102: Lung cancer that has metastasized is stage IV.
stage_of(metastasized_lung_cancer,stage_iv).
% s103: Each lung cancer stage is further subdivided based on the combination of T, N, and M scores.
subdivided_by(lung_cancer_stage,tnm_score_combination).
% s104: Some countries recommend that people who are at a high risk of developing lung cancer be screened at different intervals using low-dose CT l
proportion(country,recommends_screening_high_risk,some).
recommends_screening(country,high_risk_people,low_dose_ct).
screening_interval_differs(country).
% s105: Lung cancer screening programs may result in early detection of lung tumors in people who are not yet experiencing symptoms of lung cancer, 
{ result_of(early_detection,lung_cancer_screening) }.
applies_to(early_detection,asymptomatic_people).
ideal(decreased_mortality).
ideal(early_detection,successful_treatment).
% s106: There is evidence that regular low-dose CT scans in people at high risk of developing lung cancer reduces total lung cancer deaths by as muc
evidence_that(reduces(low_dose_ct_screening,lung_cancer_deaths,at_most,20,percent)).
applies_to(low_dose_ct_screening,high_risk_people).
% s107: Despite evidence of benefit in these populations, potential harms of screening include the potential for a person to have a 'false positive'
{ harm(lung_cancer_screening,false_positive) }.
{ leads_to(false_positive,unnecessary_testing) }.
{ leads_to(false_positive,invasive_procedure) }.
{ leads_to(false_positive,distress) }.
evidence_of_benefit(lung_cancer_screening).
% s108: Although rare, there is also a risk of radiation-induced cancer from low-dose CT lung cancer screening.
{ risk(low_dose_ct_screening,radiation_induced_cancer) }.
rare(radiation_induced_cancer,low_dose_ct_screening).
% s109: The United States Preventive Services Task Force recommends yearly screening using low-dose CT in people between 55 and 80 who have a smokin
recommends(uspstf,low_dose_ct_screening,people,age(between,55,80,years),smoking_history(at_least,30,pack_years),daily_interval_yearly).
% s110: The European Commission recommends that cancer screening programs across the European Union be extended to include low-dose CT lung scans fo
applies_to(low_dose_ct_screening,current_smoker).
applies_to(low_dose_ct_screening,former_smoker).
recommends(european_commission,extend_screening,european_union).
is_a(low_dose_ct_screening,lung_scan).
uses_method(low_dose_ct_screening,ct_scan,low_dose).
extended_to(cancer_screening_program,low_dose_ct_screening).
% s111: Similarly, The Canadian Task Force for Preventative Health recommends that people who are current or former smokers (smoking history of more
recommends(canadian_task_force,lung_cancer_screening,people,age(between,55,74,years),smoking_history(above,30,pack_years)).
applies_to(canadian_recommendation,current_smoker).
applies_to(canadian_recommendation,former_smoker).
% s112: Treatment for lung cancer depends on the lung cancer's specific cell type, how far it has spread, and the person's health.
depends_on(lung_cancer_treatment,cell_type).
depends_on(lung_cancer_treatment,spread_extent).
depends_on(lung_cancer_treatment,patient_health).
% s113: Common treatments for early stage lung cancer includes surgical removal of the tumor, chemotherapy, and radiation therapy.
common_treatment(early_stage_lung_cancer,surgery).
common_treatment(early_stage_lung_cancer,chemotherapy).
common_treatment(early_stage_lung_cancer,radiation_therapy).
% s114: For later-stage lung cancer, chemotherapy and radiation therapy are combined with newer targeted molecular therapies and immune checkpoint i
treatment(later_stage_lung_cancer,chemotherapy).
treatment(later_stage_lung_cancer,radiation_therapy).
treatment(later_stage_lung_cancer,targeted_molecular_therapy).
treatment(later_stage_lung_cancer,immune_checkpoint_inhibitor).
combined(chemotherapy,radiation_therapy,later_stage_lung_cancer).
combined(targeted_molecular_therapy,immune_checkpoint_inhibitor,later_stage_lung_cancer).
% s115: All lung cancer treatment regimens are combined with lifestyle changes and palliative care to improve quality of life.
combined_with(lung_cancer_treatment,lifestyle_change).
combined_with(lung_cancer_treatment,palliative_care).
used_to(lifestyle_change,improve_quality_of_life).
used_to(palliative_care,improve_quality_of_life).
% s116: Limited-stage SCLC is typically treated with a combination of chemotherapy and radiotherapy.
treated_with(limited_stage_sclc,chemotherapy) :- not -treated_with(limited_stage_sclc,chemotherapy).
treated_with(limited_stage_sclc,radiation_therapy) :- not -treated_with(limited_stage_sclc,radiation_therapy).
combined(limited_stage_sclc_treatments).
% s117: For chemotherapy, the National Comprehensive Cancer Network and American College of Chest Physicians guidelines recommend four to six cycles
recommends(nccn,chemotherapy_cycles(between,4,6,cycles)).
recommends(accp,chemotherapy_cycles(between,4,6,cycles)).
chemotherapy_agent(limited_stage_sclc,platinum_based).
platinum_based(cisplatin).
platinum_based(carboplatin).
combined_with(platinum_based,etoposide).
combined_with(platinum_based,irinotecan).
% s118: This chemotherapy is typically combined with thoracic radiation therapy – 45 Gray (Gy) twice-daily – alongside the first two chemotherapy cy
combined_with(limited_stage_sclc_chemotherapy,thoracic_radiation_therapy) :- not -combined_with(limited_stage_sclc_chemotherapy,thoracic_radiation_therapy).
dose(thoracic_radiation_therapy,45,gy,twice_daily).
timing(thoracic_radiation_therapy,with_chemotherapy_cycle,first_two).
% s119: First-line therapy causes remission in up to 80% of those with limited-stage SCLC who receive it; however most people relapse with chemother
remission_rate(first_line_therapy,limited_stage_sclc,at_most,80,percent).
proportion(limited_stage_sclc_patient,relapse_with_resistant_disease,most).
% s120: Those who relapse are given second-line chemotherapies.
given(second_line_chemotherapy,relapsed_patient).
% s121: Topotecan and lurbinectedin are approved by the US FDA for this purpose.
approved_by(topotecan,us_fda,second_line_chemotherapy).
approved_by(lurbinectedin,us_fda,second_line_chemotherapy).
% s122: Irinotecan, paclitaxel, docetaxel, vinorelbine, etoposide, and gemcitabine are also sometimes used as second-line chemotherapies, and are si
{ used_as(irinotecan,second_line_chemotherapy) }.
{ used_as(paclitaxel,second_line_chemotherapy) }.
{ used_as(docetaxel,second_line_chemotherapy) }.
{ used_as(vinorelbine,second_line_chemotherapy) }.
{ used_as(etoposide,second_line_chemotherapy) }.
{ used_as(gemcitabine,second_line_chemotherapy) }.
similar_efficacy(second_line_chemotherapy_options).
% s123: Prophylactic cranial irradiation can reduce the risk of brain metastases and improve survival in those with limited-stage disease.
{ reduces_risk(prophylactic_cranial_irradiation,brain_metastasis) }.
{ improves(prophylactic_cranial_irradiation,survival) }.
applies_to(prophylactic_cranial_irradiation,limited_stage_sclc).
% s124: Extensive-stage SCLC is treated first with etoposide along with either cisplatin or carboplatin.
first_treatment(extensive_stage_sclc,etoposide).
combined_with(etoposide,cisplatin).
combined_with(etoposide,carboplatin).
% s125: Radiotherapy is used only to shrink extensive-stage SCLC tumors that are causing particularly severe symptoms.
used_only_for(radiation_therapy,extensive_stage_sclc,shrink_tumor).
condition(tumor,causes_symptom,severe).
% s126: Combining standard chemotherapy with an immune checkpoint inhibitor can improve survival for a minority of those affected by extensive-stage
proportion(extensive_stage_sclc_patient,survival_improved,few).
{ improves(chemo_with_icpi,survival) }.
extends_lifespan(chemo_with_icpi,2,months).
% s127: For stage I and stage II, NSCLC the first line of treatment is often surgical removal of the affected lobe of the lung.
first_line_treatment(stage_i_nsclc,lobectomy) :- not -first_line_treatment(stage_i_nsclc,lobectomy).
first_line_treatment(stage_ii_nsclc,lobectomy) :- not -first_line_treatment(stage_ii_nsclc,lobectomy).
% s128: For those with NSCLC not well enough to tolerate full lobe removal, a smaller chunk of lung tissue can be removed by wedge resection or segm
-tolerates(nsclc_patient,lobectomy) :- unwell_for_lobectomy(nsclc_patient).
unwell_for_lobectomy(nsclc_patient).
{ treated_with(nsclc_patient,wedge_resection) } :- unwell_for_lobectomy(nsclc_patient).
{ treated_with(nsclc_patient,segmentectomy) } :- unwell_for_lobectomy(nsclc_patient).
removes(wedge_resection,small_lung_tissue_portion).
removes(segmentectomy,small_lung_tissue_portion).
% s129: Those with NSCLC with centrally located tumors and otherwise-healthy respiratory systems may have more extreme surgery to remove an entire l
{ treated_with(nsclc_patient,pneumonectomy) } :- tumor_location(nsclc_patient,central); respiratory_system(nsclc_patient,healthy).
removes(pneumonectomy,entire_lung).
more_extreme_than(pneumonectomy,lobectomy).
% s130: Experienced thoracic surgeons, and a high-volume surgery clinic improve chances of survival from lung cancer surgery.
improves(experienced_thoracic_surgeon,survival,lung_cancer_surgery).
improves(high_volume_surgery_clinic,survival,lung_cancer_surgery).
% s131: Those who are unable or unwilling to undergo surgery can instead receive radiation therapy.
{ treated_with(surgery_unable_patient,radiation_therapy) }.
{ treated_with(surgery_unwilling_patient,radiation_therapy) }.
% s132: Stereotactic body radiation therapy is best practice, typically administered several times over 1–2 weeks.
best_practice(stereotactic_body_radiation_therapy,radiation_therapy).
administered(stereotactic_body_radiation_therapy,several_sessions,between,1,2,weeks) :- not -administered(stereotactic_body_radiation_therapy,several_sessions,between,1,2,weeks).
% s133: Chemotherapy has little effect in those with stage I NSCLC, and may worsen disease outcomes in those with the earliest NSCLC.
has_effect(chemotherapy,stage_i_nsclc,little).
{ worsens(chemotherapy,disease_outcome,earliest_nsclc) }.
% s134: In those with stage II NSCLC, chemotherapy is usually initiated six to twelve weeks after surgery, with up to four cycles of cisplatin – or 
initiated_after(chemotherapy,surgery,between,6,12,weeks) :- stage_ii_nsclc_patient(P); not -initiated_after(chemotherapy,surgery,between,6,12,weeks).
max_cycles(chemotherapy,stage_ii_nsclc,4).
used_in(cisplatin,stage_ii_nsclc).
used_in_instead(carboplatin,stage_ii_nsclc,cisplatin) :- kidney_problem(P).
used_in_instead(carboplatin,stage_ii_nsclc,cisplatin) :- neuropathy(P).
used_in_instead(carboplatin,stage_ii_nsclc,cisplatin) :- hearing_impairment(P).
combined_with(cisplatin,vinorelbine).
combined_with(cisplatin,pemetrexed).
combined_with(cisplatin,gemcitabine).
combined_with(cisplatin,docetaxel).
combined_with(carboplatin,vinorelbine).
combined_with(carboplatin,pemetrexed).
combined_with(carboplatin,gemcitabine).
combined_with(carboplatin,docetaxel).
% s135: Treatment for those with stage III NSCLC depends on the nature of their NSCLC.
depends_on(treatment,stage_iii_nsclc,nsclc_nature).
% s136: Those with stage III NSCLC with more limited spread may undergo surgery to have the tumor and affected lymph nodes removed, followed by chem
removes(surgery,tumor).
removes(surgery,affected_lymph_node).
followed_by(surgery,chemotherapy).
{ treated_with(stage_iii_nsclc,surgery) }.
limited_spread(stage_iii_nsclc).
% s137: Those with stage III NSCLC with particularly large tumors (T4) and those for whom surgery is impractical are treated with combination chemot
treated_with(t4_stage_iii_nsclc,combination_chemotherapy).
treated_with(t4_stage_iii_nsclc,radiation_therapy).
treated_with(t4_stage_iii_nsclc,durvalumab).
is_a(durvalumab,immunotherapy).
treated_with(stage_iii_nsclc,combination_chemotherapy) :- surgery_impractical(stage_iii_nsclc).
treated_with(stage_iii_nsclc,radiation_therapy) :- surgery_impractical(stage_iii_nsclc).
treated_with(stage_iii_nsclc,durvalumab) :- surgery_impractical(stage_iii_nsclc).
% s138: Combined chemotherapy and radiation enhances survival in stage III NSCLC compared to chemotherapy followed by radiation, though the combinat
enhances_survival_more(combined_chemoradiation,sequential_chemoradiation,stage_iii_nsclc).
side_effect_severity(combined_chemoradiation,harsher).
% s139: Those with stage IV disease are treated with combinations of pain medication, radiotherapy, immunotherapy, and chemotherapy.
treated_with(stage_iv_disease,pain_medication).
treated_with(stage_iv_disease,radiation_therapy).
treated_with(stage_iv_disease,immunotherapy).
treated_with(stage_iv_disease,chemotherapy).
% s140: Many cases of advanced disease can be treated with targeted therapies depending on the genetic makeup of the cancerous cells.
has_many(advanced_disease,treatable_case,many).
{ treated_with(advanced_disease,targeted_therapy) }.
depends_on(targeted_therapy,genetic_makeup).
% s141: Up to 30% of tumors have mutations in the EGFR gene that result in an overactive EGFR protein; tumors with these mutations can be treated wi
mutation_prevalence(egfr,nsclc,at_most,30,percent).
result_of(egfr_mutation,overactive_egfr_protein).
treated_with(egfr_mutant_tumor,osimertinib).
treated_with(egfr_mutant_tumor,erlotinib).
treated_with(egfr_mutant_tumor,gefitinib).
treated_with(egfr_mutant_tumor,afatinib).
treated_with(egfr_mutant_tumor,dacomitinib).
is_a(osimertinib,egfr_inhibitor).
is_a(erlotinib,egfr_inhibitor).
is_a(gefitinib,egfr_inhibitor).
is_a(afatinib,egfr_inhibitor).
is_a(dacomitinib,egfr_inhibitor).
superior_to(osimertinib,erlotinib).
superior_to(osimertinib,gefitinib).
superior_to(egfr_inhibitor,chemotherapy).
% s142: Up to 7% of those with NSCLC harbor mutations that result in hyperactive ALK protein, and NSCLC with hyperactive ALK protein can be treated 
mutation_prevalence(alk,nsclc,at_most,7,percent).
result_of(alk_mutation,hyperactive_alk_protein).
treated_with(alk_positive_nsclc,crizotinib).
treated_with(alk_positive_nsclc,alectinib).
treated_with(alk_positive_nsclc,brigatinib).
treated_with(alk_positive_nsclc,ceritinib).
is_a(crizotinib,alk_inhibitor).
is_a(alectinib,alk_inhibitor).
is_a(brigatinib,alk_inhibitor).
is_a(ceritinib,alk_inhibitor).
successor_of(alectinib,crizotinib).
successor_of(brigatinib,crizotinib).
successor_of(ceritinib,crizotinib).
% s143: Those with NSCLC treated with ALK inhibitors who relapse can then be treated with the third-generation ALK inhibitor lorlatinib.
{ treated_with(relapsed_alk_inhibitor_patient,lorlatinib) }.
is_a(lorlatinib,alk_inhibitor).
generation(lorlatinib,third).
% s144: Up to 5% of those with NSCLC have overactive MET, which can be inhibited with MET inhibitors capmatinib or tepotinib.
mutation_prevalence(met,nsclc,at_most,5,percent).
overactive(met,nsclc_patient_met).
inhibits(capmatinib,met).
inhibits(tepotinib,met).
is_a(capmatinib,met_inhibitor).
is_a(tepotinib,met_inhibitor).
% s145: Targeted therapies are also available for some lung cancers with rare mutations.
{ treated_with(rare_mutation_lung_cancer,targeted_therapy) }.
proportion(rare_mutation_lung_cancer,has_targeted_therapy,some).
% s146: Cancers with hyperactive BRAF (around 2% of NSCLC) can be treated by dabrafenib combined with the MEK inhibitor trametinib;
prevalence(braf_nsclc,nsclc,2,percent).
{ treated_with(braf_cancer,dabrafenib) }.
combined_with(dabrafenib,trametinib).
is_a(trametinib,mek_inhibitor).
% s147: cancers with activated ROS1 (around 1% of NSCLC) can be inhibited by crizotinib, lorlatinib, or entrectinib;
prevalence(ros1_nsclc,nsclc,1,percent).
{ inhibited_by(ros1_cancer,crizotinib) }.
{ inhibited_by(ros1_cancer,lorlatinib) }.
{ inhibited_by(ros1_cancer,entrectinib) }.
% s148: cancers with overactive NTRK (<1% of NSCLC) can be treated by entrectinib or larotrectinib; cancers with active RET (around 1% of NSCLC) can
prevalence(ntrk_nsclc,nsclc,below,1,percent).
{ treated_with(ntrk_cancer,entrectinib) }.
{ treated_with(ntrk_cancer,larotrectinib) }.
prevalence(ret_nsclc,nsclc,1,percent).
{ treated_with(ret_cancer,selpercatinib) }.
% s149: People whose NSCLC is not targetable by current molecular therapies instead can be treated with combination chemotherapy plus immune checkpo
-targetable(non_targetable_nsclc,current_molecular_therapy).
{ treated_with(non_targetable_nsclc,combination_chemotherapy) }.
{ treated_with(non_targetable_nsclc,immune_checkpoint_inhibitor) }.
prevents(immune_checkpoint_inhibitor,inactivation_of_t_cell).
inactivates(cancer_cells,immune_t_cell).
% s150: The chemotherapeutic agent of choice depends on the NSCLC subtype: cisplatin plus gemcitabine for squamous cell carcinoma, cisplatin plus pe
depends_on(chemotherapeutic_agent,nsclc_subtype).
chemotherapy_for(squamous_cell_carcinoma,cisplatin).
chemotherapy_for(squamous_cell_carcinoma,gemcitabine).
chemotherapy_for(non_squamous_cell_carcinoma,cisplatin).
chemotherapy_for(non_squamous_cell_carcinoma,pemetrexed).
% s151: Immune checkpoint inhibitors are most effective against tumors that express the protein PD-L1, but are sometimes effective in tumors that do
most_effective_against(immune_checkpoint_inhibitor,pd_l1_expressing_tumor).
{ effective_against(immune_checkpoint_inhibitor,pd_l1_negative_tumor) }.
% s152: Treatment with pembrolizumab, atezolizumab, or combination nivolumab plus ipilimumab are all superior to chemotherapy alone against tumors e
superior_to(pembrolizumab,chemotherapy_alone,pd_l1_expressing_tumor).
superior_to(atezolizumab,chemotherapy_alone,pd_l1_expressing_tumor).
superior_to(nivolumab_plus_ipilimumab,chemotherapy_alone,pd_l1_expressing_tumor).
% s153: Those who relapse on the above are treated with second-line chemotherapeutics docetaxel and ramucirumab.
treated_with(relapsed_immunotherapy_patient,docetaxel).
treated_with(relapsed_immunotherapy_patient,ramucirumab).
line_of_therapy(docetaxel,second).
line_of_therapy(ramucirumab,second).
% s154: Integrating palliative care (medical care focused on improving symptoms and lessening discomfort) into lung cancer treatment from the time o
defined_as(palliative_care,medical_care_improving_symptoms).
improves(palliative_care,survival_time,lung_cancer).
improves(palliative_care,quality_of_life,lung_cancer).
started_at(palliative_care,diagnosis).
% s155: Particularly common symptoms of lung cancer are shortness of breath and pain.
symptom(shortness_of_breath,lung_cancer) :- not -symptom(shortness_of_breath,lung_cancer).
symptom(pain,lung_cancer) :- not -symptom(pain,lung_cancer).
common(shortness_of_breath).
common(pain).
% s156: Supplemental oxygen, improved airflow, re-orienting a person affected by lung cancer in bed, and low-dose morphine can all improve shortness
improves(supplemental_oxygen,shortness_of_breath).
improves(improved_airflow,shortness_of_breath).
improves(repositioning_in_bed,shortness_of_breath).
improves(low_dose_morphine,shortness_of_breath).
% s157: In around 20 to 30% of those with lung cancer – particularly those with late-stage disease – growth of the tumor can narrow or block the air
proportion_range(airway_obstruction,lung_cancer,between,20,30,percent).
particularly_in(airway_obstruction,late_stage_lung_cancer).
{ causes(tumor_growth,airway_obstruction) }.
causes(airway_obstruction,coughing).
causes(airway_obstruction,difficulty_breathing).
% s158: Obstructing lung tumors can be surgically removed where possible, though typically those with airway obstruction are not well enough for sur
{ treated_with(obstructing_tumor,surgery) }.
-well_enough_for_surgery(airway_obstruction_patient) :- not well_enough_for_surgery(airway_obstruction_patient).
% s159: In cases of lung cancer with airway obstruction where surgery is not possible, the American College of Chest Physicians recommends opening t
recommends(acccp,stent_insertion,airway_obstruction_inoperable).
recommends(acccp,brachytherapy,airway_obstruction_inoperable).
recommends(acccp,bronchoscopic_removal,airway_obstruction_inoperable).
{ aided_by(bronchoscopic_removal,thermal_ablation) }.
{ aided_by(bronchoscopic_removal,laser_ablation) }.
used_to(stent_insertion,open_airway).
used_to(brachytherapy,shrink_tumor).
% s160: Other causes of lung cancer-associated shortness of breath can be treated directly, such as antibiotics for a lung infection, diuretics for 
treats(antibiotic,lung_infection).
treats(diuretic,pulmonary_edema).
treats(benzodiazepine,anxiety).
treats(steroid,airway_obstruction).
cause_of(lung_infection,shortness_of_breath).
cause_of(pulmonary_edema,shortness_of_breath).
cause_of(anxiety,shortness_of_breath).
cause_of(airway_obstruction,shortness_of_breath).
% s161: Up to 92% of those with lung cancer report pain, either from tissue damage at the tumor site(s) or nerve damage.
report_pain(lung_cancer_patient,at_most,92,percent).
cause_of(tissue_damage,pain).
cause_of(nerve_damage,pain).
% s162: The World Health Organization (WHO) has developed a three-tiered system for managing cancer pain.
developed_by(who,three_tier_pain_system).
used_for(three_tier_pain_system,cancer_pain).
% s163: For those with mild cancer pain (tier one), the WHO recommends acetaminophen or a nonsteroidal anti-inflammatory drug.
recommends(who,acetaminophen,mild_cancer_pain).
recommends(who,nsaid,mild_cancer_pain).
tier(mild_cancer_pain,one).
% s164: Around a third of people with lung cancer experience moderate (tier two) or severe (tier three) pain, for which the WHO recommends opioid pa
ratio(lung_cancer,moderate_or_severe_pain,1,3).
tier(moderate_cancer_pain,two).
tier(severe_cancer_pain,three).
recommends(who,opioid,moderate_cancer_pain).
recommends(who,opioid,severe_cancer_pain).
% s165: Opioids are typically effective at easing nociceptive pain (pain caused by damage to various body tissues).
effective(opioid,nociceptive_pain) :- not -effective(opioid,nociceptive_pain).
defined_as(nociceptive_pain,pain_from_tissue_damage).
% s166: Opioids are occasionally effective at easing neuropathic pain (pain caused by nerve damage).
{ effective(opioid,neuropathic_pain) }.
defined_as(neuropathic_pain,pain_from_nerve_damage).
% s167: Neuropathic agents such as anticonvulsants, tricyclic antidepressants, and serotonin–norepinephrine reuptake inhibitors, are often used to e
used_for(anticonvulsant,neuropathic_pain) :- not -used_for(anticonvulsant,neuropathic_pain).
used_for(tricyclic_antidepressant,neuropathic_pain) :- not -used_for(tricyclic_antidepressant,neuropathic_pain).
used_for(snri,neuropathic_pain) :- not -used_for(snri,neuropathic_pain).
{ combined_with(anticonvulsant,opioid) }.
{ combined_with(tricyclic_antidepressant,opioid) }.
{ combined_with(snri,opioid) }.
% s168: In many cases of lung cancer, targeted radiotherapy can be used to shrink tumors, reducing pain and other symptoms caused by tumor growth.
proportion(lung_cancer_cases,treatable_by_targeted_radiotherapy,many).
shrinks(targeted_radiotherapy,tumor).
reduces(targeted_radiotherapy,tumor_caused_pain).
reduces(targeted_radiotherapy,tumor_caused_symptom).
% s169: Individuals who have advanced lung cancer and are approaching end-of-life can benefit from dedicated end-of-life care to manage symptoms and
used_to(end_of_life_care,manage_symptoms).
used_to(end_of_life_care,ease_suffering).
benefits_from(advanced_lung_cancer,end_of_life_care) :- approaching_end_of_life(advanced_lung_cancer).
% s170: As in earlier disease, pain and difficulty breathing are common, and can be managed with opioid pain medications, transitioning from oral me
managed_with(pain,opioid).
managed_with(difficulty_breathing,opioid).
transition(opioid,oral,injected) :- unable_to_swallow(patient).
common(pain,lung_cancer).
common(difficulty_breathing,lung_cancer).
stage(pain,end_of_life).
stage(difficulty_breathing,end_of_life).
% s171: Coughing is also common, and can be managed with opioids or cough suppressants.
managed_with(coughing,opioid).
managed_with(coughing,cough_suppressant).
common(coughing,lung_cancer).
stage(coughing,end_of_life).
% s172: Some experience terminal delirium – confused behavior, unexplained movements, or a reversal of the sleep-wake cycle – which can be managed b
symptom(confused_behavior,terminal_delirium).
symptom(unexplained_movement,terminal_delirium).
symptom(sleep_wake_reversal,terminal_delirium).
{ managed_with(terminal_delirium,antipsychotic) }.
{ managed_with(terminal_delirium,low_dose_sedative) }.
{ managed_with(terminal_delirium,investigating_other_causes) }.
other_cause(low_blood_sugar,terminal_delirium).
other_cause(constipation,terminal_delirium).
other_cause(sepsis,terminal_delirium).
proportion(lung_cancer,terminal_delirium,some).
stage(terminal_delirium,end_of_life).
% s173: In the last few days of life, many develop terminal secretions – pooled fluid in the airways that can cause a rattling sound while breathing
occurs_in(terminal_secretions,last_days_of_life).
defined_as(terminal_secretions,pooled_airway_fluid).
{ causes(terminal_secretions,rattling_breathing_sound) }.
proportion(lung_cancer,terminal_secretions,many).
% s174: Terminal secretions are thought not to cause respiratory problems, but can distress family members and caregivers.
-causes(terminal_secretions,respiratory_problem).
{ distresses(terminal_secretions,family_member) }.
{ distresses(terminal_secretions,caregiver) }.
% s175: Terminal secretions can be reduced by anticholinergic medications.
{ reduced_by(terminal_secretions,anticholinergic) }.
% s176: Even those who are non-communicative or have reduced consciousness in the last few days of life may be able to experience cancer-related pai
{ experiences(non_communicative_dying_patient,cancer_pain) }.
{ experiences(reduced_consciousness_dying_patient,cancer_pain) }.
continued_until_death(pain_medication) :- not -continued_until_death(pain_medication).
continued_because(pain_medication,possible_pain_experience).
% s177: Around 19% of people diagnosed with lung cancer survive five years from diagnosis, though prognosis varies based on the stage of the disease
survival(lung_cancer,5,years,19,percent).
varies_with(prognosis,disease_stage).
varies_with(prognosis,lung_cancer_type).
% s178: Prognosis is better for people with lung cancer diagnosed at an earlier stage; those diagnosed at the earliest TNM stage, IA1 (small tumor, 
better_prognosis(early_stage_lung_cancer).
defined_as(stage_ia1,small_tumor_no_spread).
survival(stage_ia1,2,years,97,percent).
survival(stage_ia1,5,years,92,percent).
% s179: People with lung cancer diagnosed at the most-advanced stage, IVB, have a two-year survival of 10% and a five-year survival of 0%.
survival(stage_ivb,2,years,10,percent).
survival(stage_ivb,5,years,0,percent).
% s180: Five-year survival for lung cancer is higher in women (22%) than men (16%).
survival(lung_cancer_women,5,years,22,percent).
survival(lung_cancer_men,5,years,16,percent).
higher_than(survival(lung_cancer_women),survival(lung_cancer_men)).
% s181: Women with lung cancer tend to be diagnosed with less-advanced disease, and have better outcomes than men diagnosed at the same stage.
diagnosed_stage(lung_cancer_women,less_advanced) :- not -diagnosed_stage(lung_cancer_women,less_advanced).
better_outcome(lung_cancer_women,lung_cancer_men,same_stage) :- not -better_outcome(lung_cancer_women,lung_cancer_men,same_stage).
% s182: Average five-year survival for lung cancer also varies across the world, with particularly high five-year survival in Japan (33%), and five-
varies_across(survival(lung_cancer),world).
survival(japan,5,years,33,percent).
survival_above(mauritius,5,years,20,percent).
survival_above(canada,5,years,20,percent).
survival_above(us,5,years,20,percent).
survival_above(china,5,years,20,percent).
survival_above(south_korea,5,years,20,percent).
survival_above(taiwan,5,years,20,percent).
survival_above(israel,5,years,20,percent).
survival_above(latvia,5,years,20,percent).
survival_above(iceland,5,years,20,percent).
survival_above(sweden,5,years,20,percent).
survival_above(austria,5,years,20,percent).
survival_above(switzerland,5,years,20,percent).
% s183: SCLC is particularly aggressive.
aggressive(small_cell_lung_cancer,particularly).
% s184: 10–15% of people survive five years after a SCLC diagnosis.
survival(small_cell_lung_cancer,5,years,between,10,15,percent).
% s185: As with other types of lung cancer, the extent of disease at diagnosis also influences prognosis in SCLC.
influences(disease_extent,prognosis,small_cell_lung_cancer).
% s186: The average person diagnosed with limited-stage SCLC survives 12–20 months from diagnosis; with extensive-stage SCLC around 12 months.
survival_time(limited_stage_sclc,between,12,20,months).
survival_time(extensive_stage_sclc,12,months).
% s187: While SCLC often responds initially to treatment, most people with SCLC eventually relapse with chemotherapy-resistant cancer, surviving an 
responds_initially(small_cell_lung_cancer,treatment) :- not -responds_initially(small_cell_lung_cancer,treatment).
proportion(sclc_patient,relapses_chemotherapy_resistant,most).
survival_time(relapsed_sclc,between,3,4,months).
% s188: Those with limited stage SCLC that go into complete remission after chemotherapy and radiotherapy have a 50% chance of brain metastases deve
chance(brain_metastasis,limited_stage_sclc_remission,2,years,50,percent).
reduces(prophylactic_cranial_irradiation,brain_metastasis_chance).
% s189: Several other personal and disease factors are associated with improved outcomes in lung cancer.
proportion(lung_cancer_factor,associated_with_improved_outcome,several).
% s190: People with lung cancer diagnosed at a younger age tend to have better outcomes.
better_outcome(younger_age,lung_cancer) :- not -better_outcome(younger_age,lung_cancer).
% s191: Those who smoke or experience weight loss as a symptom tend to have worse outcomes.
worse_outcome(smoking,lung_cancer) :- not -worse_outcome(smoking,lung_cancer).
worse_outcome(weight_loss,lung_cancer) :- not -worse_outcome(weight_loss,lung_cancer).
% s192: Tumor mutations in KRAS are associated with reduced survival in lung cancer.
associated_with(kras_tumor_mutation,reduced_survival,lung_cancer).
survival(lung_cancer,kras_tumor_mutation,reduced).
% s193: The uncertainty of lung cancer prognosis often causes stress, and makes future planning difficult, for those with lung cancer and their fami
causes(prognosis_uncertainty,stress,lung_cancer_patient) :- not -causes(prognosis_uncertainty,stress,lung_cancer_patient).
causes(prognosis_uncertainty,stress,lung_cancer_family) :- not -causes(prognosis_uncertainty,stress,lung_cancer_family).
makes_difficult(prognosis_uncertainty,future_planning,lung_cancer_patient) :- not -makes_difficult(prognosis_uncertainty,future_planning,lung_cancer_patient).
makes_difficult(prognosis_uncertainty,future_planning,lung_cancer_family) :- not -makes_difficult(prognosis_uncertainty,future_planning,lung_cancer_family).
uncertain(lung_cancer_prognosis).
% s194: Those whose lung cancer goes into remission often experience fear of their cancer returning or progressing, associated with poor quality of 
experiences(lung_cancer_remission_patient,fear_of_cancer_recurrence) :- not -experiences(lung_cancer_remission_patient,fear_of_cancer_recurrence).
experiences(lung_cancer_remission_patient,fear_of_cancer_progression) :- not -experiences(lung_cancer_remission_patient,fear_of_cancer_progression).
associated_with(fear_of_cancer_recurrence,poor_quality_of_life).
associated_with(fear_of_cancer_recurrence,negative_mood).
associated_with(fear_of_cancer_recurrence,functional_impairment).
% s195: The fear of lung cancer returning or progressing is exacerbated by frequent or prolonged surveillance imaging, and other reminders of cancer
exacerbated_by(fear_of_cancer_recurrence,surveillance_imaging,frequent).
exacerbated_by(fear_of_cancer_recurrence,surveillance_imaging,prolonged).
exacerbated_by(fear_of_cancer_recurrence,cancer_risk_reminder,other).
% s196: Lung cancer is caused by genetic damage to the DNA of lung cells.
caused_by(lung_cancer,genetic_damage).
damage_location(genetic_damage,dna).
damage_site(genetic_damage,lung_cell).
% s197: In general, the genetic damage to the DNA of lung cells causes loss of function of tumor suppressor genes, or gain in function of oncogenes.
causes(genetic_damage,loss_of_function,tumor_suppressor_gene) :- not -causes(genetic_damage,loss_of_function,tumor_suppressor_gene).
causes(genetic_damage,gain_of_function,oncogene) :- not -causes(genetic_damage,gain_of_function,oncogene).
% s198: These changes are sometimes random, but are typically induced by breathing in toxic substances such as cigarette smoke.
{ random(genetic_change) }.
induced_by(genetic_change,breathing_toxic_substances) :- not -induced_by(genetic_change,breathing_toxic_substances).
example_of(cigarette_smoke,toxic_substance).
% s199: Cancer-causing genetic changes affect the cell's normal functions, including cell proliferation, programmed cell death (apoptosis), and DNA 
affects(cancer_causing_genetic_change,cell_proliferation).
affects(cancer_causing_genetic_change,apoptosis).
affects(cancer_causing_genetic_change,dna_repair).
% s200: Eventually, lung cells gain enough genetic changes to grow uncontrollably, forming a tumor, and eventually spreading within and then beyond 
causes(accumulated_genetic_changes,uncontrolled_growth,lung_cell) :- not -causes(accumulated_genetic_changes,uncontrolled_growth,lung_cell).
forms(lung_cell,tumor).
spread_within(tumor,lung).
spreads_beyond(tumor,lung).
occurs_after(spreading_beyond_lung,spreading_within_lung).
% s201: Rampant tumor growth and spread causes the symptoms of lung cancer.
causes(tumor_growth_and_spread,symptom,lung_cancer).
growth_rate(tumor,rampant).
% s202: If unstopped, the spreading lung tumor will eventually cause the death of affected individuals.
causes(lung_tumor_spread,death,affected_individuals) :- unstopped(lung_tumor_spread).
% s203: Tobacco smoking is by far the major contributor to lung cancer, causing 80% to 90% of cases.
major_contributor(tobacco_smoking,lung_cancer).
causes_proportion(tobacco_smoking,lung_cancer,between,80,90,percent).
% s204: Lung cancer risk increases with quantity of cigarettes consumed.
risk_increases_with(lung_cancer,cigarette_quantity).
% s205: Tobacco smoking's carcinogenic effect is due to various chemicals in tobacco smoke that cause DNA mutations, increasing the chance of cells 
caused_by(carcinogenic_effect,tobacco_smoke_chemical).
causes(tobacco_smoke_chemical,dna_mutation,cells).
increases_chance(dna_mutation,cancerous_transformation,cells).
% s206: The International Agency for Research on Cancer identifies at least 50 chemicals in tobacco smoke as carcinogenic, and the most potent chemi
identifies_as_carcinogenic(iarc,tobacco_smoke_chemical,at_least,50,chemicals).
most_potent(tobacco_specific_nitrosamines,tobacco_smoke_chemical).
% s207: Exposure to the carcinogenic chemicals in tobacco smoke causes several kinds of DNA damage: DNA adducts, oxidative stress, and breaks in the
causes(carcinogen_exposure,dna_adduct).
causes(carcinogen_exposure,oxidative_stress).
causes(carcinogen_exposure,dna_strand_break).
% s208: Being around tobacco smoke – called passive smoking – can also cause lung cancer.
is_a(secondhand_smoke,exposure_to_tobacco_smoke).
{ causes(secondhand_smoke,lung_cancer) }.
% s209: Living with a tobacco smoker increases one's risk of developing lung cancer by 24%.
increased_risk(tobacco_smoker_cohabitant,lung_cancer,24,percent).
% s210: An estimated 17% of lung cancer cases in those who do not smoke are caused by high levels of environmental tobacco smoke.
causes_proportion(environmental_tobacco_smoke,lung_cancer_in_nonsmokers,17,percent).
level(environmental_tobacco_smoke,high).
estimated(causes_proportion(environmental_tobacco_smoke,lung_cancer_in_nonsmokers)).
% s211: Vaping may be a risk factor for lung cancer, but less than that of cigarettes, and further research as of 2021 is necessary due to the lengt
{ risk_factor(vaping,lung_cancer) }.
lower_risk_than(vaping,cigarettes).
research_needed(vaping,lung_cancer,2021).
slow_development(lung_cancer,after_carcinogen_exposure).
reason_research_needed(slow_development,lung_cancer).
% s212: The smoking of non-tobacco products is not known to be associated with lung cancer development.
-known_associated(non_tobacco_smoking,lung_cancer).
% s213: Marijuana smoking does not seem to independently cause lung cancer – despite the relatively high levels of tar and known carcinogens in mari
-seems_to_cause(marijuana_smoking,lung_cancer).
tar_level(marijuana_smoke,high).
contains(marijuana_smoke,known_carcinogen).
% s214: The relationship between smoking cocaine and developing lung cancer has not been studied as of 2020.
-studied(cocaine_smoking,lung_cancer,2020).
% s215: Exposure to a variety of other toxic chemicals – typically encountered in certain occupations – is associated with an increased risk of lung
associated_with(toxic_chemical_exposure,increased_risk,lung_cancer).
encountered_in(toxic_chemical,certain_occupation) :- not -encountered_in(toxic_chemical,certain_occupation).
% s216: Occupational exposures to carcinogens cause 9–15% of lung cancer.
causes_proportion(occupational_carcinogen_exposure,lung_cancer,between,9,15,percent).
% s217: A prominent example of an occupational carcinogen exposure is asbestos, which causes lung cancer either directly or indirectly by inflaming 
example_of(asbestos,occupational_carcinogen).
prominent(asbestos,occupational_carcinogen).
causes(asbestos,lung_cancer,directly).
causes(asbestos,lung_cancer,indirectly).
causes_via(asbestos,lung_inflammation,lung_cancer).
% s218: Exposure to all commercially available forms of asbestos increases lung cancer risk, and lung cancer risk increases with time of exposure to
increases_risk(asbestos_exposure,lung_cancer).
applies_to(increases_risk,asbestos,all_commercial_forms).
risk_increases_with(lung_cancer,asbestos_exposure_time).
% s219: Asbestos and cigarette smoking increase lung cancer risk synergistically – that is, the risk of someone who smokes and has asbestos exposure
synergistic_risk(asbestos,cigarette_smoking,lung_cancer).
risk_level(smoker_with_asbestos,death_from_lung_cancer,much_higher).
higher_than(smoker_asbestos_risk,expected_additive_risk).
risk_of(smoker_asbestos_risk,smoker_with_asbestos,death_from_lung_cancer).
risk_of(expected_additive_risk,sum_of_separate_risks,death_from_lung_cancer).
% s220: Similarly, exposure to radon, a naturally occurring breakdown product of the Earth's radioactive elements, is associated with increased lung
associated_with(radon_exposure,increased_risk,lung_cancer).
is_a(radon,breakdown_product).
source(radon,earth_radioactive_elements).
occurs(radon,naturally).
% s221: Radon levels vary with geography.
varies_with(radon_level,geography).
% s222: Underground miners have the greatest exposure to radon; however even the lower levels of radon that seep into residential spaces can increas
greatest_exposure(underground_miners,radon).
{ increases_risk(residential_radon_low_level,lung_cancer,occupants) }.
% s223: Like asbestos, cigarette smoking and radon exposure increase lung cancer risk synergistically.
synergistic_risk(cigarette_smoking,radon_exposure,lung_cancer).
similar_to(radon_exposure,asbestos).
% s224: Radon exposure is responsible for between 3% and 14% of lung cancer cases.
causes_proportion(radon_exposure,lung_cancer,between,3,14,percent).
% s225: Several other chemicals encountered in various occupations are also associated with increased lung cancer risk including arsenic used in woo
associated_with(arsenic,increased_risk,lung_cancer).
used_in(arsenic,wood_preservation).
used_in(arsenic,pesticide_application).
used_in(arsenic,ore_smelting).
associated_with(ionizing_radiation,increased_risk,lung_cancer).
encountered_in(ionizing_radiation,uranium_mining).
associated_with(vinyl_chloride,increased_risk,lung_cancer).
encountered_in(vinyl_chloride,papermaking).
associated_with(beryllium,increased_risk,lung_cancer).
encountered_in(beryllium,jewelers).
encountered_in(beryllium,ceramics_workers).
encountered_in(beryllium,missile_technicians).
encountered_in(beryllium,nuclear_reactor_workers).
associated_with(chromium,increased_risk,lung_cancer).
encountered_in(chromium,stainless_steel_production).
encountered_in(chromium,welding).
encountered_in(chromium,hide_tanning).
associated_with(nickel,increased_risk,lung_cancer).
encountered_in(nickel,electroplaters).
encountered_in(nickel,glass_workers).
encountered_in(nickel,metal_workers).
encountered_in(nickel,welders).
encountered_in(nickel,battery_makers).
encountered_in(nickel,ceramics_workers).
encountered_in(nickel,jewelry_makers).
associated_with(diesel_exhaust,increased_risk,lung_cancer).
encountered_in(diesel_exhaust,miners).
proportion(occupational_chemical,associated_with_lung_cancer,several).
% s226: Exposure to air pollution, especially particulate matter released by motor vehicle exhaust and fossil fuel-burning power plants, increases t
increases_risk(air_pollution,lung_cancer).
especially(increases_risk(particulate_matter,lung_cancer)).
released_by(particulate_matter,motor_vehicle_exhaust).
released_by(particulate_matter,fossil_fuel_power_plant).
% s227: Indoor air pollution from burning wood, charcoal, or crop residue for cooking and heating has also been linked to an increased risk of devel
linked_to(indoor_air_pollution,increased_risk,lung_cancer).
source(indoor_air_pollution,wood_burning).
source(indoor_air_pollution,charcoal_burning).
source(indoor_air_pollution,crop_residue_burning).
used_for(indoor_burning,cooking).
used_for(indoor_burning,heating).
% s228: The International Agency for Research on Cancer has classified emission from household burning of coal and biomass as "carcinogenic" and "pr
classified_as(iarc,household_coal_emission,carcinogenic).
classified_as(iarc,household_biomass_emission,probably_carcinogenic).
% s229: Several other diseases that cause inflammation of the lung increase one's risk of lung cancer.
increases_risk(inflammatory_lung_disease,lung_cancer).
proportion(inflammatory_lung_disease,increases_lung_cancer_risk,several).
% s230: The association between inflammatory lung diseases and lung cancer risk is strongest for chronic obstructive pulmonary disorder (COPD) – the
strongest_association(copd,lung_cancer,inflammatory_lung_disease).
highest_risk(lung_cancer,copd_patient,most_inflammation).
reduced_risk(lung_cancer,copd_patient,inhaled_corticosteroid_treatment).
% s231: Other inflammatory lung and immune system diseases such as alpha-1 antitrypsin deficiency, interstitial fibrosis, scleroderma, Chlamydia pne
associated_with(alpha_1_antitrypsin_deficiency,increased_risk,lung_cancer).
associated_with(interstitial_fibrosis,increased_risk,lung_cancer).
associated_with(scleroderma,increased_risk,lung_cancer).
associated_with(chlamydia_pneumoniae_infection,increased_risk,lung_cancer).
associated_with(tuberculosis,increased_risk,lung_cancer).
associated_with(hiv_infection,increased_risk,lung_cancer).
% s232: Epstein–Barr virus is associated with the development of the rare lung cancer lymphoepithelioma-like carcinoma in people from Asia, but not 
associated_with(epstein_barr_virus,lymphoepithelioma_like_carcinoma,asia).
-associated_with(epstein_barr_virus,lymphoepithelioma_like_carcinoma,western_nations).
is_a(lymphoepithelioma_like_carcinoma,lung_cancer).
rare(lymphoepithelioma_like_carcinoma).
% s233: A role for several other infectious agents – namely human papillomaviruses, BK virus, JC virus, human cytomegalovirus, SV40, measles virus, 
studied_role(human_papillomavirus,lung_cancer,2020).
studied_role(bk_virus,lung_cancer,2020).
studied_role(jc_virus,lung_cancer,2020).
studied_role(human_cytomegalovirus,lung_cancer,2020).
studied_role(sv40,lung_cancer,2020).
studied_role(measles_virus,lung_cancer,2020).
studied_role(torque_teno_virus,lung_cancer,2020).
evidence(infectious_agent_role,lung_cancer,inconclusive).
% s234: Particular gene combinations may make some people more susceptible to lung cancer.
{ more_susceptible(people_with_gene_combination,lung_cancer) }.
% s235: Close family members of those with lung cancer have around twice the risk of developing lung cancer as an average person, even after control
holds_after_controlling(relative_risk,occupational_exposure).
holds_after_controlling(relative_risk,smoking_habit).
relative_risk(close_relatives,lung_cancer,2,times).
relative_risk_baseline(close_relatives,average_person).
has_relation(close_relatives,lung_cancer_patient,close_family).
% s236: Genome-wide association studies have identified many gene variants associated with lung cancer risk, each of which contributes a small risk 
identified_by(gwas,gene_variant,lung_cancer_risk).
has_many(gwas,gene_variant,many).
risk_increase(gene_variant,small).
% s237: Many of the genes with variants associated with lung cancer risk participate in pathways known to be involved in carcinogenesis, namely DNA 
has_many(lung_cancer_risk_gene,variant,many).
participates_in(lung_cancer_risk_gene,dna_repair).
participates_in(lung_cancer_risk_gene,inflammation).
participates_in(lung_cancer_risk_gene,cell_division_cycle).
participates_in(lung_cancer_risk_gene,cellular_stress_response).
participates_in(lung_cancer_risk_gene,chromatin_remodeling).
involved_in(these_pathways,carcinogenesis).
% s238: Certain rare germline genetic variation can significantly increase the risk of developing lung cancer.
increases_risk(rare_germline_variation,lung_cancer,significantly).
% s239: Some rare genetic disorders that increase the risk of various cancers also increase the risk of lung cancer, namely retinoblastoma and Li–Fr
increases_risk(retinoblastoma,lung_cancer).
increases_risk(li_fraumeni_syndrome,lung_cancer).
is_a(retinoblastoma,rare_genetic_disorder).
is_a(li_fraumeni_syndrome,rare_genetic_disorder).
% s240: Biological drivers of sex differences in lung cancer incidence include the influence of sex hormones, tumor cell genetic variations, and dif
driver_of(sex_hormone_influence,sex_difference,lung_cancer_incidence).
driver_of(tumor_cell_genetic_variation,sex_difference,lung_cancer_incidence).
driver_of(immune_function_difference,sex_difference,lung_cancer_incidence).
% s241: Hormones with known roles in lung cancer biology include estrogen (E2), progesterone (P) and testosterone.
role_in(estrogen,lung_cancer_biology).
role_in(progesterone,lung_cancer_biology).
role_in(testosterone,lung_cancer_biology).
% s242: These biological factors may affect susceptibility to lung cancer and contribute to disparities in disease development, progression, and res
{ affects(sex_biological_factor,susceptibility,lung_cancer) }.
{ contributes_to(sex_biological_factor,disparity_in_disease_development,males_females) }.
{ contributes_to(sex_biological_factor,disparity_in_progression,males_females) }.
{ contributes_to(sex_biological_factor,disparity_in_treatment_response,males_females) }.
% s243: As with all cancers, lung cancer is triggered by mutations that allow tumor cells to endlessly multiply, stimulate blood vessel growth, avoi
triggered_by(lung_cancer,mutation).
enables(mutation,endless_multiplication).
enables(mutation,blood_vessel_growth_stimulation).
enables(mutation,apoptosis_avoidance).
enables(mutation,pro_growth_signal_generation).
enables(mutation,anti_growth_signal_ignoring).
enables(mutation,spread_into_surrounding_tissue).
enables(mutation,metastasis).
same_for(lung_cancer,all_cancers).
% s244: Different tumors can acquire the abilities to endlessly multiply, stimulate blood vessel growth, avoid apoptosis, generate pro-growth signal
{ acquired_through_different_mutations(tumor,endless_multiplication) }.
{ acquired_through_different_mutations(tumor,blood_vessel_growth_stimulation) }.
{ acquired_through_different_mutations(tumor,apoptosis_avoidance) }.
{ acquired_through_different_mutations(tumor,pro_growth_signal_generation) }.
{ acquired_through_different_mutations(tumor,anti_growth_signal_ignoring) }.
{ acquired_through_different_mutations(tumor,spread_or_metastasis) }.
activates(cancer_contributing_mutation,oncogene) :- not -activates(cancer_contributing_mutation,oncogene).
inactivates(cancer_contributing_mutation,tumor_suppressor) :- not -inactivates(cancer_contributing_mutation,tumor_suppressor).
% s245: Some mutations – called "driver mutations" – are particularly common in lung adenocarcinomas, and contribute disproportionately to tumor dev
is_a(driver_mutation,mutation).
common_in(driver_mutation,lung_adenocarcinoma).
contributes_disproportionately(driver_mutation,tumor_development).
proportion(mutation,driver_mutation,some).
% s246: Driver mutations typically occur in the receptor tyrosine kinases EGFR, BRAF, MET, KRAS, and PIK3CA.
occurs_in(driver_mutation,egfr) :- not -occurs_in(driver_mutation,egfr).
occurs_in(driver_mutation,braf) :- not -occurs_in(driver_mutation,braf).
occurs_in(driver_mutation,met) :- not -occurs_in(driver_mutation,met).
occurs_in(driver_mutation,kras) :- not -occurs_in(driver_mutation,kras).
occurs_in(driver_mutation,pik3ca) :- not -occurs_in(driver_mutation,pik3ca).
is_a(egfr,receptor_tyrosine_kinase).
is_a(braf,receptor_tyrosine_kinase).
is_a(met,receptor_tyrosine_kinase).
is_a(kras,receptor_tyrosine_kinase).
is_a(pik3ca,receptor_tyrosine_kinase).
% s247: Similarly, some lung adenocarcinomas are driven by chromosomal rearrangements that result in overexpression of tyrosine kinases ALK, ROS1, N
driven_by(lung_adenocarcinoma,chromosomal_rearrangement).
proportion(lung_adenocarcinoma,driven_by_rearrangement,some).
results_in(chromosomal_rearrangement,overexpression,alk).
results_in(chromosomal_rearrangement,overexpression,ros1).
results_in(chromosomal_rearrangement,overexpression,ntrk).
results_in(chromosomal_rearrangement,overexpression,ret).
is_a(alk,tyrosine_kinase).
is_a(ros1,tyrosine_kinase).
is_a(ntrk,tyrosine_kinase).
is_a(ret,tyrosine_kinase).
% s248: A given lung tumor will typically have just one driver mutation.
driver_mutation_count(lung_tumor,1) :- not -driver_mutation_count(lung_tumor,1).
% s249: In contrast, SCLCs rarely have these driver mutations, and instead often have mutations that have inactivated the tumor suppressors p53 and 
{ has(small_cell_lung_cancer,driver_mutation) }.
has(small_cell_lung_cancer,tumor_suppressor_inactivating_mutation) :- not -has(small_cell_lung_cancer,tumor_suppressor_inactivating_mutation).
inactivated(tumor_suppressor,p53,small_cell_lung_cancer).
inactivated(tumor_suppressor,rb,small_cell_lung_cancer).
% s250: A cluster of tumor suppressor genes on the short arm of chromosome 3 are often lost early in the development of all lung cancers.
lost(tumor_suppressor_gene_cluster,chromosome_3_short_arm,lung_cancer) :- not -lost(tumor_suppressor_gene_cluster,chromosome_3_short_arm,lung_cancer).
occurs_early(lost_cluster,lung_cancer).
is_a(lost_cluster,tumor_suppressor_gene_cluster).
often(occurs_early(lost_cluster,lung_cancer)).
% s251: Those who smoke can reduce their lung cancer risk by quitting smoking – the risk reduction is greater the longer a person goes without smoki
reduces_risk(smoking_cessation,lung_cancer,smoker).
greater_reduction_with(smoking_cessation,duration_without_smoking).
% s252: Self-help programs tend to have little influence on success of smoking cessation, whereas combined counseling and pharmacotherapy improve ce
-influences(self_help_program,smoking_cessation_success) :- not influences(self_help_program,smoking_cessation_success).
little_influence(self_help_program,smoking_cessation_success).
improves(combined_counseling_and_pharmacotherapy,cessation_rate).
% s253: The US FDA has approved antidepressant therapies and the nicotine replacement varenicline as first-line therapies to aid in smoking cessatio
approved_by(fda,antidepressant_therapy,first_line,smoking_cessation).
approved_by(fda,varenicline,first_line,smoking_cessation).
is_a(varenicline,nicotine_replacement).
% s254: Clonidine and nortriptyline are recommended second-line therapies to aid in smoking cessation.
recommended(clonidine,second_line,smoking_cessation).
recommended(nortriptyline,second_line,smoking_cessation).
% s255: The majority of those diagnosed with lung cancer attempt to quit smoking; around half succeed.
proportion(lung_cancer_patient,attempts_to_quit_smoking,majority).
proportion(lung_cancer_patient,succeeds_in_quitting_smoking,half).
% s256: Even after lung cancer diagnosis, smoking cessation improves lung cancer treatment outcomes, reducing cancer treatment toxicity and failure 
improves(smoking_cessation,lung_cancer_treatment_outcomes).
applies_after(smoking_cessation,lung_cancer_diagnosis).
reduces(smoking_cessation,cancer_treatment_toxicity).
reduces(smoking_cessation,cancer_treatment_failure_rate).
lengthens(smoking_cessation,survival_time).
% s257: At a societal level, smoking cessation can be promoted by tobacco control policies that make tobacco products more difficult to obtain or us
{ promotes(tobacco_control_policy,smoking_cessation) }.
level(tobacco_control_policy,societal).
makes_more_difficult(tobacco_control_policy,obtain_tobacco_products).
makes_more_difficult(tobacco_control_policy,use_tobacco_products).
% s258: Many such tobacco control policies are mandated or recommended by the WHO Framework Convention on Tobacco Control, ratified by 182 countries
ratified_by_countries(who_framework_convention,182).
population_share(who_framework_convention,world_population,above,90,percent).
proportion(tobacco_control_policy,mandated_by_who_fctc,many).
proportion(tobacco_control_policy,recommended_by_who_fctc,many).
% s259: The WHO groups these tobacco control policies into six intervention categories, each of which has been shown to be effective in reducing the
groups_into_categories(who,tobacco_control_policy,6).
proportion(tobacco_control_intervention_category,shown_effective,all).
effective_for(tobacco_control_intervention_category,reducing_cost,tobacco_disease_burden).
applies_to(tobacco_control_intervention_category,population).
% s260: Policies implementing each of the WHO's six tobacco control intervention categories are associated with decreases in tobacco smoking prevale
associated_with(tobacco_control_intervention_category,decrease_in_smoking_prevalence).
% s261: The more tobacco control policies implemented, the greater the reduction in tobacco smoking prevalence.
more_policies_greater_reduction(tobacco_control_policy,smoking_prevalence).
% s262: Reducing access to tobacco for adolescents is particularly effective at decreasing uptake of habitual smoking, and adolescent demand for tob
sensitive_to(adolescent_tobacco_demand,cost_increase,particularly).
effective_for(reducing_tobacco_access,decreasing_uptake,habitual_smoking).
target_group(reducing_tobacco_access,adolescents).
degree(reducing_tobacco_access,effective,particularly).
% s263: Several foods and dietary supplements have been associated with lung cancer risk.
associated_with(food,lung_cancer_risk).
associated_with(dietary_supplement,lung_cancer_risk).
proportion(food,associated_lung_cancer,several).
proportion(dietary_supplement,associated_lung_cancer,several).
% s264: High consumption of some animal products – red meat (but not other meats or fish), saturated fats, as well as nitrosamines and nitrites (fou
consumption(red_meat,high).
increased_risk(red_meat,lung_cancer).
-increased_risk(other_meat,lung_cancer).
-increased_risk(fish,lung_cancer).
increased_risk(saturated_fat,lung_cancer).
increased_risk(nitrosamine,lung_cancer).
increased_risk(nitrite,lung_cancer).
found_in(nitrosamine,salted_meat).
found_in(nitrosamine,smoked_meat).
found_in(nitrite,salted_meat).
found_in(nitrite,smoked_meat).
proportion(animal_product,increased_risk_lung_cancer,some).
% s265: In contrast, high consumption of fruits and vegetables is associated with a reduced risk of lung cancer, particularly consumption of crucife
reduced_risk(fruit,lung_cancer).
reduced_risk(vegetable,lung_cancer).
particularly_reduced_risk(cruciferous_vegetable,lung_cancer).
particularly_reduced_risk(raw_fruit,lung_cancer).
particularly_reduced_risk(raw_vegetable,lung_cancer).
% s266: Based on the beneficial effects of fruits and vegetables, supplementation of several individual vitamins have been studied.
studied(vitamin_supplementation,lung_cancer).
proportion(vitamin,studied_as_supplement,several).
reason_studied(vitamin_supplementation,fruit_benefit).
reason_studied(vitamin_supplementation,vegetable_benefit).
% s267: Supplementation with vitamin A or beta-carotene had no effect on lung cancer, and instead slightly increased mortality.
-effect(vitamin_a_supplementation,lung_cancer).
-effect(beta_carotene_supplementation,lung_cancer).
increases(vitamin_a_supplementation,mortality,slightly).
increases(beta_carotene_supplementation,mortality,slightly).
% s268: Dietary supplementation with vitamin E or retinoids similarly had no effect on lung cancer.
-effect(vitamin_e_supplementation,lung_cancer).
-effect(retinoid_supplementation,lung_cancer).
% s269: Consumption of polyunsaturated fats, tea, alcoholic beverages, and coffee are all associated with reduced risk of developing lung cancer.
reduced_risk(polyunsaturated_fat,lung_cancer).
reduced_risk(tea,lung_cancer).
reduced_risk(alcoholic_beverage,lung_cancer).
reduced_risk(coffee,lung_cancer).
% s270: Along with diet, body weight and exercise habits are also associated with lung cancer risk.
associated_with(body_weight,lung_cancer_risk).
associated_with(exercise_habit,lung_cancer_risk).
% s271: Being overweight is associated with a lower risk of developing lung cancer, possibly due to the tendency of those who smoke cigarettes to ha
lower_risk(overweight,lung_cancer).
{ explained_by(overweight,smoker_body_weight) }.
body_weight(smokers,lower).
% s272: However, being underweight is also associated with a reduced lung cancer risk.
reduced_risk(underweight,lung_cancer).
% s273: Some studies have shown those who exercise regularly or have better cardiovascular fitness to have a lower risk of developing lung cancer.
lower_risk(regular_exercise,lung_cancer).
lower_risk(better_cardiovascular_fitness,lung_cancer).
proportion(study,showed_lower_risk,some).
showed_lower_risk_for(study,regular_exercise).
showed_lower_risk_for(study,cardiovascular_fitness).
% s274: Worldwide, lung cancer is the most diagnosed type of cancer, and the leading cause of cancer death.
most_diagnosed(lung_cancer,cancer,worldwide).
leading_cause_of_death(lung_cancer,cancer,worldwide).
% s275: In 2020, 2.2 million new lung cancer cases were diagnosed, and 1.8 million people died from lung cancer, representing 18% of all cancer deat
new_cases(lung_cancer,2020,22,tenth_million).
share_of_deaths(lung_cancer,cancer,18,percent).
% s276: Lung cancer deaths are expected to rise globally to nearly 3 million annual deaths by 2035, due to high rates of tobacco use and aging popul
expected_deaths_per_year(lung_cancer,2035,nearly,3,million).
trend(lung_cancer_deaths,rise,globally).
due_to(lung_cancer_deaths_rise,high_tobacco_use).
due_to(lung_cancer_deaths_rise,aging_population).
% s277: Lung cancer is rare among those younger than 40; after that, lung cancer rates increase with age, stabilizing around age 80.
rare_in(lung_cancer,people,age(below,40,years)).
rate_trend(lung_cancer,increase_with_age,age(at_least,40,years)).
rate_stabilizes(lung_cancer,age(at_least,80,years)).
% s278: The median age of a person diagnosed with lung cancer is 70; the median age of death from lung cancer is 72.
median_age_at_diagnosis(lung_cancer,70,years).
median_age_at_death(lung_cancer,72,years).
% s279: Lung cancer incidence varies by geography and sex, with the highest rates in Micronesia, Polynesia, Europe, Asia, and North America; and low
varies_by(lung_cancer_incidence,geography).
varies_by(lung_cancer_incidence,sex).
highest_incidence(lung_cancer,micronesia).
highest_incidence(lung_cancer,polynesia).
highest_incidence(lung_cancer,europe).
highest_incidence(lung_cancer,asia).
highest_incidence(lung_cancer,north_america).
lowest_incidence(lung_cancer,africa).
lowest_incidence(lung_cancer,central_america).
% s280: Globally, around 8% of men and 6% of women develop lung cancer in their lifetimes.
lifetime_risk(lung_cancer,men,8,percent,globally).
lifetime_risk(lung_cancer,women,6,percent,globally).
% s281: The ratio of lung cancer cases in men to women varies considerably by geography, from as high as nearly 12:1 in Belarus, to 1:1 in Brazil, l
ratio(lung_cancer_men,lung_cancer_women,12,1,belarus).
ratio(lung_cancer_men,lung_cancer_women,1,1,brazil).
varies_by(male_female_ratio,geography).
{ due_to(male_female_ratio,smoking_pattern) }.
% s282: Lung cancer risk is influenced by environmental exposure, namely cigarette smoking, as well as occupational risks in mining, shipbuilding, p
influenced_by(lung_cancer_risk,environmental_exposure).
influenced_by(lung_cancer_risk,cigarette_smoking).
influenced_by(lung_cancer_risk,mining).
influenced_by(lung_cancer_risk,shipbuilding).
influenced_by(lung_cancer_risk,petroleum_refining).
influenced_by(lung_cancer_risk,asbestos_exposure).
% s283: People who have smoked cigarettes account for 85–90% of lung cancer cases, and 15% of smokers develop lung cancer.
share_of_cases(lung_cancer,smokers,between,85,90,percent).
risk_share(smokers,lung_cancer,15,percent).
% s284: Non-smokers' risk of developing lung cancer is also influenced by tobacco smoking; secondhand smoke (that is, being around tobacco smoke) in
increases_risk(secondhand_smoke,lung_cancer,30,percent).
defined_as(secondhand_smoke,being_around_tobacco_smoke).
correlated_with(lung_cancer_risk,exposure_duration).
influenced_by(nonsmoker_lung_cancer,tobacco_smoking).
% s285: As the global incidence of lung cancer decreases in parallel with declining smoking rates in developed countries, the incidence of lung canc
trend(lung_cancer_incidence,decrease,globally).
parallel_with(lung_cancer_incidence,smoking_rate_decline).
applies_in(smoking_rate_decline,developed_countries).
trend(lung_cancer_never_smokers,stable_or_increasing,globally).
% s286: Lung cancer was uncommon before the advent of cigarette smoking.
uncommon(lung_cancer,before_cigarette_smoking).
% s287: Surgeon Alton Ochsner recalled that as a Washington University medical student in 1919, his entire medical school class was summoned to witn
occupation(alton_ochsner,surgeon).
student_at(alton_ochsner,washington_university,1919).
autopsy_of(man,lung_cancer).
recalled_by(alton_ochsner,class_summoned_autopsy).
told(medical_class,may_not_see_again).
{ see_again(medical_class,lung_cancer_cases) }.
% s288: In Isaac Adler's 1912 Primary Malignant Growths of the Lungs and Bronchi, Adler called lung cancer "among the rarest forms of disease"; Adle
called_rarest(isaac_adler,lung_cancer).
tabulated_cases(isaac_adler,lung_cancer,374).
concluded(isaac_adler,lung_cancer_incidence_increasing).
authored_in_year(adler_book,isaac_adler,1912).
has_title(adler_book,primary_malignant_growths).
% s289: By the 1920s, several theories had been put forward linking the increase in lung cancer to various chemical exposures that had increased inc
theory_linking(lung_cancer_increase,tobacco_smoke,by_year_1920).
theory_linking(lung_cancer_increase,asphalt_dust,by_year_1920).
theory_linking(lung_cancer_increase,industrial_air_pollution,by_year_1920).
theory_linking(lung_cancer_increase,world_war_1_gas,by_year_1920).
proportion(theory,linking_chemical_exposure,several).
theory_about(theory,lung_cancer_increase).
% s290: Over the decades following the 1920s, growing scientific evidence linked lung cancer to cigarette consumption.
linked(scientific_evidence,lung_cancer,cigarette_consumption).
trend(scientific_evidence,growing).
% s291: Through the 1940s and early 1950s, several case-control studies showed that those with lung cancer were more likely to have smoked cigarette
proportion(case_control_study,showed_smoking_link,several).
period(case_control_study,1940,1955).
showed(case_control_study,lung_cancer_patient,more_likely_smoked).
% s292: The case-control studies were followed by several prospective cohort studies in the 1950s – including the first report of the British Doctor
followed_by(case_control_study,prospective_cohort_study).
period(prospective_cohort_study,1950,1959).
first_report_year(british_doctors_study,1954).
proportion(prospective_cohort_study,showed_smoking_link,all).
showed(prospective_cohort_study,smokers,increased_risk).
degree(prospective_cohort_study,increased_risk,dramatically).
% s293: A 1953 study showing that tar from cigarette smoke could cause tumors in mice attracted attention in the popular press, with features in Lif
attracted_attention(tar_mouse_study,popular_press).
featured_in(tar_mouse_study,life_magazine).
featured_in(tar_mouse_study,time_magazine).
showed_in_year(tar_mouse_study,1953).
shows_causes(cigarette_tar,tumors,mice).
% s294: Facing public concern and falling stock prices, the CEOs of six of the largest American tobacco companies gathered in December 1953.
gathered_in(ceo_six_tobacco_companies,december_1953).
because(ceo_gathering,public_concern).
because(ceo_gathering,falling_stock_price).
% s295: The CEOs of six of the largest American tobacco companies enlisted the help of public relations firm Hill & Knowlton to craft a multi-pronge
enlisted(ceo_six_tobacco_companies,hill_and_knowlton).
aims_to(strategy,distract_from_evidence).
strategy_means(strategy,fund_tobacco_friendly_research).
strategy_means(strategy,declare_link_controversial).
strategy_means(strategy,demand_more_research).
% s296: At the same time, internal research at the major tobacco companies supported the link between tobacco and lung cancer, though these results 
supported(internal_tobacco_company_research,tobacco_lung_cancer_link).
kept_secret_from(internal_research_results,public).
% s297: As evidence linking tobacco use with lung cancer mounted, various health bodies announced official positions linking the two.
proportion(health_body,announced_position,various).
announced(health_body,official_position).
position_links(official_position,tobacco_use,lung_cancer).
% s298: In 1962, the United Kingdom's Royal College of Physicians officially concluded that cigarette smoking causes lung cancer, prompting the Unit
prompted(royal_college_conclusion,advisory_committee).
deliberated_in_secret(advisory_committee,9,sessions).
period(advisory_committee_deliberation,november_1962,december_1963).
concluded_in_year(royal_college_physicians,1962).
causes(cigarette_smoking,lung_cancer).
% s299: The United States Surgeon General's advisory committee's report, published in January 1964, firmly concluded that cigarette smoking "far out
published(advisory_committee_report,january_1964).
concluded(advisory_committee_report,smoking_outweighs_others).
degree(advisory_committee_report,conclusion,firmly).
% s300: The advisory committee's report received substantial coverage in the popular press, and is widely seen as a turning point for public recogni
received_coverage(advisory_committee_report,popular_press,substantial).
widely_seen_as(advisory_committee_report,turning_point_public_recognition).
% s301: The connection between lung cancer and radon gas was first recognized among miners in Germany's Ore Mountains.
first_recognized_among(radon_lung_cancer_connection,miners_in_ore_mountains).
% s302: As early as 1500, miners in Germany's Ore Mountains were noted to develop a deadly disease called "mountain sickness" ("Bergkrankheit"), ide
deadly(mountain_sickness).
identified_as(mountain_sickness,lung_cancer).
identified_by(mountain_sickness,late_19th_century).
noted_in_year(ore_mountains_miners,1500).
develops(ore_mountains_miners,mountain_sickness).
% s303: By 1938, up to 80% of miners in affected regions died from lung cancer.
miners_death_share(lung_cancer,1938,at_most,80,percent).
% s304: In the 1950s radon and radon's breakdown products became established as causes of lung cancer in miners.
established_cause(radon,lung_cancer,miners,1950).
established_cause(radon_breakdown_product,lung_cancer,miners,1950).
% s305: Based largely on studies of miners, the International Agency for Research on Cancer classified radon as "carcinogenic to humans" in 1988.
classified(iarc,radon,carcinogenic_to_humans,1988).
based_on(iarc_classification,studies_of_miners,largely).
% s306: In 1956, a study revealed radon in Swedish residences.
revealed_in_year(radon_in_swedish_residences,1956).
% s307: Over the decades following the 1956 study that revealed radon in Swedish residences, high radon concentrations were found in residences acro
found(high_radon_concentration,residences_worldwide).
established_by_year(national_radon_program,1980).
purpose(national_radon_program,catalog_residential_radon).
purpose(national_radon_program,mitigate_residential_radon).
proportion(country,established_radon_program,many).
% s308: The first successful pneumonectomy for lung cancer was performed in 1933 by Evarts Graham at Barnes Hospital in St. Louis, Missouri.
performed(first_successful_pneumonectomy,evarts_graham,1933).
performed_at(first_successful_pneumonectomy,barnes_hospital).
located_in(barnes_hospital,st_louis).
% s309: Over the decades following the first successful pneumonectomy for lung cancer in 1933, surgical development focused on sparing as much healt
surgical_development_focus(sparing_healthy_lung_tissue).
surpassed_in_frequency(lobectomy,pneumonectomy,1960).
appeared_in_year(wedge_resection,1970).
% s310: The trend of surgical development focusing on sparing as much healthy lung tissue as possible continued with the development of video-assist
continued_trend(video_assisted_thoracoscopic_surgery,sparing_healthy_lung_tissue).
developed_in_year(video_assisted_thoracoscopic_surgery,1980).
widely_performed(video_assisted_thoracoscopic_surgery,lung_cancer_surgery).
% s311: While lung cancer is the deadliest type of cancer, lung cancer receives the third-most funding from the US National Cancer Institute (NCI, t
funding_rank(lung_cancer,nci,3).
ranked_behind(lung_cancer,brain_cancer).
ranked_behind(lung_cancer,breast_cancer).
largest_cancer_research_funder(nci).
% s312: Despite high levels of gross research funding, lung cancer funding per death lags behind many other cancers, with around $3,200 spent on lun
funding_per_death(lung_cancer,2022,3200,usd).
funding_per_death(brain_cancer,2022,22000,usd).
funding_per_death(breast_cancer,2022,14000,usd).
funding_per_death(cancer,2022,11000,usd).
gross_research_funding(lung_cancer,high).
lags_behind(lung_cancer,many_other_cancers,funding_per_death).
% s313: A similar trend holds for private nonprofit organizations.
similar_trend(private_nonprofit_organization,lung_cancer,funding_per_death).
% s314: Annual revenues of lung cancer-focused nonprofits rank fifth among cancer types, but lung cancer nonprofits have lower revenue than would be
revenue_rank(lung_cancer_nonprofit,cancer_type,5).
lower_than_expected(lung_cancer_nonprofit_revenue,lung_cancer_cases).
lower_than_expected(lung_cancer_nonprofit_revenue,lung_cancer_deaths).
lower_than_expected(lung_cancer_nonprofit_revenue,years_of_life_lost).
% s315: Despite the lower funding for lung cancer research, many investigational lung cancer treatments are undergoing clinical trials – with nearly
proportion(lung_cancer_treatment,in_clinical_trial,many).
active_clinical_trials(lung_cancer,2021,nearly,2250).
funding(lung_cancer_research,lower).
% s316: Of these nearly 2,250 active lung cancer clinical trials, a large plurality are testing radiotherapy regimens (26% of trials) and surgical t
trial_share(lung_cancer_trial,radiotherapy_regimen,26,percent).
trial_share(lung_cancer_trial,surgical_technique,22,percent).
largest_share(lung_cancer_trial,radiotherapy_regimen).
largest_share(lung_cancer_trial,surgical_technique).
% s317: Many other lung cancer clinical trials are testing targeted anticancer drugs, with targets including EGFR (17% of trials), microtubules (12%
proportion(lung_cancer_trial,testing_targeted_drug,many).
trial_share(lung_cancer_trial,egfr_target,17,percent).
trial_share(lung_cancer_trial,microtubule_target,12,percent).
trial_share(lung_cancer_trial,vegf_target,12,percent).
trial_share(lung_cancer_trial,immune_pathway_target,10,percent).
trial_share(lung_cancer_trial,mtor_target,1,percent).
trial_share(lung_cancer_trial,histone_deacetylase_target,below,1,percent).
