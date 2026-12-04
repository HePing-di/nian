<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
<meta name=keywords content="妇复春胶囊">
<meta name=description content="订单已提交成功 妇复春胶囊">
<title>订单已提交成功 妇复春胶囊</title>
<link href="images/CSS.css" rel="stylesheet" type="text/css" />
</head>

<body>
<!--#include file="head.html"-->
<table width="736" height="60" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td align="right"><img src="images/zxdg.jpg" width="250" height="56" /></td>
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
    <td class="color_Blue line_h22px"><table width="417" border="0" align="center" cellpadding="0" cellspacing="0">
      <tr>
        <td height="5"></td>
      </tr>
      <tr>
        <td><img src="images/index_th.jpg" width="502" height="9" /></td>
      </tr>
      <tr>
        <td align="center" background="images/index_zh.jpg"><table width="92%" border="0" cellspacing="0" cellpadding="0">
            <tr>
              <td height="6"></td>
            </tr>
          </table>
            <!--#include file="conn.asp"-->
            <%
	dim dingdan_chanpin_name,dingdan_chanpin_jiage,dingdan_chanpin_shuliang,dingdan_chanpin_fkfs,dingdan_name
	dim dingdan_sex,dingdan_telphone,dingdan_mobile,dingdan_qq,dingdan_address,dingdan_postcode,dingdan_bingqing,dingdan_yaoqiu

	dingdan_chanpin_name=request.Form("dingdan_chanpin_name")
	if dingdan_chanpin_name="" then
		dingdan_chanpin_name="0"
	end if

	dingdan_chanpin_jiage=request.Form("dingdan_chanpin_jiage")
	if dingdan_chanpin_jiage="" then
		dingdan_chanpin_jiage=0
	end if
	dingdan_chanpin_shuliang=request.Form("dingdan_chanpin_shuliang")
	if dingdan_chanpin_shuliang="" then
		dingdan_chanpin_shuliang="0"
	end if
	dingdan_chanpin_fkfs=request.Form("dingdan_chanpin_fkfs")
	if dingdan_chanpin_fkfs="" then
		dingdan_chanpin_fkfs="0"
	end if
	dingdan_name=request.Form("dingdan_name")
	if dingdan_name="" then
		dingdan_name="0"
	end if
	
	dingdan_sex=request.Form("dingdan_sex")
	if dingdan_sex="" then
		dingdan_sex="0"
	end if
	dingdan_telphone=request.Form("dingdan_telphone")
	if dingdan_telphone="" then
		dingdan_telphone="0"
	end if
	dingdan_mobile=request.Form("dingdan_mobile")
	if dingdan_mobile="" then
		dingdan_mobile="0"
	end if
	dingdan_qq=request.Form("dingdan_qq")
	if dingdan_qq="" then
		dingdan_qq="0"
	end if
	dingdan_address=request.Form("dingdan_address")
	if dingdan_address="" then
		dingdan_address="0"
	end if
	dingdan_postcode=request.Form("dingdan_postcode")
	if dingdan_postcode="" then
		dingdan_postcode="0"
	end if
	dingdan_bingqing=request.Form("dingdan_bingqing")
	if dingdan_bingqing="" then
		dingdan_bingqing="0"
	end if
	dingdan_yaoqiu=request.Form("dingdan_yaoqiu")
	if dingdan_yaoqiu="" then
		dingdan_yaoqiu="0"
	end if
	jinru_url=request.Form("jinru_url")
	
	if  dingdan_chanpin_name ="0" and dingdan_chanpin_shuliang="0" and dingdan_chanpin_fkfs="0" then
		response.redirect "buy.asp?chanpin_id=7"
	end if 
	'response.Write(dingdan_chanpin_name&dingdan_chanpin_jiage&dingdan_chanpin_shuliang&dingdan_chanpin_fkfs&dingdan_name&dingdan_sex&dingdan_telphone&dingdan_mobile&dingdan_qq&dingdan_address&dingdan_postcode&dingdan_bingqing&dingdan_yaoqiu)

	set rs=server.CreateObject("adodb.recordset")
	rs.open "订单表",conn,1,3
	rs.addnew
	
		rs("订单开始时间")=now()
		rs("订单处理时间")=now()
		rs("订单完成时间")=now()
		rs("订单处理人")="尚未处理"
		rs("订单处理步骤")="未处理订单"
		rs("申请人姓名")=dingdan_name
		rs("申请人性别")=dingdan_sex
		rs("申请人固话")=dingdan_telphone
		rs("申请人手机")=dingdan_mobile
		rs("申请人QQ")=dingdan_qq
		rs("申请人地址")=dingdan_address
		rs("申请人邮编")=dingdan_postcode
		rs("申请人病情")=dingdan_bingqing
		rs("申请人备注")=dingdan_yaoqiu
		rs("发货方式")=dingdan_chanpin_fkfs
		rs("订购物品名称")=dingdan_chanpin_name
		rs("订购物品编号")=dingdan_chanpin_id
		
		if dingdan_chanpin_fkfs = "款到发货" then 
		rs("订购物品价格")=dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20
		else
			if dingdan_chanpin_shuliang <=12 then
			rs("订购物品价格")=dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20+15
			else
			rs("订购物品价格")=(dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20)*1.03
			end if
		end if
		
		rs("订购物品数量")=dingdan_chanpin_shuliang
		
	rs.update
	rs.close
	set rs=nothing
	conn.close
	set conn=nothing


