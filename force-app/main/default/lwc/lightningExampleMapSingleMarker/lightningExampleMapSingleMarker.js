import { LightningElement, api, track, wire } from 'lwc';
import getAddressByPropertyID from "@salesforce/apex/LightningMapController.getAddressByPropertyID";


export default class LightningExampleMapSingleMarker extends LightningElement {
    @api recordId;
    @track ownersList;
    @track error;

    mapMarkers = [];
    @track mapPropertyMarker = [];
    @wire(getAddressByPropertyID, { pid: '$recordId' })
    wiredMap({ error, data }) {
        if (data) {
            console.log("this.recordId " + this.recordId);
            this.ownersList = data;
            console.log(this.ownersList);
            this.mapMarkers = [];
            this.populateMarkers();
            this.error = undefined;
        } else if (error) {
            this.error = error;
            console.log(">>> error... " + this.error);
            this.record = undefined;
        }
    }
    zoomLevel = 18;

    populateMarkers() {
        console.log("this.ownersList ");
        console.log(this.ownersList);
        for (let i = 0; i < this.ownersList.length; i++) {
            const result = this.ownersList[i].Is_Reonomy_Updated__c;
            if (result === false) {
                this.mapMarkers.push({
                    location: {
                        Street: this.ownersList[i].Title_Address_Number__c + ' ' +
                            this.ownersList[i].Title_Street_Prefix__c + ' ' +
                            this.ownersList[i].Title_Street__c,
                        City: this.ownersList[i].Title_City__c,
                        State: this.ownersList[i].Title_State__c,
                        PostalCode: this.ownersList[i].Title_Zip_Code__c
                    },

                    title: this.ownersList[i].Title_Use_Code_Description__c,
                    description: 'Landmark, historic home & office of the United States president, with tours for visitors.',
                });
            } else {
                this.mapMarkers.push({
                    location: {
                        Street: this.ownersList[i].Title_Address_Number__c + ' ' +
                            this.ownersList[i].Title_Street_Prefix__c + ' ' +
                            this.ownersList[i].Title_Street__c,
                        City: this.ownersList[i].Title_City__c,
                        State: this.ownersList[i].Title_State__c,
                        PostalCode: this.ownersList[i].Title_Zip_Code__c
                    },

                    title: this.ownersList[i].Title_Use_Code_Description__c,
                    description: 'Landmark, historic home & office of the United States president, with tours for visitors.',
                });
            }

            this.mapPropertyMarker = this.mapMarkers;
            console.log(this.mapMarkers);
            console.log("result" + result);

        }

    }

}