package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.ListAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Jornada.class)
public class Jornada_ { 

    public static volatile SingularAttribute<Jornada, Date> fecha;
    public static volatile SingularAttribute<Jornada, Integer> numeroJornada;
    public static volatile ListAttribute<Jornada, Partido> partidoList;
    public static volatile SingularAttribute<Jornada, Integer> idJornada;
    public static volatile SingularAttribute<Jornada, Boolean> activa;

}