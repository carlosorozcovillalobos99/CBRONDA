/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DAO;

import com.mycompany.cbronda_carlosorozco.DAO.exceptions.IllegalOrphanException;
import com.mycompany.cbronda_carlosorozco.DAO.exceptions.NonexistentEntityException;
import java.io.Serializable;
import javax.persistence.Query;
import javax.persistence.EntityNotFoundException;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import com.mycompany.cbronda_carlosorozco.DTO.Asistencia;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class JugadorJpaController implements Serializable {

    public JugadorJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Jugador jugador) throws IllegalOrphanException {
        if (jugador.getAsistenciaList() == null) {
            jugador.setAsistenciaList(new ArrayList<Asistencia>());
        }
        List<String> illegalOrphanMessages = null;
        Usuario idUsuarioOrphanCheck = jugador.getIdUsuario();
        if (idUsuarioOrphanCheck != null) {
            Jugador oldJugadorOfIdUsuario = idUsuarioOrphanCheck.getJugador();
            if (oldJugadorOfIdUsuario != null) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("The Usuario " + idUsuarioOrphanCheck + " already has an item of type Jugador whose idUsuario column cannot be null. Please make another selection for the idUsuario field.");
            }
        }
        if (illegalOrphanMessages != null) {
            throw new IllegalOrphanException(illegalOrphanMessages);
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Usuario idUsuario = jugador.getIdUsuario();
            if (idUsuario != null) {
                idUsuario = em.getReference(idUsuario.getClass(), idUsuario.getIdUsuario());
                jugador.setIdUsuario(idUsuario);
            }
            List<Asistencia> attachedAsistenciaList = new ArrayList<Asistencia>();
            for (Asistencia asistenciaListAsistenciaToAttach : jugador.getAsistenciaList()) {
                asistenciaListAsistenciaToAttach = em.getReference(asistenciaListAsistenciaToAttach.getClass(), asistenciaListAsistenciaToAttach.getAsistenciaPK());
                attachedAsistenciaList.add(asistenciaListAsistenciaToAttach);
            }
            jugador.setAsistenciaList(attachedAsistenciaList);
            em.persist(jugador);
            if (idUsuario != null) {
                idUsuario.setJugador(jugador);
                idUsuario = em.merge(idUsuario);
            }
            for (Asistencia asistenciaListAsistencia : jugador.getAsistenciaList()) {
                Jugador oldJugadorOfAsistenciaListAsistencia = asistenciaListAsistencia.getJugador();
                asistenciaListAsistencia.setJugador(jugador);
                asistenciaListAsistencia = em.merge(asistenciaListAsistencia);
                if (oldJugadorOfAsistenciaListAsistencia != null) {
                    oldJugadorOfAsistenciaListAsistencia.getAsistenciaList().remove(asistenciaListAsistencia);
                    oldJugadorOfAsistenciaListAsistencia = em.merge(oldJugadorOfAsistenciaListAsistencia);
                }
            }
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Jugador jugador) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Jugador persistentJugador = em.find(Jugador.class, jugador.getIdJugador());
            Usuario idUsuarioOld = persistentJugador.getIdUsuario();
            Usuario idUsuarioNew = jugador.getIdUsuario();
            List<Asistencia> asistenciaListOld = persistentJugador.getAsistenciaList();
            List<Asistencia> asistenciaListNew = jugador.getAsistenciaList();
            List<String> illegalOrphanMessages = null;
            if (idUsuarioNew != null && !idUsuarioNew.equals(idUsuarioOld)) {
                Jugador oldJugadorOfIdUsuario = idUsuarioNew.getJugador();
                if (oldJugadorOfIdUsuario != null) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("The Usuario " + idUsuarioNew + " already has an item of type Jugador whose idUsuario column cannot be null. Please make another selection for the idUsuario field.");
                }
            }
            for (Asistencia asistenciaListOldAsistencia : asistenciaListOld) {
                if (!asistenciaListNew.contains(asistenciaListOldAsistencia)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain Asistencia " + asistenciaListOldAsistencia + " since its jugador field is not nullable.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            if (idUsuarioNew != null) {
                idUsuarioNew = em.getReference(idUsuarioNew.getClass(), idUsuarioNew.getIdUsuario());
                jugador.setIdUsuario(idUsuarioNew);
            }
            List<Asistencia> attachedAsistenciaListNew = new ArrayList<Asistencia>();
            for (Asistencia asistenciaListNewAsistenciaToAttach : asistenciaListNew) {
                asistenciaListNewAsistenciaToAttach = em.getReference(asistenciaListNewAsistenciaToAttach.getClass(), asistenciaListNewAsistenciaToAttach.getAsistenciaPK());
                attachedAsistenciaListNew.add(asistenciaListNewAsistenciaToAttach);
            }
            asistenciaListNew = attachedAsistenciaListNew;
            jugador.setAsistenciaList(asistenciaListNew);
            jugador = em.merge(jugador);
            if (idUsuarioOld != null && !idUsuarioOld.equals(idUsuarioNew)) {
                idUsuarioOld.setJugador(null);
                idUsuarioOld = em.merge(idUsuarioOld);
            }
            if (idUsuarioNew != null && !idUsuarioNew.equals(idUsuarioOld)) {
                idUsuarioNew.setJugador(jugador);
                idUsuarioNew = em.merge(idUsuarioNew);
            }
            for (Asistencia asistenciaListNewAsistencia : asistenciaListNew) {
                if (!asistenciaListOld.contains(asistenciaListNewAsistencia)) {
                    Jugador oldJugadorOfAsistenciaListNewAsistencia = asistenciaListNewAsistencia.getJugador();
                    asistenciaListNewAsistencia.setJugador(jugador);
                    asistenciaListNewAsistencia = em.merge(asistenciaListNewAsistencia);
                    if (oldJugadorOfAsistenciaListNewAsistencia != null && !oldJugadorOfAsistenciaListNewAsistencia.equals(jugador)) {
                        oldJugadorOfAsistenciaListNewAsistencia.getAsistenciaList().remove(asistenciaListNewAsistencia);
                        oldJugadorOfAsistenciaListNewAsistencia = em.merge(oldJugadorOfAsistenciaListNewAsistencia);
                    }
                }
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = jugador.getIdJugador();
                if (findJugador(id) == null) {
                    throw new NonexistentEntityException("The jugador with id " + id + " no longer exists.");
                }
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void destroy(Integer id) throws IllegalOrphanException, NonexistentEntityException {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Jugador jugador;
            try {
                jugador = em.getReference(Jugador.class, id);
                jugador.getIdJugador();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The jugador with id " + id + " no longer exists.", enfe);
            }
            List<String> illegalOrphanMessages = null;
            List<Asistencia> asistenciaListOrphanCheck = jugador.getAsistenciaList();
            for (Asistencia asistenciaListOrphanCheckAsistencia : asistenciaListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Jugador (" + jugador + ") cannot be destroyed since the Asistencia " + asistenciaListOrphanCheckAsistencia + " in its asistenciaList field has a non-nullable jugador field.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            Usuario idUsuario = jugador.getIdUsuario();
            if (idUsuario != null) {
                idUsuario.setJugador(null);
                idUsuario = em.merge(idUsuario);
            }
            em.remove(jugador);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Jugador> findJugadorEntities() {
        return findJugadorEntities(true, -1, -1);
    }

    public List<Jugador> findJugadorEntities(int maxResults, int firstResult) {
        return findJugadorEntities(false, maxResults, firstResult);
    }

    private List<Jugador> findJugadorEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Jugador.class));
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

    public Jugador findJugador(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Jugador.class, id);
        } finally {
            em.close();
        }
    }

    public int getJugadorCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Jugador> rt = cq.from(Jugador.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public Jugador findByIdUsuario(int idUsuario) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Jugador.findByIdUsuario", Jugador.class)
                    .setParameter("idUsuario", idUsuario)
                    .getSingleResult();
        } catch (Exception e) {
            return null;
        } finally {
            em.close();
        }
    }

    public List<Jugador> findByCategoria(String categoria) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Jugador.findByCategoria", Jugador.class)
                    .setParameter("categoria", categoria)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Jugador> findPendientesByEvento(int idEvento, String categoria) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Jugador.findPendientesByEvento", Jugador.class)
                .setParameter("categoria", categoria)
                .setParameter("idEvento", idEvento)
                .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Jugador> findByEventoYEstado(int idEvento, String estado) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Jugador.findByEventoYEstado", Jugador.class)
                .setParameter("idEvento", idEvento)
                .setParameter("estado", estado)
                .getResultList();
        } finally {
            em.close();
        }
    }

}
