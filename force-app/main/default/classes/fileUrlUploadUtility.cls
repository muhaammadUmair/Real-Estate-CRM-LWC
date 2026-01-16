public class fileUrlUploadUtility{

    public static blob fetchFileFromExternalUrl(String extFileUrl,String contentType){
        try
        {
            System.debug('extFileUrl>>>' + extFileUrl);
            System.debug('contentType>>>' + contentType);
            Http h = new Http();
            // Instantiate a new HTTP request, specify the method (GET) as well as the endpoint
            HttpRequest req = new HttpRequest();
            req.setEndpoint(extFileUrl);
            req.setTimeout(60000);//sets maximum timeout
            req.setMethod('GET');
            HttpResponse res;
            Blob retFile;
            // Send the request, and return a response
            if(!Test.isRunningTest ()){res = h.send(req);retFile = res.getBodyAsBlob();
            }
            else{
                retFile =Blob.valueOf('Unit Test ContentVersion Body to be insert in test class for testing the');
            }
            
            //System.debug('getStatusCode>>>' + res.getStatusCode());
            //System.debug('getStatus>>>' + res.getStatus());

            return retFile;
        }
        catch(System.CalloutException e)
        {
            System.debug('Error-' + e.getMessage());   
            return null;
        }
    }
    
    public static void createAttachment(blob fileContent, String recordId, String fileType,String fileName){

        ContentVersion conVer = new ContentVersion();
        //List<ContentVersion> conVers = List<ContentVersion>(); 
        conVer.ContentLocation = 'S'; // S specify this document is in SF, use E for external files
        conVer.PathOnClient = fileName; // The files name, extension is very important here which will help the file in preview.
        conVer.Title = fileName; // Display name of the files
        conVer.VersionData = fileContent; // converting your binary string to Blog
        conVer.FirstPublishLocationId =  recordId;
        if(!Test.isRunningTest ()){insert conVer;}
    }


    @future(callout=true)
    public static void saveFile(String recordId,String value){

        System.debug('saveFile>>>>' + recordId +  value);

        string[] allFiles = value.split(',');
        string lastFileUploaded = allFiles[allFiles.size()-1];
        String response = OpportunityService.queryAssetPublicUrlMondayNew(lastFileUploaded);
        if(response != 'No found'){
            System.debug('response'+response);
            mondayWebhookJSONApexFiles mondayWebhookData2 = mondayWebhookJSONApexFiles.parse(response);
            System.debug('mondayWebhookData2'+mondayWebhookData2);
            for (mondayWebhookJSONApexFiles.cls_assets asset : mondayWebhookData2.data.assets) {
                if(asset.public_url != null)
                {
                    Blob fileContent = fileUrlUploadUtility.fetchFileFromExternalUrl(asset.public_url,asset.name);
                    if(fileContent != null)
                    {
                        fileUrlUploadUtility.createAttachment(fileContent,recordId, '',asset.name);
                    }
                }
            }
        }
    }
}