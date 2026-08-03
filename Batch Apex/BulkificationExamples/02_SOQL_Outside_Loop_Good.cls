/*****/
public with sharing class SOQLInsideLoopGood {

    public static void processAccounts(List<Account> accounts) {
        Set<Id> accIds = new Set<Id>();
        for(Account acc: accounts) {
            accIds.add(acc.Id);
        } 

        List<Contact> con = [Select Id,name from Contact where AccountId IN :accIds WITH USER_MODE];
    }

}