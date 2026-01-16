public class Cls_APISearchProperties{
    public void getSearchProperties(Integer offset){
        
        sendcallout();
    }
    @future(callout=true)
    public static void sendcallout(){
        List<Property_Search__c> sProps = new List<Property_Search__c>();
        List<JSON2Search.Items> pItems = new List<JSON2Search.Items>();
        Http h = new Http();
        HttpRequest req = new HttpRequest();
        RestRequest restReq = RestContext.request;    
        req.setMethod('POST');
        req.setHeader('Content-Type', 'application/json');
        String username = 'mkmarcusmillichap';
         String password = '707tloaysgmry8y4';
      
         Blob headerValue = Blob.valueOf( username + ':' + password);
         String authorizationHeader = 'Basic ' +
         EncodingUtil.base64Encode(headerValue);
         req.setHeader('Authorization', authorizationHeader);
        req.setEndpoint('https://api.reonomy.com/v2/search/summaries');
        req.setBody('{"settings":{"state":["CA"],"city":["Long Beach","Playa Del Rey","Avalon","Rancho Palos Verdes","Alhambra","Inglewood","Altadena","Venice","Rolling Hills Estates","San Clemente","Irvine","Newport Beach","Newport Coast","Rancho Santa Margarita","Dana Point","Hermosa Beach","Marina Del Rey","Arcadia","Laguna Niguel","Sierra Madre","Santa Monica","Mt Baldy","Seal Beach","Los Angeles","Pasadena","Santa Ana","Surfside","Burbank","Mission Viejo","Pomona","South Pasadena","Manhattan Beach","Aliso Viejo","West Hollywood","Montebello","Compton","Redondo Beach","Claremont","San Fernando","Glendale","Fullerton","Anaheim","Costa Mesa","Laguna Beach","La Habra","Placentia","Orange","Azusa","San Dimas","San Gabriel","Monrovia","El Segundo","Huntington Beach","Lancaster","San Pedro","West Covina","Brea","Carson","Covina","Wilmington","Glendora","Monterey Park","Beverly Hills","Pacific Palisades","Palmdale","Tustin","La Puente","Topanga","Corona Del Mar","Palos Verdes Estates","Gardena","Bradbury","La Habra Heights","Malibu","Westminster","La Canada Flintridge","Duarte","East Los Angeles","Laguna Woods","La Verne","City Of Industry","Rosemead","Torrance","Walnut","Rancho Dominguez","Signal Hill","Baldwin Park","South El Monte","Lake Forest","Harbor City","Diamond Bar","Commerce","Hacienda Heights","Downey","Calabasas","Rowland Heights","San Marino","Lomita","Rancho Mission Viejo","Hollywood","Vernon","El Monte","Montrose","Huntington Park","La Crescenta","Hawthorne","Palos Verdes Peninsula","South Gate","Agoura Hills","Walnut Park","Lakewood","Acton","Lynwood","Culver City","Cornell","Tujunga","Bell Gardens","View Park","Maywood","Los Alamitos","Bell","Cudahy","Studio City","Pico Rivera","Whittier","Yorba Linda","North Hollywood","Sherman Oaks","Lawndale","Toluca Lake","Van Nuys","Leona Valley","Valley Village","Temple City","Cypress","La Palma","Encino","Woodland Hills","Irwindale","Tarzana","La Mirada","Buena Park","Playa Vista","Garden Grove","Windsor Hills","Paramount","Reseda","Canoga Park","Winnetka","Santa Clarita","Stanton","Littlerock","Sun Valley","Northridge","Panorama City","Sunland","Canyon Country","Midway City","Westchester","North Hills","West Hills","Bellflower","Sherwood Forest","Arleta","Santa Fe Springs","Chatsworth","Fountain Valley","Pacoima","Sylmar","Agua Dulce","Mission Hills","Porter Ranch","Norwalk","Granada Hills","Artesia","Los Nietos","Hawaiian Gardens","Lake View Terrace","Pearblossom","Cerritos","Lake Hughes","Sunset Beach","Llano","Silverado","Laguna Hills","Valencia","Hidden Hills","Newhall","San Juan Capistrano","Foothill Ranch","Castaic","Val Verde","Valyermo","Trabuco Canyon","Gorman","Capistrano Beach"],"zip_code":["90803","90293","90704","90802","90275","91801","90301","91001","90291","90274","92672","92606","92614","92620","92660","92657","92604","92688","92629","90254","90292","91006","92612","92677","91024","90401","91759","90740","90017","91103","92707","90805","91007","90743","91107","91803","91105","92618","91106","90024","91502","92694","91766","91030","90266","92656","90037","90003","90004","90048","90640","90036","90220","90277","91711","91340","91207","90063","92602","92832","92805","92626","92651","90631","92870","92831","92807","92801","92701","92869","92603","92663","90061","91501","90014","90813","91702","91773","90042","91776","90022","91016","90807","90245","90405","92648","92867","92866","92833","90806","93534","93535","92703","92704","90731","90011","90031","91205","91791","92821","92661","92802","91206","90745","91101","91723","90744","92662","90057","92804","91203","91775","91202","91505","91741","90012","90221","90026","90222","91755","91506","90033","92868","90007","90302","90211","90272","91754","92627","91204","91790","90065","90049","92823","90732","90402","90013","93550","90212","91767","92673","92780","92806","91740","90403","91744","92835","91724","91768","91746","90210","92865","92808","91201","91722","92706","90290","92625","90248","90015","91104","91008","93551","90265","92683","90814","90020","91504","92705","91011","90071","91010","92637","91750","91789"]},"limit":5000}');
        HttpResponse res;
        try {
            res = h.send(req);
            JSON2Search js = JSON2Search.parse(res.getBody());
            System.debug('HTTP Response Code: ' + res.getStatusCode());
            System.debug('Response Body: ' +js.items  );
            pItems = js.items;
        } catch (Exception e) {
            System.debug('Callout Error:' + e.getMessage());            
        }
        for(JSON2Search.Items itm: pItems){
            Property_Search__c prop = new Property_Search__c();
            prop.building_update_time__c = itm.building_update_time;
            prop.Property_id__c = itm.id;
            prop.Master_update_time__c = itm.master_update_time ;
            prop.Mtg_update_time__c = itm.mtg_update_time ;
            prop.Owner_update_time__c = itm.owner_update_time ;
            prop.Sale_update_time__c = itm.sale_update_time ;
            prop.Shape_update_time__c = itm.shape_update_time ;
            prop.Tax_update_time__c = itm.tax_update_time ;
            sProps.add(prop);
            
        }
        try
        {
            upsert sProps Property_id__c;
        }catch(Exception e ){
            system.debug('Upsert List exception' + e.getmessage());
        }    
    }
}