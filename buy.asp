<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<meta http-equiv="Content-Type" content="text/html; charset=gb2312" />
<meta name=keywords content="妇复春购买地址,妇复春胶囊价格,购买妇复春胶囊">
<meta name=description content="妇复春购买地址：妇复春网上销售服务中心,面向全国提供邮购业务；解决您购买妇复春胶囊不便的问题，本站妇复春胶囊价格为39.20元/盒，另加邮费15-20元，多购优惠。">
<title>在线订购 购买妇复春胶囊--妇复春胶囊价格 妇复春购买地址</title>
<script src="check_buy.js" type="text/javascript"></script>
<link href="images/CSS.css" rel="stylesheet" type="text/css" />
</head>

<body onload="check_data();">

<!--#include file="head.html"-->
<table width="736" height="60" border="0" cellpadding="0" cellspacing="0">
  <tr>
    <td width="66">&nbsp;</td>
    <td align="right"><img src="images/zxdg.jpg" alt="妇复春购买地址" width="250" height="56" /></td>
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
    <td class="color_Blue line_h22px"><table border="0" align="center" cellpadding="0" cellspacing="0">
        <tr>
          <td height="6"></td>
        </tr>
        <tr>
          <td><img src="images/index_th.jpg" width="502" height="9" /></td>
        </tr>
        <tr>
          <td background="images/index_zh.jpg"><table border="0" align="center" cellpadding="0" cellspacing="0">
              <tr>
                <td height="28" class="color_red line_h21px">温馨提示：凡是标有必须的选项，请您如实正确填写，以方便您的购买。</td>
              </tr>
            </table>
              <!--#include file="conn.asp"-->
              <%
	dim chanpin_id
	chanpin_id=request("chanpin_id")
	if chanpin_id="" then
		response.Write("对不起，我们无法判断您要购买什么产品")
		response.End()
	end if

		sql="select 产品名称,产品规格,产品价格,产品说明 from 产品表 where 产品编号="&chanpin_id
		set rs=Server.CreateObject("adodb.recordset")
		rs.open sql,conn,1,1
		if rs.eof then
			rs.close
			set rs=nothing
			conn.close
			set conn=nothing
			response.Write("对不起，我们无法判断您要购买什么产品")
			response.End()
		else
			chanpin_name=rs(0)
			chanpin_guige=rs(1)
			chanpin_jiage=rs(2)
			chanpin_shuoming=rs(3)
		end if
		rs.close
		set rs=nothing
		conn.close
		set conn=nothing
%>
              <table width="99%" border="0" align="center" cellpadding="3" cellspacing="0">
                <form id="afrm" name="afrm" method="post" action="action_buy.asp"  onsubmit="return chackfrom()">
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td width="4%" bgcolor="#F2F2F2">&nbsp;</td>
                    <td width="19%" align="right" bgcolor="#F2F2F2">产品名称：</td>
                    <td width="77%" bgcolor="#F2F2F2"><%=chanpin_name&"("&chanpin_guige&")"%>
                        <input name="dingdan_chanpin_name" value="<%=chanpin_name%>" type="hidden" id="dingdan_chanpin_name" />
                        <%
	if request("jinru_url")<>"" then
%>
                        <input name="jinru_url" value="<%=request("jinru_url")%>" type="hidden" id="jinru_url" />
                        <%
	end if
