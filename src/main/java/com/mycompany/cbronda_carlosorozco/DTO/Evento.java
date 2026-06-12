/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DTO;

import java.io.Serializable;
import java.util.Date;
import java.util.List;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.Lob;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author carlo
 */
@Entity
@Table(name = "evento")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Evento.findAll", query = "SELECT e FROM Evento e"),
    @NamedQuery(name = "Evento.findByIdEvento", query = "SELECT e FROM Evento e WHERE e.idEvento = :idEvento"),
    @NamedQuery(name = "Evento.findByTipo", query = "SELECT e FROM Evento e WHERE e.tipo = :tipo"),
    @NamedQuery(name = "Evento.findByFecha", query = "SELECT e FROM Evento e WHERE e.fecha = :fecha"),
    @NamedQuery(name = "Evento.findByHora", query = "SELECT e FROM Evento e WHERE e.hora = :hora"),
    @NamedQuery(name = "Evento.findByLugar", query = "SELECT e FROM Evento e WHERE e.lugar = :lugar"),
    @NamedQuery(name = "Evento.findByCategoria", query = "SELECT e FROM Evento e WHERE e.categoria = :categoria"),
    @NamedQuery(name = "Evento.findProximos", query = "SELECT e FROM Evento e WHERE e.fecha >= CURRENT_DATE ORDER BY e.fecha ASC"),
    @NamedQuery(name = "Evento.findPasados", query = "SELECT e FROM Evento e WHERE e.fecha < CURRENT_DATE ORDER BY e.fecha DESC"),
    @NamedQuery(name = "Evento.findProximosByTipo", query = "SELECT e FROM Evento e WHERE e.fecha >= CURRENT_DATE AND e.tipo = :tipo ORDER BY e.fecha ASC"),
    @NamedQuery(name = "Evento.findPasadosByTipo", query = "SELECT e FROM Evento e WHERE e.fecha < CURRENT_DATE AND e.tipo = :tipo ORDER BY e.fecha DESC"),
    @NamedQuery(name = "Evento.findProximosByCategoria", query = "SELECT e FROM Evento e WHERE e.fecha >= CURRENT_DATE AND e.categoria = :categoria ORDER BY e.fecha ASC"),
    @NamedQuery(name = "Evento.findPasadosByCategoria", query = "SELECT e FROM Evento e WHERE e.fecha < CURRENT_DATE AND e.categoria = :categoria ORDER BY e.fecha DESC"),
    @NamedQuery(name = "Evento.findProximosByTipoYCategoria", query = "SELECT e FROM Evento e WHERE e.fecha >= CURRENT_DATE AND e.tipo = :tipo AND e.categoria = :categoria ORDER BY e.fecha ASC"),
    @NamedQuery(name = "Evento.findPasadosByTipoYCategoria", query = "SELECT e FROM Evento e WHERE e.fecha < CURRENT_DATE AND e.tipo = :tipo AND e.categoria = :categoria ORDER BY e.fecha DESC")})
public class Evento implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "idEvento")
    private Integer idEvento;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "tipo")
    private String tipo;
    @Basic(optional = false)
    @NotNull
    @Column(name = "fecha")
    @Temporal(TemporalType.DATE)
    private Date fecha;
    @Basic(optional = false)
    @NotNull
    @Column(name = "hora")
    @Temporal(TemporalType.TIME)
    private Date hora;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 100)
    @Column(name = "lugar")
    private String lugar;
    @Basic(optional = false)
    @NotNull
    @Size(min = 1, max = 20)
    @Column(name = "categoria")
    private String categoria;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "evento")
    private List<Asistencia> asistenciaList;

    public Evento() {
    }

    public Evento(Integer idEvento) {
        this.idEvento = idEvento;
    }

    public Evento(Integer idEvento, String tipo, Date fecha, Date hora, String lugar, String categoria) {
        this.idEvento = idEvento;
        this.tipo = tipo;
        this.fecha = fecha;
        this.hora = hora;
        this.lugar = lugar;
        this.categoria = categoria;
    }

    public Integer getIdEvento() {
        return idEvento;
    }

    public void setIdEvento(Integer idEvento) {
        this.idEvento = idEvento;
    }

    public String getTipo() {
        return tipo;
    }

    public void setTipo(String tipo) {
        this.tipo = tipo;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public Date getHora() {
        return hora;
    }

    public void setHora(Date hora) {
        this.hora = hora;
    }

    public String getLugar() {
        return lugar;
    }

    public void setLugar(String lugar) {
        this.lugar = lugar;
    }

    public String getCategoria() {
        return categoria;
    }

    public void setCategoria(String categoria) {
        this.categoria = categoria;
    }

    @XmlTransient
    public List<Asistencia> getAsistenciaList() {
        return asistenciaList;
    }

    public void setAsistenciaList(List<Asistencia> asistenciaList) {
        this.asistenciaList = asistenciaList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idEvento != null ? idEvento.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Evento)) {
            return false;
        }
        Evento other = (Evento) object;
        if ((this.idEvento == null && other.idEvento != null) || (this.idEvento != null && !this.idEvento.equals(other.idEvento))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.Evento[ idEvento=" + idEvento + " ]";
    }

}
