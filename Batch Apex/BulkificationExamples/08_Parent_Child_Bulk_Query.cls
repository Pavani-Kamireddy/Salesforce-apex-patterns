public with sharing class ParentChildBulkQuery {

//Parent-Child relation query

    public static void processAccounts(Set<Id> accountIds) {
        List<Account> accLst = [Select id , (Select id from Contacts) from Account
                                            Where Id in :accountIds WITH USER_MODE];

        for(Account acc :accLst) {

            for(Contact con: acc.Contacts)
        }
    }

}
