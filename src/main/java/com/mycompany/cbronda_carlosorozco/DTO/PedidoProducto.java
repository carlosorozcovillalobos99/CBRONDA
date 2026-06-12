/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DTO;

import java.io.Serializable;
import java.math.BigDecimal;
import javax.persistence.Column;
import javax.persistence.EmbeddedId;
import javax.persistence.Entity;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.Table;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author carlo
 */
@Entity
@Table(name = "pedidoproducto")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "PedidoProducto.findAll", query = "SELECT p FROM PedidoProducto p"),
    @NamedQuery(name = "PedidoProducto.findByCantidad", query = "SELECT p FROM PedidoProducto p WHERE p.cantidad = :cantidad"),
    @NamedQuery(name = "PedidoProducto.findByIdProducto", query = "SELECT p FROM PedidoProducto p WHERE p.pedidoProductoPK.idProducto = :idProducto"),
    @NamedQuery(name = "PedidoProducto.findByIdPedido", query = "SELECT p FROM PedidoProducto p WHERE p.pedidoProductoPK.idPedido = :idPedido")})
public class PedidoProducto implements Serializable {

    private static final long serialVersionUID = 1L;
    @EmbeddedId
    protected PedidoProductoPK pedidoProductoPK;
    @Column(name = "cantidad")
    private Integer cantidad;
    @JoinColumn(name = "idPedido", referencedColumnName = "idPedido", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Pedido pedido;
    @JoinColumn(name = "idProducto", referencedColumnName = "idProducto", insertable = false, updatable = false)
    @ManyToOne(optional = false)
    private Producto producto;
    @Column(name = "precioUnitario")
    private BigDecimal precioUnitario;

    public PedidoProducto() {
    }

    public PedidoProducto(PedidoProductoPK pedidoProductoPK) {
        this.pedidoProductoPK = pedidoProductoPK;
    }

    public PedidoProducto(int idProducto, int idPedido) {
        this.pedidoProductoPK = new PedidoProductoPK(idProducto, idPedido);
    }

    public PedidoProductoPK getPedidoProductoPK() {
        return pedidoProductoPK;
    }

    public void setPedidoProductoPK(PedidoProductoPK pedidoProductoPK) {
        this.pedidoProductoPK = pedidoProductoPK;
    }

    public Integer getCantidad() {
        return cantidad;
    }

    public void setCantidad(Integer cantidad) {
        this.cantidad = cantidad;
    }

    public Pedido getPedido() {
        return pedido;
    }

    public void setPedido(Pedido pedido) {
        this.pedido = pedido;
    }

    public Producto getProducto() {
        return producto;
    }

    public void setProducto(Producto producto) {
        this.producto = producto;
    }

    public BigDecimal getPrecioUnitario() {
        return precioUnitario;
    }

    public void setPrecioUnitario(BigDecimal precioUnitario) {
        this.precioUnitario = precioUnitario;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (pedidoProductoPK != null ? pedidoProductoPK.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof PedidoProducto)) {
            return false;
        }
        PedidoProducto other = (PedidoProducto) object;
        if ((this.pedidoProductoPK == null && other.pedidoProductoPK != null) || (this.pedidoProductoPK != null && !this.pedidoProductoPK.equals(other.pedidoProductoPK))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto[ pedidoProductoPK=" + pedidoProductoPK + " ]";
    }

}
