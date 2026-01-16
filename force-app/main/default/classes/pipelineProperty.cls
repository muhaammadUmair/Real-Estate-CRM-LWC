public class pipelineProperty {
	@AuraEnabled(continuation=true)
    public static List<Opportunity> getPipelinePro(Id accId){
        List<Opportunity> propList = [select id, Name, Property__r.Name, AccountId
                                               from Opportunity where AccountId = : accId];
        return propList;
    }
    @AuraEnabled(continuation=true)
    public static List<User> getDirector(){
        List<User> dirList = [select id, Name from User where Title = 'Senior Managing Partner' OR Title = 'Senior Director'];
        return dirList;
    }
}