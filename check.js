		var flag=[0,0,0,0,0];
		function get(str)
        {
	      return document.getElementById(str);
        }
	//----------姓名检测
	function check_name(username){
			var reusername=/[\u0391-\uFFE5]/;
			var b_username=reusername.test(username);
			var reSpace=/\s+/;
			var b_username_space=reSpace.test(username);
			if(b_username){
				get("chk_faq_name").innerHTML=" <img src='images/ok.gif'/>";
				flag[1]=1;
				check_data();
			}
			//-------合法性检测:不能包含空格
			else if(b_username_space){
				get("chk_faq_name").innerHTML="<img src='images/no.gif'/> 姓名不能为空格";
				flag[1]=0;
				check_data();
				
			}
			else{
				get("chk_faq_name").innerHTML="<img src='images/no.gif'/> 姓名只能是汉字，且不能为空";
				flag[1]=0;
				check_data();
			}
			
		}
	//----------年龄数字检测
    function check_age(num){
			var renum=/^\d+$/;
			var b_num=renum.test(num);
			if(b_num){
				get("chk_faq_age").innerHTML=" <img src='images/ok.gif'/>";
				flag[0]=1;
				check_data();
			}
			else{
				get("chk_faq_age").innerHTML=" <img src='images/no.gif'/> 只能是数字";
				flag[0]=0;
				check_data();
			}
		}
	//----------电话检测
    function check_tel(obj){
		    var tel=get("faq_tel").value;
			var retel=/^\d+$/;
			var b_tel=retel.test(tel);
			if(tel.length<11){
				get("chk_faq_tel").innerHTML="<img src='images/no.gif'/> 号码长度不正确";
				flag[2]=0;
				check_data();
			}
			else if(b_tel){
				get("chk_faq_tel").innerHTML="<img src='images/ok.gif'/>";
				flag[2]=1;
				check_data();
			}
			else{
				get("chk_faq_tel").innerHTML="<img src='images/no.gif'/> 电话号码错误";
				flag[2]=0;
				check_data();
			}
		}
	//----------地址检测
    function check_addr(obj){
		    var addr=get("faq_address").value;
			var readdr=/[\u0391-\uFFE5]/;
			var b_addr=readdr.test(addr);
			if(addr.length<10){
				get("chk_faq_address").innerHTML="<br /><img src='images/no.gif'/>收货地址不详细(10个汉字以上)<br />";
				flag[3]=0;
				check_data();
			}
			else if(b_addr){
				get("chk_faq_address").innerHTML=" <img src='images/ok.gif'/><br />";
				flag[3]=1;
				check_data();
			}
			else{
				get("chk_faq_address").innerHTML="<br /><img src='images/no.gif'/> 收货地址错误<br />";
				flag[3]=0;
				check_data();
			}
		}
	//----------邮政编码检测
    function check_zipcode(obj){
		    var zipcode=get("faq_postcode").value;
			var rezipcode=/^\d+$/;
			var b_zipcode=rezipcode.test(zipcode);
			if(zipcode.length<6){
				get("chk_faq_postcode").innerHTML=" <img src='images/no.gif'/> 邮政编码长度不正确";
				flag[4]=0;
				check_data();
			}
			else if(b_zipcode){
				get("chk_faq_postcode").innerHTML=" <img src='images/ok.gif'/>";
				flag[4]=1;
				check_data();
			}
			else{
				get("chk_faq_postcode").innerHTML=" <img src='images/no.gif'/> 邮政编码错误";
				flag[4]=0;
				check_data();
			}
		}
		//---------检查数据,使提交按钮是否生效
			function check_data(){
				if( flag[0]==1&&flag[1]==1 && flag[2]==1 && flag[3]==1 && flag[4]==1 ){
					get("submit_tj").disabled=false;
				}
				else{
					get("submit_tj").disabled=true;
				}
			}
	  
			
	
	
	