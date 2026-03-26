<%@ page import= "java.util.regex.*" language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<style>
	form{
		width:50%;
		background-color : blue;
		padding : 50px;
		border-radius : 50px;
		margin-left : 50%;
		transform : translateX(-50%);
	}
	input{
		width: 100%;
		height : 30px;
		margin-bottom : 10px;
	}
	label{
	color : orange;
	}
</style>
</head>
<body>
	<% String prenom = request.getParameter("prenom");
		String nom = request.getParameter("nom");
		String mail = request.getParameter("mail");
		String mdp = request.getParameter("mdp");
		String tel = request.getParameter("tel");
		String adresse = request.getParameter("adresse");
	%>
		<form method='POST' action= ''>
			<label for="prenom">Prenom</label>
			<input type="text" id="prenom" name="prenom" placeholder="John" required pattern="^[A-Za-z '_éàèùûïîê-]+$">
			<% if(prenom != null){ String regex  = "^[A-Za-z '_éàèùûïîê-]+$"; 
			Pattern patternPrenom = Pattern.compile(regex);
			Matcher matcherPrenom = patternPrenom.matcher(prenom);
			if(matcherPrenom.matches()){
			%>
			<b style="color:red">Prénom correct</b><br>
			<%}else { %>
			<b style="color:red">Prénom incorrect</b><br>
			<%} }%>
			<label for="nom">Nom</label>
			<input type="text" id="nom" name="nom" placeholder="Doe" required pattern="^[A-Za-z '_éàèùûïîê-]+$">
			<% if(nom != null){ String regexNom  = "^[A-Za-z '_éàèùûïîê-]+$"; 
			Pattern patternNom = Pattern.compile(regexNom);
			Matcher matcherNom = patternNom.matcher(nom);
			if(matcherNom.matches()){
			%>
			<b style="color:red">Nom correct</b><br>
			<%}else { %>
			<b style="color:red">Nom incorrect</b><br>
			<%} }%>
			<label for="mail">Mail</label>
			<input type="email" id="mail" name= "mail" placeholder="john@gamil.com" required pattern="^[A-Za-z0-9]+@{1}[A-Za-z0-9]+\.{1}[A-Za-z]{2,}$">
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
			<label for="mdp">Mot de passe</label>
			<input type="password" id="mdp" name="mdp" placeholder="**************" required pattern="^(?=.*?[A-Z])(?=.*?[a-z])(?=.*?[0-9])(?=.*?[@?!=$+#%-]).{12,}$">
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
			<label for="tel">telephone</label>
			<input type="text" id="tel" name="tel" placeholder="0601020304" required pattern="^(?:(?:\+|00)33|0)\s*[1-9](?:[\s.-]?\d{2}){4}$">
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
			<label for="adresse">adresse</label>
			<input type="text" id="adresse" name="adresse" placeholder="5 rue de paris 75001 Paris" required pattern="^\d{1,4}\s?(bis|ter)?\s+[A-Za-zàâäéèêëîïôöùûüç' -]+,?\s\d{5}\s[A-Za-zàâäéèêëîïôöùûüç' -]+$">
			<% if(adresse != null){
			String regexAdresse  = "^\\d{1,4}\\s?(bis|ter)?\\s+[A-Za-zàâäéèêëîïôöùûüç' -]+,?\\s\\d{5}\\s[A-Za-zàâäéèêëîïôöùûüç' -]+$"; 
			Pattern patternAdresse  = Pattern.compile(regexAdresse );
			Matcher matcherAdresse  = patternAdresse .matcher(adresse);
			if(!matcherAdresse .matches()){
			%>
			<b style="color:red">Adresse incorrect</b><br>
			<%}
			}%>
			<input type="submit" value="s'inscrire" name="sub">
		</form>
		
</body>
</html>