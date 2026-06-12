package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.math.BigDecimal;
import java.util.Date;
import javax.annotation.Generated;
import javax.persistence.metamodel.ListAttribute;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(Pedido.class)
public class Pedido_ { 

    public static volatile SingularAttribute<Pedido, Date> fecha;
    public static volatile SingularAttribute<Pedido, BigDecimal> total;
    public static volatile ListAttribute<Pedido, PedidoProducto> pedidoProductoList;
    public static volatile SingularAttribute<Pedido, Usuario> idUsuario;
    public static volatile SingularAttribute<Pedido, Integer> idPedido;

}