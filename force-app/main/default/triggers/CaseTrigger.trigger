trigger CaseTrigger on Case (before insert, before update, before delete, after insert, after update, after delete, after undelete) {
    system.debug('trigger.operationType' +trigger.operationType); // BEFORE_INSERT,AFTER_INSERT
    switch on trigger.operationType{
        when AFTER_INSERT{
            CaseTriggerHandler.afterInsertHandler(trigger.new, trigger.newMap);
        }
        when AFTER_UPDATE{

        }
        when AFTER_DELETE{
            CaseTriggerHandler.afterDeleteHandler(trigger.old, trigger.oldMap);
        }
        when AFTER_UNDELETE{
            CaseTriggerHandler.afterUndeleteHandler(trigger.new, trigger.newMap);
        }
    }

}