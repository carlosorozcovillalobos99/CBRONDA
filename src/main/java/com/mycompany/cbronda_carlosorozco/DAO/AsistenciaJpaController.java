/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DAO;

import com.mycompany.cbronda_carlosorozco.DAO.exceptions.NonexistentEntityException;
import com.mycompany.cbronda_carlosorozco.DAO.exceptions.PreexistingEntityException;
import com.mycompany.cbronda_carlosorozco.DTO.Asistencia;
import com.mycompany.cbronda_carlosorozco.DTO.AsistenciaPK;
import java.io.Serializable;
import javax.persistence.Query;
import javax.persistence.EntityNotFoundException;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;
import com.mycompany.cbronda_carlosorozco.DTO.Evento;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class AsistenciaJpaController implements Serializable {

    public AsistenciaJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Asistencia asistencia) throws PreexistingEntityException, Exception {
        if (asistencia.getAsistenciaPK() == null) {
            asistencia.setAsistenciaPK(new AsistenciaPK());
        }
        asistencia.getAsistenciaPK().setIdJugador(asistencia.getJugador().getIdJugador());
        asistencia.getAsistenciaPK().setIdEvento(asistencia.getEvento().getIdEvento());
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Evento evento = asistencia.getEvento();
            if (evento != null) {
                evento = em.getReference(evento.getClass(), evento.getIdEvento());
                asistencia.setEvento(evento);
            }
            Jugador jugador = asistencia.getJugador();
            if (jugador != null) {
                jugador = em.getReference(jugador.getClass(), jugador.getIdJugador());
                asistencia.setJugador(jugador);
            }
            em.persist(asistencia);
            if (evento != null) {
                evento.getAsistenciaList().add(asistencia);
                evento = em.merge(evento);
            }
            if (jugador != null) {
                jugador.getAsistenciaList().add(asistencia);
                jugador = em.merge(jugador);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (findAsistencia(asistencia.getAsistenciaPK()) != null) {
                throw new PreexistingEntityException("Asistencia " + asistencia + " already exists.", ex);
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Asistencia asistencia) throws NonexistentEntityException, Exception {
        asistencia.getAsistenciaPK().setIdJugador(asistencia.getJugador().getIdJugador());
        asistencia.getAsistenciaPK().setIdEvento(asistencia.getEvento().getIdEvento());
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Asistencia persistentAsistencia = em.find(Asistencia.class, asistencia.getAsistenciaPK());
            Evento eventoOld = persistentAsistencia.getEvento();
            Evento eventoNew = asistencia.getEvento();
            Jugador jugadorOld = persistentAsistencia.getJugador();
            Jugador jugadorNew = asistencia.getJugador();
            if (eventoNew != null) {
                eventoNew = em.getReference(eventoNew.getClass(), eventoNew.getIdEvento());
                asistencia.setEvento(eventoNew);
            }
            if (jugadorNew != null) {
                jugadorNew = em.getReference(jugadorNew.getClass(), jugadorNew.getIdJugador());
                asistencia.setJugador(jugadorNew);
            }
            asistencia = em.merge(asistencia);
            if (eventoOld != null && !eventoOld.equals(eventoNew)) {
                eventoOld.getAsistenciaList().remove(asistencia);
                eventoOld = em.merge(eventoOld);
            }
            if (eventoNew != null && !eventoNew.equals(eventoOld)) {
                eventoNew.getAsistenciaList().add(asistencia);
                eventoNew = em.merge(eventoNew);
            }
            if (jugadorOld != null && !jugadorOld.equals(jugadorNew)) {
                jugadorOld.getAsistenciaList().remove(asistencia);
                jugadorOld = em.merge(jugadorOld);
            }
            if (jugadorNew != null && !jugadorNew.equals(jugadorOld)) {
                jugadorNew.getAsistenciaList().add(asistencia);
                jugadorNew = em.merge(jugadorNew);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                AsistenciaPK id = asistencia.getAsistenciaPK();
                if (findAsistencia(id) == null) {
                    throw new NonexistentEntityException("The asistencia with id " + id + " no longer exists.");
                }
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void destroy(AsistenciaPK id) throws NonexistentEntityException {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Asistencia asistencia;
            try {
                asistencia = em.getReference(Asistencia.class, id);
                asistencia.getAsistenciaPK();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The asistencia with id " + id + " no longer exists.", enfe);
            }
            Evento evento = asistencia.getEvento();
            if (evento != null) {
                evento.getAsistenciaList().remove(asistencia);
                evento = em.merge(evento);
            }
            Jugador jugador = asistencia.getJugador();
            if (jugador != null) {
                jugador.getAsistenciaList().remove(asistencia);
                jugador = em.merge(jugador);
            }
            em.remove(asistencia);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Asistencia> findAsistenciaEntities() {
        return findAsistenciaEntities(true, -1, -1);
    }

    public List<Asistencia> findAsistenciaEntities(int maxResults, int firstResult) {
        return findAsistenciaEntities(false, maxResults, firstResult);
    }

    private List<Asistencia> findAsistenciaEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Asistencia.class));
            Query q = em.createQuery(cq);
            if (!all) {
                q.setMaxResults(maxResults);
                q.setFirstResult(firstResult);
            }
            return q.getResultList();
        } finally {
            em.close();
        }
    }

    public Asistencia findAsistencia(AsistenciaPK id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Asistencia.class, id);
        } finally {
            em.close();
        }
    }

    public List<Asistencia> findByIdEvento(int idEvento) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Asistencia.findByIdEvento", Asistencia.class)
                    .setParameter("idEvento", idEvento)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Asistencia> findByIdJugador(int idJugador) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Asistencia.findByIdJugador", Asistencia.class)
                    .setParameter("idJugador", idJugador)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public int getAsistenciaCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Asistencia> rt = cq.from(Asistencia.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }
    
}