%>
            <% if dingdan_chanpin_fkfs = "款到发货" then %>
            <table width="88%"  border="0" align="center" cellpadding="0" cellspacing="0" class="line_h22px">
              <tr>
                <td>&nbsp;</td>
              </tr>
              <tr>
                <td align="left" class="about"><p><font color="#FF0000">　　恭喜</font>，您的订单已经提交成功，请及时选择您方便的银行汇款或是转账，<font color="#FF0000">总费用为<%=dingdan_chanpin_jiage%>元/盒×<%=dingdan_chanpin_shuliang%>盒+20元快递费=<%=dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20%>元</font>；我们卡号如下：</p></td>
              </tr>
              <tr>
                <td class="about"><table width="98%" border="1" 
                              align="center" cellpadding="3" cellspacing="1" bordercolor="#BABABA" class="line_h17px">
                    <tbody>
                      <tr>
                        <td align="center" valign="middle" bgcolor="#F4F4F4" class="qianlan">开户银行</td>
                        <td class="qianlan" valign="middle" align="center" bgcolor="#F4F4F4">银 行 卡 号</td>
                        <td class="qianlan" valign="middle" align="center" bgcolor="#F4F4F4">户 名</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">建设银行</td>
                        <td valign="middle" align="left" 
                                bgcolor="#ffffff">4367 4223 4918 6001 376 </td>
                        <td 
                                rowspan="5" align="center" valign="middle" bgcolor="#ffffff">邸 树 宇</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">农业银行</td>
                        <td valign="middle" align="left" 
                                bgcolor="#ffffff">6228 4802 5095 9008 
                          518</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">工商银行</td>
                        <td align="left" valign="middle" 
                                bgcolor="#ffffff">9558 8216 0200 0656 
                          114</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">招商银行</td>
                        <td align="left" valign="middle" 
                                bgcolor="#ffffff">6225 8854 1061 8243</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">邮政储蓄</td>
                        <td align="left" valign="middle" 
                                bgcolor="#ffffff">6221 8845 1001 0323 223</td>
                      </tr>
                      <tr>
                        <td align="center" valign="middle" 
                                bgcolor="#F4F4F4" class="qianlan">支付宝账户</td>
                        <td align="left" valign="middle" 
                                bgcolor="#ffffff">dishuyu@163.com </td>
                        <td align="center" valign="middle" bgcolor="#ffffff">邵静</td>
                      </tr>
                    </tbody>
                </table></td>
              </tr>
              <tr>
                <td height="48" align="left" class="about"><p><font color="#FF0000">　　汇款完成后请立即电话通知我们安排发货；汇款电话：4007161979 在线QQ：20178758；如需帮助可直接联系我们。</font></p></td>
              </tr>
              <tr>
                <td>&nbsp;</td>
              </tr>
              <tr>
                <td align="center" class="about">[<a href="/hrt/"><font color="#AA0000">点击这里返回首页</font></a>]</td>
              </tr>
              <tr>
                <td>&nbsp;</td>
              </tr>
            </table>
          <% else %>
            <table width="88%"  border="0" align="center" cellpadding="0" cellspacing="0" class="max line_h28px">
              <tr>
                <td height="40">&nbsp;</td>
              </tr>
              <tr>
                <td align="center" class="about"><p><font color="#FF0000">恭喜</font>，您的订单提交成功，我们将在当日或次日上午为您发货；</p></td>
              </tr>
              <tr>
                <td height="48" align="center" class="about"><p><font color="#FF0000">请保持您电话畅通，注意接听；2-3个工作日可给您送达；<br />
                          <font color="#0000FF">中级城市4-5个工作日送到达，如需帮助可直接联系我们；</font><br />
                          <font color="#000000">偏远乡镇村庄7-15个工作日达到，邮政EMS全流程陆运。</font><br />
                          <font color="#FF0000">
						  <%if dingdan_chanpin_shuliang<=12 then %> 
						  总费用：<%=dingdan_chanpin_jiage%>元/盒×<%=dingdan_chanpin_shuliang%>盒+20元快递费<font color="#FF0000">+15元贷款手续费</font>=<%=dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20+15%>元
						  <% else %>
						  总费用：（<%=dingdan_chanpin_jiage%>元/盒×<%=dingdan_chanpin_shuliang%>盒+20元快递费）<font color="#FF0000">×（1+3%代收款手续费）</font>=<%=(dingdan_chanpin_jiage*dingdan_chanpin_shuliang+20)*1.03%>元</font><br />
                  我们电话：4007161979 QQ：20178758 
				  <%end if%></font></p></td>
              </tr>
              <tr>
                <td height="30">&nbsp;</td>
              </tr>
              <tr>
                <td align="center" class="about">[<a href="/hrt/index.asp"><font color="#AA0000">点击这里返回首页</font></a>]</td>
              </tr>
              <tr>
                <td>&nbsp;</td>
              </tr>
            </table>
          <% end if %>        </td>
      </tr>
      <tr>
        <td><img src="images/index_dh.jpg" width="502" height="7" /></td>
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
    <td>&nbsp;</td>
  </tr>
  <tr>
    <td>&nbsp;</td>
  </tr>
</table>
<!--#include file="foot.html"-->
</body>
</html>
