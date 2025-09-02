public with sharing class LeadCaptureController {

    @AuraEnabled
    public static String createLead(String firstName, String lastName, String email, String company) {

        if (String.isBlank(firstName) || String.isBlank(lastName) || String.isBlank(email) || String.isBlank(company)) {
            throw new AuraHandledException('All fields are required.');
        }

        List<Lead> existingLeads = [SELECT Id FROM Lead WHERE Email = :email LIMIT 1]; //Check Duplicate Lead
        List<Contact> existingContacts = [SELECT Id FROM Contact WHERE Email = :email LIMIT 1]; //Check Duplicate Contact

        if (!existingLeads.isEmpty() || !existingContacts.isEmpty()) {
            return 'Thank you! It looks like you are already in our system.';
        }

        try {
            Lead newLead = new Lead(
                FirstName = firstName,
                LastName = lastName,
                Email = email,
                Company = company,
                Status = 'New', 
                LeadSource = 'Web Form' 
            );

            insert newLead;
            return 'Success! Thank you for your submission. We will be in touch shortly.';

        } catch (DmlException e) {
            System.debug('Error creating lead: ' + e.getMessage());
            throw new AuraHandledException('An unexpected error occurred. Please try again.');
        }
    }
}
