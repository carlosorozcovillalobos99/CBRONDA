/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DTO;

import java.io.Serializable;
import javax.persistence.Basic;
import javax.persistence.Column;
import javax.persistence.Embeddable;
import javax.validation.constraints.NotNull;

/**
 *
 * @author carlo
 */
@Embeddable
public class AsistenciaPK implements Serializable {

    @Basic(optional = false)
    @NotNull
    @Column(name = "idJugador")
    private int idJugador;
    @Basic(optional = false)
    @NotNull
    @Column(name = "idEvento")
    private int idEvento;

    public AsistenciaPK() {
    }

    public AsistenciaPK(int idJugador, int idEvento) {
        this.idJugador = idJugador;
        this.idEvento = idEvento;
    }

    public int getIdJugador() {
        return idJugador;
    }

    public void setIdJugador(int idJugador) {
        this.idJugador = idJugador;
    }

    public int getIdEvento() {
        return idEvento;
    }

    public void setIdEvento(int idEvento) {
        this.idEvento = idEvento;
    }

    @Override
    public int hashCode() {
        int hash = 0;
        hash += (int) idJugador;
        hash += (int) idEvento;
        return hash;
    }

    @Override
    public boolean equals(Object object) {
        // TODO: Warning - this method won't work in the case the id fields are not set
        if (!(object instanceof AsistenciaPK)) {
            return false;
        }
        AsistenciaPK other = (AsistenciaPK) object;
        if (this.idJugador != other.idJugador) {
            return false;
        }
        if (this.idEvento != other.idEvento) {
            return false;
        }
        return true;
    }

    @Override
    public String toString() {
        return "com.mycompany.cbronda_carlosorozco.DTO.AsistenciaPK[ idJugador=" + idJugador + ", idEvento=" + idEvento + " ]";
    }
    
}
