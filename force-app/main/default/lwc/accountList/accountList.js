import { LightningElement, wire } from 'lwc';
import { refreshApex } from '@salesforce/apex';
import getAccounts from '@salesforce/apex/AccountController.getAccounts';

const COLUMNS = [
    {
        label: 'Account Name',
        fieldName: 'recordUrl',
        type: 'url',
        typeAttributes: { label: { fieldName: 'Name' }, target: '_blank' }
    },
    { label: 'Industry', fieldName: 'Industry' },
    { label: 'Phone', fieldName: 'Phone', type: 'phone' },
    { label: 'Annual Revenue', fieldName: 'AnnualRevenue', type: 'currency' },
    { label: 'Owner', fieldName: 'OwnerName' }
];

const SEARCH_DELAY = 300;

export default class AccountList extends LightningElement {
    columns = COLUMNS;
    searchKey = '';
    accounts = [];
    error;
    isLoading = true;

    wiredAccountsResult; // kept so refreshApex can re-run the wire
    delayTimeout;
    options;
    value;

    // '$searchKey' makes the parameter reactive: whenever searchKey
    // changes, the wire calls Apex again automatically
    @wire(getAccounts, { searchKey: '$searchKey' })
    wiredAccounts(result) {
        this.wiredAccountsResult = result;
        const { data, error } = result;

        if (data) {
            const industryPickValues = data.map(acc => acc.Industry).filter(industry => industry);
            const uniqueIndustryPickValues = [...new Set(industryPickValues)];
            this.options = [{ label: 'ALL', value: 'ALL' }, ...uniqueIndustryPickValues.map(industry => ({ label: industry, value: industry }))];
            console.log(`industryPickValues ${industryPickValues}`);
            console.log(`uniqueIndustryPickValues ${uniqueIndustryPickValues}`);
            // The datatable can't read nested fields like Owner.Name,
            // so flatten them into top-level properties
            this.accounts = data.map((acc) => ({
                ...acc,
                recordUrl: `/${acc.Id}`,
                OwnerName: acc.Owner ? acc.Owner.Name : ''
            }));
            this.error = undefined;
            this.isLoading = false;
        } else if (error) {
            this.error = error.body ? error.body.message : error.message;
            this.accounts = [];
            this.isLoading = false;
        }
    }

    get hasAccounts() {
        return this.accounts.length > 0;
    }

    handleSearch(event) {
        const value = event.target.value;
        window.clearTimeout(this.delayTimeout);

        // Debounce: wait until the user stops typing before calling Apex
        // eslint-disable-next-line @lwc/lwc/no-async-operation
        this.delayTimeout = setTimeout(() => {
            if (value !== this.searchKey) {
                this.isLoading = true;
                this.searchKey = value;
            }
        }, SEARCH_DELAY);
    }

    async handleRefresh() {
        this.isLoading = true;
        try {
            await refreshApex(this.wiredAccountsResult);
        } finally {
            this.isLoading = false;
        }
    }
    handleChange(event) {
        this.value = event.target.value;
    }
}