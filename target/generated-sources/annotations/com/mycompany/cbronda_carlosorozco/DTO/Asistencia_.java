package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.AsistenciaPK;
import com.mycompany.cbronda_carlosorozco.DTO.Evento;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Asistencia.class)
public class Asistencia_ { 

    public static volatile SingularAttribute<Asistencia, String> estado;
    public static volatile SingularAttribute<Asistencia, Evento> evento;
    public static volatile SingularAttribute<Asistencia, AsistenciaPK> asistenciaPK;
    public static volatile SingularAttribute<Asistencia, Jugador> jugador;

}