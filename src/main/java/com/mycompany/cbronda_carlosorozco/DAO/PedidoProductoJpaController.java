/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.mycompany.cbronda_carlosorozco.DAO;

import com.mycompany.cbronda_carlosorozco.DAO.exceptions.NonexistentEntityException;
import com.mycompany.cbronda_carlosorozco.DAO.exceptions.PreexistingEntityException;
import java.io.Serializable;
import javax.persistence.Query;
import javax.persistence.EntityNotFoundException;
import javax.persistence.criteria.CriteriaQuery;
import javax.persistence.criteria.Root;
import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProductoPK;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import java.util.List;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class PedidoProductoJpaController implements Serializable {

    public PedidoProductoJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(PedidoProducto pedidoProducto) throws PreexistingEntityException, Exception {
        if (pedidoProducto.getPedidoProductoPK() == null) {
            pedidoProducto.setPedidoProductoPK(new PedidoProductoPK());
        }
        pedidoProducto.getPedidoProductoPK().setIdProducto(pedidoProducto.getProducto().getIdProducto());
        pedidoProducto.getPedidoProductoPK().setIdPedido(pedidoProducto.getPedido().getIdPedido());
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Pedido pedido = pedidoProducto.getPedido();
            if (pedido != null) {
                pedido = em.getReference(pedido.getClass(), pedido.getIdPedido());
                pedidoProducto.setPedido(pedido);
            }
            Producto producto = pedidoProducto.getProducto();
            if (producto != null) {
                producto = em.getReference(producto.getClass(), producto.getIdProducto());
                pedidoProducto.setProducto(producto);
            }
            em.persist(pedidoProducto);
            if (pedido != null) {
                pedido.getPedidoProductoList().add(pedidoProducto);
                pedido = em.merge(pedido);
            }
            if (producto != null) {
                producto.getPedidoProductoList().add(pedidoProducto);
                producto = em.merge(producto);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            if (findPedidoProducto(pedidoProducto.getPedidoProductoPK()) != null) {
                throw new PreexistingEntityException("PedidoProducto " + pedidoProducto + " already exists.", ex);
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(PedidoProducto pedidoProducto) throws NonexistentEntityException, Exception {
        pedidoProducto.getPedidoProductoPK().setIdProducto(pedidoProducto.getProducto().getIdProducto());
        pedidoProducto.getPedidoProductoPK().setIdPedido(pedidoProducto.getPedido().getIdPedido());
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            PedidoProducto persistentPedidoProducto = em.find(PedidoProducto.class, pedidoProducto.getPedidoProductoPK());
            Pedido pedidoOld = persistentPedidoProducto.getPedido();
            Pedido pedidoNew = pedidoProducto.getPedido();
            Producto productoOld = persistentPedidoProducto.getProducto();
            Producto productoNew = pedidoProducto.getProducto();
            if (pedidoNew != null) {
                pedidoNew = em.getReference(pedidoNew.getClass(), pedidoNew.getIdPedido());
                pedidoProducto.setPedido(pedidoNew);
            }
            if (productoNew != null) {
                productoNew = em.getReference(productoNew.getClass(), productoNew.getIdProducto());
                pedidoProducto.setProducto(productoNew);
            }
            pedidoProducto = em.merge(pedidoProducto);
            if (pedidoOld != null && !pedidoOld.equals(pedidoNew)) {
                pedidoOld.getPedidoProductoList().remove(pedidoProducto);
                pedidoOld = em.merge(pedidoOld);
            }
            if (pedidoNew != null && !pedidoNew.equals(pedidoOld)) {
                pedidoNew.getPedidoProductoList().add(pedidoProducto);
                pedidoNew = em.merge(pedidoNew);
            }
            if (productoOld != null && !productoOld.equals(productoNew)) {
                productoOld.getPedidoProductoList().remove(pedidoProducto);
                productoOld = em.merge(productoOld);
            }
            if (productoNew != null && !productoNew.equals(productoOld)) {
                productoNew.getPedidoProductoList().add(pedidoProducto);
                productoNew = em.merge(productoNew);
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                PedidoProductoPK id = pedidoProducto.getPedidoProductoPK();
                if (findPedidoProducto(id) == null) {
                    throw new NonexistentEntityException("The pedidoProducto with id " + id + " no longer exists.");
                }
            }
            throw ex;
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void destroy(PedidoProductoPK id) throws NonexistentEntityException {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            PedidoProducto pedidoProducto;
            try {
                pedidoProducto = em.getReference(PedidoProducto.class, id);
                pedidoProducto.getPedidoProductoPK();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The pedidoProducto with id " + id + " no longer exists.", enfe);
            }
            Pedido pedido = pedidoProducto.getPedido();
            if (pedido != null) {
                pedido.getPedidoProductoList().remove(pedidoProducto);
                pedido = em.merge(pedido);
            }
            Producto producto = pedidoProducto.getProducto();
            if (producto != null) {
                producto.getPedidoProductoList().remove(pedidoProducto);
                producto = em.merge(producto);
            }
            em.remove(pedidoProducto);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<PedidoProducto> findPedidoProductoEntities() {
        return findPedidoProductoEntities(true, -1, -1);
    }

    public List<PedidoProducto> findPedidoProductoEntities(int maxResults, int firstResult) {
        return findPedidoProductoEntities(false, maxResults, firstResult);
    }

    private List<PedidoProducto> findPedidoProductoEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(PedidoProducto.class));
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

    public PedidoProducto findPedidoProducto(PedidoProductoPK id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(PedidoProducto.class, id);
        } finally {
            em.close();
        }
    }

    public int getPedidoProductoCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<PedidoProducto> rt = cq.from(PedidoProducto.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

}
