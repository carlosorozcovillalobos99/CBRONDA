/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DTO;

import java.io.Serializable;
import java.util.Date;
import javax.persistence.Basic;
import javax.persistence.CascadeType;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.ManyToOne;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToOne;
import javax.persistence.Table;
import javax.persistence.Temporal;
import javax.persistence.TemporalType;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author carlo
 */
@Entity
@Table(name = "partido")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Partido.findAll", query = "SELECT p FROM Partido p"),
    @NamedQuery(name = "Partido.findByIdPartido", query = "SELECT p FROM Partido p WHERE p.idPartido = :idPartido"),
    @NamedQuery(name = "Partido.findByResultadoLocal", query = "SELECT p FROM Partido p WHERE p.resultadoLocal = :resultadoLocal"),
    @NamedQuery(name = "Partido.findByResultadoVisitante", query = "SELECT p FROM Partido p WHERE p.resultadoVisitante = :resultadoVisitante"),
    @NamedQuery(name = "Partido.findByCategoria", query = "SELECT p FROM Partido p WHERE p.categoria = :categoria"),
    @NamedQuery(name = "Partido.findByEquipoLocal", query = "SELECT p FROM Partido p WHERE p.idEquipoLocal = :idEquipoLocal"),
    @NamedQuery(name = "Partido.findByEquipoVisitante", query = "SELECT p FROM Partido p WHERE p.idEquipoVisitante = :idEquipoVisitante"),
    @NamedQuery(name = "Partido.findByLugar", query = "SELECT p FROM Partido p WHERE p.lugar = :lugar"),
    @NamedQuery(name = "Partido.findProximos", query = "SELECT p FROM Partido p WHERE p.resultadoLocal IS NULL ORDER BY p.fecha ASC"),
    @NamedQuery(name = "Partido.findUltimos", query = "SELECT p FROM Partido p WHERE p.resultadoLocal IS NOT NULL ORDER BY p.fecha DESC"),
    @NamedQuery(name = "Partido.findPasadosByCategoria", query = "SELECT p FROM Partido p WHERE p.categoria = :categoria AND p.resultadoLocal IS NOT NULL ORDER BY p.fecha DESC"),
    @NamedQuery(name = "Partido.findAllPasados", query = "SELECT p FROM Partido p WHERE p.resultadoLocal IS NOT NULL ORDER BY p.fecha DESC"),
    @NamedQuery(name = "Partido.findByJornada", query = "SELECT p FROM Partido p WHERE p.idJornada.idJornada = :idJornada"),
    @NamedQuery(name = "Partido.findProximosByCategoria", query = "SELECT p FROM Partido p WHERE p.categoria = :categoria AND p.resultadoLocal IS NULL ORDER BY p.fecha ASC"),
    @NamedQuery(name = "Partido.actualizarResultado", query = "UPDATE Partido p SET p.resultadoLocal = :rl, p.resultadoVisitante = :rv WHERE p.idPartido = :id")})

public class Partido implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "idPartido")
    private Integer idPartido;
    @Column(name = "resultadoLocal")
    private Integer resultadoLocal;
    @Column(name = "resultadoVisitante")
    private Integer resultadoVisitante;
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
    @OneToOne(cascade = CascadeType.ALL, mappedBy = "idPartido")
    private Resumenpartido resumenpartido;
    @JoinColumn(name = "idEquipoLocal", referencedColumnName = "idEquipo")
    @ManyToOne(optional = false)
    private Equipo idEquipoLocal;
    @JoinColumn(name = "idEquipoVisitante", referencedColumnName = "idEquipo")
    @ManyToOne(optional = false)
    private Equipo idEquipoVisitante;
    @JoinColumn(name = "idJornada", referencedColumnName = "idJornada")
    @ManyToOne(optional = false)
    private Jornada idJornada;

    public Partido() {
    }

    public Partido(Integer idPartido) {
        this.idPartido = idPartido;
    }

    public Partido(Integer idPartido, Date fecha, Date hora, String lugar, String categoria) {
        this.idPartido = idPartido;
        this.fecha = fecha;
        this.hora = hora;
        this.lugar = lugar;
        this.categoria = categoria;
    }

    public Integer getIdPartido() {
        return idPartido;
    }

    public void setIdPartido(Integer idPartido) {
        this.idPartido = idPartido;
    }

    public Integer getResultadoLocal() {
        return resultadoLocal;
    }

    public void setResultadoLocal(Integer resultadoLocal) {
        this.resultadoLocal = resultadoLocal;
    }

    public Integer getResultadoVisitante() {
        return resultadoVisitante;
    }

    public void setResultadoVisitante(Integer resultadoVisitante) {
        this.resultadoVisitante = resultadoVisitante;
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

    public Resumenpartido getResumenpartido() {
        return resumenpartido;
    }

    public void setResumenpartido(Resumenpartido resumenpartido) {
        this.resumenpartido = resumenpartido;
    }

    public Equipo getIdEquipoLocal() {
        return idEquipoLocal;
    }

    public void setIdEquipoLocal(Equipo idEquipoLocal) {
        this.idEquipoLocal = idEquipoLocal;
    }

    public Equipo getIdEquipoVisitante() {
        return idEquipoVisitante;
    }

    public void setIdEquipoVisitante(Equipo idEquipoVisitante) {
        this.idEquipoVisitante = idEquipoVisitante;
    }

    public Jornada getIdJornada() {
        return idJornada;
    }

    public void setIdJornada(Jornada idJornada) {
        this.idJornada = idJornada;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idPartido != null ? idPartido.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Partido)) {
            return false;
        }
        Partido other = (Partido) object;
        if ((this.idPartido == null && other.idPartido != null) || (this.idPartido != null && !this.idPartido.equals(other.idPartido))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.Partido[ idPartido=" + idPartido + " ]";
    }

}
