trigger OwnerPhoneTrigger on Owner_Phone__c (after update,before insert) {
    if(trigger.isAfter && (Trigger.Isupdate))
    {
        boolean checkPrimary = true;
        Property__c pro = new Property__c();
        Set<Account> ownerSet = new Set<Account>();
        List<Account> ownerList = new List<Account>();
        Set<String> owners = new Set<String>();
        String ownerid;
        String phoneOwnerID;
        String updatedProperty;
        String phone;
        Boolean check = true;
        String statusBad = '';
        integer countGood = 0;
        integer countNew = 0;
        String goodPhoneno;
        Boolean checkGoodPhoneno = false;
        Account acc = new Account();
        list<FeedItem> lstFeedItem = new  list<FeedItem>();
        for(Owner_Phone__c op: Trigger.New)
        {
        	if(op.Notes__c != trigger.oldMap.get(op.Id).Notes__c )
            {
                FeedItem objFeedItem = new FeedItem();
                objFeedItem.ParentId = op.Id;
                objFeedItem.Body = 'Status change reason '+ op.Notes__c;
                objFeedItem.Type = 'TextPost';
                //objFeedItem.NetworkScope = 'AllNetworks';
                System.debug('objFeedItem'+objFeedItem);
                lstFeedItem.add(objFeedItem);
            }
	        ownerSet = new Set<Account>();
    	    ownerList = new List<Account>();
            if(op.Phone_Status__c == 'Bad') 
            {
                statusBad = 'Bad';
                acc = new Account();
                acc.Id = op.Owner__c;
                if(op.Primary_Number__c == op.Phone__c)
                {
        			List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
 		            ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c =: op.Owner__c AND (Phone_Status__c = 'Good' or Phone_Status__c = 'New')];
                    if(ownerPhone.size() > 0)
                    {
                        for(Owner_Phone__c opc : ownerPhone)
                        {
                            if(opc.Phone_Status__c == 'Good')
                            {
                                countGood++;
                            }
                            else if(opc.Phone_Status__c =='New')
                            {
                                countNew++;
                            }
                        }
                        if(countGood > countNew)
                        {
                            if(checkGoodPhoneno == true)
                            {
                                for(Owner_Phone__c opc : ownerPhone)
                                {
                                    if(opc.Phone__c != null && opc.Phone__c != '')
                                    {
                                       goodPhoneno = opc.Phone__c;
                                       checkGoodPhoneno = true;
                                    }
                                }
                            }  
                        }
                        else
                        {
                            acc.Display_Phone__c = 'New';
                        }
                    }
                    else
                    {
                        acc.Display_Phone__c = '';
                    }
                    acc.Primary_Phone__c = '';
                	acc.IsPrimary__c = false;
                }
                else if(op.Primary_Number__c == null || op.Primary_Number__c == '')
                {
                    List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
 		            ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c =: op.Owner__c AND (Phone_Status__c = 'Good' or Phone_Status__c = 'New')];
                    if(ownerPhone.size() > 0 )
                    {
                        for(Owner_Phone__c opc : ownerPhone)
                        {
                            if(opc.Phone_Status__c == 'Good')
                            {
                                countGood++;
                            }
                            else if(opc.Phone_Status__c =='New')
                            {
                                countNew++;
                            }
                        }
                        System.debug('countGood'+countGood);
                        System.debug('countNew'+countNew);
                        if(countGood > countNew)
                        {
                            if(checkGoodPhoneno == true)
                            {
                                for(Owner_Phone__c opc : ownerPhone)
                                {
                                    if(opc.Phone__c != null && opc.Phone__c != '')
                                    {
                                       goodPhoneno = opc.Phone__c;
                                       checkGoodPhoneno = true;
                                    }
                                }
                            }            
                        }
                        else
                        {
                            acc.Display_Phone__c = 'New';
                        }
                    }
                    else
                    {
                        acc.Display_Phone__c = '';
                    }
                }
                if(op.Attempt_Date__c != null)
                {
                   acc.Attempt_Date__c = op.Attempt_Date__c; 
                }
                ownerSet.add(acc);
                checkPrimary = false;
                System.debug('checkPrimaryinBad'+checkPrimary);
            }
            else if(op.Phone_Status__c == 'Good')
            {
                statusBad = 'Good';
            }
            else if(op.Phone_Status__c == 'New')
            {
                statusBad = 'New';
                acc = new Account();
                acc.Id = op.Owner__c;
                if(op.Primary_Number__c == op.Phone__c)
                {
                    List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
 		            ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c =: op.Owner__c AND (Phone_Status__c = 'Good' or Phone_Status__c = 'New')];
                    if(ownerPhone.size() > 0)
                    {
                        for(Owner_Phone__c opc : ownerPhone)
                        {
                            if(opc.Phone_Status__c == 'Good')
                            {
                                countGood++;
                            }
                            else if(opc.Phone_Status__c =='New')
                            {
                                countNew++;
                            }
                        }
                        if(countGood > countNew)
                        {
                            if(checkGoodPhoneno == true)
                            {
                                for(Owner_Phone__c opc : ownerPhone)
                                {
                                    if(opc.Phone__c != null && opc.Phone__c != '')
                                    {
                                       goodPhoneno = opc.Phone__c;
                                       checkGoodPhoneno = true;
                                    }
                                }
                            }
                        }
                        else
                        {
                            acc.Display_Phone__c = 'New';
                        }
                    }
                    else
                    {
                        acc.Display_Phone__c = '';
                    }
                    acc.Primary_Phone__c = '';
                	acc.IsPrimary__c = false;
                }
                else if(op.Primary_Number__c == null || op.Primary_Number__c == '')
                {
                    List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
 		            ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c =: op.Owner__c AND (Phone_Status__c = 'Good' or Phone_Status__c = 'New')];
                    if(ownerPhone.size() > 0)
                    {
                        for(Owner_Phone__c opc : ownerPhone)
                        {
                            if(opc.Phone_Status__c == 'Good')
                            {
                                countGood++;
                            }
                            else if(opc.Phone_Status__c =='New')
                            {
                                countNew++;
                            }
                        }
                        if(countGood > countNew)
                        {
                            if(checkGoodPhoneno == true)
                            {
                                for(Owner_Phone__c opc : ownerPhone)
                                {
                                    if(opc.Phone__c != null && opc.Phone__c != '')
                                    {
                                       goodPhoneno = opc.Phone__c;
                                       checkGoodPhoneno = true;
                                    }
                                }
                            }            
                        }
                        else
                        {
                            acc.Display_Phone__c = 'New';
                        }
                    }
                    else
                    {
                        acc.Display_Phone__c = '';
                    }
                }
                if(op.Attempt_Date__c != null)
                {
                   acc.Attempt_Date__c = op.Attempt_Date__c; 
                }
                ownerSet.add(acc);
                checkPrimary = false;
                System.debug('checkPrimaryinNew'+checkPrimary);
            }
            phoneOwnerID = op.id; 
            ownerid = op.Owner__c;
            phone = op.Phone__c;
            owners.add(op.Owner__c);
            System.debug('checkPrimary'+checkPrimary);
            if(checkPrimary)
            {	System.debug('op.IsPrimary__c'+op.IsPrimary__c);
             	System.debug('op.currentUpdatedProperty__c'+op.currentUpdatedProperty__c);
				if(op.IsPrimary__c == true)
                {
                    System.debug('??PrimaryNumber1??'+op.Primary_Number__c);
                    acc = new Account();
                    acc.Id = op.Owner__c;
                    acc.Primary_Phone__c = op.Phone__c;
                    acc.IsPrimary__c = true;
                    acc.Display_Phone__c = op.Phone__c;
                    if(op.Attempt_Date__c != null)
                    {
                   		acc.Attempt_Date__c = op.Attempt_Date__c; 
                	}
                    ownerSet.add(acc);
                    pro.Id = op.currentUpdatedProperty__c;
                    pro.Title_Owner__c = op.Owner__c;
                }
                else
                {
                    acc = new Account();
                    acc.Id = op.Owner__c;
                    acc.Display_Phone__c = op.Phone__c;
                    if(op.Attempt_Date__c != null)
                    {
                   		acc.Attempt_Date__c = op.Attempt_Date__c; 
                	}
                    ownerSet.add(acc);
                    pro.Id = op.currentUpdatedProperty__c;
                    pro.Title_Owner__c = op.Owner__c;
                }
            }
        }
        insert lstFeedItem;
        if(pro.id != null){
        update pro;    
        }
        
        if(ownerSet.size() > 0)
        {
            System.debug('??ownerSet??'+ownerSet);
            for(Account a : ownerSet)
            {
                ownerList.add(a);
            }
            System.debug('??ownerList??'+ownerList);
            update ownerList;
        }
        List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
        List<Owner_Phone__c> ownerPhoneList = new List<Owner_Phone__c>();
        List<Owner_Phone__c> ownerPhoneLists = new List<Owner_Phone__c>();
 		/*ownerPhone = [Select id,Phone__c,Phone_Status__c from Owner_Phone__c where Owner__c =:  ownerid  AND id <> :phoneOwnerID AND Phone_Status__c = 'Good'];
        System.debug('?????ownerPhone'+ownerPhone);
        if(ownerPhone.size() == 1){
            for(Owner_Phone__c opc : ownerPhone){
                opc.IsPrimary__c = true;
                ownerPhoneLists.add(opc);
            }
            update ownerPhoneLists;
        }
        ownerPhone = new List<Owner_Phone__c>();
        ownerPhoneList = new List<Owner_Phone__c>();
        ownerPhoneLists = new List<Owner_Phone__c>();*/
        if(statusBad == 'Bad')
        {
            Account acc1 = new Account();
            ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c,Owner__c,IsPrimary__c from Owner_Phone__c where Phone__c =: phone AND id <> :phoneOwnerID AND Phone_Status__c <> 'Bad'];
            System.debug('??Phone1??'+ownerPhoneList);
            if(ownerPhoneList.size() > 0)
            {
                for(Owner_Phone__c opc : ownerPhoneList)
                {
                    acc1 = new Account();
                    acc1.id = opc.Owner__c;
                    opc.Phone_Status__c = 'Bad';
                    opc.IsPrimary__c = false;
                    ownerPhoneLists.add(opc);
                }
                if(ownerPhoneLists.size() > 0)
                {
                    System.debug('??Phone1??'+ownerPhoneLists);
                    update ownerPhoneLists;
                }
                ownerPhoneList = new List<Owner_Phone__c>();
                ownerPhoneLists = new List<Owner_Phone__c>();
            }   
        }
        else if(statusBad == 'Good')
        {
         	ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Phone__c =: phone AND id <> :phoneOwnerID AND Phone_Status__c <> 'Good'];
            System.debug('??Phone1??'+ownerPhoneList);
            if(ownerPhoneList.size() > 0)
            {
                for(Owner_Phone__c opc : ownerPhoneList)
                {
                    opc.Phone_Status__c = 'Good';
                    ownerPhoneLists.add(opc);
                }
                if(ownerPhoneLists.size() > 0)
                {
                    System.debug('??Phone1??'+ownerPhoneLists);
                    update ownerPhoneLists;
                }
                ownerPhoneList = new List<Owner_Phone__c>();
                ownerPhoneLists = new List<Owner_Phone__c>();
            }   
        }
        else if(statusBad == 'New')
        {
         	ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Phone__c =: phone AND id <> :phoneOwnerID AND Phone_Status__c <> 'New'];
            System.debug('??Phone1??'+ownerPhoneList);
            if(ownerPhoneList.size() > 0)
            {
                for(Owner_Phone__c opc : ownerPhoneList)
                {
                    opc.Phone_Status__c = 'New';
                    ownerPhoneLists.add(opc);
                }
                if(ownerPhoneLists.size() > 0)
                {
                    System.debug('??Phone1??'+ownerPhoneLists);
                    update ownerPhoneLists;
                }
                ownerPhoneList = new List<Owner_Phone__c>();
                ownerPhoneLists = new List<Owner_Phone__c>();
            }   
        }
        ownerPhone = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Owner__c =: ownerid ];
        System.debug('??ownerPhone??'+ownerPhone);
       
        for(Owner_Phone__c opc :ownerPhone)
        {
            if(opc.currentUpdatedProperty__c != null && opc.currentUpdatedProperty__c !='' )
            {
                System.debug('??opc.currentUpdatedProperty__c??'+opc.currentUpdatedProperty__c);
                updatedProperty = opc.currentUpdatedProperty__c;
                opc.currentUpdatedProperty__c = '';
                ownerPhoneLists.add(opc);
            }
        }
        update ownerPhoneLists;
        System.debug('??ownerPhone??'+ownerPhoneLists);
        List<Property_Owner__c> rec =new List<Property_Owner__c>();
        if( updatedProperty != null && updatedProperty != '')
        {
        	rec = [Select Owners__c,Property__r.Title_Owner__c from Property_Owner__c where Property__c =: updatedProperty ];            
            System.debug('??rec??'+rec);
            List<ID> oIDS = new List<ID>();
            String primaryOwner;
            for(Property_Owner__c oid: rec)
            {
                oIDS.add(oid.Owners__c);
                primaryOwner = oid.Property__r.Title_Owner__c;
            }
            System.debug('??primaryOwner??'+primaryOwner);
            ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Owner__c IN : oIDS AND Phone_Status__c != 'Bad'];
            System.debug('??ownerPhoneList??'+ownerPhoneList);
            Account acc1 = new Account();
            if(ownerPhoneList.size() == 0)
            {
                acc1.id = primaryOwner;
                acc1.Status__c = 'Unreachable w/ Provided Info';
                acc1.Display_Phone__c = '';
                System.debug('updateacc1??'+acc1);
                update acc1;
            }
            else if(ownerPhoneList.size() > 0)
            {
                acc1.id = primaryOwner;
                acc1.Status__c = 'Open';
                update acc1;
            }
    	}
    }
    if(trigger.isbefore && (Trigger.Isinsert))
    {
        Account acc = new Account();
        List<Owner_Phone__c> ownerPhoneList = new List<Owner_Phone__c>();
        Set<Account> ownerSet = new Set<Account>();
        List<Account> ownerList = new List<Account>();
        for(Owner_Phone__c op: Trigger.New)
        {
            if(op.Phone_Status__c == null || op.Phone_Status__c == '')
            {
                op.Phone_Status__c = 'New';
                String updatedProperty;        
                System.debug('op.currentUpdatedProperty__c'+op.currentUpdatedProperty__c);
                updatedProperty = op.currentUpdatedProperty__c;       
                List<Property_Owner__c> rec =new List<Property_Owner__c>();
                if( updatedProperty != null && updatedProperty != '')
                {
                    System.debug('op.currentUpdatedProperty__c1'+op.currentUpdatedProperty__c);
                    rec = [Select Owners__c,Property__r.Title_Owner__c from Property_Owner__c where Property__c =: updatedProperty ];    
                    List<ID> oIDS = new List<ID>();
                    String primaryOwner;
                    for(Property_Owner__c oid: rec)
                    {
                        oIDS.add(oid.Owners__c);
                        primaryOwner = oid.Property__r.Title_Owner__c;
                    }
                    ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Owner__c IN : oIDS AND Phone_Status__c != 'Bad'];
                    System.debug('??ownerPhoneList??'+ownerPhoneList);
                    Account acc1 = new Account();
                    if(ownerPhoneList.size() == 0)
                    {
                        acc1.id = primaryOwner;
                        acc1.Status__c = 'Open';
                        acc1.Display_Phone__c = '';
                        System.debug('updateacc1??'+acc1);
                        update acc1;
                    }
                    else if(ownerPhoneList.size() > 0)
                    {
                        acc1.id = primaryOwner;
                        acc1.Status__c = 'Open';
                        update acc1;
                    }
                    if(op.Primary_Number__c == null && op.Primary_Number__c == '')
                    {
                        acc.Display_Phone__c = op.Phone__c;
                    }
                }
            }
            if(op.Phone_Status__c == 'Good')
            {
                String updatedProperty;        
                updatedProperty = op.currentUpdatedProperty__c;       
                List<Property_Owner__c> rec =new List<Property_Owner__c>();
                if( updatedProperty != null && updatedProperty != '')
                {
                    rec = [Select Owners__c,Property__r.Title_Owner__c from Property_Owner__c where Property__c =: updatedProperty ];    
                    List<ID> oIDS = new List<ID>();
                    String primaryOwner;
                    for(Property_Owner__c oid: rec)
                    {
                        oIDS.add(oid.Owners__c);
                        primaryOwner = oid.Property__r.Title_Owner__c;
                    }
                    ownerPhoneList = [Select id,Phone__c,Phone_Status__c,currentUpdatedProperty__c from Owner_Phone__c where Owner__c IN : oIDS AND Phone_Status__c != 'Bad'];
                    System.debug('??ownerPhoneList??'+ownerPhoneList);
                    Account acc1 = new Account();
                    if(ownerPhoneList.size() == 0)
                    {
                        acc1.id = primaryOwner;
                        acc1.Status__c = 'Open';
                        acc1.Display_Phone__c = '';
                        System.debug('updateacc1??'+acc1);
                        update acc1;
                    }
                    else if(ownerPhoneList.size() > 0)
                    {
                        acc1.id = primaryOwner;
                        acc1.Status__c = 'Open';
                        update acc1;
                    }
                    if(op.Primary_Number__c == null && op.Primary_Number__c == '')
                    {
                        acc.Display_Phone__c = op.Phone__c;
                    }
                }
                if(op.IsPrimary__c == true)
                {
                    List<Owner_Phone__c> ownerPhone = new List<Owner_Phone__c>();
                    ownerPhone = [Select id,Phone__c,IsPrimary__c from Owner_Phone__c where Owner__c =: op.Owner__c];    
                    acc = new Account();
                    acc.Id = op.Owner__c;
                    acc.Primary_Phone__c = op.Phone__c;
                    acc.IsPrimary__c = true;
                    ownerSet.add(acc);
                }
            }
        }  
        if(ownerSet.size() > 0)
        {
            System.debug('??ownerSet??'+ownerSet);
            for(Account a : ownerSet)
            {
                ownerList.add(a);
            }
            System.debug('??ownerList??'+ownerList);
            update ownerList;
        }
    }
}