<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
<meta name=keywords content="更年期患者">
<meta name=description content="更年期患者信息">
<title>已提交成功，更年期患者信息</title>
<link href="images/CSS.css" rel="stylesheet" type="text/css" />
</head>

<body>
<!--#include file="head.html"-->
<table width="1200" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td width="670"><img src="images/fad.jpg" width="252" height="126" /></td>
  </tr>
</table>
<table width="1200" border="0" cellpadding="0" cellspacing="0" class="line_h20px">
  <tr>
    <td width="66">&nbsp;</td>
    <td width="631"> <!--#include file="conn.asp"-->
<%
	dim faq_name,faq_age,faq_tel,faq_email,faq_qq
	dim faq_address,faq_postcode
	
	faq_name=request.Form("faq_name")
	if faq_name="" then
		faq_name="0"
	end if

	faq_age=request.Form("faq_age")
	if faq_age="" then
		faq_age="0"
	end if
	faq_tel=request.Form("faq_tel")
	if faq_tel="" then
		faq_tel="0"
	end if
	faq_email=request.Form("faq_email")
	if faq_email="" then
		faq_email="0"
	end if
	faq_qq=request.Form("faq_qq")
	if faq_qq="" then
		faq_qq="0"
	end if
	
	faq_address=request.Form("faq_address")
	if faq_address="" then
		faq_address="0"
	end if
	
	faq_postcode=request.Form("faq_postcode")
	if faq_postcode="" then
		faq_postcode="0"
	end if
	
	
	if  faq_name ="0" and faq_age="0" and faq_tel="0" and faq_address="0" and faq_postcode="0" then
		response.redirect "hrtys.asp"
	end if 
	'response.Write(dingdan_chanpin_name&dingdan_chanpin_jiage&dingdan_chanpin_shuliang&dingdan_chanpin_fkfs&dingdan_name&dingdan_sex&dingdan_telphone&dingdan_mobile&dingdan_qq&dingdan_address&dingdan_postcode&dingdan_bingqing&dingdan_yaoqiu)

	set rs=server.CreateObject("adodb.recordset")
	rs.open "患者信息",conn,1,3
	rs.addnew
	
		rs("姓名")=faq_name
		rs("年龄")=faq_age
		rs("电话")=faq_tel
		rs("邮箱")=faq_email
		rs("QQ")=faq_qq
		rs("地址")=faq_address
		rs("邮编")=faq_postcode
		rs("IP")=request.servervariables("remote_addr")
		rs("时间")=now()
		
		
	rs.update
	rs.close
	set rs=nothing
	conn.close
	set conn=nothing


%>
<table width="96%"  border="0" align="center" cellpadding="5" cellspacing="0" class="tablewu">
                  <tr>
                    <td>&nbsp;</td>
                  </tr>
                  <tr>
                    <td align="left"  class="color_Blue line_h22px"><p><font color="#669933">　　恭喜</font>，您的信息已经成功提交我们服务中心，我将尽快安排我们的医生和您联系；请保持您的提供电话畅通，注意接听。通常情况，我们的医生会在1-3个工作日和您联系（星期六、星期日日顺延两天，我们医生休息）。</p></td>
                  </tr>
                  <tr>
                    <td class="about">&nbsp;</td>
                  </tr>
				  <tr>
                    <td height="48" align="left" class="about"><p><font color="#669933">　　如果您还有其它疑问，需要及时解答，可直接联系我们：全国免费咨询电话：400-716-1979，在未开通400电话业务的地区可以直接拨打我们直拨电话0513-8552360。</font></p></td>
                  </tr>
                  <tr>
                    <td>&nbsp;</td>
                  </tr>
                  <tr>
                    <td align="center" class="about">[<a href="index.asp"><font color="#AA0000">点击这里返回首页</font></a>]</td>
                  </tr>
                  <tr>
                    <td>&nbsp;</td>
                  </tr>
    </table></td>
    <td width="39">&nbsp;</td>
  </tr>
</table>
<table width="1200" height="50" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td width="631">&nbsp;</td>
    <td width="39">&nbsp;</td>
  </tr>
</table>
<!--#include file="foot.html"-->
</body>
</html>
