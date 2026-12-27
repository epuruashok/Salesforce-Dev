public with sharing class CaseTriggerHandler {

    public static void afterInsertHandler(List<Case> newCases, Map<Id,Case> newCasesMap){
        childCaseCalculation(getUniqueIds(newCases));
    }
    public static void afterDeleteHandler(List<Case> oldCases, Map<Id,Case> oldCasesMap){
        childCaseCalculation(getUniqueIds(oldCases));
    }
    public static void afterUndeleteHandler(List<Case> newCases, Map<Id,Case> newCasesMap){
        childCaseCalculation(getUniqueIds(newCases));
    }
    // this method is used for getting unique AccountIds.
    public static Set<Id> getUniqueIds(List<Case> Cases){
        Set<Id> accIds = new Set<Id>();
        for(Case caseRec : Cases){
            if(caseRec.AccountId != null){
                accIds.add(caseRec.AccountId);
            }
        }
        return accIds;
    }
    // this method is used for calculate the child cases - updated again..
    public static void childCaseCalculation(Set<Id> accIds){
        if(accIds.isEmpty()){
            return;
        }
        Map<Id,Integer> accIdToChidCasesCountMap = new Map<Id,Integer>();
        for(AggregateResult ar :[SELECT COUNT(Id) cnt, AccountId accId FROM Case WHERE AccountId IN :accIds GROUP BY AccountId]){
            Integer caseCount = (Integer)ar.get('cnt');
            Id accountId = (Id)ar.get('accId');
            accIdToChidCasesCountMap.put(accountId,caseCount);
        }
        List<Account> accList = new List<Account>();
        for(Id accId : accIds){
            if(accIdToChidCasesCountMap.containsKey(accId)){
                Integer childCasesCnt = accIdToChidCasesCountMap.get(accId);
                Account accRec = new Account();
                accRec.Id = accId;
                accRec.Total_Child_Cases__c = childCasesCnt;
                accList.add(accRec);
                //accList.add(new List<Account>(Id=accId,Total_Child_Cases__c=childCasesCnt));
            }else{
                Account accRec = new Account();
                accRec.Id = accId;
                accRec.Total_Child_Cases__c = 0;
                accList.add(accRec);
            }
        }
        if(!accList.isEmpty()){
            update accList;
        }
    }
}