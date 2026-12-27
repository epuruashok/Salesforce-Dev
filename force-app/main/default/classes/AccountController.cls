public with sharing class AccountController {

    @AuraEnabled(cacheable=true)
    public static List<Account> getAccounts(String searchKey) {
        //Checking string is blank, trimming white spaces by Ashok.
        // This is just for testing or learning github
        String key = String.isBlank(searchKey) ? '%' : '%' + searchKey.trim() + '%';

        return [
            SELECT Id, Name, Industry, Phone, AnnualRevenue, Owner.Name
            FROM Account
            WHERE Name LIKE :key
            WITH USER_MODE
            ORDER BY Name
            LIMIT 50
        ];
    }
    // this comment added from Github
    @AuraEnabled(cacheable=true)
    public static List<Account> getAccountsInfo(){
        try {
            return [SELECT Id,Name,Rating,Industry FROM Account];
        } catch (Exception e) {
            throw new AuraHandledException(e.getMessage());
        }
    }
}
