public class MondayQueueable implements Queueable{
    ID meetingEventId;
    ID pipelinePropertyId;
    String mondayId;
    String stageName;
    public MondayQueueable(Id meetingEventId,Id pipelinePropertyId,String mondayId,String stageName){
        this.pipelinePropertyId = pipelinePropertyId;
        this.meetingEventId = meetingEventId;
        this.mondayId = mondayId;
        this.stageName = stageName;
    }
    public void execute(QueueableContext context) {
        //MondayItemsIdOperation.updateInMonday(id,mondayId,stageName,false);

        MondayItemsIdOperation.updateInMondayNew(meetingEventId,pipelinePropertyId,mondayId,stageName,false);
    }
}