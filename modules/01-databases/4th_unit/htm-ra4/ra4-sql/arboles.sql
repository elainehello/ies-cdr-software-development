drop database if exists arboles;
create database arboles;
use arboles;

create table ejemplar_arbol(
cod_arbol int not null,
especie varchar(50) not null,
fotografia varchar(100),
descripcion varchar(100),
constraint pk_arbol primary key (cod_arbol)
);

create table operario(
dni char(9) not null,
nombre varchar(50),
constraint pk_operario primary key (dni)
);

create table actividad(
fecha date not null,
cod_arbol int not null,
tipo varchar(10) not null,
constraint pk_actividad primary key (fecha, cod_arbol),
constraint ck_actividad_tipo check (tipo in ('PODA', 'MEDICION', 'LIMPIEZA', 'PLAGA')),
constraint fk_actividad_ejemplar_arbol foreign key (cod_arbol) references ejemplar_arbol(cod_arbol) on delete cascade on update cascade
);

create table poda(
fecha date not null,
cod_arbol int not null,
poda_tala varchar(4) not null,
foto varchar(100),
comentarios varchar(200),
constraint ck_poda_tala check (poda_tala in ('poda', 'tala')),
constraint pk_poda primary key (fecha, cod_arbol),
constraint fk_poda_act foreign key (fecha, cod_arbol) references actividad(fecha, cod_arbol) on delete cascade on update cascade
);

create table medicion(
fecha date not null,
cod_arbol int not null,
alt decimal(5,2), 
edad int,
tam_copa decimal(5,2),
constraint ck_medicion check (alt >0 and edad >= 0 and tam_copa >0),
constraint pk_medicion primary key (fecha, cod_arbol),
constraint fk_medicion_actividad foreign key (fecha, cod_arbol) references actividad (fecha, cod_arbol) on delete cascade on update cascade
);

create table limpieza(
fecha date not null,
cod_arbol int not null,
description varchar(200),
constraint pk_limpieza primary key (fecha, cod_arbol),
constraint fk_limpieza_actividad foreign key (fecha, cod_arbol) references actividad (fecha, cod_arbol) on delete cascade on update cascade
);

create table plaga(
fecha date not null,
cod_arbol int not null,
especie varchar(100),
tratamiento varchar(100),
constraint pk_plaga primary key (fecha, cod_arbol),
constraint fk_plaga_actividad foreign key (fecha, cod_arbol) references actividad (fecha, cod_arbol) on delete cascade on update cascade
);

alter table plaga add num_arbol int;
alter table plaga modify especie varchar(101);

alter table plaga modify especie varchar(42);

create table participa(
fecha date not null,
dni char(9) not null,
cod_arbol int not null,
constraint pk_participa primary key (fecha, dni, cod_arbol),
constraint fk_participa_acti foreign key (fecha, cod_arbol) references actividad (fecha, cod_arbol) on delete cascade on update cascade,
constraint fk_participa_operario foreign key (dni) references operario (dni)
);
