import { LightningElement, track } from 'lwc';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import createLead from '@salesforce/apex/LeadCaptureController.createLead';

export default class LeadCaptureForm extends LightningElement {
    @track isLoading = false;
    @track message = '';
    @track messageClass = '';

    handleSubmit() {
        const inputs = this.template.querySelectorAll('lightning-input');
        const leadData = {};
        let allValid = true;
        inputs.forEach(input => {
            console.log('Input : ', input);
            leadData[input.name] = input.value;
            if (!input.checkValidity()) {
                input.reportValidity();
                allValid = false;
            }
        });

        if (!allValid) {
            return;
        }
        this.isLoading = true;
        this.message = '';

        createLead({ 
            firstName: leadData.FirstName, 
            lastName: leadData.LastName, 
            email: leadData.Email, 
            company: leadData.Company 
        })
        .then(result => {
            this.isLoading = false;
            if (result.startsWith('Success!')) {
                this.messageClass = 'slds-text-color_success slds-m-top_medium';
                inputs.forEach(input => { input.value = ''; });
            } else {
                this.messageClass = 'slds-text-color_default slds-m-top_medium';
            }
            this.message = result;
        })
        .catch(error => {
            this.isLoading = false;
            this.messageClass = 'slds-text-color_error slds-m-top_medium';
            this.message = error.body.message;
        });
    }
}
