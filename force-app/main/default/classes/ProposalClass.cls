public with sharing class ProposalClass {
    public ProposalClass() {}
    @AuraEnabled(continuation = true)
    public static Meeting_Event__c getProposalStatus(string opportunityID) {
        Meeting_Event__c status = [Select Meeting_Status__c, Meeting_Standing__c from Meeting_Event__c where /*recordtype.name='proposal' and*/ Opportunity__c=:opportunityID limit 1];
        system.debug('prosal status>>>>>'+ status);
        return status;
    }

    @AuraEnabled(continuation = true)
    public static void getMeetingEventId(string opportunityID) {
        //Propety_Units__c mid = [Select Meeting_Event__c from Propety_Units__c where recordtype.name='proposal' and Opportunity__c=:opportunityID limit 1];
        //return mid;
    }

    @AuraEnabled(continuation = true)
    public static Pipeline_Property__c getPriceAndFee(string pipelinePropertyId) {
        Pipeline_Property__c feeAndPrice = [Select Fee__c, Estimated_Value__c,Net_Fee__c,Proposed_Value__c from Pipeline_Property__c where 	Id=:pipelinePropertyId];
        return feeAndPrice;
    }

    @AuraEnabled(continuation = true)
    public static Meeting_Event__c getMeetingTypeAndProbability(string opportunityID) {
        Meeting_Event__c meetingTypeProbability = [Select Id,Name,Meeting_Type__c,Start_Date__c,Director__r.Name,Director__c,Director__r.SmallPhotoUrl,
                                                   Days_In_Proposal__c,Meeting_Start_Date__c,Meeting_Note__c,Meeting_Start_Time__c, Meeting_Probability__c,
                                                   Statement__c,(select Id,Agent__c,Agent__r.SmallPhotoUrl,Agent__r.Name From Co_Agents__r),CreatedById,CreatedBy.Name,CreatedBy.SmallPhotoUrl
                                                   from Meeting_Event__c where Opportunity__c=:opportunityID limit 1];
        String a = String.valueOf(meetingTypeProbability.Start_Date__c);
            String b = '';
            List<String> splitdatetime = a.split('T', 2);
            List<String> splitdatetime1 = splitdatetime[0].split(' ', 2);
            List<String> splitdate     = splitdatetime1[1].split(':', 2);
            List<String> splitdate1    = splitdate[1].split(':', 2);
            if(Integer.Valueof(splitdate[0]) > 12){
                Integer c = Integer.Valueof(splitdate[0]) - 12;
                splitdate[0] = String.valueOf(c);
                b = 'PM';
            }
            else{
                if(Integer.Valueof(splitdate[0]) == 12){
                    b = 'PM'; 
                }else{
                    b = 'AM';
                }
                if(Integer.Valueof(splitdate[0]) == 00){
                    splitdate[0] = '12';
                }
            }

            a = splitdate[0] + ':' +splitdate1[0] +' '+b;
            meetingTypeProbability.Name = a;
        return meetingTypeProbability;
    }

    @AuraEnabled(continuation = true)
    public static void insertFile(string uploadedFilesIds, String recordId) {
        try {
            List<String> uploadFilesList = new List<String>();
            if(uploadedFilesIds != null && uploadedFilesIds != '') {
                if(uploadedFilesIds.contains(',')) {
                    uploadFilesList = uploadedFilesIds.split(',');
                } else {
                    uploadFilesList.add(uploadedFilesIds);
                }
            }

            ContentDocumentLink cdl = new ContentDocumentLink();
            Set<Id> cdlIds = new Set<Id>();
            List<ContentDocumentLink> cdlList = new List<ContentDocumentLink>();
            List<ContentVersion> cvList = new List<ContentVersion>();
            if(uploadFilesList.size() > 0) {
                cvList = [Select ContentDocumentId from ContentVersion where Id IN: uploadFilesList];
                for (ContentVersion con :cvList) {
                    cdlIds.add(con.ContentDocumentId);
                }
                for (Id id: cdlIds) {
                    cdl = new ContentDocumentLink();
                    cdl.LinkedEntityId = recordId;
                    cdl.ContentDocumentId = id;
                    cdl.ShareType = 'V';
                    cdlList.add(cdl);
                }
                try {
                    if(cdlList.size() > 0) {
                        insert cdlList;
                    }
                } catch (DMLException e ) {
                    System.debug(e);
                }
            
            }
        } catch (Exception e) {
            System.debug(e);
        }   
    }

    @AuraEnabled(continuation = true)
    public static List<Co_Agent__c> getCoAgenets(string opportunityID) {
        List<Co_Agent__c> coAgents = new List<Co_Agent__c>();
        coAgents = [Select Agent__r.Name from Co_Agent__c where Pipeline__c=:opportunityID limit 1];
        return coAgents;
    }

    @AuraEnabled(continuation = true)
    public static string updateFile(List<fileUploadWrapper> updateFiles) {
        try {
            System.debug('updateFiles>>>>' + updateFiles);
            List<String> recordIds = new List<String>();
            if(updateFiles != null) {
                for (fileUploadWrapper fuw :updateFiles) {
                    recordIds.add(fuw.documentId);
                }
            }
            List<ContentVersion> cvList = new List<ContentVersion>();
            for (ContentVersion con :[Select ContentDocumentId,Category__c from ContentVersion where ContentDocumentId IN: recordIds]) {
                con.Category__c = updateFiles[0].category;
                cvList.add(con);
            }
            System.debug('cvList>>>>' + cvList);
            try {
                if(cvList.size() > 0) {
                    update cvList;
                }
                return 'File record updated successfully.';
            } catch (DMLException e ) {
                System.debug(e);
                return null;
            }
        } catch (Exception e) {
            System.debug(e);
            return null;
        }   
    }

    @AuraEnabled(continuation = true)
    public static List<ContentVersion> getDueDiligenceFiles(String recordId){
        
        List<ContentDocumentLink> CDLs = [Select ContentDocumentId 
                                          from ContentDocumentLink 
                                          where LinkedEntityId = : recordId];
        
        System.debug('CDLs::::'+CDLs);
        if(CDLs != NULL && CDLs.size() > 0){
        Set<Id> CDIdList = new Set<Id>();
        for (ContentDocumentLink nextCDL : CDLs) {
            CDIdList.add(nextCDL.ContentDocumentId); 
        }
        System.debug('CDIdList::::'+CDIdList);        
        
        List<ContentDocument> entries = [SELECT Id, Title, FileType FROM ContentDocument WHERE ContentDocument.Id IN :CDIdList];
        System.debug('entries::::'+entries);
            
        List<ContentVersion> CVmainList = new List<ContentVersion>();  
        List<ContentVersion> CVList = [SELECT Id, ContentDocumentId, isLatest, Title,Category__c,CreatedBy.Name,LastModifiedDate,ContentSize,FileExtension
                                       FROM ContentVersion 
                                       WHERE ContentDocumentId = :CDIdList AND isLatest = true];

            return CVList;
        }
        else{
            List<ContentVersion> CV = new List<ContentVersion>();
            CV = NULL;
            return CV;
        }
    }

    public class fileUploadWrapper{
        @AuraEnabled public  String documentId {get;set;}
        @AuraEnabled public  String category {get;set;}
    }
}