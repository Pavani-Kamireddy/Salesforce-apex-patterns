trigger BulkifiedTrigger on Account(Before update) {
    List<Account> accLst = Trigger.new;

}