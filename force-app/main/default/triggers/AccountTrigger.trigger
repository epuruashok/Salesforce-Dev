trigger AccountTrigger on Account (after insert) {
    switch on trigger.operationType{
        when AFTER_INSERT{
            AccountTriggerHandler.createRelatedRecords(trigger.new);
        }
    }
}