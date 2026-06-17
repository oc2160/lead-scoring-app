trigger LeadScoringTrigger on Lead (before insert, before update) {
    LeadScoringHandler.calculateScore(Trigger.new);
}