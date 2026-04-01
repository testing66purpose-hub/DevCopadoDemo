public with sharing class csvController {
    public csvController() {

    }
    @AuraEnabled(cacheable=true)
    public static List<Account> fetchRecords(){
        String key ='%'+ 'Test' +'%'; 
        return [select Id,Name,Industry,Website,Phone from Account where Name like: key limit 10];
    }
}