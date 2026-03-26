<%@ page import= "java.util.regex.*" language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Résulats formulaire</title>
</head>
<body>
	<h1>LES DONNEES DU FORMULAIRE</h1>
	<% String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String mail = request.getParameter("mail");
		String mdp = request.getParameter("mdp");
		String tel = request.getParameter("tel");
		String adresse = request.getParameter("adresse");
	%>
	<p><b>Prénom : </b><%=prenom %><br>
		<%String regex  = "^[A-Za-z '_éàèùûïîê-]+$"; 
		Pattern patternPrenom = Pattern.compile(regex);
		Matcher matcherPrenom = patternPrenom.matcher(prenom);
		if(matcherPrenom.matches()){
		%>
		<b style="color:red">Prénom correct</b><br>
		<%}else { %>
		<b style="color:red">Prénom incorrect</b><br>
		<%} %>
		<b>Nom : </b><%=nom %><br>
		<%String regexNom  = "^[A-Za-z '_éàèùûïîê-]+$"; 
		Pattern patternNom = Pattern.compile(regexNom);
		Matcher matcherNom = patternNom.matcher(nom);
		if(matcherNom.matches()){
		%>
		<b style="color:red">Nom correct</b><br>
		<%}else { %>
		<b style="color:red">Nom incorrect</b><br>
		<%} %>
		<b>Mail : </b><%=mail %><br>
		<% if(mail != null){
			String regexMail  = "^[A-Za-z0-9]+@{1}[A-Za-z0-9]+\\.{1}[A-Za-z]{2,}$"; 
			Pattern patternMail = Pattern.compile(regexMail);
			Matcher matcherMail = patternMail.matcher(mail);
			if(matcherMail.matches()){
			%>
			<b style="color:red">Mail correct</b><br>
			<%}else { %>
			<b style="color:red">Mail incorrect</b><br>
			<%} 
		}%>
		<b>Mdp : </b><%=mdp %><br>
		<% if(mdp != null){
			String regexMdp  = "^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[@?!=$+#%-]).{12,}$"; 
			Pattern patternMdp = Pattern.compile(regexMdp);
			Matcher matcherMdp = patternMdp.matcher(mdp);
			if(matcherMdp.matches()){
			%>
			<b style="color:red">Mdp correct</b><br>
			<%}else { %>
			<b style="color:red">Mot de passe incorrect, doit contenir au moins 12 caractères <br> une majuscule <br> une miniscule <br> un chiffre <br> un caractere special parmi les suivants : @?!=$+#%-</b><br>
			<%} 
		}%>
		<b>Telephone : </b><%=tel %><br>
		<% if(tel != null){
			String regexTel  = "^(?:(?:\\+|00)33|0)\\s*[1-9](?:[\\s.-]?\\d{2}){4}$"; 
			Pattern patternTel = Pattern.compile(regexTel);
			Matcher matcherTel = patternTel.matcher(tel);
			if(matcherTel.matches()){
			%>
			<b style="color:red">Numéro de téléphone correct</b><br>
			<%}else { %>
			<b style="color:red">Numéro de téléphone incorrect </b><br>
			<%} 
		}%>
		<b>Adresse : </b><%=adresse %><br>
		<% if(adresse != null){
			String regexAdresse  = "^\\d{1,4}\\s?(bis|ter)?\\s+[A-Za-zàâäéèêëîïôöùûüç' -]+,?\\s\\d{5}\\s[A-Za-zàâäéèêëîïôöùûüç' -]+$"; 
			Pattern patternAdresse  = Pattern.compile(regexAdresse );
			Matcher matcherAdresse  = patternAdresse .matcher(adresse);
			if(matcherAdresse .matches()){
			%>
			<b style="color:red">Adresse correct</b><br>
			<%}else { %>
			<b style="color:red">Adresse incorrect </b><br>
			<%} 
		}%>
	</p>
</body>
</html>