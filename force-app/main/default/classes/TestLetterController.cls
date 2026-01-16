@isTest
public class TestLetterController{
    public static testMethod void testschedule()
    {
        Letter_Email__c le = new Letter_Email__c();
        le.Name = 'test';
        insert le;
        
        LetterController LC = new LetterController();
        LetterController.Getletter();
        LetterController.GetFilteredLetter(true);
        }
}