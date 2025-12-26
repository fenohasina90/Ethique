create table AnneeScolaire (
    id serial primary key,
    annee_debut int not null,
    annee_fin int not null,
    unique (annee_debut, annee_fin)
);

create table Tranche (
    id serial primary key,
    date_debut date not null,   
    date_fin date not null,
    nom varchar(50) not null,
    unique (date_debut, date_fin),
    id_annee_scolaire int references AnneeScolaire(id)    
);

create table Mois (
    id serial primary key,
    nom varchar(50) not null unique
    code varchar(10) not null unique
);

create table Tranche_Mois (
    id serial primary key,
    id_tranche int references Tranche(id),
    id_mois int references Mois(id),
);

create table sexe (
    id serial primary key,
    nom varchar(100) not null unique
);

create table Mere (
    id serial primary key,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    telephone varchar(15) not null unique,
    profession varchar(100),
    email varchar(100) unique
);

create table Peres (
    id serial primary key,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    telephone varchar(15) not null unique,
    profession varchar(100),
    email varchar(100) unique
);

create table Tuteur (
    id serial primary key,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    telephone varchar(15) not null unique,
    profession varchar(100),
    email varchar(100) unique
);

create table Responsable_etudiant (
    id serial primary key,
    id_mere int references Mere(id),
    id_pere int references Peres(id),
    id_tuteur int references Tuteur(id)
);

create table Etudiant (
    id serial primary key,
    code_etudiant varchar(20) not null unique,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    date_naissance date not null,
    lieu_naissance varchar(100) not null,
    adresse varchar(200) not null,
    images varchar(200),
    id_sexe int references sexe(id),
    id_parents int references Parents(id)
);

create table Niveau (
    id serial primary key,
    nom varchar(100) not null unique
);

create table Classe (
    id serial primary key,
    code varchar(20) not null unique,
    nom varchar(100) not null,
    id_niveau int references Niveau(id),
    unique (nom, id_niveau)
);

create table Droits_inscription (
    id serial primary key,
    id_annee_scolaire int references AnneeScolaire(id),
    montant decimal(10,2) not null
);

create table Inscription (
    id serial primary key,
    date_inscription date not null,
    id_droits int references Droits_inscription(id),
    id_classe int references Classe(id),
    id_etudiant int references Etudiant(id),
);

create table Matiere (
    id serial primary key,
    code varchar(20) not null unique,
    nom varchar(100) not null unique
);

create table Matiere_Classe (
    id serial primary key,
    id_matiere int references Matiere(id),
    id_classe int references Classe(id),
    unique (id_matiere, id_classe),
    coefficient int not null
);

create table Type_Evaluation (
    id serial primary key,
    nom varchar(100) not null unique
);

create table Note (
    id serial primary key,
    valeur decimal(5,2) not null,
    date_enregistrement date not null,
    id_inscription int references Inscription(id),
    id_matiere_classe int references Matiere_Classe(id),
    id_tranche int references Tranche(id),
    id_type_evaluation int references Type_Evaluation(id),
    unique (id_inscription, id_matiere_classe, id_tranche)
);

create table Personnel (
    id serial primary key,
    nom varchar(100) not null,
    prenom varchar(100) not null,
    poste varchar(100) not null,
    telephone varchar(15) not null unique,
    email varchar(100) unique
);

create table Droits_examen (
    id serial primary key,
    id_tranche int references Tranche(id),
    montant decimal(10,2) not null
);

create table Paiement_examen (
    id serial primary key,
    date_paiement date not null,
    id_droits_examen int references Droits_examen(id),
    id_inscription int references Inscription(id),
    montant decimal(10,2) not null
);

create table Ecolage_mensuel (
    id serial primary key,
    id_annee_scolaire int references AnneeScolaire(id),
    id_classe int references Classe(id),    
    montant decimal(10,2) not null,
    date_paiement date not null
);

create table Paiement_ecolage (
    id serial primary key,
    id_ecolage_mensuel int references Ecolage_mensuel(id),
    id_inscription int references Inscription(id),
    id_tranche_mois int references Tranche_Mois(id)
);
0
create table Statut_Paiement_Ecolage (
    id serial primary key,
    statut varchar(50) not null -- e.g., 'Paid', 'Unpaid', 'Partial'
);


create table Historique_Paiement_Ecolage (
    id serial primary key,
    id_paiement_ecolage int references Paiement_ecolage(id),
    date_modification date not null,
    id_staut_paiement_ecolage int references Statut_Paiement_Ecolage(id),
    ancien_montant_paye decimal(10,2) not null,
    nouveau_montant_paye decimal(10,2) not null,
    ancien_montant_restant decimal(10,2) not null,
    nouveau_montant_restant decimal(10,2) not null
);


