<%
dim db
db="/record.mdb"
'../../data_base/%database_bky%.asa
set conn=server.createobject("adodb.connection")
connstr="provider=microsoft.jet.oledb.12.0;data source=" & server.mappath(db)
conn.open connstr
%>