<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
<meta name=keywords content="妇复春购买地址,妇复春胶囊价格,购买妇复春胶囊">
<meta name=description content="妇复春购买地址：妇复春网上销售服务中心,面向全国提供邮购业务；解决您购买妇复春胶囊不便的问题，本站妇复春胶囊价格为39.20元/盒，另加邮费15-20元，多购优惠。">
<title>在线订购 支付宝付款-妇复春胶囊价格 妇复春购买地址</title>
<%
	'功能：快速付款入口模板页
	'详细：该页面是针对不涉及到购物车流程、充值流程等业务流程，只需要实现买家能够快速付款给卖家的付款功能。
	'版本：3.1
	'日期：2010-08-05
	'说明：
	'以下代码只是为了方便商户测试而提供的样例代码，商户可以根据自己网站的需要，按照技术文档编写,并非一定要使用该代码。
	'该代码仅供学习和研究支付宝接口使用，只是提供一个参考。
%>
<!--#include file="alipay/alipay_Config.asp"-->

<SCRIPT language=JavaScript>
<!-- 
  //校验输入框  -->
function CheckForm()
{
	if (document.alipayment.aliorder.value.length == 0) {
		alert("请输入商品名称.");
		document.alipayment.aliorder.focus();
		return false;
	}
	if (document.alipayment.alimoney.value.length == 0) {
		alert("请输入付款金额.");
		document.alipayment.alimoney.focus();
		return false;
	}
	
	if (document.alipayment.receive_name.value.length == 0) {
		alert("请输入收货人姓名.");
		document.alipayment.receive_name.focus();
		return false;
	}
	if (document.alipayment.receive_address.value.length == 0) {
		alert("请输入收货地址.");
		document.alipayment.receive_address.focus();
		return false;
	}
	if (document.alipayment.receive_zip.value.length == 0) {
		alert("请输入邮编.");
		document.alipayment.receive_zip.focus();
		return false;
	}
	if (document.alipayment.receive_phone.value.length == 0) {
		alert("请输入电话.");
		document.alipayment.receive_phone.focus();
		return false;
	}
	if (document.alipayment.receive_mobile.value.length == 0) {
		alert("请输入手机.");
		document.alipayment.receive_mobile.focus();
		return false;
	}
	
	if (document.alipayment.buyer_mail.value.length == 0) {
		alert("请输入付款方信息.");
		document.alipayment.alimoney.focus();
		return false;
	}
}  
</SCRIPT>
<link href="images/CSS.css" rel="stylesheet" type="text/css" />
</head>

<body>
<!--#include file="head.html"-->
<table width="736" height="60" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td align="right"><img src="images/zfb.jpg" alt="妇复春购买地址" width="300" height="56" /></td>
    <td align="right">&nbsp;</td>
  </tr>
</table>
<table width="736" border="0" cellpadding="0" cellspacing="0" class="line_h20px">
  <tr>
    <td width="66" rowspan="2">&nbsp;</td>
    <td width="631" height="9"></td>
    <td width="39" rowspan="2">&nbsp;</td>
  </tr>
  <tr>
    <td class="color_Blue line_h22px">
	
	<table width="417" border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td height="4"></td>
        </tr>
		<tr>
          <td><img src="images/index_t.jpg" width="502" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_z.jpg"><table width="96%" border="0" align="center" cellpadding="0" cellspacing="0">
              <tr>
                <td class="line_h21px"> 　　<font color="#462f9b"  class="max"><b>妇复春胶囊</b>：由北京康必得制药业有限公司（原北京蕾波制药厂）独家生产，批准文号为：国药准字H20003844。本药品通用名为：醋酸甲羧孕酮复合胶囊，商品名：妇复春胶囊

。</font
　　></td>
              </tr>
              <tr>
                <td class="line_h21px">　　<font color="#462f9b"  class="max">同时，您可以选择货到付款 <a href="/buy.asp?chanpin_id=7"><b class="max color_red">在线订购</b></a> 提交订单。</font></td>
              </tr>
          </table></td>
        </tr>
        <tr>
          <td><img src="images/index_d.jpg" width="502" height="7" /></td>
        </tr>
      </table>
	
	<table border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td height="6"></td>
        </tr>
        <tr>
          <td><img src="images/index_th.jpg" width="502" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_zh.jpg"><table width="480" border="0" align="center" cellpadding="0" cellspacing="0">
            <tr>
              <td align="center"><img src="images/alipya_lc.jpg" width="460" height="85" /></td>
            </tr>
            <tr>
              <td height="32" class="max color_red">温馨提示：以下内容均为必选项，请您如实正确填写。</td>
            </tr>
          </table>
            <table width="500" border=0 align="center" cellPadding=3 cellSpacing=0  class="max line_h24px">
    <FORM name=alipayment onSubmit="return CheckForm();" action="/hrt/alipay/alipayto.asp" 
