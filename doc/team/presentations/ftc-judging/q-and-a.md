# FTC judging Q&A study guide

**Status:** Working draft; pending team review and practice  
**Source:** Questions, answer points, and award tags supplied by the user in chat
December 23, 2026. No durable chat link supplied.  
**Related speech:** [speech.md](speech.md)

Edit this file as the team develops its answers. The answers below preserve
the supplied talking points with light wording and formatting cleanup; they
are not independently verified results or a required word-for-word script.
This study guide is also the source for the separate Q&A PowerPoint;
see [build instructions](README.md#qa-study-powerpoint). It does not change
the speech or its slides.

Practice answering in your own words and explaining a specific example you
personally understand. Distinguish what we tried, what we observed, and what
we still intend to do. Do not invent measurements to fill an incomplete answer.
Resolve factual corrections in the relevant [team records](../../README.md)
as well as this guide.

**Award tags** reproduce the user's study labels. They are not confirmed
criterion coverage, qualification, or award predictions. Use the
[requirements register](../../requirements/README.md) for official references.
Scheduling and portfolio-production notes from the supplied material are not
part of these interview answers.

## 1. Engineering design process

**Question:** Walk us through your team's engineering design process, from
brainstorming to your final robot. How did you make decisions?

**Draft answer:**

We start each practice around the CAD, sharing ideas and discussing design
decisions. We talk, sketch, prototype with cheap materials, then refine the
design in CAD and test it in wood. Robot performance guides our decisions:
if something does not work well, we test and iterate. We move to metal once
we are satisfied with the testing and finalize with tuning.

**Memory cue:** Discuss > Prototype > Test > Refine.

**Award tags:** Think, Design, Innovate

**Study note:** The final sentence describes the process for moving to metal,
not a claim that the final metal robot is complete. Answer refined with the
user December 23, 2026.

## 2. Major robot design changes

**Question:** Describe a major robot design change. What problem prompted it,
what alternatives did you consider, and how did you evaluate the improvement?

**Draft answer:**

Our V1 diamond-pattern transfer struggled to move pollen quickly and
consistently. For V2, we chose a straight-line ramp transfer to improve
throughput and avoid picking up too many balls. Last year's robot successfully
used a straight-line transfer, so we are building on a design that worked
for us rather than starting from scratch.

**Memory cue:** Diamond problem > Straight-line solution > Last year's success.

**Other examples for follow-up questions:**

- Changing from an over-shooting turret to an under-shooting turret to address
  backspin and counter-roller consistency.
- Targeted cord management for turret cords that kept ripping out of the
  control hub in V1.
- Changing intake wheels from SWYFT to Gecko.
- Changing the drivetrain structure, including intake, transfer, and motor sizes.

**Award tags:** Think, Innovate, Design

**Study note:** The [mechanical record](../../records/mechanical/README.md)
describes a straight-line ramp transfer and an under-shooter as V2 design
decisions, with improvements still goals rather than measured results.
The user clarified December 23, 2026 that last year's successful straight-line
transfer supports this choice. This is prior-season evidence, not a new V2
test result. No numerical comparison or current V2 testing results were
supplied. Keep the other examples as follow-ups rather than treating the
whole list as completed, proven improvements.

## 3. Most innovative feature

**Question:** What is your robot's most innovative feature? Why did you choose
it, and how does it improve your game strategy?

**Draft answer:**

Our aiming system uses odometry with an auto-aiming turret and flywheel
adjustments, allowing us to shoot from multiple locations across the field.
The control light tells the driver when we have four pollen and are ready
to shoot, which is otherwise difficult to see. Our goal is faster cycles
and a full load of pollen for each series of shots.

**Memory cue:** Aim > See a full load > Shoot four.

**Award tags:** Innovate, Design, Think

**Study note:** Multiple shooting locations does not mean guaranteed scoring
from every field position. The user clarified the
light's four-pollen indication and the aiming/flywheel benefit December 23,
2026. Faster cycle time and fuller shot series are expected benefits, not
measured improvements. Current-season light integration is not newly confirmed.
Keep adaptable autonomous as a follow-up example for question 5.

## 4. Performance and reliability

**Question:** How did your team measure robot performance and reliability?
What data influenced your engineering decisions?

**Draft answer:**

We record made shots out of total shots taken, with a goal of 100% accuracy.
Cycle time is how quickly we can collect more pollen and shoot again after
our last shot. Driving, intake, and shooting speed all contribute; faster
cycles give us more opportunities to score tips.

For the intake, we want four balls in a row to enter at the same time,
quickly and without jamming, without carrying more than four. These targets
guide our testing and fine tuning.

**Memory cue:** Make shots > Collect and shoot again > Intake without jams.

**Award tags:** Think, Innovate, Design, Control

**Study note:** The user clarified the made/total shot tracking, full-cycle
definition, and simultaneous four-ball intake target December 23, 2026.
100% is a goal, not an achieved result. No actual shot percentage, cycle-time
value, trial count, intake pass rate, or particular data-driven decision was
supplied. Do not describe cycle time as only the interval between shots.

## 5. Programming and autonomous

**Question:** Explain your most sophisticated programming or autonomous
feature. How does it work, and what challenges did you overcome?

**Draft answer:**

Our autonomous uses known field positions and automatically adjusts for
alliance color and starting position. We plan to offer pre-coded options
and an adjustable final parking location so we can coordinate with our
alliance partner. The idea is to select a "recipe" for autonomous that fits
the alliance we are with.

**Memory cue:** Field positions > Alliance and start > Partner recipe.

**Follow-up example:** Auto-aiming, flywheel adjustment, and the control light
from question 3.

**Award tags:** Control, Think, Innovate

**Study note:** The user clarified the field-position approach and reported
automatic alliance/start adjustment December 23, 2026. Numerous pre-coded
partner options, adjustable parking, and recipe selection remain plans.
A specific challenge overcome and details of the selection interface were
not supplied; do not invent them. See the
[programming record](../../records/programming/README.md).

## 6. Biggest setback

**Question:** What was your team's biggest failure or setback this season?
How did you respond, and what did you learn?

**Draft answer:**

V1 let us experiment with new ideas, including a diamond-pattern intake and
a bevel-gear drivetrain, to see what might work. When those ideas did not
work as we hoped, we returned to lessons from last season and more
tried-and-true approaches. The experiments still gave us useful learning:
trying something new can help us decide when a proven design is the
better choice.

**Memory cue:** Try new ideas > Learn > Use what works.

**Award tags:** Think, Innovate, Judges' Choice

**Study note:** Answer refined with the user December 23, 2026. This describes
the value of experimentation and returning to proven approaches, not measured
V2 improvement. The user called the diamond arrangement an intake here;
question 2 focuses on transfer. Do not infer a new component boundary or
rename the earlier triangle-pattern intake-wedge account.

## 7. Team learning

**Question:** What skills have team members developed this season? How did you
identify learning needs and help members improve?

**Draft answer:**

Half our team was new to FTC, and returning members had different experience
levels. We created basic CAD and programming training for everyone and
discussed engineering decisions at the start of practice. Members also
developed presentation and communication skills through FTC Learning Day
talks and fundraising, where they had to explain our program to others.

**Memory cue:** Shared training > Explain decisions > Explain our program.

**Other learning examples for follow-up:** FTC SIM, 3D printing, and learning
how FTC works.

**Award tags:** Connect, Sustain, Judges' Choice

**Study note:** Answer refined with the user December 23, 2026, emphasizing
FTC Learning Day presentations and fundraising as opportunities to explain
the program. It remains consistent with the [Growth mindset speech](speech.md).
Give personal examples rather than claiming every student mastered every skill.

## 8. Professional and FIRST relationships

**Question:** How has your team worked with STEM professionals, mentors, or
other FIRST teams? What did you learn from those relationships?

**Draft answer:**

We learn from other teams through scrimmages and FTC Learning Days, where
we attend and give talks. We also visited John Deere to learn about robotics
in manufacturing and toured Bobcat last year. These experiences connect
what we do in FTC with real engineering.

**Memory cue:** Other teams > Professionals > Real engineering.

**Follow-up example:** Connections with engineering firms, using specific
relationships the team can explain.

**Award tags:** Connect, Judges' Choice

**Study note:** Wording accepted by the user December 23, 2026. Keep last year's
Bobcat tour separate from this season's activities. No unnamed engineering
firm, mentor, ongoing partnership, or specific applied technical result is
inferred.

## 9. Outreach goals and impact

**Question:** What are your team's outreach goals? Describe your most impactful
activities and how you measured their success.

**Draft answer:**

Our outreach goals are to spread awareness of FIRST and build community
relationships. Thousands came by our Midwest KidFest booth, we reached over
100 kids and teachers at Nativity, and we taught 15 students at an FLL event.

We look at feedback as well as participation. FLL coaches and participants
told us the students enjoyed the event. Sanford Children's Hospital told us
patients and staff appreciated our visit. Feedback like that helps us judge
whether our outreach is making a positive difference.

**Memory cue:** Reach people > Build relationships > Listen to feedback.

**Other examples for follow-up:** Honey sales at Hornbachers, Kiwanis, and
door-to-door; sponsor conversations; Capstone and Kindred FLL-related interest
from the original notes.

**Award tags:** Reach, Judges' Choice

**Study note:** The user supplied the FLL and hospital feedback December 23,
2026. It is reported qualitative feedback, not a measured learning gain or
independently verified impact. KidFest's figure describes booth passersby;
Nativity's figure includes kids and teachers combined. Do not combine counts
into a unique total or assume Capstone and Kindred identify the same
15-learner FLL event; that relationship is not explained in the supplied notes.

## 10. Introducing people to FIRST

**Question:** How has your team introduced new people to FIRST? What resulted
from your efforts, and how have you improved your approach?

**Draft answer:**

At Capstone, we met with the headmaster and then gave a robot presentation
to introduce FTC and encourage a new team. A leadership change slowed
the momentum, and no team has started there yet. We plan to reinvest in
that relationship as time allows.

**Memory cue:** Introduce > Encourage > Reconnect.

**Follow-up examples:** Community presentations and FLL programming from
question 9.

**Award tags:** Reach, Connect, Judges' Choice

**Study note:** The user supplied the leadership-change explanation and
intention to reinvest December 23, 2026. No follow-up date or completed
re-engagement was supplied. The existing recruitment records report no
Capstone team started. The original study notes mention students and teachers;
the June presentation record mentions students and parents. No new audience
breakdown is inferred.

## 11. Long-term sustainability

**Question:** How does your team plan for long-term sustainability, including
finances, recruitment, leadership development, and future seasons?

**Draft answer:**

We recruit new members through outreach and prepare future leaders with a
team OneNote documenting our operations, so they can build on what we
started. We also built a website and use communication tools we can carry
into new seasons. We are establishing relationships with industry sponsors
to make fundraising easier and support the team's future.

**Memory cue:** Recruit > Document > Reuse > Build relationships.

**Follow-up example:** A community concert as a planned fundraising opportunity.

**Award tags:** Sustain, Connect, Judges' Choice

**Study note:** The user supplied the OneNote, website, reusable communication
tools, and industry-sponsor relationship account December 23, 2026. These
are reported resources and intentions, not a verified handover outcome or
measured fundraising improvement. No OneNote/website link or specific tool
was supplied. No completed concert or concert proceeds are established.

## 12. What makes the team unique

**Question:** What makes your team unique, and what is the most important
accomplishment or story you want judges to remember?

**Draft answer:**

We bring different interests and experience, but work together through
business, mechanical, and programming teams with clear responsibilities.
Our engineering process and team systems help us stay focused and build
on what we learn. Most importantly, we want to make a lasting difference
in our community by providing amazingly fun engineering experiences
for students.

**Memory cue:** Different strengths > Work together > Lasting community difference.

**Follow-up examples:** Members' experience in 3D printing, past robotics
teams, and CAD.

**Award tags:** Judges' Choice, potentially others

**Study note:** The user selected lasting community difference through fun
engineering experiences as the central takeaway December 23, 2026. It is
the team's aspiration, not a measured lasting-impact claim or a new official
mission statement. No award fit or outcome is implied.
