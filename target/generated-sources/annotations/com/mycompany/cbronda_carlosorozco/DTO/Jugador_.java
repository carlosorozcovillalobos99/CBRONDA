package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Asistencia;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.ListAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Jugador.class)
public class Jugador_ { 

    public static volatile SingularAttribute<Jugador, Integer> idJugador;
    public static volatile SingularAttribute<Jugador, String> foto;
    public static volatile SingularAttribute<Jugador, Date> fechaNacimiento;
    public static volatile SingularAttribute<Jugador, String> categoria;
    public static volatile SingularAttribute<Jugador, Usuario> idUsuario;
    public static volatile ListAttribute<Jugador, Asistencia> asistenciaList;

}