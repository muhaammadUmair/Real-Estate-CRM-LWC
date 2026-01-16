public without sharing class Chatterfeedcontroller {
    public String RecordId { get; set; }
    public Chatterfeedcontroller(){
        if(ApexPages.currentPage().getParameters().get('RecordId') != null){
            RecordId = ApexPages.currentPage().getParameters().get('RecordId');
        }else{
            RecordId = 'a0g1k000001Ctu3AAC';
        }
    }
}