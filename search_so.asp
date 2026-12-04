<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
<meta name=keywords content="妇复春胶囊">
<meta name=description content="发货查询结果-妇复春胶囊">
<title>查询-<%=request.form("name")%>发货信息 妇复春胶囊</title>
<link href="images/CSS.css" rel="stylesheet" type="text/css" />
<SCRIPT language=JavaScript>
function check(theform) {
	if (theform.name.value=="") {
		alert("请输入您的收件人姓名！")
		theform.name.focus()
		return false
		}
		}
</SCRIPT>
</head>

<body leftmargin="0" topmargin="0">
<!--#include file="head.html"--> 
<table width="736" height="60" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td align="right"><img src="images/fhcx.jpg" width="250" height="56" /></td>
    <td align="right">&nbsp;</td>
  </tr>
</table>
<table width="736" border="0" cellpadding="0" cellspacing="0" class="line_h20px">
  <tr>
    <td width="66">&nbsp;</td>
    <td><table width="96%" border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td><img src="images/index_th_631.jpg" width="631" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_zh_631.jpg"><table width="502"  border="0" align="center" cellpadding="0" cellspacing="0">
              <tr>
                <td width="100%"><table  border="0" align="center" cellpadding="0" cellspacing="0">
                    <tr>
                      <td></td>
                    </tr>
                    <tr>
                      <td class="large line_h20px"><b>按收货人姓名查询：</b></td>
                    </tr>
                    <form action="search_so.asp"  method="post" name="form_sjr" id="form_sjr" onsubmit="return check(this)">
                      <tr>
                        <td height="45" align="center" class="large line_h20px"><b>输入姓名:
                          <input  name="name" type="text" class="box3" style="FONT-SIZE: 9pt" size="12"  width="70" />
                          &nbsp;&nbsp;&nbsp;
                          <input name="submit2" type="submit" style=" height:19px; padding-top:1px;" class="box_n" value="在线查询" />
                        </b></td>
                      </tr>
                      <tr>
                        <td bgcolor="#E5E5E5" height="1"></td>
                      </tr>
                    </form>
                  <tr></tr>
                    <tr>
                      <td height="28" class="large line_h20px"><b>查询结果：</b></td>
                    </tr>
                    <tr>
                      <td height="5"></td>
                    </tr>
                    <tr>
                      <td align="center"><img src="images/index_th.jpg" width="502" height="9" /></td>
                    </tr>
                    <tr>
                      <td align="center" background="images/index_zh.jpg"><table  width="96%" border="0" align="center" cellpadding="3" cellspacing="1">
                      <!--#include file="conn_recod.asp"-->
                      <%
	  sjr_name=request.form("name")
	  %>
                      <%Set rs=Server.CreateObject("ADODB.RecordSet")
        strsql="select * from record where 收件人="&"'"&sjr_name&"'"
		rs.Open strsql,conn,1,1%>
                      <% if rs.eof and rs.bof then %>
                      <tr bgcolor="#FFFFFF">
                        <td colspan="2" align="left" bgcolor="#FFFFFF"  class="max line_h22px">　　<font color="#FF0000"><%=request.form("name")%>：您好，未找到您的相关纪录</font>，请检查您输入的收件人姓名拼写是否正确。您的汇款是否电话确认；邮政汇款确认较慢，节假日也偶有延迟。但在汇款被确认后的24小时内，你的货物通常会被寄出。如有疑问请拨打我们的服务电话询问！</td>
                      </tr>
                      <% else %>
                      <% j=0
  do while not (rs.eof or err)%>
                      <tr bgcolor="#FFFFFF">
                        <td colspan="2" align="left" class="max line_h20px">　　<b><%=rs("收件人")%></b>：<font  color="#FF0000">您好，您的快件已发出</font>，请保持联系电话畅通，注意查收；通常情况发出后2－4日内，快递公司将快件送达指定地点、指定人签收。同时，您可以根据货单号，登陆到相应快递公司网站或是通过电话查询，跟踪快件运输情况。如逾期三天后仍未收到，请立即拨打我们的服务电话，提供您的收件人信息，我们的员工将立即帮您查询，并电话告知您详细情况。</td>
                      </tr>
					  </table>
					  <table  width="92%" border="1" align="center" cellpadding="3" cellspacing="1" bordercolor="#E5E5E5">
                      <tr bgcolor="#FFFFFF">
                        <td align="right" class="max line_h20px">快递公司：&nbsp;&nbsp;</td>
                        <td align="left" class="max line_h20px"><%=rs("快递公司")%></td>
                      </tr>
                      <tr bgcolor="#FFFFFF">
                        <td align="right" class="max line_h20px">快递单号：&nbsp;&nbsp;</td>
                        <td align="left" class="max line_h20px"><%=rs("包裹票号")%></td>
                      </tr>
                      <tr bgcolor="#FFFFFF">
                        <td align="right" class="max line_h20px">发货日期：&nbsp;&nbsp;</td>
                        <td align="left" class="max line_h20px"><%=rs("发货日期")%></td>
                      </tr>
                      <tr bgcolor="#FFFFFF">
                        <td align="right" class="max line_h20px">预到时间：&nbsp;&nbsp;</td>
                        <td align="left"><%=rs("预计到货日期")%></td>
                      </tr>
                      <tr bgcolor="#FFFFFF">
                        <td align="right" bgcolor="#FFFFFF" class="max line_h20px">跟踪电话：&nbsp;&nbsp;</td>
                        <td align="left" class="max line_h20px"><%=rs("查询电话")%></td>
                      </tr>
                      <%  
	      j=j+1
		  rs.moveNext
          loop
		  rs.close
       %>
                      <% end if %>
                    </table></td>
                    </tr>
                    <tr>
                      <td align="center"><img src="images/index_dh.jpg" width="502" height="7" /></td>
                    </tr>
                  </table>
                </td>
              </tr>
              <tr>
                <td>&nbsp;</td>
              </tr>
          </table></td>
        </tr>
        <tr>
          <td><img src="images/index_dh_631.jpg" width="631" height="7" /></td>
        </tr>
      </table>
	  <table border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td height="15"></td>
        </tr>
        <tr>
          <td><img src="images/index_th_631.jpg" width="631" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_zh_631.jpg"><table width="90%"  border="0" align="center" cellpadding="0" cellspacing="0">
            <tr>
              <td height="0" align="left">&nbsp;</td>
            </tr>
            <tr>
              <td height="10" align="left" class="line_h22px large">&nbsp;<b>人工查询电话服务：</b></td>
            </tr>
            <tr>
              <td align="left" class="line_h22px max"><ul>
                  <li>发货查询电话：400-716-1979 或 0531-85562360（8:30-18:00）  </li>
                <li>发货查询电话：400-716-1979 或 0531-85562360（8:30-18:00） </li>
              </ul></td>
            </tr>
            <tr>
              <td height="20" align="left"class="line_h22px large">&nbsp;<b>电子邮件查询服务：</b></td>
            </tr>
            <tr>
              <td align="left" class="line_h22px large"><ul>
                  <li>dishuyu@hotmail.com</li>
              </ul></td>
            </tr>
            <tr>
              <td height="30">&nbsp;</td>
            </tr>
          </table></td>
        </tr>
        <tr>
          <td><img src="images/index_dh_631.jpg" width="631" height="7" /></td>
        </tr>
      </table></td>
    <td width="38">&nbsp;</td>
  </tr>
</table>
<!--#include file="foot.html"-->
</body>

</html>
