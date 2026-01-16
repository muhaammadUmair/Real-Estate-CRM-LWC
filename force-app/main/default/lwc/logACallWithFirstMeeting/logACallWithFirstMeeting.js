import { LightningElement, api, track } from 'lwc';

export default class LogACallWithFirstMeeting extends LightningElement {
    @track properties = true;
    @track logACallId;

    @api handleScroll() {
        this.logACallId = this.template.querySelector('[data-id="logACall"]');
    }
}