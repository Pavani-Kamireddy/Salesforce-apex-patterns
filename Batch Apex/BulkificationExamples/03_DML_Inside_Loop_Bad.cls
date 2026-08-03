public class DMLInsideLoopBad {

    public static void processAccounts(List<Account> accounts) {
        for(Account acc: accounts) {
            update acc;
        } 
    }

}