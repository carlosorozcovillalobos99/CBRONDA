package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Equipo;
import com.mycompany.cbronda_carlosorozco.DTO.Jornada;
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Partido.class)
public class Partido_ { 

    public static volatile SingularAttribute<Partido, Date> fecha;
    public static volatile SingularAttribute<Partido, Integer> resultadoVisitante;
    public static volatile SingularAttribute<Partido, Date> hora;
    public static volatile SingularAttribute<Partido, String> lugar;
    public static volatile SingularAttribute<Partido, String> categoria;
    public static volatile SingularAttribute<Partido, Integer> resultadoLocal;
    public static volatile SingularAttribute<Partido, Equipo> idEquipoVisitante;
    public static volatile SingularAttribute<Partido, Integer> idPartido;
    public static volatile SingularAttribute<Partido, Jornada> idJornada;
    public static volatile SingularAttribute<Partido, Resumenpartido> resumenpartido;
    public static volatile SingularAttribute<Partido, Equipo> idEquipoLocal;

}