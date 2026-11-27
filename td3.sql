--Q1
select pseudo,cagnotte , inscrit from users order by inscrit,cagnotte desc;
--Q2
select id,prix from jeux where prix>10;
--Q3
select id,points from jeux join parties on jeux.id=parties.jeu where parties.joueur='Gandalf' ;
--Q4
select parties.jeu,points from parties where parties.joueur='Gandalf' ;
--Q5
select count(*) as "nb jeu", trunc(avg(prix),3) as "prix moyen" from jeux;
--Q6
select parties.jeu as "id jeu", sum(points) as "cumul" from parties group by parties.jeu ;
--Q7
select parties.jeu as "id jeu" ,count(*) as "nb parties" from parties group by parties.jeu having count(*)>1000000;
--Q8
select parties.joueur as "joueur",parties.jeu as "jeu",sum(points) as "cumul" from parties group by parties.joueur, parties.jeu having sum(points)>10000;
--Q9
select pseudo as "joueur" from users  except select joueurs from parties where quand>='2020';
--Q10
select joueurs from parties where quand='2020' group by joueurs having count(*)>=50;
--Q11
select jeu from parties group by jeu having count(jeu)>=1000; 