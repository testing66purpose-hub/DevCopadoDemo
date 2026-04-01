public class MyDemo {
    //public static void countContacts(){
    //Parent to Child SOQL
  	/*  
    List<Account> accList=
            [SELECT Id,Name,TotalAmount__c,(SELECT Id,FirstName,LastName,Amount__c FROM Contacts) 
            FROM Account 
            WHERE CreatedDate=THIS_MONTH];
    
    if(!accList.isEmpty())
        for(Account acc:accList){
        	acc.Total_Contacts__c=acc.Contacts.size();
             System.debug(acc.Total_Contacts__c);
             System.debug(acc.Contacts);
        }

 
    if(!accList.isEmpty())
        update accList;
     System.debug(accList);
    
     } */
    
 //Child to Parent SOQL   
 /*
 List<Contact> conList=[Select Id,FirstName,Phone,Account.Phone 
                        From Contact 
                        Where AccountID!=null];
 if(!conList.isEmpty())
     for(Contact  con:ConList)
     		if(con.phone==null)
     		  con.Phone=con.Account.Phone;
         
    
 if(!conList.isEmpty())
     update conList;

     } */
    
public static void countTotalAmounts(){
        
     List<Account> accWithContacts=[SELECT Id,TotalAmount__c,
                                      (SELECT Id,Amount__c FROM Contacts) 
                                      FROM Account 
                                      WHERE CreatedDate=THIS_YEAR];
       System.debug(accWithContacts); 
    if(!accWithContacts.isEmpty()){
            for(Account acc:accWithContacts){
                Decimal totalAmt=0;
                for(Contact con: acc.Contacts){
                    //acc.Total_Contacts__c=acc.Contacts.size();

                    totalAmt+=con.Amount__c;
                }
                acc.TotalAmount__c=totalAmt;
            }
   }
		
        
        if(!accWithContacts.isEmpty())
            update accWithContacts;
		
      	        	
    }	  
    
    public static void createOppOnAccount(){
        List<Account> accList = [Select Id,Name FROM Account WHERE CreatedDate=THIS_YEAR];
        List<Opportunity> oppToBeCreated = new List<Opportunity>();
        
        System.debug(accList);
        /*
        if(!accList.size()){
            
        } */
        
        if(!accList.isEmpty()){
            for(Account acc:accList){
                Opportunity opp = new  Opportunity();
                opp.name=acc.name;
                opp.CloseDate=System.today();
                opp.StageName='Prospecting';
                opp.AccountId=acc.Id;
                oppToBeCreated.add(opp);
            }
        }
        System.debug(oppToBeCreated);
        if(oppToBeCreated.size()>0){
            insert oppToBeCreated;
        }
        
    }
    
    /*public static void updateAccountPhone(){
        List<Account> accList=[Select Id, Name from Account where CreatedDate=THIS_MONTH] ;
        
        if(accList.size()>0){
            for(Account acc:accList){
    			acc.Phone='1234567890';             
            }
        }
        
        if(!accList.isEmpty())
            update accList;
    }
    */
    
    /*public static void updateAccountPhone(){
        List<Account> accList = new List<Account>();
        
        for(Account acc:[Select Id, Name From Account Where CreatedDate=THIS_MONTH]){
            acc.Phone='0987654321';
            accList.add(acc);    
        }
 		
        if(!accList.isEmpty()){
            update accList;
        }
        
    }*/
    
    public static void updateOpps(){
        List<Opportunity> oppList=
            [Select Id,Name,StageName,CloseDate from Opportunity Where CreatedDate=THIS_WEEK];
        
        if(!oppList.isEmpty()){
            for(Opportunity opp: oppList){
                if(opp.StageName=='Closed Won'){
                    opp.Description='Opportunity is Closed Won.'; 
                } else if(opp.StageName=='Closed Lost'){
                    opp.Description='Opportunity is Closed Lost.';
                }   
            }
        }
        
        if(!oppList.isEmpty())
            update oppList;
    }	
    
    public static void countContacts(){
        List<Account> accList=
            [Select Id,Name,(Select Id, FirstName, LastName from Contacts) from Account Where CreatedDate=THIS_MONTH];
        
        if(!accList.isEmpty()){
            for(Account acc:accList){
                acc.Total_Contacts__c=acc.Contacts.size();
            }
        }
        if(!accList.isEmpty())
            update accList;
    }
    
    public static void copyAccountPhoneToContact(){
        List<Contact> conList = [Select Id,FirstName,Phone,Account.Phone 
                                 From Contact 
                                 Where AccountId!=null];
        
        if(!conList.isEmpty()){
            for(Contact con:conList){
                if(con.Phone==null){
                    con.Phone=con.Account.Phone;
                }
            }
        }
        
        if(!conList.isEmpty()){
            update conList;
        }
        
    }
    
    /*
    public static void countTotalAmounts(){
        List<Account> accWithContacts=[Select Id,TotalAmount__c,(Select Id,Amount__c From Contacts)
                                       From Account 
                                       Where CreatedDate=LAST_YEAR];
        
        if(!accWithContacts.isEmpty()){
            for(Account acc:accWithContacts){
                Decimal totalAmt=0;
                for(Contact con: acc.Contacts){
                    totalAmt+=con.Amount__c;
                }
                acc.TotalAmount__c=totalAmt;
            }
        }
        
        
        if(!accWithContacts.isEmpty())
            update accWithContacts;
        
    }*/
    
}