method="post">
    <tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
	<tr>
      <td width="102" align="right" bgcolor="#F2F2F2">收款单位： </td>
      <td width="386" bgcolor="#F2F2F2"><b><%=mainname%></b></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">商品名称： </td>
      <td><INPUT name=aliorder value="妇复春胶囊" size=30 maxlength="200"  class="box3 line_h21px"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">付款金额： </td>
      <td><INPUT 
            onkeypress="return regInput(this,/^\d*\.?\d{0,2}$/,String.fromCharCode(event.keyCode))" 
            onpaste="return regInput(this,/^\d*\.?\d{0,2}$/,window.clipboardData.getData('Text'))" 
            ondrop="return regInput(this,/^\d*\.?\d{0,2}$/,&#9;event.datatransfer.getData('Text'))" 
            maxLength=10 size=16 name=alimoney  onfocus="if(Number(this.value)==0){this.value='';}" value="392.00"  class="box3"/>
      <span>如：392.00 784.00 </span></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">备注：</td>
      <td><TEXTAREA name=alibody rows=4 cols=36 wrap="physical" class="box3 line_h22px">妇复春胶囊 优惠价格：39.2元/盒（10粒/盒），78.4元/盒（20粒/盒）。</TEXTAREA>
        <BR>
      （如：商品要求、数量等。100汉字内）</td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
	<tr>
      <td colspan="2" align="left" class="color_red">以下是收件人信息，请正确填写！</td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">收货人姓名：</td>
      <td><INPUT size=12 name=receive_name maxlength="12" class="box3"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">收货人地址：</td>
      <td><INPUT size=36 name=receive_address maxlength="200" class="box3"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">收货人邮编：</td>
      <td><input size=12 name=receive_zip maxlength="20" class="box3"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">收货人电话：</td>
      <td><INPUT size=18 name=receive_phone maxlength="12" class="box3"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td align="right" bgcolor="#F2F2F2">收货人手机：</td>
      <td><INPUT size=18 name=receive_mobile maxlength="11" class="box3"></td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
    <tr>
      <td bgcolor="#F2F2F2"></td>
      <td><INPUT type=image  
            src="alipay/images/button_sure.gif" value=确认订单 
            name=nextstep> </td>
    </tr>
	<tr>
      <td height="1" colspan="2" bgcolor="#dadada"></td>
    </tr>
	</FORM>
</table>          </td>
        </tr>
        <tr>
          <td><img src="images/index_dh.jpg" width="502" height="7" /></td>
        </tr>
      </table>
      <table width="417" border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td height="10"></td>
        </tr>
        <tr>
          <td><img src="images/index_t.jpg" width="502" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_z.jpg"><table width="500" border="0" align="center" cellspacing="1" class="line_h22px">
            <tr>
              <td>　　如果您点击“购买”按钮，即表示您已经接受“支付宝服务协议”，同意向卖家购买此物品。 <br />
                　　您有责任查阅完整的物品登录资料，包括卖家的说明和接受的付款方式。卖家必须承担物品信息正确登录的责任！ </td>
            </tr>
          </table>
            <table cellspacing="0" cellpadding="0" width="410" align="center" border="0">
              <tr>
                <td height="32" align="center"><a href="http://china.alibaba.com/" 
      target="_blank">阿里巴巴旗下公司</a> | 支付宝版权所有 2004-2012</td>
              </tr>
              <tr>
                <td align="center"><img 
      src="/hrt/alipay/images/logo_vbvv.gif" alt="支付宝通过“国际权威安全认证” " width="177" height="53" border="0" /><br />
                  支付宝通过“国际权威安全 
                认证” </td>
              </tr>
            </table></td>
        </tr>
        <tr>
          <td><img src="images/index_d.jpg" width="502" height="7" /></td>
        </tr>
      </table>    </td>
  </tr>
</table>
<table width="736" border="0" cellpadding="0" cellspacing="0" class="line_h20px">
  <tr>
    <td width="66" rowspan="3">&nbsp;</td>
    <td width="632">&nbsp;</td>
    <td width="38" rowspan="3">&nbsp;</td>
  </tr>
  <tr>
    <td>妇复春购买地址：妇复春网上销售服务中心，面向全国提供邮购业务；解决您购买妇复春胶囊的不便！</td>
  </tr>
  <tr>
    <td>&nbsp;</td>
  </tr>
</table>
<!--#include file="foot.html"-->
</body>
</html>
