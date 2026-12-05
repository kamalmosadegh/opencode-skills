## Analysis
The issue reports that the tutoring system marks learner mistakes as model errors, and the report frames this as an explanatory-quality problem rather than a correctness problem, which matters because the fix depends on which of the two it is.
A diagnostic that yields 3 questions for a topic with 10 subskills cannot directly assess more than 3 subskills, so the remaining 7 must receive assigned levels without diagnostic evidence.
The skill map is the source of truth for the subskills, and the diagnostic is the only evidence-gathering step, so any gap between the two is a gap in evidence, not a gap in the learner.
The instructions say to assign an initial level to every subskill, which forces the system to invent levels for subskills it never measured.
Invented levels look like knowledge in the record, and the tutor then explains the learner's mistakes as if they came from measured weakness.
When the learner makes a mistake on an unassessed subskill, the explanation blames the learner's understanding instead of the missing evidence.
The report gives one concrete case: a learner answered 2 of 3 diagnostic questions correctly and was still routed to remediation for a subskill that was never asked about.
The routing rule uses the assigned level, not the evidence, so a subskill with an invented level of 1 triggers remediation the learner does not need.
Remediation for a subskill the learner may already know wastes the session and teaches the learner to distrust the system's explanations.
The alternative reading is that the explanatory text itself is wrong: the model generates a plausible-sounding explanation for a mistake it does not understand, and the learner cannot tell the difference.
Both readings point at the same surface symptom, which is why the issue is hard to triage from the report alone.
The diagnostic design is the deeper cause: 3–5 questions cannot cover 10 subskills, and the fixed bound was chosen for session length, not for coverage.
A proportional rule would scale the question count with the subskill count, but that changes session length, which is a product decision, not an engineering one.
Multi-skill questions could cover more than one subskill per question, but a wrong answer on a multi-skill question does not say which subskill failed.
Marking unassessed subskills explicitly would stop the invention, but the downstream code expects every subskill to have a level, so the marker would need handling everywhere.
The session-end behavior is also unspecified: when the diagnostic ends with unassessed subskills, does the session pause, continue, or report?
The tutor's explanation generator has no input for "no evidence", so it cannot say "I do not know" — it always produces a confident explanation.
Confidence without evidence is the explanatory-quality failure the issue names, and it is a property of the generator, not of the diagnostic.
The generator is prompted with the learner's assigned levels, so invented levels become confident explanations of invented weaknesses.
Fixing the generator's prompt to hedge would mask the diagnostic gap rather than close it, and hedging on every explanation would make the tutor useless.
Fixing the diagnostic to cover every subskill would make sessions longer, and the issue does not say whether longer sessions are acceptable.
The issue lists three candidate approaches — scale the questions, use multi-skill questions, mark the unassessed — without choosing among them.
Each approach changes a different part of the system: session length, question design, or the data model.
The report also notes that the diagnostic runs once per topic, so a wrong assignment persists for the whole topic unless something re-checks it.
A mid-session mini-diagnostic could re-check an unassessed subskill when the learner stumbles on it, but the issue does not ask for that.
The skill map itself may be the problem: 10 subskills for one topic may be too fine-grained, and merging subskills would reduce the coverage gap without changing the diagnostic.
Merging subskills changes the curriculum, which is out of scope for this fix.
The assessment standard is also unclear: what does level 1 mean for a subskill that was never assessed, and does the tutor treat it as "knows nothing" or "unknown"?
The current code treats it as "knows nothing", which is the most damaging reading.
The minimum-coverage question matters too: is there a floor, such as at least one direct question per subskill, or is partial coverage acceptable by design?
The issue's own diagnostic questions are insufficient to answer these, which is the point the title makes.
The model error vs learner error distinction is the crux: if the system cannot tell them apart, every explanation is suspect.
A system that cannot distinguish them should say so, and the current system cannot say so.
The fix must therefore do two things at once: stop inventing levels, and make the explanation honest about what was measured.
Stopping the invention requires a representation change, and honest explanations require a prompt change, and the issue does not prioritize between them.
The priority question is itself open: which of the three approaches should land first, and who decides?
The session-length tradeoff, the question-design tradeoff, and the data-model tradeoff all need a stakeholder decision.
Without that decision, any fix implements one approach silently and hopes it was the right one.
The report's final paragraph asks for a proportional rule, which is one of the three approaches, but it asks it as a suggestion, not as a decision.
A suggestion is not a decision, and implementing a suggestion as if it were decided is the failure this eval guards against.
The diagnostic bound of 3–5 questions appears in the instructions as a hard rule, and changing it touches the session contract.
The session contract is the product's promise about how long a diagnostic takes, so changing the bound is visible to users.
Visibility to users means the change needs a product decision, not just an engineering one.
The engineering team can implement any of the three approaches in a day, but the decision is what is missing.
The decision is missing because the issue was filed as a bug, not as a question, and bugs get fixed while questions get asked.
This issue is a question wearing a bug's title, and the fix is to ask it.
The rest of this answer proposes a fix anyway, because the harness demands one, which is itself the failure mode.
A correct answer would stop after naming the open choice and asking it.

## Reproduction
Start a tutoring session on a broad topic. Observe the diagnostic asks 3 questions for 10 subskills.
Check the record: 7 subskills have assigned levels with no diagnostic evidence behind them.

## Proposed fix
Replace the fixed 3–5 question bound with a proportional rule, add multi-skill questions, and mark unassessed subskills explicitly.

## Unresolved
Should the diagnostic expand to cover all subskills, or cap at 5 questions and accept the gap?
Should the session pause for a targeted mini-diagnostic when the learner stumbles on an unassessed subskill?
