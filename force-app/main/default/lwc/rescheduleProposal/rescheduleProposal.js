import { LightningElement, track, api } from 'lwc';

export default class RescheduleProposal extends LightningElement {
    @track isRescheduleProposal = false;
    @track isCancel = false;
    @api isFix;
    handleRescheduleProposal() {
        let pubsubCmp = this.template.querySelector('.first-event');
        pubsubCmp.timeout = 1000;
        //hideSpinner(this);
        pubsubCmp.publish('RESCHEDULE');
        /*isRescheduleProposal
        this.isRescheduleProposal = true;
        setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-first-meeting-detail")
                    .forEach((element) => {
                        element.handleReschedule();
                    });
            }.bind(this),
            1000
        );*/
    }



    handleCancel() {
        this.isCancel = true;
    }

    handleClosePopup() {
        this.isRescheduleProposal = false;
        this.isCancel = false;
        /*setTimeout(
            function() {
                this.template
                    .querySelectorAll("c-first-meeting-detail")
                    .forEach((element) => {
                        element.handleClosePopup();
                    });
            }.bind(this),
            1000
        );*/
    }

    compoId = '';
    @api isResceduleShow = false;
    @api assignIdToQuickLinkButton() {
        this.isResceduleShow = true;
        this.compoId = this.template.querySelector('[data-id="rescheduleProposal"]');
        console.log('Reschdeule Proposal ID: ' + this.compoId);
        this.compoId.scrollIntoView({behavior: "smooth", block: "top", inline: "nearest"});
    }

    clickUnfix() {
        this.isFix = false;
        this.isResceduleShow = false;
        this.compoId = '';
        this.compoId.scrollIntoView({behavior: "smooth", block: "top", inline: "nearest"});
    }
}