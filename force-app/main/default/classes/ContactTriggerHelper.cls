public class ContactTriggerHelper {
    public static void childContactCalculation(set<Id> accIds){
        if(accIds.isEmpty()){
            return;
        }   
        Map<Id,Integer> accIdToContactCountMap = new Map<Id,Integer>();
        for(AggregateResult ar : [SELECT Count(Id) conCount, AccountId accId FROM Contact WHERE AccountId IN :accIds GROUP BY AccountId]){
            Id accountId = (Id)ar.get('accId');
            Integer contactCount =(Integer)ar.get('conCount');
            accIdToContactCountMap.put(accountId,contactCount);
        }
        List<Account> accList = new List<Account>();
        for(Id accId : accIds){
            if(accIdToContactCountMap.containsKey(accId)){
                Integer contactCount = accIdToContactCountMap.get(accId);
                accList.add(new Account(Id = accId, Total_Child_Contacts__c = contactCount));
            }
            else{
                accList.add(new Account(Id = accId, Total_Child_Contacts__c = 0));
            }
        }
        if(!accList.isEmpty()){
            update accList;
        }
    }
}