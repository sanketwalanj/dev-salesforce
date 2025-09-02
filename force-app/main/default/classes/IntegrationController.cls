public class IntegrationController {

    @future(callout=true)
    public static void getAccountDetailsFromV2(){
        HttpRequest req = new HttpRequest();
        req.setEndpoint('callout:sfdcrestapi/services/apexrest/Account');
        req.setHeader('content-type', 'application/json; charset=UTF-8');
        req.setHeader('Accept', 'application/json');
        req.setMethod('GET');
        Http http = new Http();
        HttpResponse response =http.send(req);
        
        System.debug('Response code :' +response.getStatusCode());
        
        System.debug('Response 	body :' +response.getBody());
        
        
    }
}