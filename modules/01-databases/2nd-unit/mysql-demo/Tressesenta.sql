create database if not exists tressesenta;
use tressesenta;

create table persona(
cod_per varchar(50) primary key,
nombre varchar(50),
apellido varchar(50),
direccion varchar(50),
telefono int
);

create table voluntario(
cod_vol varchar(50),
constraint fk_volutario_persona foreign key (cod_vol) references persona(cod_per)
);

create table puesto(
nombre varchar(50),
cometido varchar(50)
);

create table desempenia(
cod_desem varchar(50),
nombre_puesto varchar(50),
constraint fk_desempenia_volutario foreign key (cod_desem) references voluntario(cod_vol),
constraint fk_desempenia_puesto foreign key (nombre_puesto) references puesto(nombre)
);

create table carrera(
cod_carre varchar(50) primary key,
sexo varchar(25),
categoria varchar(50),
hora_salida timestamp
);

create table club(
cod_club varchar(50) primary key,
nombre varchar(50),
pers_responsable varchar(50),
telefono int
);

create table corredor(
num_dorsal varchar(50) primary key,
fecha_nacimiento date,
cod_per varchar(50),
cod_carre varchar(50),
puesto varchar(25),
cod_club varchar(50),
constraint fk_corredor_persona foreign key (cod_per) references persona(cod_per),
constraint fk_corredor_carrera foreign key (cod_carre) references carrera(cod_carre),
constraint fk_corredor_club foreign key (cod_club) references club(cod_club)
);
