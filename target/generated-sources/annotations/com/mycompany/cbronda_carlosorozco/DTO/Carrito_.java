package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Carrito.class)
public class Carrito_ { 

    public static volatile SingularAttribute<Carrito, Integer> idCarrito;
    public static volatile SingularAttribute<Carrito, Usuario> idUsuario;
    public static volatile SingularAttribute<Carrito, Integer> cantidad;
    public static volatile SingularAttribute<Carrito, Producto> idProducto;

}