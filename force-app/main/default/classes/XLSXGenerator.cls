public class XLSXGenerator {
    @AuraEnabled(Continuation=true)
    public static String generate(List<String> textList, Id recordId) {
        // Build XLSX File Content
        PageReference xlsxTemplate = page.XLSXTemplate;
        // xlsxTemplate.getParameters().put('textList', System.JSON.serialize(textList));
        xlsxTemplate.getParameters().put('oppID', recordId);
        Blob xlsxContent;
        if (Test.isRunningtest()) {
            xlsxContent = Blob.valueOf('Sample');
        } else {
            xlsxContent = xlsxTemplate.getContent();
        }

        //System.debug('xlsxContent>>>>' + EncodingUtil.base64Encode(xlsxContent));
        // Build XLSX File Frame
        // StaticResource xlsxTemplateFrame = [SELECT Body FROM StaticResource WHERE Name = 'RentRollXMLNew' LIMIT 1];
        // Zippex xlsx = new Zippex(xlsxTemplateFrame.Body);
        // //System.debug('xlsxTemplateFrame.Body>>>>' +  EncodingUtil.base64Encode(xlsxTemplateFrame.Body));
        // // Add the Content to the Frame to complete the File
        // xlsx.addFile('xl/worksheets/sheet1.xml', xlsxContent, null);

        StaticResource xlsxTemplateFrame = [SELECT Body FROM StaticResource WHERE Name = 'RentRollXMLNew' LIMIT 1];
        Zippex xlsx = new Zippex(xlsxTemplateFrame.Body);
      
        xlsx.addFile('xl/worksheets/sheet1.xml', xlsxContent, null);
        
        // Save XLSX File 
        ContentVersion cv = new ContentVersion();
        String title = 'Rent Roll' + System.Now();
        cv.Title = title;
        cv.PathOnClient = title + ' - ' + DateTime.now() + '.xlsx';
        cv.VersionData = xlsx.getZipArchive();
        insert cv;
        ContentDocument cd = [SELECT Id FROM ContentDocument WHERE LatestPublishedVersionId = :cv.Id];
        Id contentDocumentid = cd.Id;
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.LinkedEntityId = recordId;
        cdl.ContentDocumentId = contentDocumentid;
        cdl.ShareType = 'V';
        insert cdl;
        return URL.getOrgDomainUrl().toExternalForm() + '/sfc/servlet.shepherd/document/download/' + contentDocumentid;
    }

}