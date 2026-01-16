import { LightningElement, track, api, wire } from 'lwc';
import getPipelinePro from '@salesforce/apexContinuation/pipelineProperty.getPipelinePro';


export default class PipelinePropertyComp extends LightningElement {

    @track showForm = false;
    @api OwnerID = ['0011k00000heDuBAAU', '0011k00000erX8eAAE', '0011k00000XzG18AAF', '0011k00000jVQogAAG'];
    @track isLoaded = false;
    @track ownersList = [];
    @api recordId = 'a0k1k0000027np8AAA';
    //@track propertyid = [];
    
    //@wire (getpropList, {data, error}) 
    //Opportunities;
    
      
    
    handleClick(){
        this.showForm = !this.showForm;
    }

    handleSuccess() {
        this.showForm = false;
        const selectedEvent = new CustomEvent("recordupdate");
        this.dispatchEvent(selectedEvent);
    }

    renderedCallback() {
        console.log("result1")
        if (this.isLoaded == false) {
            console.log("result2")
            this.isLoaded = true;
            this.loadAccounts();
            //this.loadProperties();
        }
    }

    loadAccounts(){
        getPipelinePro({ accId: this.OwnerID[0] }).then((result) => {
            
            this.ownersList = result;
            console.log("this.ownersListphone", this.ownersList);
            //console.log("this.propertyid", this.propertyid);
            
        })
        .catch((error) => {
            
            console.log(error);
        });
    }

    /*loadProperties(){
        getPipelinePro({ propertyid: 'a021k000005RP4UAAW' }).then((result) => {
            
            this.ownersList = result;
            //console.log("this.ownersListphone", this.ownersList);
            console.log("this.propertyid", this.propertyid);
            
        })
        .catch((error) => {
            
            console.log(error);
        });
    }*/


}