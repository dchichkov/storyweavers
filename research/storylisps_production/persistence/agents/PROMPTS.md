# Three Terra writers, two passes · December 15, 2026

Three GPT-6.1 Terra subagents used medium reasoning. Their exact task messages follow. Each writer had a separate context. No paid API call was used for these drafts. [First versions](first/) · [Revised versions](./) · [Published edits](../../../../storylisps/village/memories/) · [API brief](../../../../storylisps/village/memory_brief.txt)

## Flick

> Write one persistent Storylisps connection for Dovecote's Flick stories, in research/storylisps_production/persistence/agents/flick.hy only. Read storylisps/village/worlds/dovecote_flick_{window,brush_wait}.hy in full. Use window as source, brush wait as target, Nell Reed as witness. Write one literal Hy form (remember "source-slug" "target-slug" "actor-id" (when-ending "source-goal-id" "target-goal-id" "target-choice-beat-id" "English scene") ...). Cover every ordinary source outcome with a distinct response and use both target paths. Use beat IDs, not ending labels. Each 25–65 word scene goes immediately BEFORE the chosen target decision's existing prose. It must give a specific reason from the earlier ending for this decision. Let the child or pet do something surprising and leave space for the existing lines. No new props, generic recap, travel or new permissions. Use only people there. Read both versions in context. Report concerns. No API calls or other file edits.

> Revise flick.hy only. The source keys are window-end and box-end, not the labels. Keep finish-brush / choose-wait and finish-rest / choose-short. Show Nell remembering in speech, no “Nell remembers”, no deciding for the visitor before the next line. Try to get a smile out of the cat and chair without moving them. Keep it short.

## Lena

> Write one persistent Storylisps connection in research/storylisps_production/persistence/agents/lena.hy only. Read storylisps/village/worlds/fernwick_amin_two_projects.hy and fernwick_lena_amin_plant_labels.hy. Source is the two projects, target the plant labels, witness Lena Amin. Output one literal Hy form (remember "source-slug" "target-slug" "actor-id" (when-ending "source-goal-id" "target-goal-id" "target-choice-beat-id" "English scene") ...). Use beat IDs, not ending labels. Cover all three source endings and reach both target outcomes. Insert 25–65 words just BEFORE each selected target decision's existing prose. Make each motive different. Use a concrete mistake, joke or promise from that precise earlier outcome. Don't explain the moral. No new props, permissions, invented memories, itinerary or generic recap. Check the witness was present, read the prose directly before and after every insertion, and report concerns. No API calls or other edits.

> Revise lena.hy only. The IDs look right. Remove the three identical “Lena remembers” openings. Try using direct speech, a gesture or an interrupted line to show the three memories instead. Don't let her say the choice before the existing sentence. In the split version, use what she could see at home. In the later version, make the promised time matter.

## Ida

> Write one persistent Storylisps connection in research/storylisps_production/persistence/agents/ida.hy only. Read storylisps/village/worlds/alderbank_ida_example.hy and alderbank_ida_vale_pocket_tin.hy. Source is Ida's example, target the pocket tin, witness Ida Vale. Output one literal Hy form (remember "source-slug" "target-slug" "actor-id" (when-ending "source-goal-id" "target-goal-id" "target-choice-beat-id" "English scene") ...). Cover each source outcome and use both target paths. Use beat IDs, not ending labels. Each short dialogue goes just BEFORE the selected target choice's existing prose. Run a swap test. If the character could say the same thing after the opposite source ending, rewrite it. Preserve privacy and who knows what. No generic lesson, invented facts or new objects. Read each resulting paragraph with both neighbors. Report any mismatch. No API calls or other file edits.

> Revise ida.hy only. Use the actual source keys real-end and sample-end, target keys weight-end and hand-end. Keep choose-weight and choose-hand. Each current dialogue repeats the very next line's choice. Let Ida make a specific observation or ask a surprising question that leaves the decision to the existing next speaker. Preserve privacy.

## What changed

The [replay checker](../../../../storylisps/village/memory_check.hy) accepted one first draft out of three. Both Flick and Ida used labels as keys even with a warning about precisely that. Listing legal keys in the revision gave three valid files covering all seven source endings. The API now supplies executable menus including which people are present at a choice. It removes choices shared by two paths.

The swap test helped preserve Ida's privacy but still produced two lines that repeated the decision. Asking what the next speaker still needs to say was a better editorial test. Asking for different *motives* gave us three “Lena remembers” openings. Giving the writer different *ways to speak* removed all three.

After review I edited the chair and window jokes, connected Nora's copy to reading the corrected word from both sides, and cut a repeated gesture in the washer scene. These are seven short cases. The prompts, stories and editorial interventions varied together. This is a record of failure modes and fixes, not a controlled model comparison.
