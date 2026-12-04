# Demande un login et un mot de passe, puis les compare au identifiants de env.sh
read -p "Votre login : " LOGIN
read -p "Votre mot de passe : " PASSWORD
. env.sh
if [ $LOGIN = $DBLOGIN ]
then
  if [ $PASSWORD = $DBPASSWORD ]
    then
      echo "Salutation " $PRENOM ". Bienvenue sur notre Super App."
  else
    echo "Login et / ou Mot de Passe incorrect"
  fi
else 
  echo "Login et / ou Mot de Passe incorrect"
fi

