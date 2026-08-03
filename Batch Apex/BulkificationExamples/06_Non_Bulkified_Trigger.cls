trigger NonBulkifiedTrigger on Account(Before update) {
    Account acc = Trigger.new[0];

}