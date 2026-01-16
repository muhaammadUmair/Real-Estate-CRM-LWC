import { LightningElement, api } from 'lwc';
import getCoAgenets from "@salesforce/apexContinuation/ProposalClass.getCoAgenets";

export default class CoAgentCompo extends LightningElement {
    coAgentName;
    recordId;
    isNameAvailable = false;

    @api oppertunityId;
    connectedCallback() {
        getCoAgenets({ opportunityID: this.oppertunityId })
            .then(result => {
                if(result) {
                    console.log('co agent name in coAgentCompo: ' + JSON.stringify(result));
                    this.coAgentName = result;
                    this.recordId = result.Id;
                    this.coAgentName = result;
                    this.isNameAvailable = true;
                }
            });
    }
}