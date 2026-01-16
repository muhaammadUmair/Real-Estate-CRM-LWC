import { LightningElement, api } from 'lwc';

export default class Spinner extends LightningElement {
    loaded = false;
    @api
    showSpinner() {
        this.loaded = true;
    }
    @api
    hideSpinner() {
        this.loaded = false;
    }
}