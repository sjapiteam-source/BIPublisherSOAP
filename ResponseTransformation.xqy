xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns0 = "http://ws.bip.unav.es/";
declare namespace ns1 = "http://xmlns.oracle.com/oxp/service/PublicReportService";

declare variable $response as element() external;

declare function local:ResponseTransformation($response as element())
    as element() {

    <ns0:runReportResponse>
        <ns0:reportBytes>{fn:data($response/ns1:reportBytes)}</ns0:reportBytes>
        <ns0:reportContentType>{fn:data($response/ns1:reportContentType)}</ns0:reportContentType>
        <ns0:reportFileID>{fn:data($response/ns1:reportFileID)}</ns0:reportFileID>
    </ns0:runReportResponse>
};

local:ResponseTransformation($response)
