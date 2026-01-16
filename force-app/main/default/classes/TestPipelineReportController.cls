@isTest
public class TestPipelineReportController {
    public static testMethod void testschedule() {
        Test.StartTest();
        PipelineReportController prc = new PipelineReportController();
        PipelineReportController.getPipelineReport();
        PipelineReportController.getId();
        PipelineReportController.getActualFee();
        PipelineReportController.getProjectedIncome();
        Test.stopTest();
    }
}