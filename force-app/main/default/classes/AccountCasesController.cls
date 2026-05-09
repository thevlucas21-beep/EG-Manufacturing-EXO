public with sharing class AccountCasesController {

    @AuraEnabled
    public static void findCasesBySubject(){

    }


}
public with sharing class AccountCasesController {

    @AuraEnabled
    public static List<Case> findCasesBySubject(String subject) {
        try {
            if (String.isBlank(subject)) {
                throw new AuraHandledException('Le sujet ne peut pas être vide.');
            }

            return [
                SELECT Id, Subject, Status, Priority, CreatedDate
                FROM Case
                WHERE Subject LIKE :('%' + subject + '%')
                ORDER BY CreatedDate DESC
                LIMIT 200
            ];

        } 
