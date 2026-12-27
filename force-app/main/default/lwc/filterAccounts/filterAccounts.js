import { LightningElement, wire } from 'lwc';
import getAccountsInfo from '@salesforce/apex/AccountController.getAccountsInfo';
const COLUMNS = [
    { label: "AccountId", fieldName: "Id" },
    { label: "Account Name", fieldName: "Name" },
    { label: "Rating", fieldName: "Rating" },
    { label: "Industry", fieldName: "Industry" }
];

export default class FilterAccounts extends LightningElement {

    accounts = [];
    errors;
    columns = COLUMNS;
    @wire(getAccountsInfo)
    wiredAccounts({ data, error }) {
        if (data) {
            this.accounts = data.map(account =>
                ({ ...account, Rating: account.Rating ?? "No Rating" })
            )
            this.errors = undefined;
        }
        else if (error) {
            this.errors = error;
            this.accounts = [];
        }
    }
}