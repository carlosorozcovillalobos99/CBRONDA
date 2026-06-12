/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DTO;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Entity;
import javax.persistence.GeneratedValue;
import javax.persistence.GenerationType;
import javax.persistence.Id;
import javax.persistence.JoinColumn;
import javax.persistence.Lob;
import javax.persistence.NamedQueries;
import javax.persistence.NamedQuery;
import javax.persistence.OneToOne;
import javax.persistence.Table;
import javax.validation.constraints.NotNull;
import javax.validation.constraints.Size;
import javax.xml.bind.annotation.XmlRootElement;

/**
 *
 * @author carlo
 */
@Entity
@Table(name = "resumenpartido")
@XmlRootElement
@NamedQueries({
    @NamedQuery(name = "Resumenpartido.findAll", query = "SELECT r FROM Resumenpartido r"),
    @NamedQuery(name = "Resumenpartido.findByIdResumen", query = "SELECT r FROM Resumenpartido r WHERE r.idResumen = :idResumen"),
    @NamedQuery(name = "Resumenpartido.findByFotos", query = "SELECT r FROM Resumenpartido r WHERE r.fotos = :fotos"),
    @NamedQuery(name = "Resumenpartido.findByIdPartido", query = "SELECT r FROM Resumenpartido r WHERE r.idPartido.idPartido = :idPartido")})
public class Resumenpartido implements Serializable {

    private static final long serialVersionUID = 1L;
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Basic(optional = false)
    @Column(name = "idResumen")
    private Integer idResumen;
    @Basic(optional = false)
    @NotNull
    @Lob
    @Size(min = 1, max = 65535)
    @Column(name = "resumen")
    private String resumen;
    @Size(max = 255)
    @Column(name = "fotos")
    private String fotos;
    @JoinColumn(name = "idPartido", referencedColumnName = "idPartido")
    @OneToOne(optional = false)
    private Partido idPartido;

    public Resumenpartido() {
    }

    public Resumenpartido(Integer idResumen) {
        this.idResumen = idResumen;
    }

    public Resumenpartido(Integer idResumen, String resumen) {
        this.idResumen = idResumen;
        this.resumen = resumen;
    }

    public Integer getIdResumen() {
        return idResumen;
    }

    public void setIdResumen(Integer idResumen) {
        this.idResumen = idResumen;
    }

    public String getResumen() {
        return resumen;
    }

    public void setResumen(String resumen) {
        this.resumen = resumen;
    }

    public String getFotos() {
        return fotos;
    }

    public void setFotos(String fotos) {
        this.fotos = fotos;
    }

    public Partido getIdPartido() {
        return idPartido;
    }

    public void setIdPartido(Partido idPartido) {
        this.idPartido = idPartido;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (idResumen != null ? idResumen.hashCode() : 0);
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof Resumenpartido)) {
            return false;
        }
        Resumenpartido other = (Resumenpartido) object;
        if ((this.idResumen == null && other.idResumen != null) || (this.idResumen != null && !this.idResumen.equals(other.idResumen))) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido[ idResumen=" + idResumen + " ]";
    }

}
