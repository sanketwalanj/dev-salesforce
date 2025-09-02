public class SalesforceConnect {
    
    public static String getCasesFromOrgV2(){
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        request.setEndpoint('callout:Sankyv2/services/apexrest/Cases');
        request.setMethod('GET');
        HttpResponse response = http.send(request);
        
        if(response.getStatusCode() == 200){
            List<Object> results = (List<Object>)JSON.deserializeUntyped(response.getBody());
            for(Object result: results ){
                Map<String, Object> caseProps = (Map<String, Object>)result;
                System.debug('Case Number : ' + caseProps.get('CaseNumber'));
            }
            return response.getBody();
        } else {
            return '';
        }
    }
}