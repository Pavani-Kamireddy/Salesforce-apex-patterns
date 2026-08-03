public class MapsForBulkification {

  // Seperate query + Maps

    public static void processAccounts(List<Account> accounts) {
        Set<Id> accIds = new Set<Id>();
        for(Account acc: accounts) {
            accIds.add(acc.Id);
        } 

        List<Contact> contacList = [Select Id,name from Contact where AccountId IN :accIds];

        /*for(Account acc: accounts) {
            for(Contact con: contacList) {
                //update field on account
            }
        }*/

        List<Id, List<Contact>> accIdToCntactMap = new List<Id, List<Contact>>();

        for(Contact con: contacList) {
            if(!accIdToCntactMap.contains(con.AccountId)) {
                accIdToCntactMap.put(acc.AccountId, new List<Contact>());
            }
            accIdToCntactMap.get(con.AccountId).add(con);
        }

        for(Account acc: accounts) {
            List<Contact> conLst = accIdToCntactMap.get(acc.Id);
        }
    }

}