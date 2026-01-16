import { LightningElement } from 'lwc';

export default class StatementsHistoryAndManage extends LightningElement {
    value = ['statement'];

    get options() {
        return [
            { label: 'Statement', value: 'statement' }
        ];
    }

    get selectedValues() {
        return this.value.join(',');
    }

    handleChange(e) {
        this.value = e.detail.value;
    }
}