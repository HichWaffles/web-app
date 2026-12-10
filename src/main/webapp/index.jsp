<%@page import="tn.enis.calcul.CalculMetier" %>
<% 
	double a=0;double b=0;double res=0;
	String action=request.getParameter("action");
	if(action!=null){
		a= Double.parseDouble(request.getParameter("a"));
		b= Double.parseDouble(request.getParameter("b"));
		CalculMetier metier = new CalculMetier();
		if(action.equals("addition")){ res = metier.addition(a,b);}
		else {res=metier.multiplication(a, b);}
	}
%>
<html>
	<body>
		<form action="index.jsp" method="POST">
			<table>
				<tr>
					<td>A:</td><td><input type="text" name="a" value="<%=a%>"/></td>
					<td>B:</td><td><input type="text" name="b" value="<%=b%>"/></td>	
				</tr>
				<tr>
					<td><input type="submit" name="action" value="addition"/></td>
					<td><input type="submit" name="action" value="multiplication"/></td>	
				</tr>
				<tr>
					<td>Resultat:</td><td><%=res%></td>
				</tr>
			</table>
		</form>
	</body>
</html>