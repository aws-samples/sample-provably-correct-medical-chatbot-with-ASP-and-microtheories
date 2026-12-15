% s0: Diarrhea (American English), also spelled diarrhoea (British English), is the condition of having at least three loose, liquid, or watery bo
spelling(diarrhea,american_english).
spelling(diarrhea,british_english).
variant_spelling(diarrhea,diarrhoea).
defined_as(diarrhea,bowel_movements(at_least,3,daily)).
characteristic(diarrhea,bowel_movement,loose).
characteristic(diarrhea,bowel_movement,liquid).
characteristic(diarrhea,bowel_movement,watery).
% s1: Diarrhea often lasts for a few days and can result in dehydration due to fluid loss.
duration(diarrhea,few_days) :- not -duration(diarrhea,few_days).
{ causes(diarrhea,dehydration) }.
caused_by(dehydration,fluid_loss).
% s2: Signs of dehydration from diarrhea often begin with loss of the normal stretchiness of the skin and irritable behavior.
early_sign(dehydration,loss_of_skin_stretchiness) :- not -early_sign(dehydration,loss_of_skin_stretchiness).
early_sign(dehydration,irritable_behavior) :- not -early_sign(dehydration,irritable_behavior).
caused_by(dehydration,diarrhea).
% s3: Dehydration can progress to decreased urination, loss of skin color, a fast heart rate, and a decrease in responsiveness as the dehydration 
{ progresses_to(dehydration,decreased_urination) }.
{ progresses_to(dehydration,loss_of_skin_color) }.
{ progresses_to(dehydration,fast_heart_rate) }.
{ progresses_to(dehydration,decreased_responsiveness) }.
occurs_when(progression_of_dehydration,dehydration_severity,more_severe).
% s4: Loose but non-watery stools in babies who are exclusively breastfed, however, are normal.
normal(loose_nonwatery_stool,exclusively_breastfed_babies).
-symptom(diarrhea,loose_nonwatery_stool).
% s5: The most common cause of diarrhea is an infection of the intestines due to a virus, bacterium, or parasite—a condition also known as gastroe
most_common_cause(diarrhea,intestinal_infection).
caused_by(intestinal_infection,virus).
caused_by(intestinal_infection,bacterium).
caused_by(intestinal_infection,parasite).
also_known_as(intestinal_infection,gastroenteritis).
% s6: These intestinal infections due to a virus, bacterium, or parasite are often acquired from food or water that has been contaminated by feces
acquired_from(intestinal_infection,contaminated_food) :- not -acquired_from(intestinal_infection,contaminated_food).
acquired_from(intestinal_infection,contaminated_water) :- not -acquired_from(intestinal_infection,contaminated_water).
contaminated_by(food,feces).
contaminated_by(water,feces).
acquired_from(intestinal_infection,infected_person) :- not -acquired_from(intestinal_infection,infected_person).
% s7: The three types of diarrhea are: short duration watery diarrhea, short duration bloody diarrhea, and persistent diarrhea (lasting more than 
type_of(short_duration_watery_diarrhea,diarrhea).
type_of(short_duration_bloody_diarrhea,diarrhea).
type_of(persistent_diarrhea,diarrhea).
has_many(diarrhea,type,3).
duration(persistent_diarrhea,above,2,weeks).
{ is_a(persistent_diarrhea,watery_diarrhea) }.
{ is_a(persistent_diarrhea,bloody_diarrhea) }.
% s8: The short duration watery diarrhea may be due to cholera, although cholera is rare in the developed world.
{ caused_by(short_duration_watery_diarrhea,cholera) }.
rare(cholera,developed_world).
% s9: If blood is present in diarrhea, the diarrhea is also known as dysentery.
defined_as(dysentery,blood_in_diarrhea).
also_known_as(bloody_diarrhea,dysentery).
% s10: A number of non-infectious causes can result in diarrhea.
has_many(diarrhea,non_infectious_cause,many).
{ causes(non_infectious_cause,diarrhea) }.
% s11: Non-infectious causes of diarrhea include lactose intolerance, side effect of drug withdrawal, irritable bowel syndrome, non-celiac gluten s
non_infectious_cause(diarrhea,lactose_intolerance).
non_infectious_cause(diarrhea,drug_withdrawal_side_effect).
non_infectious_cause(diarrhea,irritable_bowel_syndrome).
non_infectious_cause(diarrhea,non_celiac_gluten_sensitivity).
non_infectious_cause(diarrhea,celiac_disease).
non_infectious_cause(diarrhea,inflammatory_bowel_disease).
is_a(ulcerative_colitis,inflammatory_bowel_disease).
non_infectious_cause(diarrhea,hyperthyroidism).
non_infectious_cause(diarrhea,bile_acid_diarrhea).
non_infectious_cause(diarrhea,medication).
has_many(medication,causing_diarrhea,many).
% s12: In most cases of diarrhea, stool cultures to confirm the exact cause are not required.
proportion(diarrhea_cases,stool_culture_not_required,most).
-required(stool_culture,diarrhea_cases).
used_to(stool_culture,confirm_exact_cause).
% s13: Diarrhea can be prevented by improved sanitation, clean drinking water, and hand washing with soap.
{ prevented_by(diarrhea,improved_sanitation) }.
{ prevented_by(diarrhea,clean_drinking_water) }.
{ prevented_by(diarrhea,hand_washing_with_soap) }.
% s14: Breastfeeding for at least six months and vaccination against rotavirus is also recommended to prevent diarrhea.
recommended_to_prevent(breastfeeding,diarrhea).
duration(breastfeeding,at_least,6,months).
recommended_to_prevent(rotavirus_vaccination,diarrhea).
% s15: Oral rehydration solution (ORS)—clean water with modest amounts of salts and sugar—is the treatment of choice for diarrhea.
treatment_of_choice(oral_rehydration_solution,diarrhea).
abbreviation(ors,oral_rehydration_solution).
composed_of(oral_rehydration_solution,clean_water).
composed_of(oral_rehydration_solution,salt).
composed_of(oral_rehydration_solution,sugar).
amount(salt,oral_rehydration_solution,modest).
amount(sugar,oral_rehydration_solution,modest).
% s16: Zinc tablets are also recommended for treating diarrhea.
recommended_for(zinc_tablet,diarrhea).
% s17: These treatments have been estimated to have saved 50 million children in the past 25 years.
saved_lives(treatment,children,50,million,25,years).
estimated(saved_lives(treatment,children)).
% s18: When people have diarrhea it is recommended that people with diarrhea continue to eat healthy food, and babies continue to be breastfed.
recommended_when(continue_eating_healthy_food,people,diarrhea).
recommended_when(continue_breastfeeding,babies,diarrhea).
% s19: If commercial ORS is not available, homemade solutions may be used.
{ used_when(homemade_solution,commercial_ors_unavailable) }.
% s20: In those with severe dehydration from diarrhea, intravenous fluids may be required.
{ required_when(intravenous_fluid,severe_dehydration_from_diarrhea) }.
% s21: Most cases of diarrhea, however, can be managed well with fluids by mouth.
proportion(diarrhea_cases,managed_with_oral_fluids,most).
manageable_with(diarrhea,oral_fluid).
% s22: Antibiotics, while rarely used, may be recommended in a few cases of diarrhea such as those who have bloody diarrhea and a high fever, those
rarely_used(antibiotic,diarrhea).
{ recommended_for(antibiotic,severe_diarrhea_after_travel) }.
proportion(diarrhea_cases,antibiotic_recommended,few).
{ recommended_for(antibiotic,bloody_diarrhea) }.
{ recommended_for(antibiotic,diarrhea_with_high_fever) }.
{ recommended_for(antibiotic,stool_bacteria) }.
{ recommended_for(antibiotic,stool_parasite) }.
% s23: Loperamide may help decrease the number of bowel movements in diarrhea but is not recommended in those with severe disease.
{ decreases(loperamide,bowel_movement_number) }.
-recommended_for(loperamide,severe_diarrhea).
% s24: About 1.7 to 5 billion cases of diarrhea occur per year.
cases_per_year(diarrhea,between,17,50,tenth_billion).
% s25: Diarrhea is most common in developing countries, where young children get diarrhea on average three times a year.
most_common_in(diarrhea,developing_countries).
episodes_per_year(young_children,diarrhea,3,average).
located_in(young_children,developing_countries).
% s26: Total deaths from diarrhea are estimated at 1.53 million in 2019—down from 2.9 million in 1990.
deaths(diarrhea,total,2019,153,hundredth_million).
deaths(diarrhea,total,1990,29,tenth_million).
lower_than(deaths_2019,deaths_1990).
estimated(deaths_2019).
% s27: In 2012, diarrhea was the second most common cause of deaths in children younger than five (0.76 million or 11%).
second_most_common_cause_of_death(diarrhea,children,age(below,5,years),2012).
deaths(diarrhea,children,2012,76,hundredth_million).
share_of_deaths(diarrhea,children,2012,11,percent).
% s28: Frequent episodes of diarrhea are also a common cause of malnutrition and the most common cause of malnutrition in those younger than five y
common_cause(diarrhea,malnutrition).
most_common_cause(diarrhea,malnutrition,age(below,5,years)).
% s29: Other long term problems that can result from frequent episodes of diarrhea include stunted growth and poor intellectual development.
{ causes(frequent_diarrhea,stunted_growth) }.
{ causes(frequent_diarrhea,poor_intellectual_development) }.
long_term_problem(stunted_growth).
long_term_problem(poor_intellectual_development).
% s30: The word diarrhea is from the Ancient Greek διάρροια from διά dia "through" and ῥέω rheo "flow".
etymology(diarrhea,ancient_greek,diarroia).
derived_from(diarroia,dia).
derived_from(diarroia,rheo).
meaning(dia,through).
meaning(rheo,flow).
% s32: Canadian English uses both spellings, diarrhea and diarrhoea.
spelling(diarrhea,canadian_english).
% s33: Slang terms for diarrhea include "the runs", "the squirts" (or "squits" in Britain), "Hershey squirts", "Montezuma's Revenge", and "the trot
slang_term(diarrhea,the_runs).
slang_term(diarrhea,the_squirts).
slang_term_in(squits,britain).
variant_of(squits,the_squirts).
slang_term(diarrhea,hershey_squirts).
slang_term(diarrhea,montezumas_revenge).
slang_term(diarrhea,the_trots).
% s34: Diarrhea is defined by the World Health Organization as having three or more loose or liquid stools per day, or as having more stools than i
defined_by(diarrhea,who,stools(at_least,3,daily)).
characteristic(diarrhea,stool,loose).
characteristic(diarrhea,stool,liquid).
defined_by(diarrhea,who,more_stools_than_normal).
comparison_basis(diarrhea,more_stools_than_normal,same_person).
% s35: Acute diarrhea is defined as an abnormally frequent discharge of semisolid or fluid fecal matter from the bowel, lasting less than 14 days, 
defined_by(acute_diarrhea,world_gastroenterology_organization,abnormally_frequent_discharge).
characteristic(acute_diarrhea,discharge,semisolid).
characteristic(acute_diarrhea,discharge,fluid).
duration(acute_diarrhea,below,14,days).
% s36: Acute diarrhea that is watery may be known as AWD (Acute Watery Diarrhoea).
{ known_as(watery_acute_diarrhea,awd) }.
is_a(watery_acute_diarrhea,acute_diarrhea).
% s37: Secretory diarrhea means that there is an increase in the active secretion, or there is an inhibition of absorption.
mechanism(secretory_diarrhea,increased_active_secretion).
mechanism(secretory_diarrhea,inhibited_absorption).
% s38: In secretory diarrhea, there is little to no structural damage.
structural_damage(secretory_diarrhea,little).
% s39: The most common cause of this type of diarrhea is a cholera toxin that stimulates the secretion of anions, especially chloride ions (Cl–).
most_common_cause(secretory_diarrhea,cholera_toxin).
stimulates(cholera_toxin,anion_secretion).
especially_stimulates(cholera_toxin,chloride_secretion).
% s40: Therefore, to maintain a charge balance in the gastrointestinal tract, sodium (Na+) is carried with the anions, along with water.
carried_with(sodium,anion).
carried_with(water,anion).
occurs_to(sodium_carriage,maintain_charge_balance).
% s41: In this type of diarrhea intestinal fluid secretion is isotonic with plasma even during fasting.
isotonic_with(intestinal_fluid_secretion,plasma,secretory_diarrhea).
occurs_during(intestinal_fluid_secretion,fasting).
% s42: Intestinal fluid secretion in secretory diarrhea continues even when there is no oral food intake.
continues_without(intestinal_fluid_secretion,oral_food_intake,secretory_diarrhea).
% s43: Osmotic diarrhea occurs when too much water is drawn into the bowels.
drawn_into(water,bowel,excessive).
occurs(osmotic_diarrhea) :- drawn_into(water,bowel,excessive).
% s44: If a person drinks solutions with excessive sugar or excessive salt, these solutions can draw water from the body into the bowel and cause o
causes(excessive_sugar_solution,osmotic_diarrhea).
causes(excessive_salt_solution,osmotic_diarrhea).
draws_water(excessive_sugar_solution,body,bowel).
draws_water(excessive_salt_solution,body,bowel).
% s45: Osmotic diarrhea can also result from maldigestion (e.g., pancreatic disease or coeliac disease) in which the nutrients are left in the lume
{ caused_by(osmotic_diarrhea,maldigestion) }.
example_of(pancreatic_disease,maldigestion).
example_of(celiac_disease,maldigestion).
leaves_in_lumen(maldigestion,nutrient).
pulls_in(nutrient,water).
% s46: Osmotic diarrhea can also be caused by osmotic laxatives (which work to alleviate constipation by drawing water into the bowels).
{ caused_by(osmotic_diarrhea,osmotic_laxative) }.
used_to(osmotic_laxative,alleviate_constipation).
works_by(osmotic_laxative,drawing_water_into_bowel).
% s47: In healthy individuals, too much magnesium, vitamin C or undigested lactose can produce osmotic diarrhea and distention of the bowel.
{ causes(excess_magnesium,osmotic_diarrhea) }.
{ causes(excess_vitamin_c,osmotic_diarrhea) }.
{ causes(undigested_lactose,osmotic_diarrhea) }.
{ causes(excess_magnesium,bowel_distention) }.
{ causes(excess_vitamin_c,bowel_distention) }.
{ causes(undigested_lactose,bowel_distention) }.
applies_to(healthy_individuals).
% s48: A person who has lactose intolerance can have difficulty absorbing lactose after an extraordinarily high intake of dairy products.
{ difficulty_absorbing(lactose_intolerance_patient,lactose) }.
occurs_after(difficulty_absorbing_lactose,dairy_intake,extraordinarily_high).
% s49: In persons who have fructose malabsorption, excess fructose intake can also cause diarrhea.
{ causes(excess_fructose_intake,diarrhea) }.
applies_to_group(fructose_malabsorption_patient).
% s50: High-fructose foods that also have a high glucose content are more absorbable and less likely to cause diarrhea.
absorbability(high_fructose_food,more_absorbable).
content(high_fructose_food,glucose,high).
likelihood_of_diarrhea(high_fructose_food,less_likely).
% s51: Sugar alcohols such as sorbitol (often found in sugar-free foods) are difficult for the body to absorb and, in large amounts, may lead to os
is_a(sorbitol,sugar_alcohol).
found_in(sorbitol,sugar_free_food) :- not -found_in(sorbitol,sugar_free_food).
absorption(sugar_alcohol,body,difficult).
{ causes(large_amount_sugar_alcohol,osmotic_diarrhea) }.
% s52: In most of these cases, osmotic diarrhea stops when the offending agent (e.g., milk or sorbitol) is stopped.
proportion(osmotic_diarrhea_cases,stops_when_agent_stopped,most).
example_of(milk,offending_agent).
example_of(sorbitol,offending_agent).
% s53: Exudative diarrhea occurs with the presence of blood and pus in the stool.
occurs_with(exudative_diarrhea,blood_in_stool).
occurs_with(exudative_diarrhea,pus_in_stool).
% s54: Exudative diarrhea occurs with inflammatory bowel diseases, such as Crohn's disease or ulcerative colitis, and other severe infections such 
occurs_with(exudative_diarrhea,inflammatory_bowel_disease).
example_of(crohns_disease,inflammatory_bowel_disease).
example_of(ulcerative_colitis,inflammatory_bowel_disease).
occurs_with(exudative_diarrhea,severe_infection).
example_of(e_coli_infection,severe_infection).
example_of(food_poisoning,severe_infection).
% s55: Inflammatory diarrhea occurs when there is damage to the mucosal lining or brush border, which leads to a passive loss of protein-rich fluid
occurs_when(inflammatory_diarrhea,mucosal_lining_damage).
occurs_when(inflammatory_diarrhea,brush_border_damage).
leads_to(mucosal_lining_damage,decreased_fluid_absorption).
leads_to(brush_border_damage,decreased_fluid_absorption).
leads_to(mucosal_lining_damage,passive_loss,protein_rich_fluid).
leads_to(brush_border_damage,passive_loss,protein_rich_fluid).
% s56: Features of all three of the other types of diarrhea can be found in this type of diarrhea.
has_features_of(inflammatory_diarrhea,secretory_diarrhea).
has_features_of(inflammatory_diarrhea,osmotic_diarrhea).
has_features_of(inflammatory_diarrhea,exudative_diarrhea).
% s57: Inflammatory diarrhea can be caused by bacterial infections, viral infections, parasitic infections, or autoimmune problems such as inflamma
{ caused_by(inflammatory_diarrhea,bacterial_infection) }.
{ caused_by(inflammatory_diarrhea,viral_infection) }.
{ caused_by(inflammatory_diarrhea,parasitic_infection) }.
{ caused_by(inflammatory_diarrhea,autoimmune_problem) }.
example_of(inflammatory_bowel_disease,autoimmune_problem).
% s58: Inflammatory diarrhea can also be caused by tuberculosis, colon cancer, and enteritis.
{ caused_by(inflammatory_diarrhea,tuberculosis) }.
{ caused_by(inflammatory_diarrhea,colon_cancer) }.
{ caused_by(inflammatory_diarrhea,enteritis) }.
% s59: If there is blood visible in the stools, inflammatory diarrhea is also known as dysentery.
occurs_when(dysentery,visible_blood_in_stool).
also_known_as(inflammatory_diarrhea,dysentery).
also_known_as(inflammatory_diarrhea,dysentery) :- visible_blood_in_stool.
% s60: The blood in the stools is a trace of an invasion of bowel tissue.
sign_of(blood_in_stool,bowel_tissue_invasion).
% s61: Dysentery is a symptom of, among others, Shigella, Entamoeba histolytica, and Salmonella.
symptom_of(dysentery,shigella).
symptom_of(dysentery,entamoeba_histolytica).
symptom_of(dysentery,salmonella).
% s62: Diarrheal disease may have a negative impact on multiple aspects of development.
{ negative_impact(diarrheal_disease,development) }.
has_many(development,aspect,many).
% s63: The Disease Control Priorities Project notes that "early childhood malnutrition resulting from any cause reduces physical fitness and work p
cause_of(any_cause,childhood_malnutrition).
primary_cause(diarrhea,childhood_malnutrition).
notes(disease_control_priorities_project,reduces(early_childhood_malnutrition,physical_fitness,adults)).
notes(disease_control_priorities_project,reduces(early_childhood_malnutrition,work_productivity,adults)).
notes(disease_control_priorities_project,early_childhood_malnutrition,reduces,physical_fitness,adults).
notes(disease_control_priorities_project,early_childhood_malnutrition,reduces,work_productivity,adults).
% s64: Further, evidence suggests that diarrheal disease has significant impacts on mental development and health; it has been shown that, even whe
evidence_suggests(diarrhea,impact_on_mental_development).
evidence_suggests(diarrhea,impact_on_health).
impact(diarrhea,mental_development,significant).
impact(diarrhea,health,significant).
shown(children_with_severe_diarrhea,lower_intelligence_test_scores).
test_score(children_with_severe_diarrhea,intelligence,significantly_lower).
controlled_for(test_score_finding,helminth_infection).
controlled_for(test_score_finding,early_breastfeeding).
% s65: Diarrhea can cause electrolyte imbalances, kidney impairment, dehydration, and defective immune system responses.
{ causes(diarrhea,electrolyte_imbalance) }.
{ causes(diarrhea,kidney_impairment) }.
{ causes(diarrhea,defective_immune_response) }.
% s66: When oral drugs are administered, the efficiency of the drug is to produce a therapeutic effect and the lack of this therapeutic effect may 
purpose(oral_drug,therapeutic_effect).
{ due_to(therapeutic_effect_lack,rapid_transit,digestive_system) }.
limits(rapid_transit,absorption_time,medication).
transit_through(medication,digestive_system,rapid).
% s67: Clinicians try to treat the diarrheas by reducing the dosage of medication, changing the dosing schedule, discontinuation of the drug, and r
treats_by(clinician,diarrhea,dosage_reduction).
treats_by(clinician,diarrhea,dosing_schedule_change).
treats_by(clinician,diarrhea,drug_discontinuation).
treats_by(clinician,diarrhea,rehydration).
% s68: The interventions to control the diarrhea are not often effective.
-often(effective(diarrhea_control_intervention)).
% s69: Diarrhea can have a profound effect on the quality of life because fecal incontinence is one of the leading factors for placing older adults
{ effect_on(diarrhea,quality_of_life,profound) }.
because(effect_on(diarrhea,quality_of_life,profound),fecal_incontinence_placement_factor).
is_a(nursing_home,long_term_care_facility).
leading_factor(fecal_incontinence,long_term_care,older_adults).
% s70: In the latter stages of human digestion, ingested materials are inundated with water and digestive fluids such as gastric acid, bile, and di
occurs_in(ingested_material_inundation,latter_stages_of_digestion).
inundated_with(ingested_material,water).
inundated_with(ingested_material,digestive_fluid).
example_of(gastric_acid,digestive_fluid).
example_of(bile,digestive_fluid).
example_of(digestive_enzyme,digestive_fluid).
used_to(digestive_fluid,break_down_ingested_material).
breaks_down_into(ingested_material,nutrient_component).
absorbed_into(nutrient_component,bloodstream).
absorbed_via(nutrient_component,intestinal_tract,small_intestine).
% s71: Prior to defecation, the large intestine reabsorbs the water and other digestive solvents in the waste product in order to maintain proper h
reabsorbs(large_intestine,water,waste_product).
reabsorbs(large_intestine,digestive_solvent,waste_product).
occurs_before(reabsorption,defecation).
used_to(reabsorption,maintain_hydration).
used_to(reabsorption,maintain_equilibrium).
% s72: Diarrhea occurs when the large intestine is prevented, for any number of reasons, from sufficiently absorbing the water or other digestive f
absorbs_insufficiently(large_intestine,water).
absorbs_insufficiently(large_intestine,digestive_fluid).
prevented_for(large_intestine,any_reason).
results_in(diarrhea,liquid_bowel_movement).
alias(liquid_bowel_movement,loose_bowel_movement).
prevented_from_absorbing(large_intestine,fecal_matter).
occurs_when(diarrhea,prevented_from_absorbing).
% s73: Acute diarrhea is most commonly due to viral gastroenteritis with rotavirus, which accounts for 40% of cases in children under five.
cause(viral_gastroenteritis,acute_diarrhea) :- not -cause(viral_gastroenteritis,acute_diarrhea).
involves(viral_gastroenteritis,rotavirus).
accounts_for(rotavirus,acute_diarrhea,40,percent,children,age(below,5,years)).
% s74: In travelers, however, bacterial infections predominate.
predominates(bacterial_infection,diarrhea,travelers).
% s75: Various toxins such as mushroom poisoning and drugs can also cause acute diarrhea.
{ causes(toxin,acute_diarrhea) }.
example_of(mushroom_poisoning,toxin).
{ causes(drug,acute_diarrhea) }.
% s76: Chronic diarrhea can be part of the presentations of a number of chronic medical conditions affecting the intestine.
{ part_of_presentation(chronic_diarrhea,chronic_intestinal_condition) }.
% s77: Common causes of chronic diarrhea include ulcerative colitis, Crohn's disease, microscopic colitis, celiac disease, irritable bowel syndrome
common(causes(ulcerative_colitis,chronic_diarrhea)).
common(causes(crohns_disease,chronic_diarrhea)).
common(causes(microscopic_colitis,chronic_diarrhea)).
common(causes(celiac_disease,chronic_diarrhea)).
common(causes(irritable_bowel_syndrome,chronic_diarrhea)).
common(causes(bile_acid_malabsorption,chronic_diarrhea)).
% s78: There are many causes of infectious diarrhea, which include viruses, bacteria and parasites.
has_many(infectious_diarrhea,cause,many).
causes(virus,infectious_diarrhea).
causes(bacteria,infectious_diarrhea).
causes(parasite,infectious_diarrhea).
% s79: Infectious diarrhea is frequently referred to as gastroenteritis.
frequently_called(infectious_diarrhea,gastroenteritis).
% s80: Norovirus is the most common cause of viral diarrhea in adults, but rotavirus is the most common cause of viral diarrhea in children under f
most_common_cause(norovirus,viral_diarrhea,adults).
most_common_cause(rotavirus,viral_diarrhea,children,age(below,5,years)).
% s81: Adenovirus types 40 and 41, and astroviruses cause a significant number of viral diarrhea infections.
causes(adenovirus_type_40,viral_diarrhea).
causes(adenovirus_type_41,viral_diarrhea).
causes(astrovirus,viral_diarrhea).
proportion(viral_diarrhea_infection,adenovirus,significant).
proportion(viral_diarrhea_infection,astrovirus,significant).
% s82: Shiga-toxin producing Escherichia coli, such as E. coli o157:h7, are the most common cause of infectious bloody diarrhea in the United State
most_common_cause(shiga_toxin_e_coli,infectious_bloody_diarrhea,united_states).
example_of(escherichia_coli_o157_h7,shiga_toxin_e_coli).
% s83: Campylobacter spp. are a common cause of bacterial diarrhea, but infections by Salmonella spp., Shigella spp. and some strains of Escherichi
common(causes(campylobacter,bacterial_diarrhea)).
frequent(causes(salmonella,bacterial_diarrhea)).
frequent(causes(shigella,bacterial_diarrhea)).
frequent(causes(escherichia_coli_strain,bacterial_diarrhea)).
% s84: In the elderly, particularly those who have been treated with antibiotics for unrelated infections, a toxin produced by Clostridioides diffi
often(causes(clostridioides_difficile_toxin,severe_diarrhea)).
applies_to(clostridioides_difficile_toxin,older_adults).
particularly(applies_to(clostridioides_difficile_toxin,antibiotic_treated_elderly)).
treated_for(antibiotic_treated_elderly,unrelated_infection).
% s85: Parasites, particularly protozoa e.g., Cryptosporidium spp., Giardia spp., Entamoeba histolytica, Blastocystis spp., Cyclospora cayetanensis
frequent(causes(parasite,chronic_infection_diarrhea)).
example_of(protozoa,parasite).
example_of(cryptosporidium,protozoa).
example_of(giardia,protozoa).
example_of(entamoeba_histolytica,protozoa).
example_of(blastocystis,protozoa).
example_of(cyclospora_cayetanensis,protozoa).
% s86: The broad-spectrum antiparasitic agent nitazoxanide has shown efficacy against many diarrhea-causing parasites.
is_a(nitazoxanide,broad_spectrum_antiparasitic).
efficacy(nitazoxanide,diarrhea_causing_parasite,many).
% s87: Other infectious agents, such as parasites or bacterial toxins, may exacerbate diarrhea symptoms.
{ exacerbates(parasite,diarrhea_symptom) }.
{ exacerbates(bacterial_toxin,diarrhea_symptom) }.
% s88: In sanitary living conditions where there is ample food and a supply of clean water, an otherwise healthy person usually recovers from viral
recovers_in(healthy_person,viral_diarrhea,few,days) :- not -recovers_in(healthy_person,viral_diarrhea,few,days).
condition(sanitary_living,ample_food).
condition(sanitary_living,clean_water_supply).
% s89: However, for ill or malnourished individuals, diarrhea can lead to severe dehydration and can become life-threatening.
{ leads_to(diarrhea,severe_dehydration,ill_individual) }.
{ leads_to(diarrhea,severe_dehydration,malnourished_individual) }.
{ life_threatening(diarrhea,ill_individual) }.
{ life_threatening(diarrhea,malnourished_individual) }.
% s90: Open defecation is a leading cause of infectious diarrhea leading to death.
leading_cause(open_defecation,infectious_diarrhea_death).
% s91: Poverty is a good indicator of the rate of infectious diarrhea in a population.
indicator(poverty,infectious_diarrhea_rate,good).
% s92: The association between poverty and the rate of infectious diarrhea does not stem from poverty itself, but rather from the conditions under 
-stems_from(poverty_diarrhea_association,poverty_itself).
stems_from(poverty_diarrhea_association,living_conditions_of_poor).
% s93: The absence of certain resources compromises the ability of the poor to defend themselves against infectious diarrhea.
compromises(resource_absence,defense_against_infectious_diarrhea,poor).
% s94: Poverty is associated with poor housing, crowding, dirt floors, lack of access to clean water or to sanitary disposal of fecal waste (sanita
associated_with(poverty,poor_housing).
associated_with(poverty,crowding).
associated_with(poverty,dirt_floor).
associated_with(poverty,lack_of_clean_water).
associated_with(poverty,lack_of_sanitation).
associated_with(poverty,cohabitation_with_domestic_animals).
{ carries(domestic_animal,human_pathogen) }.
increases_frequency(poor_housing,diarrhea).
increases_frequency(crowding,diarrhea).
increases_frequency(dirt_floor,diarrhea).
increases_frequency(lack_of_clean_water,diarrhea).
increases_frequency(lack_of_sanitation,diarrhea).
increases_frequency(cohabitation_with_domestic_animals,diarrhea).
associated_with(poverty,lack_of_refrigeration).
increases_frequency(lack_of_refrigeration,diarrhea).
% s95: Poverty also restricts the ability to provide age-appropriate, nutritionally balanced diets or to modify diets when diarrhea develops so as 
restricts(poverty,age_appropriate_balanced_diet).
restricts(poverty,diet_modification_during_diarrhea).
used_to(diet_modification,mitigate_nutrient_loss).
used_to(diet_modification,repair_nutrient_loss).
% s96: The impact of poverty on the ability to defend against infectious diarrhea is exacerbated by the lack of adequate, available, and affordable
exacerbates(lack_of_medical_care,poverty_defense_impairment).
attribute(medical_care,inadequate).
attribute(medical_care,unavailable).
attribute(medical_care,unaffordable).
% s97: One of the most common causes of infectious diarrhea is a lack of clean water.
common_cause(lack_of_clean_water,infectious_diarrhea).
% s98: Often, improper fecal disposal leads to contamination of groundwater.
often(leads_to(improper_fecal_disposal,groundwater_contamination)).
% s99: Contamination of groundwater can lead to widespread infection among a population, especially in the absence of water filtration or purificat
{ leads_to(groundwater_contamination,infection,population) }.
widespread(infection).
especially_when(groundwater_contamination_infection,no_water_filtration).
especially_when(groundwater_contamination_infection,no_water_purification).
% s100: Human feces contains a variety of potentially harmful human pathogens.
contains(human_feces,human_pathogen).
potentially_harmful(human_pathogen).
has_many(human_feces,human_pathogen,many).
% s101: Proper nutrition is important for health and functioning, including the prevention of infectious diarrhea.
important_for(proper_nutrition,health).
important_for(proper_nutrition,functioning).
important_for(proper_nutrition,prevention_of_infectious_diarrhea).
% s102: Proper nutrition is especially important to young children who do not have a fully developed immune system.
especially_important_for(proper_nutrition,young_children).
-developed(immune_system,fully,young_children).
% s103: Zinc deficiency, a condition often found in children in developing countries, can have a significant impact on the development and proper fu
often_found_in(zinc_deficiency,children,developing_countries).
{ impact(zinc_deficiency,immune_system_development,significant) }.
{ impact(zinc_deficiency,immune_system_function,significant) }.
{ impact(zinc_deficiency,immune_system,mild_cases) }.
% s104: Indeed, the relationship between zinc deficiency and reduced immune functioning corresponds with an increased severity of infectious diarrhe
corresponds_with(zinc_deficiency_reduced_immunity,infectious_diarrhea_severity,increased).
% s105: Children who have lowered levels of zinc have a greater number of instances of diarrhea, severe diarrhea, and diarrhea associated with fever
frequency(diarrhea,children_low_zinc,greater).
frequency(severe_diarrhea,children_low_zinc,greater).
frequency(diarrhea_with_fever,children_low_zinc,greater).
% s106: Similarly, vitamin A deficiency can cause an increase in the severity of diarrheal episodes.
{ causes(vitamin_a_deficiency,diarrhea_severity_increase) }.
% s107: However, there is some discrepancy when it comes to the impact of vitamin A deficiency on the rate of diarrheal disease.
discrepancy(vitamin_a_deficiency,diarrheal_disease_rate).
% s108: While some argue that a relationship does not exist between the rate of diarrheal disease and vitamin A status, others suggest an increase i
-related(diarrheal_disease_rate,vitamin_a_status).
proportion(researchers,no_relationship,some).
proportion(researchers,increased_rate,some).
suggests(researchers,increased_rate,vitamin_a_deficiency).
% s109: Given that estimates suggest 127 million preschool children worldwide are vitamin A deficient, the population of vitamin A deficient prescho
estimate(preschool_children,127,million,worldwide).
deficient(preschool_children,vitamin_a).
{ increased_risk(preschool_children,diarrhea) } :- deficient(preschool_children,vitamin_a).
% s110: Malabsorption is the inability to absorb food fully, mostly from disorders in the small bowel, but also due to maldigestion from diseases of
is_a(malabsorption,inability_to_absorb_food).
cause(small_bowel_disorder,malabsorption) :- not -cause(small_bowel_disorder,malabsorption).
{ cause(pancreatic_disease_maldigestion,malabsorption) }.
% s112: The two overlapping types of malabsorption here are of unknown origin:
overlapping(malabsorption_types,two).
origin(malabsorption_types,unknown).
% s113: Another possible cause of diarrhea is irritable bowel syndrome (IBS), which usually presents with abdominal discomfort relieved by defecatio
{ causes(irritable_bowel_syndrome,diarrhea) }.
presents_with(irritable_bowel_syndrome,unusual_stool) :- not -presents_with(irritable_bowel_syndrome,unusual_stool).
example_of(diarrhea,unusual_stool).
example_of(constipation,unusual_stool).
duration(unusual_stool,at_least,3,days_per_week).
duration(unusual_stool,previous,3,months).
presents_with(irritable_bowel_syndrome,abdominal_discomfort) :- not -presents_with(irritable_bowel_syndrome,abdominal_discomfort).
relieved_by(abdominal_discomfort,defecation).
% s114: Symptoms of diarrhea-predominant IBS can be managed through a combination of dietary changes, soluble fiber supplements and medications such
{ managed_by(diarrhea_predominant_ibs_symptoms,dietary_change) }.
{ managed_by(diarrhea_predominant_ibs_symptoms,soluble_fiber_supplement) }.
{ managed_by(diarrhea_predominant_ibs_symptoms,loperamide) }.
{ managed_by(diarrhea_predominant_ibs_symptoms,codeine) }.
% s115: About 30% of patients with diarrhea-predominant IBS have bile acid malabsorption diagnosed with an abnormal SeHCAT test.
ratio_percent(diarrhea_predominant_ibs_patient,bile_acid_malabsorption,30,about).
diagnosed_by(bile_acid_malabsorption,abnormal_sehcat_test).
% s117: Over 700 medications, such as penicillin, are known to cause diarrhea.
known_to_cause(medication,diarrhea,above,700).
example_of(penicillin,medication).
% s118: The classes of medications that are known to cause diarrhea are laxatives, antacids, heartburn medications, antibiotics, anti-neoplastic dru
known_to_cause(laxative,diarrhea).
known_to_cause(antacid,diarrhea).
known_to_cause(heartburn_medication,diarrhea).
known_to_cause(antibiotic,diarrhea).
known_to_cause(anti_neoplastic_drug,diarrhea).
known_to_cause(anti_inflammatory,diarrhea).
known_to_cause(dietary_supplement,diarrhea).
has_many(dietary_supplement,diarrhea_causing_product,many).
% s119: According to two researchers, Nesse and Williams, diarrhea may function as an evolved expulsion defense mechanism.
stated_by(diarrhea_expulsion_defense,nesse).
stated_by(diarrhea_expulsion_defense,williams).
{ function_as(diarrhea,evolved_expulsion_defense_mechanism) }.
% s120: As a result, if diarrhea is stopped, there might be a delay in recovery.
{ delays(stopped_diarrhea,recovery) }.
% s121: Nesse and Williams cite in support of the argument that diarrhea may function as an evolved expulsion defense mechanism research published i
cites(nesse_williams,research_1973).
identified_in_year(research_1973,1973).
finding(research_1973,shigella_treated_with_lomotil,feverish_twice_as_long).
is_a(lomotil,anti_diarrhea_drug).
alias(lomotil,co_phenotrope).
% s122: The researchers, Nesse and Williams, indeed themselves observed that:
observed(nesse_williams,lomotil_contraindication_in_shigellosis).
observed(nesse_williams,diarrhea_defense_mechanism).
% s123: "Lomotil may be contraindicated in shigellosis.
{ contraindicated(lomotil,shigellosis) }.
% s124: Diarrhea may represent a defense mechanism".
{ represents(diarrhea,defense_mechanism) }.
% s125: The following types of diarrhea may indicate further investigation is needed:
{ indicates(diarrhea_type,further_investigation) }.
% s126: A severity score is used to aid diagnosis of diarrhea in children.
used_to(severity_score,aid_diagnosis,diarrhea,children).
% s127: When diarrhea lasts for more than four weeks a number of further tests may be recommended including:
{ recommended(further_tests,diarrhea_duration(above,4,weeks)) }.
% s128: A 2019 guideline recommended that testing for ova and parasites was only needed in people who are at high risk though the guideline recommen
recommends(guideline_2019,testing(ova_and_parasites),only_in,high_risk_people).
published_in_year(guideline_2019,2019).
recommends(guideline_2019,routine_testing,giardia).
% s129: Erythrocyte sedimentation rate (ESR) and C-reactive protein (CRP) were not recommended.
-recommended(erythrocyte_sedimentation_rate,diarrhea_workup).
-recommended(c_reactive_protein,diarrhea_workup).
% s130: Numerous studies have shown that improvements in drinking water and sanitation (WASH) lead to decreased risks of diarrhoea.
shown_by(numerous_studies,decreases_risk(water_sanitation_hygiene,diarrhea)).
decreases_risk(water_sanitation_hygiene,diarrhea).
abbreviation(wash,water_sanitation_hygiene).
has_many(water_sanitation_hygiene,study,many).
% s131: Such improvements in drinking water and sanitation (WASH) might include for example use of water filters, provision of high-quality piped wa
{ includes(water_sanitation_hygiene,water_filter_use) }.
{ includes(water_sanitation_hygiene,high_quality_piped_water) }.
{ includes(water_sanitation_hygiene,sewer_connection) }.
% s132: In institutions, communities, and households, interventions that promote hand washing with soap lead to significant reductions in the incide
intervention(hand_washing_promotion).
uses(hand_washing_promotion,soap).
reduces_incidence(hand_washing_promotion,diarrhea,significant).
applies_in(hand_washing_promotion,institution).
applies_in(hand_washing_promotion,community).
applies_in(hand_washing_promotion,household).
% s133: The same applies to preventing open defecation at a community-wide level and providing access to improved sanitation, which also lead to sig
reduces_incidence(open_defecation_prevention,diarrhea,significant).
applies_in(open_defecation_prevention,community_wide).
reduces_incidence(improved_sanitation_access,diarrhea,significant).
% s134: Providing access to improved sanitation includes use of toilets and implementation of the entire sanitation chain connected to the toilets (
includes(improved_sanitation_access,toilet_use).
includes(improved_sanitation_access,sanitation_chain).
includes(sanitation_chain,excreta_collection).
includes(sanitation_chain,excreta_transport).
includes(sanitation_chain,excreta_disposal).
includes(sanitation_chain,excreta_reuse).
connected_to(sanitation_chain,toilet).
% s135: There is limited evidence that safe disposal of child or adult feces can prevent diarrheal disease.
evidence_level(safe_feces_disposal,prevents_diarrhea,limited).
applies_to(safe_feces_disposal,child_feces).
applies_to(safe_feces_disposal,adult_feces).
% s136: Basic sanitation techniques can have a profound effect on the transmission of diarrheal disease.
{ effect_on(basic_sanitation,diarrhea_transmission,profound) }.
% s137: The implementation of hand washing using soap and water, for example, has been experimentally shown to reduce the incidence of diarrheal dis
uses(hand_washing,soap).
uses(hand_washing,water).
shown_experimentally(hand_washing,reduces_incidence,diarrhea).
reduces_incidence(hand_washing,diarrhea,between,30,48,percent).
% s138: Hand washing in developing countries, however, is compromised by poverty as acknowledged by the Centers for Disease Control and Prevention (
compromised_by(hand_washing,poverty,developing_countries).
acknowledged_by(cdc,compromised_by(hand_washing,poverty)).
% s139: "Handwashing is integral to disease prevention in all parts of the world; however, access to soap and water is limited in a number of less d
integral_to(hand_washing,disease_prevention,all_world).
limited_access(soap_and_water,less_developed_countries).
limited_access(less_developed_countries,soap,water).
proportion(less_developed_countries,limited_access_soap_water,many).
% s140: This lack of access to soap and water is one of many challenges to proper hygiene in less developed countries."
lack_of_access(soap_and_water,less_developed_countries).
is_a(lack_of_access,challenge_to_hygiene).
subject_of(lack_of_access,soap_and_water).
has_many(hygiene_in_ldc,challenge,many).
applies_in(hygiene_in_ldc,less_developed_countries).
% s141: Solutions to this barrier of limited access to soap and water require the implementation of educational programs that encourage sanitary beh
requires(solution_to_limited_access,educational_program).
encourages(educational_program,sanitary_behaviour).
% s142: Given that water contamination is a major means of transmitting diarrheal disease, efforts to provide clean water supply and improved sanita
major_means_of_transmission(water_contamination,diarrhea).
{ reduces_incidence(clean_water_supply,diarrhea,dramatic) }.
{ reduces_incidence(improved_sanitation,diarrhea,dramatic) }.
reason(clean_water_effort,water_contamination_transmits_diarrhea).
reason(sanitation_effort,water_contamination_transmits_diarrhea).
% s143: In fact, it has been proposed that we might expect an 88% reduction in child mortality resulting from diarrheal disease as a result of impro
proposed(reduction(child_mortality_from_diarrhea,88,percent,water_sanitation_hygiene)).
{ expected_reduction(child_mortality_from_diarrhea,water_sanitation_hygiene,88,percent) }.
% s144: Similarly, a meta-analysis of numerous studies on improving water supply and sanitation shows a 22–27% reduction in diarrheal disease incide
meta_analysis_shows(water_supply_improvement,reduces_incidence,diarrhea,between,22,27,percent).
meta_analysis_shows(sanitation_improvement,reduces_incidence,diarrhea,between,22,27,percent).
meta_analysis_shows(water_supply_improvement,reduces_mortality,diarrhea,between,21,30,percent).
meta_analysis_shows(sanitation_improvement,reduces_mortality,diarrhea,between,21,30,percent).
% s145: Chlorine treatment of water, for example, has been shown to reduce both the risk of diarrheal disease, and of contamination of stored water 
shown(chlorine_water_treatment,reduces_risk,diarrhea).
shown(chlorine_water_treatment,reduces_contamination,stored_water).
contaminant_of(diarrheal_pathogen,stored_water).
% s146: Immunization against the pathogens that cause diarrheal disease is a viable prevention strategy, however immunization does require targeting
viable_prevention_strategy(immunization,diarrhea).
requires(immunization,targeting_certain_pathogens).
% s147: In the case of Rotavirus, which was responsible for around 6% of diarrheal episodes and 20% of diarrheal disease deaths in the children of d
responsible_for(rotavirus,diarrheal_episodes,6,percent,developing_country_children).
responsible_for(rotavirus,diarrheal_deaths,20,percent,developing_country_children).
trial_year(rotavirus_vaccine,1985).
reduces_incidence(rotavirus_vaccine,diarrhea,between,2,3,percent).
reduces_mortality(rotavirus_vaccine,diarrhea,between,6,10,percent).
% s148: Similarly, a Cholera vaccine showed a strong reduction in morbidity and mortality, though the overall impact of Cholera vaccination was mini
reduces(cholera_vaccine,morbidity,strong).
reduces(cholera_vaccine,mortality,strong).
impact(cholera_vaccination,overall,minimal).
-major_cause(cholera,diarrhea).
reason(cholera_vaccination,cholera_not_major_cause).
% s149: Since this time, more effective vaccines have been developed that have the potential to save many thousands of lives in developing nations, 
more_effective(newer_vaccine,earlier_vaccine).
{ saves_lives(newer_vaccine,developing_nations,many_thousands) }.
reduces(newer_vaccine,treatment_cost,overall).
reduces(newer_vaccine,societal_cost,overall).
% s150: Rotavirus vaccine decreases the rates of diarrhea in a population.
decreases_rate(rotavirus_vaccine,diarrhea,population).
% s151: New vaccines against rotavirus, Shigella, Enterotoxigenic Escherichia coli (ETEC), and cholera are under development, as well as vaccines ag
under_development(vaccine,rotavirus).
under_development(vaccine,shigella).
under_development(vaccine,etec).
under_development(vaccine,cholera).
under_development(vaccine,other_infectious_diarrhea_cause).
% s152: Dietary deficiencies in developing countries can be combated by promoting better eating practices.
{ combats(better_eating_practice_promotion,dietary_deficiency,developing_countries) }.
% s153: Zinc supplementation proved successful showing a significant decrease in the incidence of diarrheal disease compared to a control group.
successful(zinc_supplementation,diarrhea).
decreases_incidence(zinc_supplementation,diarrhea,significant).
compared_with(zinc_supplementation,control_group).
% s154: The majority of the literature suggests that vitamin A supplementation is advantageous in reducing diarrheal disease incidence.
proportion(literature,vitamin_a_supplementation_advantageous,majority).
advantageous_for(vitamin_a_supplementation,reducing_diarrhea_incidence).
% s155: Development of a supplementation strategy should take into consideration the fact that vitamin A supplementation was less effective in reduc
should_consider(supplementation_strategy_development,relative_effectiveness_and_cost).
less_effective(vitamin_a,vitamin_a_zinc,diarrhea_incidence).
more_cost_effective(vitamin_a_zinc,vitamin_a,significant).
% s156: Breastfeeding practices have been shown to have a dramatic effect on the incidence of diarrheal disease in poor populations.
effect_on_incidence(breastfeeding_practice,diarrhea,dramatic).
applies_in(breastfeeding_practice,poor_population).
% s157: Studies across a number of developing nations have shown that those who receive exclusive breastfeeding during their first 6 months of life 
better_protected(exclusive_breastfeeding,diarrhea,age(below,6,months)).
shown_in(exclusive_breastfeeding,developing_nations).
better_protected(exclusive_breastfeeding,diarrheal_disease).
% s158: One study in Brazil found that non-breastfed infants were 14 times more likely to die from diarrhea than exclusively breastfed infants.
study_location(brazil).
more_likely_to_die(non_breastfed_infant,exclusively_breastfed_infant,diarrhea,14,times).
% s159: Exclusive breastfeeding is currently recommended for the first six months of an infant's life by the WHO, with continued breastfeeding until
recommends(who,exclusive_breastfeeding,age(below,6,months)).
recommends(who,continued_breastfeeding,age(at_least,2,years)).
% s160: Probiotics decrease the risk of diarrhea in those taking antibiotics.
decreases_risk(probiotic,diarrhea,antibiotic_users).
% s161: Insecticide spraying may reduce fly numbers and the risk of diarrhea in children in a setting where there is seasonal variations in fly numb
{ reduces(insecticide_spraying,fly_number) }.
{ reduces_risk(insecticide_spraying,diarrhea,children) }.
condition(insecticide_spraying,seasonal_fly_variation).
% s162: In many cases of diarrhea, replacing lost fluid and salts is the only treatment needed.
proportion(diarrhea_cases,only_treatment_fluid_salt,many).
% s163: This is usually by mouth – oral rehydration therapy – or, in severe cases, intravenously.
route(rehydration,oral) :- not -route(rehydration,oral).
{ route(rehydration,intravenous) } :- severe(diarrhea).
is_a(oral_rehydration_therapy,rehydration).
% s164: Diet restrictions such as the BRAT diet are no longer recommended for diarrhea.
-recommended(diet_restriction,diarrhea).
-recommended(brat_diet,diarrhea).
formerly_recommended(brat_diet,diarrhea).
% s165: Research does not support the limiting of milk to children with diarrhea as doing so has no effect on duration of diarrhea.
-supported_by_research(milk_limitation,children_with_diarrhea).
-effect(milk_limitation,diarrhea_duration).
% s166: To the contrary of limiting milk to children, WHO recommends that children with diarrhea continue to eat as sufficient nutrients are usually
recommends(who,continued_eating,children_with_diarrhea).
absorbed(sufficient_nutrients,children_with_diarrhea) :- not -absorbed(sufficient_nutrients,children_with_diarrhea).
supports(nutrient_absorption,growth_and_weight_gain).
speeds_up(continued_eating,intestinal_function_recovery).
% s167: CDC recommends that children and adults with cholera also continue to eat.
recommends(cdc,continued_eating,cholera_patients).
% s168: There is no evidence that early refeeding in children with diarrhea can cause an increase in inappropriate use of intravenous fluid, episode
-evidence(early_refeeding,causes_increase,inappropriate_intravenous_fluid_use).
-evidence(early_refeeding,causes_increase,vomiting_episode).
-evidence(early_refeeding,causes_increase,persistent_diarrhea_risk).
% s169: Medications such as loperamide (Imodium) and bismuth subsalicylate may be beneficial for diarrhea; however the medications may be contraindi
{ beneficial_for(loperamide,diarrhea) }.
{ beneficial_for(bismuth_subsalicylate,diarrhea) }.
{ contraindicated(loperamide,certain_situations) }.
{ contraindicated(bismuth_subsalicylate,certain_situations) }.
% s170: Oral rehydration solution (ORS) (a slightly sweetened and salty water) can be used to prevent dehydration from diarrhea.
{ prevents(oral_rehydration_solution,dehydration_from_diarrhea) }.
is_a(oral_rehydration_solution,slightly_sweetened_salty_water).
% s171: Standard home solutions such as salted rice water, salted yogurt drinks, vegetable and chicken soups with salt can be given.
{ given(salted_rice_water,home_solution) }.
{ given(salted_yogurt_drink,home_solution) }.
{ given(salted_vegetable_soup,home_solution) }.
{ given(salted_chicken_soup,home_solution) }.
% s172: Home solutions such as water in which cereal has been cooked, unsalted soup, green coconut water, weak tea (unsweetened), and unsweetened fr
{ salt_added(home_solution,between,half,1,teaspoon,per_liter) }.
{ salt_added_grams(home_solution,between,15,30,tenth_g,per_liter) }.
is_a(cereal_cooking_water,home_solution).
is_a(unsalted_soup,home_solution).
is_a(green_coconut_water,home_solution).
is_a(weak_unsweetened_tea,home_solution).
is_a(unsweetened_fresh_fruit_juice,home_solution).
% s173: Clean plain water can also be one of several fluids given.
{ given(clean_plain_water,fluid) }.
proportion(fluid,clean_plain_water,several).
% s174: There are commercial solutions such as Pedialyte, and relief agencies such as UNICEF widely distribute packets of salts and sugar.
exists(commercial_solution,pedialyte).
distributes_widely(unicef,salt_and_sugar_packet).
% s175: A WHO publication for physicians recommends a homemade ORS consisting of one liter water with one teaspoon salt (3 grams) and two tablespoon
recommends(who_publication,homemade_ors,physician).
composition(homemade_ors,water,1,liter).
composition(homemade_ors,salt,3,g).
composition(homemade_ors,salt,1,teaspoon).
composition(homemade_ors,sugar,18,g).
composition(homemade_ors,sugar,2,tablespoon).
approximately(homemade_ors,taste_of_tears).
% s176: Rehydration Project recommends adding the same amount of sugar but only one-half a teaspoon of salt, stating that this more dilute approach 
recommends(rehydration_project,homemade_ors_sugar_amount,same_as_who).
recommends(rehydration_project,salt,1,half_teaspoon).
less_risky(dilute_homemade_ors,standard_homemade_ors).
loss_of_effectiveness(dilute_homemade_ors,very_little).
% s177: Both the WHO publication and Rehydration Project agree that drinks with too much sugar or salt can make dehydration worse.
agrees(who_publication,sugar_salt_worsens_dehydration).
agrees(rehydration_project,sugar_salt_worsens_dehydration).
{ worsens(drink_excess_sugar,dehydration) }.
{ worsens(drink_excess_salt,dehydration) }.
% s178: Appropriate amounts of supplemental zinc and potassium should be added to homemade ORS if available.
should_add(zinc,homemade_ors,appropriate_amount).
should_add(potassium,homemade_ors,appropriate_amount).
condition(supplement_addition,availability).
% s179: But the availability of supplemental zinc and potassium should not delay rehydration.
-should_delay(rehydration,supplement_availability).
% s180: As WHO points out, the most important thing is to begin preventing dehydration as early as possible.
points_out(who,most_important,prevent_dehydration_early).
% s181: In another example of prompt ORS hopefully preventing dehydration, CDC recommends for the treatment of cholera continuing to give Oral Rehyd
recommends(cdc,continued_ors,cholera,during_travel_to_treatment).
example_of(continued_ors_for_cholera,prompt_ors_preventing_dehydration).
% s182: Vomiting often occurs during the first hour or two of treatment with ORS, especially if a child drinks the solution too quickly, but vomitin
occurs(vomiting,first_hour_or_two,ors_treatment) :- not -occurs(vomiting,first_hour_or_two,ors_treatment).
more_likely(vomiting,drinking_too_quickly,child).
seldom_prevents(vomiting,successful_rehydration).
reason(seldom_prevents_rehydration,most_fluid_absorbed).
% s183: WHO recommends that if a child vomits, to wait five or ten minutes and then start to give the ORS solution again more slowly.
recommends(who,wait,5,10,minutes,child_vomits).
recommends(who,resume_ors_more_slowly,child_vomits).
% s184: Drinks especially high in simple sugars, such as soft drinks and fruit juices, are not recommended in children under five as they may increa
-recommended(high_sugar_drink,children,age(below,5,years)).
is_a(soft_drink,high_sugar_drink).
is_a(fruit_juice,high_sugar_drink).
{ increases(high_sugar_drink,dehydration) }.
% s185: A too rich solution in the gut draws water from the rest of the body, just as if the person were to drink sea water.
draws_water_from_body(overly_rich_solution,gut).
similar_to(overly_rich_solution,sea_water_drinking).
% s186: Plain water may be used if more specific and effective ORT preparations are unavailable or are not palatable.
{ used(plain_water) } :- unavailable(ort_preparation).
{ used(plain_water) } :- not_palatable(ort_preparation).
% s187: Additionally, a mix of both plain water and drinks perhaps too rich in sugar and salt can alternatively be given to the same person, with th
{ given(plain_water,same_person) }.
{ given(rich_drink,same_person) }.
goal(plain_water,medium_sodium_overall).
goal(rich_drink,medium_sodium_overall).
% s188: A nasogastric tube can be used in young children to administer fluids if warranted.
{ used(nasogastric_tube,young_children,administer_fluids) }.
condition(nasogastric_tube,warranted).
% s189: The WHO recommends a child with diarrhea continue to be fed.
recommends(who,continued_feeding,children_with_diarrhea).
% s190: Continued feeding speeds the recovery of normal intestinal function in a child with diarrhea.
speeds_up(continued_feeding,intestinal_function_recovery).
% s191: In contrast, children whose food is restricted have diarrhea of longer duration and recover intestinal function more slowly than children wh
longer_duration(diarrhea,food_restricted_children,continued_feeding_children).
slower_recovery(intestinal_function,food_restricted_children,continued_feeding_children).
% s192: The WHO states "Food should never be withheld and the child's usual foods should not be diluted.
recommends(who,never_withhold_food,diarrhea).
recommends(who,never_dilute_usual_foods,diarrhea).
subject_of(never_dilute_usual_foods,child).
% s193: Breastfeeding should always be continued."
recommends(who,continue_breastfeeding,diarrhea).
always(continue_breastfeeding).
% s194: In the specific example of cholera, the CDC makes the same recommendation as the WHO: food should never be withheld, the child's usual foods
recommends(cdc,never_withhold_food,cholera).
recommends(cdc,never_dilute_usual_foods,cholera).
recommends(cdc,continue_breastfeeding,cholera).
same_recommendation_as(cdc,who,cholera).
% s195: Breast-fed infants with diarrhea often choose to breastfeed more, and should be encouraged to do so.
chooses_more(breastfed_infants_with_diarrhea,breastfeeding) :- not -chooses_more(breastfed_infants_with_diarrhea,breastfeeding).
recommends_encouraging(breastfeeding,breastfed_infants_with_diarrhea).
% s196: In young children with diarrhea who are not breast-fed and live in the developed world, a lactose-free diet may be useful to speed recovery.
{ useful_for(lactose_free_diet,speed_recovery) }.
applies_to(lactose_free_diet,young_children_with_diarrhea).
-breast_fed(young_children_with_diarrhea).
lives_in(young_children_with_diarrhea,developed_world).
% s197: Eating food containing soluble fiber may help with diarrhea, but insoluble fiber might make diarrhea worse.
{ helps_with(soluble_fiber,diarrhea) }.
{ worsens(insoluble_fiber,diarrhea) }.
% s198: Antidiarrheal agents can be classified into four different groups: antimotility, antisecretory, adsorbent, and anti-infectious.
classified_into(antidiarrheal_agent,antimotility).
classified_into(antidiarrheal_agent,antisecretory).
classified_into(antidiarrheal_agent,adsorbent).
classified_into(antidiarrheal_agent,anti_infectious).
group_count(antidiarrheal_agent,4).
% s199: While antibiotics are beneficial in certain types of acute diarrhea, antibiotics are usually not used except in specific situations.
beneficial_in(antibiotic,acute_diarrhea_types).
-used(antibiotic,diarrhea) :- not used(antibiotic,diarrhea).
exception_situation(antibiotic,specific_situations).
% s200: There are concerns that antibiotics may increase the risk of hemolytic uremic syndrome in people infected with Escherichia coli O157:H7.
{ increases_risk(antibiotic,hemolytic_uremic_syndrome) }.
infected_with(person,escherichia_coli_o157_h7).
{ increases_risk(antibiotic,hemolytic_uremic_syndrome) } :- infected_with(person,escherichia_coli_o157_h7).
% s201: In resource-poor countries, treatment with antibiotics may be beneficial.
{ beneficial(antibiotic,diarrhea,resource_poor_countries) }.
% s202: However, some bacteria are developing antibiotic resistance, particularly Shigella.
developing_resistance(some_bacteria,antibiotic).
particularly(developing_resistance,shigella).
% s203: Antibiotics can also cause diarrhea, and antibiotic-associated diarrhea is the most common adverse effect of treatment with general antibiot
{ causes(antibiotic,diarrhea) }.
most_common_adverse_effect(antibiotic_associated_diarrhea,general_antibiotic).
% s204: While bismuth compounds (Pepto-Bismol) decreased the number of bowel movements in those with travelers' diarrhea, bismuth compounds do not d
decreases(bismuth_compound,bowel_movement_number,travelers_diarrhea).
-decreases(bismuth_compound,illness_length,travelers_diarrhea).
brand_name(bismuth_compound,pepto_bismol).
% s205: Anti-motility agents like loperamide are also effective at reducing the number of stools but not the duration of diarrhea.
effective_for(loperamide,stool_number_reduction).
-effective_for(loperamide,diarrhea_duration_reduction).
is_a(loperamide,anti_motility_agent).
% s206: Anti-motility agents like loperamide should be used only if bloody diarrhea is not present.
used_only_if(anti_motility_agent,-present(bloody_diarrhea)).
example_of(loperamide,anti_motility_agent).
% s207: Diosmectite, a natural aluminomagnesium silicate clay, is effective in alleviating symptoms of acute diarrhea in children, and also has some
is_a(diosmectite,natural_clay).
composition(diosmectite,aluminomagnesium_silicate).
effective_for(diosmectite,acute_diarrhea,children).
proportion(diosmectite_effects,chronic_functional_diarrhea,some).
has_some_effect(diosmectite,chronic_functional_diarrhea).
has_some_effect(diosmectite,radiation_induced_diarrhea).
has_some_effect(diosmectite,chemotherapy_induced_diarrhea).
% s208: Another absorbent agent used for the treatment of mild diarrhea is kaopectate.
is_a(kaopectate,adsorbent).
used_for(kaopectate,diarrhea,mild).
% s209: Racecadotril an antisecretory medication may be used to treat diarrhea in children and adults.
is_a(racecadotril,antisecretory).
{ treats(racecadotril,diarrhea,children) }.
{ treats(racecadotril,diarrhea,adults) }.
% s210: Racecadotril has better tolerability than loperamide, as racecadotril causes less constipation and flatulence.
tolerability(racecadotril,better_than,loperamide).
causes_less(racecadotril,constipation,loperamide).
causes_less(racecadotril,flatulence,loperamide).
% s211: However, racecadotril has little benefit in improving acute diarrhea in children.
benefit(racecadotril,acute_diarrhea,children,little).
% s212: Bile acid sequestrants such as cholestyramine can be effective in chronic diarrhea due to bile acid malabsorption.
example_of(cholestyramine,bile_acid_sequestrant).
{ effective_for(bile_acid_sequestrant,chronic_diarrhea) }.
cause(chronic_diarrhea,bile_acid_malabsorption).
% s213: Therapeutic trials of these drugs are indicated in chronic diarrhea if bile acid malabsorption cannot be diagnosed with a specific test, suc
indicated(therapeutic_trial,bile_acid_sequestrant,chronic_diarrhea) :- -diagnosable(bile_acid_malabsorption,specific_test).
example_of(sehcat_retention,specific_test).
% s214: Green bananas improved recovery, reduced dehydration and prevented prolonged diarrhea in children with diarrhea.
improved(green_banana,recovery,children_with_diarrhea).
reduced(green_banana,dehydration,children_with_diarrhea).
prevented(green_banana,prolonged_diarrhea,children_with_diarrhea).
% s215: The benefit of green bananas was attributed to green bananas' production of short-chain fatty acids in the colon from their resistant starch
produced_in(short_chain_fatty_acid,colon).
produced_from(short_chain_fatty_acid,resistant_starch).
enhances(short_chain_fatty_acid,colonic_water_absorption).
enhances(short_chain_fatty_acid,colonic_electrolyte_absorption).
attributed_to(green_banana_benefit,short_chain_fatty_acid).
produced_by(short_chain_fatty_acid,green_banana).
% s216: Zinc supplementation may benefit children over six months old with diarrhea in areas with high rates of malnourishment or zinc deficiency.
{ benefits(zinc_supplementation,children_with_diarrhea) }.
age(children_with_diarrhea,above,6,months).
applies_in(zinc_supplementation,high_malnourishment_areas).
applies_in(zinc_supplementation,high_zinc_deficiency_areas).
% s217: The benefit of zinc supplementation in children over six months old with diarrhea supports the World Health Organization guidelines for zinc
supports(zinc_benefit,who_guidelines_for_zinc).
-supports(zinc_benefit,who_guidelines_for_zinc,very_young).
% s218: A Cochrane Review from 2020 concludes that probiotics make little or no difference to people who have diarrhea lasting 2 days or longer and 
concludes(cochrane_review,probiotic_little_difference,diarrhea_lasting).
year(cochrane_review,2020).
duration(diarrhea,at_least,2,days).
-proof(probiotic,reduces,diarrhea_duration).
% s219: The probiotic Lactobacillus can help prevent antibiotic-associated diarrhea in adults but possibly not children.
{ prevents(lactobacillus,antibiotic_associated_diarrhea,adults) }.
{ -prevents(lactobacillus,antibiotic_associated_diarrhea,children) }.
is_a(lactobacillus,probiotic).
% s220: For those with lactose intolerance, taking digestive enzymes containing lactase when consuming dairy products often improves diarrhea sympto
improves(lactase_enzyme,diarrhea_symptoms,lactose_intolerance) :- not -improves(lactase_enzyme,diarrhea_symptoms,lactose_intolerance).
taken_with(lactase_enzyme,dairy_product).
% s221: Worldwide in 2004, approximately 2.5 billion cases of diarrhea occurred, which resulted in 1.5 million deaths among children under the age o
cases(diarrhea,worldwide,2004,25,tenth_billion).
deaths(diarrhea,children,age(below,5,years),2004,15,tenth_million).
resulted_in(diarrhea_cases,child_deaths).
% s222: Greater than half of these 2.5 billion cases of diarrhea were in Africa and South Asia.
greater_than_half(diarrhea_cases_2004,africa,south_asia).
proportion(diarrhea_cases_2004,in_africa,majority).
proportion(diarrhea_cases_2004,south_asia,majority).
% s223: The 1.5 million deaths among children under the age of five in 2004 is down from a death rate of 4.5 million in 1980 for gastroenteritis.
death_rate(gastroenteritis,1980,45,tenth_million).
lower_than(deaths_2004,deaths_1980).
% s224: Diarrhea remains the second leading cause of infant mortality (16%) after pneumonia (17%) in this age group.
leading_cause_of_infant_mortality(diarrhea,second,16,percent).
leading_cause_of_infant_mortality(pneumonia,first,17,percent).
remains(diarrhea,second_leading_cause).
% s225: The majority of such cases of diarrhea occur in the developing world, with over half of the recorded cases of childhood diarrhea occurring i
proportion(childhood_diarrhea_cases,developing_countries,majority).
cases(childhood_diarrhea,africa,696,million).
cases(childhood_diarrhea,asia,12,tenth_billion).
cases(childhood_diarrhea,rest_of_world,480,million).
greater_than_half(childhood_diarrhea_cases,africa,asia).
% s226: Infectious diarrhea resulted in about 0.7 million deaths in children under five years old in 2011 and 250 million lost school days.
deaths(infectious_diarrhea,children,age(below,5,years),2011,7,tenth_million).
lost_school_days(infectious_diarrhea,250,million).
% s227: In the Americas, diarrheal disease accounts for a total of 10% of deaths among children aged 1–59 months while in South East Asia, diarrheal
share_of_deaths(diarrheal_disease,americas,age(between,1,59,months),10,percent).
share_of_deaths(diarrheal_disease,south_east_asia,313,tenth_percent).
% s228: It is estimated that around 21% of child mortalities in developing countries are due to diarrheal disease.
estimated_share_of_child_mortality(diarrheal_disease,developing_countries,21,percent).
% s229: The World Health Organization has reported that "deaths due to diarrhoeal diseases have dropped by 45%, from sixth leading cause of death in
reported_by(who,diarrheal_death_decline).
decreased(deaths_diarrhoeal_diseases,45,percent).
rank_of_cause_of_death(diarrheal_disease,2000,6).
rank_of_cause_of_death(diarrheal_disease,2021,13).
% s230: Climate change can cause an increase in diarrhoeal diseases.
{ increases(climate_change,diarrheal_disease) }.
% s231: Bacteria that cause diarrhoeal diseases proliferate with an increase with ambient temperature, and following heavy rainfall and flooding eve
increases_with(bacteria_proliferation,ambient_temperature).
increases_with(bacteria_proliferation,heavy_rainfall).
increases_with(bacteria_proliferation,flooding).
causes(bacteria,diarrheal_disease).
% s232: Heavy rainfall and flooding can also affect pathogen transmission of diarrhoeal diseases by impacting sanitation and/or drinking water treat
{ affects(heavy_rainfall,pathogen_transmission) }.
{ affects(flooding,pathogen_transmission) }.
{ impacts(heavy_rainfall,sanitation_infrastructure) }.
{ impacts(heavy_rainfall,drinking_water_treatment_infrastructure) }.
{ contaminates(heavy_rainfall,drinking_water_source) }.
{ contaminates(heavy_rainfall,food_product) }.
% s233: Even though diarrhea is best known in humans, diarrhea affects many other species, notably among primates.
best_known_in(diarrhea,humans).
affects(diarrhea,other_species).
proportion(species,affected_by_diarrhea,many).
notably_affects(diarrhea,primates).
% s234: The cecal appendix, when present, appears to afford some protection against diarrhea to young primates.
protects_against(cecal_appendix,diarrhea,young_primates) :- not -protects_against(cecal_appendix,diarrhea,young_primates).
condition(cecal_appendix,present).
