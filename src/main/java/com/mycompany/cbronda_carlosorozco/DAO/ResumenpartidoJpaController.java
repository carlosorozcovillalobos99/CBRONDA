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
import com.mycompany.cbronda_carlosorozco.DTO.Partido;
import com.mycompany.cbronda_carlosorozco.DTO.Resumenpartido;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class ResumenpartidoJpaController implements Serializable {

    public ResumenpartidoJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Resumenpartido resumenpartido) throws IllegalOrphanException {
        List<String> illegalOrphanMessages = null;
        Partido idPartidoOrphanCheck = resumenpartido.getIdPartido();
        if (idPartidoOrphanCheck != null) {
            Resumenpartido oldResumenpartidoOfIdPartido = idPartidoOrphanCheck.getResumenpartido();
            if (oldResumenpartidoOfIdPartido != null) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("The Partido " + idPartidoOrphanCheck + " already has an item of type Resumenpartido whose idPartido column cannot be null. Please make another selection for the idPartido field.");
            }
        }
        if (illegalOrphanMessages != null) {
            throw new IllegalOrphanException(illegalOrphanMessages);
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Partido idPartido = resumenpartido.getIdPartido();
            if (idPartido != null) {
                idPartido = em.getReference(idPartido.getClass(), idPartido.getIdPartido());
                resumenpartido.setIdPartido(idPartido);
            }
            em.persist(resumenpartido);
            if (idPartido != null) {
                idPartido.setResumenpartido(resumenpartido);
                idPartido = em.merge(idPartido);
            }
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Resumenpartido resumenpartido) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Resumenpartido persistentResumenpartido = em.find(Resumenpartido.class, resumenpartido.getIdResumen());
            Partido idPartidoOld = persistentResumenpartido.getIdPartido();
            Partido idPartidoNew = resumenpartido.getIdPartido();
            List<String> illegalOrphanMessages = null;
            if (idPartidoNew != null && !idPartidoNew.equals(idPartidoOld)) {
                Resumenpartido oldResumenpartidoOfIdPartido = idPartidoNew.getResumenpartido();
                if (oldResumenpartidoOfIdPartido != null) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("The Partido " + idPartidoNew + " already has an item of type Resumenpartido whose idPartido column cannot be null. Please make another selection for the idPartido field.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            if (idPartidoNew != null) {
                idPartidoNew = em.getReference(idPartidoNew.getClass(), idPartidoNew.getIdPartido());
                resumenpartido.setIdPartido(idPartidoNew);
            }
            resumenpartido = em.merge(resumenpartido);
            if (idPartidoOld != null && !idPartidoOld.equals(idPartidoNew)) {
                idPartidoOld.setResumenpartido(null);
                idPartidoOld = em.merge(idPartidoOld);
            }
            if (idPartidoNew != null && !idPartidoNew.equals(idPartidoOld)) {
                idPartidoNew.setResumenpartido(resumenpartido);
                idPartidoNew = em.merge(idPartidoNew);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = resumenpartido.getIdResumen();
                if (findResumenpartido(id) == null) {
                    throw new NonexistentEntityException("The resumenpartido with id " + id + " no longer exists.");
                }
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void destroy(Integer id) throws NonexistentEntityException {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Resumenpartido resumenpartido;
            try {
                resumenpartido = em.getReference(Resumenpartido.class, id);
                resumenpartido.getIdResumen();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The resumenpartido with id " + id + " no longer exists.", enfe);
            }
            Partido idPartido = resumenpartido.getIdPartido();
            if (idPartido != null) {
                idPartido.setResumenpartido(null);
                idPartido = em.merge(idPartido);
            }
            em.remove(resumenpartido);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Resumenpartido> findResumenpartidoEntities() {
        return findResumenpartidoEntities(true, -1, -1);
    }

    public List<Resumenpartido> findResumenpartidoEntities(int maxResults, int firstResult) {
        return findResumenpartidoEntities(false, maxResults, firstResult);
    }

    private List<Resumenpartido> findResumenpartidoEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Resumenpartido.class));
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

    public Resumenpartido findResumenpartido(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Resumenpartido.class, id);
        } finally {
            em.close();
        }
    }

    public int getResumenpartidoCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Resumenpartido> rt = cq.from(Resumenpartido.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }
    
    public Resumenpartido findByIdPartido(Integer idPartido) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Resumenpartido.findByIdPartido", Resumenpartido.class)
                    .setParameter("idPartido", idPartido)
                    .getSingleResult();
        } catch (javax.persistence.NoResultException e) {
            return null;
        } finally {
            em.close();
        }
    }
    
}
