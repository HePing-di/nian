<%
dim db
db="../data_base/%fufuchun_#base%.mdb"
'../../data_base/%database_bky%.asa
set conn=server.createobject("adodb.connection")
connstr="provider=microsoft.jet.oledb.4.0;data source=" & server.mappath(db)
conn.open connstr
%>