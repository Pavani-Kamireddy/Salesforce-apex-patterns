public class SOQLInsideLoopBad {

    public static void processAccounts(List<Account> accounts) {
        for(Account acc: accounts) {
            List<Contact> con = [Select Id,name from Contact where AccountId = :acc.Id];
        } 
    }

}