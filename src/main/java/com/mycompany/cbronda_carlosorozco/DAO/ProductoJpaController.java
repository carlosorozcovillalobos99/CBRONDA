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
import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import java.util.ArrayList;
import java.util.List;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.Producto;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class ProductoJpaController implements Serializable {

    public ProductoJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Producto producto) {
        if (producto.getCarritoList() == null) {
            producto.setCarritoList(new ArrayList<Carrito>());
        }
        if (producto.getPedidoProductoList() == null) {
            producto.setPedidoProductoList(new ArrayList<PedidoProducto>());
        }
        if (producto.getPedidoproductoList() == null) {
            producto.setPedidoproductoList(new ArrayList<PedidoProducto>());
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            List<Carrito> attachedCarritoList = new ArrayList<Carrito>();
            for (Carrito carritoListCarritoToAttach : producto.getCarritoList()) {
                carritoListCarritoToAttach = em.getReference(carritoListCarritoToAttach.getClass(), carritoListCarritoToAttach.getIdCarrito());
                attachedCarritoList.add(carritoListCarritoToAttach);
            }
            producto.setCarritoList(attachedCarritoList);
            List<PedidoProducto> attachedPedidoProductoList = new ArrayList<PedidoProducto>();
            for (PedidoProducto pedidoProductoListPedidoProductoToAttach : producto.getPedidoProductoList()) {
                pedidoProductoListPedidoProductoToAttach = em.getReference(pedidoProductoListPedidoProductoToAttach.getClass(), pedidoProductoListPedidoProductoToAttach.getPedidoProductoPK());
                attachedPedidoProductoList.add(pedidoProductoListPedidoProductoToAttach);
            }
            producto.setPedidoProductoList(attachedPedidoProductoList);
            List<PedidoProducto> attachedPedidoproductoList = new ArrayList<PedidoProducto>();
            for (PedidoProducto pedidoproductoListPedidoProductoToAttach : producto.getPedidoproductoList()) {
                pedidoproductoListPedidoProductoToAttach = em.getReference(pedidoproductoListPedidoProductoToAttach.getClass(), pedidoproductoListPedidoProductoToAttach.getPedidoProductoPK());
                attachedPedidoproductoList.add(pedidoproductoListPedidoProductoToAttach);
            }
            producto.setPedidoproductoList(attachedPedidoproductoList);
            em.persist(producto);
            for (Carrito carritoListCarrito : producto.getCarritoList()) {
                Producto oldIdProductoOfCarritoListCarrito = carritoListCarrito.getIdProducto();
                carritoListCarrito.setIdProducto(producto);
                carritoListCarrito = em.merge(carritoListCarrito);
                if (oldIdProductoOfCarritoListCarrito != null) {
                    oldIdProductoOfCarritoListCarrito.getCarritoList().remove(carritoListCarrito);
                    oldIdProductoOfCarritoListCarrito = em.merge(oldIdProductoOfCarritoListCarrito);
                }
            }
            for (PedidoProducto pedidoProductoListPedidoProducto : producto.getPedidoProductoList()) {
                Producto oldProductoOfPedidoProductoListPedidoProducto = pedidoProductoListPedidoProducto.getProducto();
                pedidoProductoListPedidoProducto.setProducto(producto);
                pedidoProductoListPedidoProducto = em.merge(pedidoProductoListPedidoProducto);
                if (oldProductoOfPedidoProductoListPedidoProducto != null) {
                    oldProductoOfPedidoProductoListPedidoProducto.getPedidoProductoList().remove(pedidoProductoListPedidoProducto);
                    oldProductoOfPedidoProductoListPedidoProducto = em.merge(oldProductoOfPedidoProductoListPedidoProducto);
                }
            }
            for (PedidoProducto pedidoproductoListPedidoProducto : producto.getPedidoproductoList()) {
                Producto oldProductoOfPedidoproductoListPedidoProducto = pedidoproductoListPedidoProducto.getProducto();
                pedidoproductoListPedidoProducto.setProducto(producto);
                pedidoproductoListPedidoProducto = em.merge(pedidoproductoListPedidoProducto);
                if (oldProductoOfPedidoproductoListPedidoProducto != null) {
                    oldProductoOfPedidoproductoListPedidoProducto.getPedidoproductoList().remove(pedidoproductoListPedidoProducto);
                    oldProductoOfPedidoproductoListPedidoProducto = em.merge(oldProductoOfPedidoproductoListPedidoProducto);
                }
            }
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Producto producto) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Producto persistentProducto = em.find(Producto.class, producto.getIdProducto());
            List<Carrito> carritoListOld = persistentProducto.getCarritoList();
            List<Carrito> carritoListNew = producto.getCarritoList();
            List<PedidoProducto> pedidoProductoListOld = persistentProducto.getPedidoProductoList();
            List<PedidoProducto> pedidoProductoListNew = producto.getPedidoProductoList();
            List<PedidoProducto> pedidoproductoListOld = persistentProducto.getPedidoproductoList();
            List<PedidoProducto> pedidoproductoListNew = producto.getPedidoproductoList();
            List<String> illegalOrphanMessages = null;
            for (Carrito carritoListOldCarrito : carritoListOld) {
                if (!carritoListNew.contains(carritoListOldCarrito)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain Carrito " + carritoListOldCarrito + " since its idProducto field is not nullable.");
                }
            }
            for (PedidoProducto pedidoProductoListOldPedidoProducto : pedidoProductoListOld) {
                if (!pedidoProductoListNew.contains(pedidoProductoListOldPedidoProducto)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain PedidoProducto " + pedidoProductoListOldPedidoProducto + " since its producto field is not nullable.");
                }
            }
            for (PedidoProducto pedidoproductoListOldPedidoProducto : pedidoproductoListOld) {
                if (!pedidoproductoListNew.contains(pedidoproductoListOldPedidoProducto)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain PedidoProducto " + pedidoproductoListOldPedidoProducto + " since its producto field is not nullable.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            List<Carrito> attachedCarritoListNew = new ArrayList<Carrito>();
            for (Carrito carritoListNewCarritoToAttach : carritoListNew) {
                carritoListNewCarritoToAttach = em.getReference(carritoListNewCarritoToAttach.getClass(), carritoListNewCarritoToAttach.getIdCarrito());
                attachedCarritoListNew.add(carritoListNewCarritoToAttach);
            }
            carritoListNew = attachedCarritoListNew;
            producto.setCarritoList(carritoListNew);
            List<PedidoProducto> attachedPedidoProductoListNew = new ArrayList<PedidoProducto>();
            for (PedidoProducto pedidoProductoListNewPedidoProductoToAttach : pedidoProductoListNew) {
                pedidoProductoListNewPedidoProductoToAttach = em.getReference(pedidoProductoListNewPedidoProductoToAttach.getClass(), pedidoProductoListNewPedidoProductoToAttach.getPedidoProductoPK());
                attachedPedidoProductoListNew.add(pedidoProductoListNewPedidoProductoToAttach);
            }
            pedidoProductoListNew = attachedPedidoProductoListNew;
            producto.setPedidoProductoList(pedidoProductoListNew);
            List<PedidoProducto> attachedPedidoproductoListNew = new ArrayList<PedidoProducto>();
            for (PedidoProducto pedidoproductoListNewPedidoProductoToAttach : pedidoproductoListNew) {
                pedidoproductoListNewPedidoProductoToAttach = em.getReference(pedidoproductoListNewPedidoProductoToAttach.getClass(), pedidoproductoListNewPedidoProductoToAttach.getPedidoProductoPK());
                attachedPedidoproductoListNew.add(pedidoproductoListNewPedidoProductoToAttach);
            }
            pedidoproductoListNew = attachedPedidoproductoListNew;
            producto.setPedidoproductoList(pedidoproductoListNew);
            producto = em.merge(producto);
            for (Carrito carritoListNewCarrito : carritoListNew) {
                if (!carritoListOld.contains(carritoListNewCarrito)) {
                    Producto oldIdProductoOfCarritoListNewCarrito = carritoListNewCarrito.getIdProducto();
                    carritoListNewCarrito.setIdProducto(producto);
                    carritoListNewCarrito = em.merge(carritoListNewCarrito);
                    if (oldIdProductoOfCarritoListNewCarrito != null && !oldIdProductoOfCarritoListNewCarrito.equals(producto)) {
                        oldIdProductoOfCarritoListNewCarrito.getCarritoList().remove(carritoListNewCarrito);
                        oldIdProductoOfCarritoListNewCarrito = em.merge(oldIdProductoOfCarritoListNewCarrito);
                    }
                }
            }
            for (PedidoProducto pedidoProductoListNewPedidoProducto : pedidoProductoListNew) {
                if (!pedidoProductoListOld.contains(pedidoProductoListNewPedidoProducto)) {
                    Producto oldProductoOfPedidoProductoListNewPedidoProducto = pedidoProductoListNewPedidoProducto.getProducto();
                    pedidoProductoListNewPedidoProducto.setProducto(producto);
                    pedidoProductoListNewPedidoProducto = em.merge(pedidoProductoListNewPedidoProducto);
                    if (oldProductoOfPedidoProductoListNewPedidoProducto != null && !oldProductoOfPedidoProductoListNewPedidoProducto.equals(producto)) {
                        oldProductoOfPedidoProductoListNewPedidoProducto.getPedidoProductoList().remove(pedidoProductoListNewPedidoProducto);
                        oldProductoOfPedidoProductoListNewPedidoProducto = em.merge(oldProductoOfPedidoProductoListNewPedidoProducto);
                    }
                }
            }
            for (PedidoProducto pedidoproductoListNewPedidoProducto : pedidoproductoListNew) {
                if (!pedidoproductoListOld.contains(pedidoproductoListNewPedidoProducto)) {
                    Producto oldProductoOfPedidoproductoListNewPedidoProducto = pedidoproductoListNewPedidoProducto.getProducto();
                    pedidoproductoListNewPedidoProducto.setProducto(producto);
                    pedidoproductoListNewPedidoProducto = em.merge(pedidoproductoListNewPedidoProducto);
                    if (oldProductoOfPedidoproductoListNewPedidoProducto != null && !oldProductoOfPedidoproductoListNewPedidoProducto.equals(producto)) {
                        oldProductoOfPedidoproductoListNewPedidoProducto.getPedidoproductoList().remove(pedidoproductoListNewPedidoProducto);
                        oldProductoOfPedidoproductoListNewPedidoProducto = em.merge(oldProductoOfPedidoproductoListNewPedidoProducto);
                    }
                }
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = producto.getIdProducto();
                if (findProducto(id) == null) {
                    throw new NonexistentEntityException("The producto with id " + id + " no longer exists.");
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
            Producto producto;
            try {
                producto = em.getReference(Producto.class, id);
                producto.getIdProducto();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The producto with id " + id + " no longer exists.", enfe);
            }
            List<String> illegalOrphanMessages = null;
            List<Carrito> carritoListOrphanCheck = producto.getCarritoList();
            for (Carrito carritoListOrphanCheckCarrito : carritoListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Producto (" + producto + ") cannot be destroyed since the Carrito " + carritoListOrphanCheckCarrito + " in its carritoList field has a non-nullable idProducto field.");
            }
            List<PedidoProducto> pedidoProductoListOrphanCheck = producto.getPedidoProductoList();
            for (PedidoProducto pedidoProductoListOrphanCheckPedidoProducto : pedidoProductoListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Producto (" + producto + ") cannot be destroyed since the PedidoProducto " + pedidoProductoListOrphanCheckPedidoProducto + " in its pedidoProductoList field has a non-nullable producto field.");
            }
            List<PedidoProducto> pedidoproductoListOrphanCheck = producto.getPedidoproductoList();
            for (PedidoProducto pedidoproductoListOrphanCheckPedidoProducto : pedidoproductoListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Producto (" + producto + ") cannot be destroyed since the PedidoProducto " + pedidoproductoListOrphanCheckPedidoProducto + " in its pedidoproductoList field has a non-nullable producto field.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            em.remove(producto);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Producto> findProductoEntities() {
        return findProductoEntities(true, -1, -1);
    }

    public List<Producto> findProductoEntities(int maxResults, int firstResult) {
        return findProductoEntities(false, maxResults, firstResult);
    }

    private List<Producto> findProductoEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Producto.class));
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

    public Producto findProducto(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Producto.class, id);
        } finally {
            em.close();
        }
    }

    public int getProductoCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Producto> rt = cq.from(Producto.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }
    
}
