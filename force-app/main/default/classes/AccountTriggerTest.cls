@isTest
public class AccountTriggerTest {
    
    @testSetup
    public static void testData(){
        Account accRec = new Account();
        accRec.Name = 'Testing Name';
        accRec.Phone = '97773466633';
        accRec.Description = 'Test Description';
        accRec.CustomerPriority__c = 'High';
        accRec.Rating = 'Hot';
        accRec.SLA__c = 'Gold';
        insert accRec;
    }
    @isTest
    public static void createRelatedRecordsTest(){
        Account accRec = [Select Id,Name,Phone,Description,OwnerId,CustomerPriority__c,SLA__c FROM Account];
        Contact conRec = [Select Id,AccountId,LastName,Phone,Description FROM Contact WHERE AccountId = :accRec.Id];
        Assert.areEqual(accRec.Name,conRec.LastName);
        Assert.areEqual(accRec.Id,conRec.AccountId);
        Assert.areEqual(accRec.Phone,conRec.Phone);
        Assert.areEqual(accRec.Description,conRec.Description);
        
        task taskRec = [Select WhatId,Subject,OwnerId,ActivityDate,Priority,Description FROM Task WHERE WhatId = :accRec.Id];
        Assert.areEqual(accRec.OwnerId,taskRec.OwnerId);
        Assert.areEqual(accRec.Id, taskRec.WhatId);
        Assert.areEqual(accRec.Name + ' is Created with Customer Priority ' + accRec.CustomerPriority__c + ' and SLA ' +accRec.SLA__c, taskRec.Subject);
        Assert.areEqual(accRec.Name + ' is Created with Customer Priority ' + accRec.CustomerPriority__c + ' and SLA ' +accRec.SLA__c, taskRec.Description);
        Assert.areEqual('High',taskRec.Priority);
        Assert.areEqual(System.today().addDays(7),taskRec.ActivityDate);
        
    }
}