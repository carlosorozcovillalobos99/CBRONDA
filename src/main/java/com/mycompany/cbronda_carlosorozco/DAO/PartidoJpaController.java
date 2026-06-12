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
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import com.mycompany.cbronda_carlosorozco.DTO.Equipo;
import com.mycompany.cbronda_carlosorozco.DTO.Jornada;
import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class PartidoJpaController implements Serializable {

    public PartidoJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Partido partido) {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Resumenpartido resumenpartido = partido.getResumenpartido();
            if (resumenpartido != null) {
                resumenpartido = em.getReference(resumenpartido.getClass(), resumenpartido.getIdResumen());
                partido.setResumenpartido(resumenpartido);
            }
            Equipo idEquipoLocal = partido.getIdEquipoLocal();
            if (idEquipoLocal != null) {
                idEquipoLocal = em.getReference(idEquipoLocal.getClass(), idEquipoLocal.getIdEquipo());
                partido.setIdEquipoLocal(idEquipoLocal);
            }
            Equipo idEquipoVisitante = partido.getIdEquipoVisitante();
            if (idEquipoVisitante != null) {
                idEquipoVisitante = em.getReference(idEquipoVisitante.getClass(), idEquipoVisitante.getIdEquipo());
                partido.setIdEquipoVisitante(idEquipoVisitante);
            }
            Jornada idJornada = partido.getIdJornada();
            if (idJornada != null) {
                idJornada = em.getReference(idJornada.getClass(), idJornada.getIdJornada());
                partido.setIdJornada(idJornada);
            }
            em.persist(partido);
            if (resumenpartido != null) {
                Partido oldIdPartidoOfResumenpartido = resumenpartido.getIdPartido();
                if (oldIdPartidoOfResumenpartido != null) {
                    oldIdPartidoOfResumenpartido.setResumenpartido(null);
                    oldIdPartidoOfResumenpartido = em.merge(oldIdPartidoOfResumenpartido);
                }
                resumenpartido.setIdPartido(partido);
                resumenpartido = em.merge(resumenpartido);
            }
            if (idEquipoLocal != null) {
                idEquipoLocal.getPartidoList().add(partido);
                idEquipoLocal = em.merge(idEquipoLocal);
            }
            if (idEquipoVisitante != null) {
                idEquipoVisitante.getPartidoList().add(partido);
                idEquipoVisitante = em.merge(idEquipoVisitante);
            }
            if (idJornada != null) {
                idJornada.getPartidoList().add(partido);
                idJornada = em.merge(idJornada);
            }
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Partido partido) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Partido persistentPartido = em.find(Partido.class, partido.getIdPartido());
            Resumenpartido resumenpartidoOld = persistentPartido.getResumenpartido();
            Resumenpartido resumenpartidoNew = partido.getResumenpartido();
            Equipo idEquipoLocalOld = persistentPartido.getIdEquipoLocal();
            Equipo idEquipoLocalNew = partido.getIdEquipoLocal();
            Equipo idEquipoVisitanteOld = persistentPartido.getIdEquipoVisitante();
            Equipo idEquipoVisitanteNew = partido.getIdEquipoVisitante();
            Jornada idJornadaOld = persistentPartido.getIdJornada();
            Jornada idJornadaNew = partido.getIdJornada();
            List<String> illegalOrphanMessages = null;
            if (resumenpartidoOld != null && !resumenpartidoOld.equals(resumenpartidoNew)) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("You must retain Resumenpartido " + resumenpartidoOld + " since its idPartido field is not nullable.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            if (resumenpartidoNew != null) {
                resumenpartidoNew = em.getReference(resumenpartidoNew.getClass(), resumenpartidoNew.getIdResumen());
                partido.setResumenpartido(resumenpartidoNew);
            }
            if (idEquipoLocalNew != null) {
                idEquipoLocalNew = em.getReference(idEquipoLocalNew.getClass(), idEquipoLocalNew.getIdEquipo());
                partido.setIdEquipoLocal(idEquipoLocalNew);
            }
            if (idEquipoVisitanteNew != null) {
                idEquipoVisitanteNew = em.getReference(idEquipoVisitanteNew.getClass(), idEquipoVisitanteNew.getIdEquipo());
                partido.setIdEquipoVisitante(idEquipoVisitanteNew);
            }
            if (idJornadaNew != null) {
                idJornadaNew = em.getReference(idJornadaNew.getClass(), idJornadaNew.getIdJornada());
                partido.setIdJornada(idJornadaNew);
            }
            partido = em.merge(partido);
            if (resumenpartidoNew != null && !resumenpartidoNew.equals(resumenpartidoOld)) {
                Partido oldIdPartidoOfResumenpartido = resumenpartidoNew.getIdPartido();
                if (oldIdPartidoOfResumenpartido != null) {
                    oldIdPartidoOfResumenpartido.setResumenpartido(null);
                    oldIdPartidoOfResumenpartido = em.merge(oldIdPartidoOfResumenpartido);
                }
                resumenpartidoNew.setIdPartido(partido);
                resumenpartidoNew = em.merge(resumenpartidoNew);
            }
            if (idEquipoLocalOld != null && !idEquipoLocalOld.equals(idEquipoLocalNew)) {
                idEquipoLocalOld.getPartidoList().remove(partido);
                idEquipoLocalOld = em.merge(idEquipoLocalOld);
            }
            if (idEquipoLocalNew != null && !idEquipoLocalNew.equals(idEquipoLocalOld)) {
                idEquipoLocalNew.getPartidoList().add(partido);
                idEquipoLocalNew = em.merge(idEquipoLocalNew);
            }
            if (idEquipoVisitanteOld != null && !idEquipoVisitanteOld.equals(idEquipoVisitanteNew)) {
                idEquipoVisitanteOld.getPartidoList().remove(partido);
                idEquipoVisitanteOld = em.merge(idEquipoVisitanteOld);
            }
            if (idEquipoVisitanteNew != null && !idEquipoVisitanteNew.equals(idEquipoVisitanteOld)) {
                idEquipoVisitanteNew.getPartidoList().add(partido);
                idEquipoVisitanteNew = em.merge(idEquipoVisitanteNew);
            }
            if (idJornadaOld != null && !idJornadaOld.equals(idJornadaNew)) {
                idJornadaOld.getPartidoList().remove(partido);
                idJornadaOld = em.merge(idJornadaOld);
            }
            if (idJornadaNew != null && !idJornadaNew.equals(idJornadaOld)) {
                idJornadaNew.getPartidoList().add(partido);
                idJornadaNew = em.merge(idJornadaNew);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = partido.getIdPartido();
                if (findPartido(id) == null) {
                    throw new NonexistentEntityException("The partido with id " + id + " no longer exists.");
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
            Partido partido;
            try {
                partido = em.getReference(Partido.class, id);
                partido.getIdPartido();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The partido with id " + id + " no longer exists.", enfe);
            }
            List<String> illegalOrphanMessages = null;
            Resumenpartido resumenpartidoOrphanCheck = partido.getResumenpartido();
            if (resumenpartidoOrphanCheck != null) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Partido (" + partido + ") cannot be destroyed since the Resumenpartido " + resumenpartidoOrphanCheck + " in its resumenpartido field has a non-nullable idPartido field.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            Equipo idEquipoLocal = partido.getIdEquipoLocal();
            if (idEquipoLocal != null) {
                idEquipoLocal.getPartidoList().remove(partido);
                idEquipoLocal = em.merge(idEquipoLocal);
            }
            Equipo idEquipoVisitante = partido.getIdEquipoVisitante();
            if (idEquipoVisitante != null) {
                idEquipoVisitante.getPartidoList().remove(partido);
                idEquipoVisitante = em.merge(idEquipoVisitante);
            }
            Jornada idJornada = partido.getIdJornada();
            if (idJornada != null) {
                idJornada.getPartidoList().remove(partido);
                idJornada = em.merge(idJornada);
            }
            em.remove(partido);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Partido> findPartidoEntities() {
        return findPartidoEntities(true, -1, -1);
    }

    public List<Partido> findPartidoEntities(int maxResults, int firstResult) {
        return findPartidoEntities(false, maxResults, firstResult);
    }

    private List<Partido> findPartidoEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Partido.class));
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

    public Partido findPartido(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Partido.class, id);
        } finally {
            em.close();
        }
    }

    public int getPartidoCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Partido> rt = cq.from(Partido.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public List<Partido> findProximos() {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findProximos", Partido.class)
                    .setMaxResults(4)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Partido> findUltimos() {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findUltimos", Partido.class)
                    .setMaxResults(4)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Partido> findPasadosByCategoria(String categoria) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findPasadosByCategoria", Partido.class)
                    .setParameter("categoria", categoria)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Partido> findProximosByCategoria(String categoria) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findProximosByCategoria", Partido.class)
                    .setParameter("categoria", categoria)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Partido> findAllPasados() {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findAllPasados", Partido.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Partido> findByJornada(int idJornada) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Partido.findByJornada", Partido.class)
                    .setParameter("idJornada", idJornada)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public void actualizarResultado(int idPartido, int resultadoLocal, int resultadoVisitante) {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            em.createNamedQuery("Partido.actualizarResultado")
                    .setParameter("rl", resultadoLocal)
                    .setParameter("rv", resultadoVisitante)
                    .setParameter("id", idPartido)
                    .executeUpdate();
            em.getTransaction().commit();
        } finally {
            em.close();
        }
    }

    public void editarResultado(int idPartido, int resultadoLocal, int resultadoVisitante) {
        EntityManager em = getEntityManager();
        try {
            em.getTransaction().begin();
            Partido p = em.find(Partido.class, idPartido);
            p.setResultadoLocal(resultadoLocal);
            p.setResultadoVisitante(resultadoVisitante);
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (em.getTransaction().isActive()) {
                em.getTransaction().rollback();
            }
            throw new RuntimeException(ex);
        } finally {
            em.close();
        }
    }

}
