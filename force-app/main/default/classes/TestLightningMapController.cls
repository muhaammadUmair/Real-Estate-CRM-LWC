@isTest
public class TestLightningMapController {
    static testMethod void test() {
       Test.startTest();     
    Property__c property = new Property__c();
    property.Name = 'test';
    insert property;    
    LightningMapController.getAddressByPropertyID(property.id);
}
}