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
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToMany;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import javax.xml.bind.annotation.XmlRootElement;
import javax.xml.bind.annotation.XmlTransient;

/**
 *
 * @author carlo
 */
@Entity
@Table(name = "jornada")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Jornada.findAll", query = "SELECT j FROM Jornada j"),
    @NamedQuery(name = "Jornada.findByIdJornada", query = "SELECT j FROM Jornada j WHERE j.idJornada = :idJornada"),
    @NamedQuery(name = "Jornada.findByNumeroJornada", query = "SELECT j FROM Jornada j WHERE j.numeroJornada = :numeroJornada"),
    @NamedQuery(name = "Jornada.findByFecha", query = "SELECT j FROM Jornada j WHERE j.fecha = :fecha"),
    @NamedQuery(name = "Jornada.findByActiva", query = "SELECT j FROM Jornada j WHERE j.activa = :activa"),
    @NamedQuery(name = "Jornada.findSiguiente", query = "SELECT j FROM Jornada j WHERE j.activa = false AND j.numeroJornada > (SELECT MIN(j2.numeroJornada) FROM Jornada j2 WHERE j2.activa = true) ORDER BY j.numeroJornada ASC"),
    @NamedQuery(name = "Jornada.desactivar", query = "UPDATE Jornada j SET j.activa = false WHERE j.idJornada = :id"),
    @NamedQuery(name = "Jornada.activar", query = "UPDATE Jornada j SET j.activa = true WHERE j.idJornada = :id")})
public class Jornada implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "idJornada")
    private Integer idJornada;
    @Basic(optional = false)
    @NotNull
    @Column(name = "numeroJornada")
    private int numeroJornada;
    @Basic(optional = false)
    @NotNull
    @Column(name = "fecha")
    @Temporal(TemporalType.DATE)
    private Date fecha;
    @Basic(optional = false)
    @NotNull
    @Column(name = "activa")
    private boolean activa;
    @OneToMany(cascade = CascadeType.ALL, mappedBy = "idJornada")
    private List<Partido> partidoList;

    public Jornada() {
    }

    public Jornada(Integer idJornada) {
        this.idJornada = idJornada;
    }

    public Jornada(Integer idJornada, int numeroJornada, Date fecha, boolean activa) {
        this.idJornada = idJornada;
        this.numeroJornada = numeroJornada;
        this.fecha = fecha;
        this.activa = activa;
    }

    public Integer getIdJornada() {
        return idJornada;
    }

    public void setIdJornada(Integer idJornada) {
        this.idJornada = idJornada;
    }

    public int getNumeroJornada() {
        return numeroJornada;
    }

    public void setNumeroJornada(int numeroJornada) {
        this.numeroJornada = numeroJornada;
    }

    public Date getFecha() {
        return fecha;
    }

    public void setFecha(Date fecha) {
        this.fecha = fecha;
    }

    public boolean getActiva() {
        return activa;
    }

    public void setActiva(boolean activa) {
        this.activa = activa;
    }

    @XmlTransient
    public List<Partido> getPartidoList() {
        return partidoList;
    }

    public void setPartidoList(List<Partido> partidoList) {
        this.partidoList = partidoList;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idJornada != null ? idJornada.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Jornada)) {
            return false;
        }
        Jornada other = (Jornada) object;
        if ((this.idJornada == null && other.idJornada != null) || (this.idJornada != null && !this.idJornada.equals(other.idJornada))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.Jornada[ idJornada=" + idJornada + " ]";
    }

}
