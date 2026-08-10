public with sharing class ProjectTriggerHandler{

    public static void validateBudget(List<Project__c> projList) {
        for(Project__c proj :projList) {
            if(proj.Budget__c != null && proj.Budget__c < 0) {
                proj.Budget__c.addError('Budget cannot not be negative');
            }
            if(proj.Status__c = 'Completed') {
                if(proj.Budget__c != null && proj.Budget__c < 10000) {
                    proj.Budget__c.addError('Budget cannot not be less than 10K');
                }
            }
        }
    }
}