%>
                        <input name="dingdan_chanpin_id" value="<%=chanpin_id%>" type="hidden" id="dingdan_chanpin_id" />                    </td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">产品价格：</td>
                    <td bgcolor="#FFFFFF"><%=chanpin_jiage%>元/盒 （不含运费）
                      <input name="dingdan_chanpin_jiage" type="hidden" value="<%=chanpin_jiage%>" id="dingdan_chanpin_jiage" /></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">订购数量：</td>
                    <td valign="baseline" bgcolor="#FFFFFF"><input name="dingdan_chanpin_shuliang" type="text" class="box3" id="dingdan_chanpin_shuliang" size="10" onblur="check_num(this.value);"/>
                      &nbsp;盒&nbsp;<span id="chk_dingdan_chanpin_shuliang" class="color_red">必选 如：10或20或18</span></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">发货方式：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_chanpin_fkfs" type="radio" value="款到发货" />
                      款到发货
                      <input name="dingdan_chanpin_fkfs" type="radio" value="货到付款" checked="checked" />
                      货到付款<br />
                      快递费：20元/次；<br />货到付款需另支付3%的代收款手续费(最低15元，即12盒)</td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td colspan="3">&nbsp;</td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">您的姓名：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_name" type="text" class="box3" id="dingdan_name" size="13"  onblur="check_username(this.value);"/>
                        <span id="chk_dingdan_name" class="color_red">必选</span><br />
                      为方便收货，请务必填写真实姓名</td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">性别：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_sex" type="radio" value="男" checked="checked" />
                      男
                      <input type="radio" name="dingdan_sex" value="女" />
                      女</td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">固定电话：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_telphone" type="text" class="box3" id="dingdan_telphone" size="20" /></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">手机：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_mobile" type="text" class="box3" id="dingdan_mobile" size="20"  onblur="check_tel(this.value);"/>
                        <span id="chk_dingdan_mobile" class="color_red">必填</span></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">QQ：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_qq" type="text" class="box3" id="dingdan_qq" size="20" /></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">收货地址：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_address" type="text" class="box3" id="dingdan_address" size="36" onblur="check_addr(this.value);" />
                        <span id="chk_dingdan_address" class="color_red">必填<br />
                      </span> 请详细填写(省 市 区/县 街道 门牌号)，以便准确派送。</td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" bgcolor="#F2F2F2">邮编：</td>
                    <td bgcolor="#FFFFFF"><input name="dingdan_postcode" type="text" class="box3" id="dingdan_postcode" size="10" onblur="check_zipcode(this.value);"/>
                        <span id="chk_dingdan_postcode" class="color_red"> 必填</span></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td valign="top" bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" valign="top" bgcolor="#F2F2F2">病情介绍：</td>
                    <td bgcolor="#FFFFFF"><textarea name="dingdan_bingqing" cols="36" rows="4" class="box3" id="dingdan_bingqing">可不填…… 如：更年期潮热出汗烦躁失眠、眩晕耳鸣、骨质疏松、肌肉关节疼痛； 皮肤干燥、搔痒、皱折、色素沉着、老年斑出现、眼睛干涩； 心悸、胸闷气短、高血脂、更年期冠心病、更年期血压波动；月经紊乱、外阴搔痒、阴道炎、性交痛、性器官衰退等。</textarea></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td valign="top" bgcolor="#F2F2F2">&nbsp;</td>
                    <td align="right" valign="top" bgcolor="#F2F2F2">其它要求：</td>
                    <td bgcolor="#FFFFFF"><textarea name="dingdan_yaoqiu" cols="36" rows="2" class="box3" id="dingdan_yaoqiu">暂无要求…</textarea></td>
                  </tr>
                  <tr>
                    <td height="1" colspan="3" bgcolor="#dadada"></td>
                  </tr>
                  <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td height="32" valign="bottom" bgcolor="#FFFFFF"><input name="submit_tj" type="submit" id="submit_tj" value="审核完毕，提交订单" /></td>
                  </tr>
                </form>
              </table></td>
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
          <td background="images/index_z.jpg"><table width="96%" border="0" align="center" cellpadding="0" cellspacing="0">
              <tr>
                <td class="line_h24px large"> 　　<font color="#FF0000">重要提示：</font>我们特别委托国内知名快递APEX全一快递公司和宅急送快递公司，开办了全国范围里内480地区城市（全国二级城市市区及部分发达地区的三级城镇）货到付款业务，48-72小时内送货上门，代收货款。<br />
                  　　派送范围查询：400-716-1979 网上查询：<a href="http://www.apex100.com/businessadress.aspx" target="_blank" class="main">APEX全一快递</a> <a href="http://www.apex100.com/businessadress.aspx" target="_blank" class="main" >宅急送快递公司</a><br />
　　订购流程：确认派送范围，<a href="/buy.asp?chanpin_id=7" class="main">在线提交订单</a>或电话订购（400-716-1979）；完成订单后，保持您的电话畅通，收取货物并付款。<br />
                  
                  　　如果您所在地区尚未开通快递业务，请办理款到发货，或支付宝订购。</td>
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
