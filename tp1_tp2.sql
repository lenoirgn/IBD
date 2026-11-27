--Q1 a:
select dossard ,nom  from coureurs;
--Q1 b:
select dossard, nom, from coureurs order by dossard;
--Q1 c:
select equipe,dossard,nom from coureurs order by equipe, nom;
--Q1 d:
select dossard,nom,taille from coureurs order by taille ;
--Q1 e:
select nom,dossard from coureurs where coureurs."equipe"='LavePlusBlanc';
--Q1 f:
select nom,dossard from coureurs where coureurs."equipe"='LavePlusBlanc';
--Q1 g:
select nom,taille,equipe from coureurs where taille<180;
--Q1 h:
select nom,taille,equipe from coureurs where taille<180  order by taille;
--Q1 i:
select couleur from equipes;
--Q2 a:
select nom || ' '||'appartient a l''equipe'|| ' '||equipe from coureurs;
--Q2 b:
select nom || ' '||'appartient a l''equipe'|| ' '||equipe  as appartenance from coureurs;
--Q2 c:
select upper(nom) as nom_maj, length(nom) as lg from coureurs;
--Q2 d:
select upper(nom) as nom_maj, length(nom) as lg from coureurs order by length(nom);
select upper(nom) as nom_maj, length(nom) as lg from coureurs order by lg;
--Q2 e:
select dossard ,upper(substring(nom,1,1)) || lower(substring(nom,2,length(nom))) as nom, substring(equipe,1,3) as equipe from coureurs;
--Q3 a:
select nom from coureurs where nom like 'a%';
--Q3 b:
select nom from coureurs where nom like '%er%';
--Q3 c:
select nom from coureurs where nom like '_____';
--Q3 d:
select nom from coureurs where nom like 'a__';
--Q3 e:
select nom from coureurs where nom like 'a__%';
--Q4 a:
select (taille/100) as taille_m from coureurs;
/* on obtient 1,1,1 normalement, on doit 1,..m */
--Q4 b:
select (taille/100.0.0) as taille_m from coureurs;
--Q4 c:
select cast(taille/100.0 as decimal) as taille_m from coureurs;
--Q4 d:
select trunc(taille/100.0,2) as taille_m from coureurs;
--Q5 a:
select * from coureurs join equipes on coureurs.equipe = equipes.nom;
--Q5 b:
select  dossard,coureurs.nom,equipes.nom as equipe,couleur from coureurs join equipes on coureurs.equipe = equipes.nom;
--Q5 c:
select coureurs.nom, directeur from coureurs  join equipes on coureurs.equipe = equipes.nom;
--Q5 d:
select coureurs.nom,dossard from coureurs join equipes on  coureurs.equipe=equipes.nom where directeur='Ralph';
--Q5 e:
select coureurs.nom,dossard from coureurs join equipes on  coureurs.equipe=equipes.nom where directeur='alphonse';
--Q6 a:
insert into equipes (couleur,directeur,nom) values ('orange','Archibald','Nouvelle Equipe');
--Q6 b:
insert into coureurs (dossard,nom,equipe,taille) values (8,'Jean','Nouvelle Equipe',180);
insert into coureurs (dossard,nom,equipe,taille) values (9,'Moi','Nouvelle Equipe',175);
--Q7 a:
select * from equipes where directeur is NULL;
--Q7 b:
select * from equipes where directeur is not NULL;
--Q8 a:
update coureurs set taille=taille-1 where equipe='PiscouBank';

--Q8 b:
update equipes set directeur= 'Sow' where directeur is null ;

--Q9 1:
select  Max(taille) as "talle maxi" , cast(Avg(taille) as NUMERIC(5,2)) as "taille moyenne" from coureurs;
--Q9 2:
select  Max(taille) as "talle maxi" , cast(Avg(taille) as NUMERIC(5,2)) as "taille moyenne" , count(*) as "nombre de coureurs" from coureurs;
--Q9 3:
select count(*) as "nombre s'equipes", count(directeur) as "nombre d'equipes avec directeur" from equipes;
--Q10 1:
select coureurs.dossard, nom,quand from coureurs left join visites on coureurs.dossard=visites.dossard;
--Q10 2:
select coureurs.dossard, nom from visites  join coureurs on coureurs.dossard=visites.dossard;
