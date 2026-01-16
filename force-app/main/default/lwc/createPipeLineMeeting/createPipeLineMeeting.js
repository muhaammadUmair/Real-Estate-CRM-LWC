import { LightningElement, wire, track } from 'lwc';
import DirectorResource from '@salesforce/resourceUrl/DirectorImages1';
import getDirector from '@salesforce/apexContinuation/pipelineProperty.getDirector';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';

/*import Meeting_Status from '@salesforce/schema/Event.Meeting_Status__c';
import Meeting_Probability from '@salesforce/schema/Event.Meeting_Probability__c';
import Meeting_Type from '@salesforce/schema/Event.Meeting_Type__c';
import Meeting_Location from '@salesforce/schema/Event.Meeting_Location__c';*/

export default class CreatePipeLineMeeting extends LightningElement {
    // Expose URL of assets included inside an archive file
    @track Steve;
    @track David;
    @track ISanchez;
    @track directorId;
    @track objectApiName = 'Event';
    Steve = DirectorResource + '/BogieGray.jpg';
    David = DirectorResource + '/DOKeefe.jpg';
    ISanchez = DirectorResource + '/ISanchez.jpg';
    //fields = [Meeting_Status, Meeting_Probability, Meeting_Type, Meeting_Location];
    handleimageonClick(event) {
        this.template
            .querySelectorAll(".radio")
            .forEach((element) => {
                console.log('event.detail.value', element.checked);
                if (element.checked) {
                    this.directorId = element.value;
                }
            });
        setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-calendly")
                    .forEach((element) => {
                        element.navigateNext();
                    });
            }.bind(this),
            1000
        );
        console.log('event.detail.value', this.directorId);
    }
    handleSuccess(event) {
        const evt = new ShowToastEvent({
            title: "Event created",
            message: "Record ID: " + event.detail.id,
            variant: "success"
        });
        this.dispatchEvent(evt);
    }
    @track directorList;
    @track SteveValue;
    @track DavidValue;
    @track ISanchezValue;
    renderedCallback() {

        getDirector()
            .then((result) => {
                if (result != null && result.length > 0) {
                    result.forEach((each) => {
                        if (each.Name == 'Steve Bogoyevac') {
                            this.SteveValue = each.Id;
                        } else if (each.Name == 'David O\'Keefe') {
                            this.DavidValue = each.Id;
                        } else if (each.Name == 'Izzy Sanchez') {
                            this.ISanchezValue = each.Id;
                        } else if (each.Name == 'Mike Kenworthy') {
                            this.SteveValue = each.Id;
                            console.log("this.SteveValue " + this.SteveValue);
                        }
                    });
                    this.directorList = result;
                    console.log("data", this.directorList)
                }
            })
            .catch((error) => {});
    }
}