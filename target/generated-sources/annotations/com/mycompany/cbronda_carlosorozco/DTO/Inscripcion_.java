package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Inscripcion.class)
public class Inscripcion_ { 

    public static volatile SingularAttribute<Inscripcion, String> foto;
    public static volatile SingularAttribute<Inscripcion, Date> fechaNacimiento;
    public static volatile SingularAttribute<Inscripcion, Usuario> idUsuario;
    public static volatile SingularAttribute<Inscripcion, Integer> idInscripcion;

}