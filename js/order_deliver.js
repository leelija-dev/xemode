function getAllOrderDeli(oid)
{
//alert("Hi..");
	var oid	= oid
	//alert(oid);
	var selNum = document.getElementById("selNum").value;
	var url= "order_deliver.inc.php?selNum=" + escape(selNum) + "&oid=" + escape(oid);
	request.open('GET',url,true);
	
	//set up a function to the server when its done
	request.onreadystatechange = geSaleProd;
	
	//writing response while verifying
	document.getElementById('showOrdDeliDetails').innerHTML=
	"<span class='orangeLetter padT10'>" +
	"" + 
	"<span class='padB5'> Loading ... </span></span>";
	
	//send the request
	request.send(null);
}

function geSaleProd()
{
	
	if(request.readyState == 4)
	{
		
		if(request.status == 200)
		{
			var xmlResponse = request.responseText;
			
			document.getElementById("showOrdDeliDetails").innerHTML = xmlResponse;
		}
		else if(request.status == 404)
		{
			alert("Request page doesn't exist");
		}
		else if(request.status == 403)
		{
			alert("Request page doesn't exist");
		}
		else
		{
			alert("Error: Status Code is " + request.statusText);
		}
	}
}//eof
