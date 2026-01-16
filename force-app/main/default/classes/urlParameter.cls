public class urlParameter {
    public String letter { get; set; }
    public urlParameter(){
        
        
        if(ApexPages.currentPage().getParameters().get('letterid') != null){
            letter = ApexPages.currentPage().getParameters().get('letterid');
            //Letter_Email__c le = new Letter_Email__c();
            System.debug('letter??  '+letter);
    		Letter_Email__c le = [Select id,Letter_Body__c,letter_url__c/*,Send_Date__c,Mailing_Name__c,Address__c,City__c,State__c,Zip__c,Property__c,Agent__c,Senior_Director__c*/ from Letter_Email__c  where id =: letter limit 1];
            String str;
            System.debug('lle??  '+le);
			if(le.Letter_Body__c != null && le.Letter_Body__c != '')
			//if(le.letter_url__c != null && le.letter_url__c != '')
            {
            	str = le.Letter_Body__c;
      			str = str.replace('<!DOCTYPE html>','');
      			str = str.replace('<html>','');
      			str = str.replace('<head>','');
      			str = str.replace('</head>','');
      			str = str.replace('<body>','');
      			str = str.replace('<div>','');
      			str = str.replace('</div>','');
      			str = str.replace('</body>','');
      			str = str.replace('</html>','');
            	/*if(le.Send_Date__c != null){
      				str = str.replace('(Date)', String.valueof(le.Send_Date__c));
            	}else{str = str.replace('(Date)', '');}
            	if(le.Mailing_Name__c !=null && le.Mailing_Name__c !=''){
               		str = str.replace('(Client Name)', le.Mailing_Name__c); 
            	}else{str = str.replace('(Client Name)', '');}
            	if(le.Address__c != null && le.Address__c != ''){
              		str = str.replace('(Address)',le.Address__c);  
            	}else{str = str.replace('(Address)','');}
      			String cityState = le.City__c+', '+le.State__c+', '+le.Zip__c; 
      			str = str.replace('(City, State ZIP)',cityState);
            	if(le.Mailing_Name__c !=null && le.Mailing_Name__c !=''){
               		str = str.replace('(Mailing Name)', le.Mailing_Name__c); 
            	}else{str = str.replace('(Mailing Name)', '');}
            	if(le.Property__c != null){
                	Property__c pro = new Property__c();
            		pro= [Select id, Name From Property__c Where id =:le.Property__c Limit 1];
            		str = str.replace('(property address)',pro.Name); 
            	}
            	else{
                	str = str.replace('(property address)','');
            	}
            	if(le.Agent__c != null){
            		User us = new User();
            		us = [Select id, Name,Phone,Email From User Where id =: le.Agent__c Limit 1];
       	    		str = str.replace('(Agent Name)',us.Name);
      				str = str.replace('(Agent Email)',us.Email);
      				if(us.Phone != null){
        				str = str.replace('(Agent Phone)',us.Phone);
      				}else{
        			str = str.replace('(Agent Phone)','');
      				}
     	 			str = str.replace('(Agent Email)',us.Email);
      				if(us.Phone !=null){
        				str = str.replace('(Agent Phone)',us.Phone);
      				}else{
        			str = str.replace('(Agent Phone)','');
      				}	    
            	}
            	else{
                	str = str.replace('(Agent Name)','');
      				str = str.replace('(Agent Email)','');
                	str = str.replace('(Agent Phone)','');
            	}
            	if(le.Senior_Director__c != null){
                	User us = new User();
                	us = [Select id, Name,Phone,Email From User Where id =: le.Senior_Director__c Limit 1];
      				str = str.replace('(Director Name)',us.Name);
            		if(us.Phone !=null){
        			str = str.replace('(Director Phone)',us.Phone);
      				}else{
        				str = str.replace('(Director Phone)','');
      				}
      				str = str.replace('(Director Email)',us.Email );
            	}
            	else{
                	str = str.replace('(Director Name)','');
                	str = str.replace('(Director Phone)','');
                	str = str.replace('(Director Email)','');
            	}*/
      			str =  str.trim();
            	letter = str;   
            }
            else{
             	letter = 'Empty Letter';    
            }
            
        	}
        else if(ApexPages.currentPage().getParameters().get('letter') != null){
			letter = ApexPages.currentPage().getParameters().get('letter');
			Letter_Preview__c le = [Select id,Letter_Body__c,letter_html__c from Letter_Preview__c where id =: letter limit 1];
			//if(le.letter_html__c != null && le.letter_html__c != '')
			if(le.Letter_Body__c != null && le.Letter_Body__c != '')
            { 
				String str;
            	str = le.Letter_Body__c;//letter_html__c;
      			str = str.replace('<!DOCTYPE html>','');
      			str = str.replace('<html>','');
      			str = str.replace('<head>','');
      			str = str.replace('</head>','');
      			/*str = str.replace('<body>','');
      			str = str.replace('<div>','');
      			str = str.replace('</div>','');
      			str = str.replace('</body>','');*/
      			str = str.replace('</html>','');
      			str =  str.trim();
            	letter = str;   
            }
            else{
             	letter = 'Empty Letter';    
            }
        }
        
    }
    
    
}