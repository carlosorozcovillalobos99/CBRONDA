package com.mycompany.cbronda_carlosorozco.DTO;

import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProductoPK;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import java.math.BigDecimal;
import javax.annotation.Generated;
import javax.persistence.metamodel.SingularAttribute;
import javax.persistence.metamodel.StaticMetamodel;

@Generated(value="EclipseLink-2.7.10.v20211216-rNA", date="2026-06-04T10:55:29")
@StaticMetamodel(PedidoProducto.class)
public class PedidoProducto_ { 

    public static volatile SingularAttribute<PedidoProducto, BigDecimal> precioUnitario;
    public static volatile SingularAttribute<PedidoProducto, Pedido> pedido;
    public static volatile SingularAttribute<PedidoProducto, Integer> cantidad;
    public static volatile SingularAttribute<PedidoProducto, Producto> producto;
    public static volatile SingularAttribute<PedidoProducto, PedidoProductoPK> pedidoProductoPK;

}