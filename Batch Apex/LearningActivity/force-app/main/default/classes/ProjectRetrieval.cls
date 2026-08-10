Public with sharing class ProjectRetrieval {

  public static void processRecords() {
    List<Project__c> projectLst = [Select id from Project__c WITH USER_MODE];
    system.debug('--'+projectLst;)
  }


}