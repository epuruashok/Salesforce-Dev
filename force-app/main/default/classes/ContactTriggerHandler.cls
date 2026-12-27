public class ContactTriggerHandler {
    
    public static void afterInsertHandler(List<Contact> conList){
        ContactTriggerHelper.childContactCalculation(getAccIds(conList));
    }
    public static void afterDeleteHandler(List<Contact> conList){
        ContactTriggerHelper.childContactCalculation(getAccIds(conList));
    }
    public static void afterUndeleteHandler(List<Contact> conList){
        ContactTriggerHelper.childContactCalculation(getAccIds(conList));
    }
    public static void afterUpdateHandler(List<Contact> conList, Map<Id,Contact> oldConMap){
        Set<Id> accIds = new Set<Id>();
        for(Contact conRec : conList){
            Contact oldConRec = oldConMap.get(conRec.Id);
            if(conRec.AccountId != oldConRec.AccountId ){
                if(conRec.AccountId != null){
                    accIds.add(conRec.AccountId);
                }
                if(oldConRec.AccountId != null){
                    accIds.add(oldConRec.AccountId);   
                }
            }
            if(oldConRec.AccountId != null){
                accIds.add(oldConRec.AccountId);
            }
        }
        if(!accIds.isEmpty()){
            ContactTriggerHelper.childContactCalculation(accIds);
        }
    }    
    public static set<Id> getAccIds(List<Contact> conList){
        Set<Id> accIds = new Set<Id>();
        for(Contact conRec : conList){
            if(conRec.AccountId != null){
                accIds.add(conRec.AccountId);
            }
        }
        return accIds;
    }
}