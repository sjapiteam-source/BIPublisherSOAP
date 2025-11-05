xquery version "1.0" encoding "utf-8";

(:: OracleAnnotationVersion "1.0" ::)

declare namespace ns0 = "http://ws.bip.unav.es/";
declare namespace ns1 = "http://xmlns.oracle.com/oxp/service/PublicReportService";

declare variable $request as element() external;

declare function local:RequestTransformation($request as element())
    as element() {

    <ns1:runReport>
        <ns1:reportRequest>
            <ns1:attributeFormat>{fn:data($request/FILE_FORMAT)}</ns1:attributeFormat>
            <ns1:parameterNameValues>
                {
                    (: Agrupar los PARAMs en pares: nombre y valor :)
                    let $params := $request/PARAM
                    let $paramCount := fn:count($params)
                    for $i in (1 to $paramCount)
                    let $paramName := $params[$i]
                    let $paramValue := $params[$i + 1]
                    where $i mod 2 = 1 and $i < $paramCount
                    return
                    <ns1:item>
                        <ns1:name>{fn:data($paramName)}</ns1:name>
                        <ns1:values>
                            <ns1:item>{fn:data($paramValue)}</ns1:item>
                        </ns1:values>
                    </ns1:item>
                }
            </ns1:parameterNameValues>
            <ns1:reportAbsolutePath>{fn:data($request/PATH)}</ns1:reportAbsolutePath>
            <ns1:reportData></ns1:reportData>
            <ns1:reportOutputPath></ns1:reportOutputPath>
            <ns1:reportRawData></ns1:reportRawData>
            <ns1:sizeOfDataChunkDownload>-1</ns1:sizeOfDataChunkDownload>
        </ns1:reportRequest>
        <ns1:userID>{fn:data($request/USER_NAME)}</ns1:userID>
        <ns1:password>{fn:data($request/PASSWORD)}</ns1:password>
    </ns1:runReport>
};

local:RequestTransformation($request)
