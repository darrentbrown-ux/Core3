-- r2925: Reduce all NPC trainer skill costs to 10% of their current value
-- Run this to adjust all skills with a non-zero cost
UPDATE skills
SET skill_money_required = CEIL(skill_money_required * 0.10)
WHERE skill_money_required IS NOT NULL 
  AND skill_money_required > 0;
