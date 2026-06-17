import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import SCORE_FIELD from '@salesforce/schema/Lead.Lead_Score__c';
import CATEGORY_FIELD from '@salesforce/schema/Lead.Score_Category__c';

export default class LeadScoreCard extends LightningElement {
    @api recordId;

    @wire(getRecord, { recordId: '$recordId', fields: [SCORE_FIELD, CATEGORY_FIELD] })
    lead;

    get score() {
        return getFieldValue(this.lead.data, SCORE_FIELD) || 0;
    }

    get category() {
        return getFieldValue(this.lead.data, CATEGORY_FIELD) || 'Cold';
    }
}