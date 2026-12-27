public with sharing class AccountTriggerHandler {
    
    // Whenever new account is created with CustomerPriority__c is High and SLA__c is Gold and Rating is Hot
    // We need to create a child contact and related task assigned to account owner is updated.
    public static void createRelatedRecords(List<Account> accList){
        List<Contact> conList = new List<Contact>();
        List<Task> taskList = new List<Task>();
        for(Account accRec : accList){
            if(accRec.CustomerPriority__c == 'High' && accRec.SLA__c == 'Gold' && accRec.Rating =='Hot'){
                conList.add(createChildContact(accRec));
                taskList.add(createChildTask(accRec));
            }
        }
        if(!conList.isEmpty()){
            insert conList;
        }
        if(!taskList.isEmpty()){
            insert taskList;
        }
    }
    
    public static Contact createChildContact(Account accRec){
        Contact conRec = new Contact();
        conRec.AccountId = accRec.Id;
        conRec.LastName = accRec.Name;
        conRec.Phone = accRec.Phone;
        conRec.Description = accRec.Description;
        return conRec;
    }
    public static Task createChildTask(Account accRec){
       
        Task taskRec = new Task();
        taskRec.WhatId = accRec.Id;
        taskRec.Subject = accRec.Name + ' is Created with Customer Priority ' + accRec.CustomerPriority__c + ' and SLA ' +accRec.SLA__c;
        taskRec.OwnerId = accRec.OwnerId;
        taskRec.ActivityDate = System.today().addDays(7);
        taskRec.Priority = 'High';
        taskRec.Description = accRec.Name + ' is Created with Customer Priority ' + accRec.CustomerPriority__c + ' and SLA ' +accRec.SLA__c;
        return taskRec;
    }
}
