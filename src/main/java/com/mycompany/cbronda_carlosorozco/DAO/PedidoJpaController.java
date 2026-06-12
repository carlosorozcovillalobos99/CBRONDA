package com.mycompany.cbronda_carlosorozco.DAO;

import com.mycompany.cbronda_carlosorozco.DAO.exceptions.IllegalOrphanException;
import com.mycompany.cbronda_carlosorozco.DAO.exceptions.NonexistentEntityException;
import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.PedidoProducto;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import java.io.Serializable;
import java.util.ArrayList;
import java.util.List;
import javax.persistence.*;
import javax.persistence.criteria.*;

public class PedidoJpaController implements Serializable {

    public PedidoJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Pedido pedido) {
        if (pedido.getPedidoProductoList() == null) {
            pedido.setPedidoProductoList(new ArrayList<PedidoProducto>());
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();

            Usuario idUsuario = pedido.getIdUsuario();
            if (idUsuario != null) {
                idUsuario = em.getReference(idUsuario.getClass(), idUsuario.getIdUsuario());
                pedido.setIdUsuario(idUsuario);
            }

            List<PedidoProducto> attachedList = new ArrayList<>();
            for (PedidoProducto pp : pedido.getPedidoProductoList()) {
                pp = em.getReference(pp.getClass(), pp.getPedidoProductoPK());
                attachedList.add(pp);
            }
            pedido.setPedidoProductoList(attachedList);

            em.persist(pedido);

            if (idUsuario != null) {
                idUsuario.getPedidoList().add(pedido);
                em.merge(idUsuario);
            }

            for (PedidoProducto pp : pedido.getPedidoProductoList()) {
                Pedido oldPedido = pp.getPedido();
                pp.setPedido(pedido);
                pp = em.merge(pp);
                if (oldPedido != null) {
                    oldPedido.getPedidoProductoList().remove(pp);
                    em.merge(oldPedido);
                }
            }

            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Pedido pedido) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();

            Pedido persistentPedido = em.find(Pedido.class, pedido.getIdPedido());
            Usuario idUsuarioOld = persistentPedido.getIdUsuario();
            Usuario idUsuarioNew = pedido.getIdUsuario();
            List<PedidoProducto> pedidoProductoListOld = persistentPedido.getPedidoProductoList();
            List<PedidoProducto> pedidoProductoListNew = pedido.getPedidoProductoList();

            // Comprobar huérfanos
            List<String> illegalOrphanMessages = null;
            for (PedidoProducto pp : pedidoProductoListOld) {
                if (!pedidoProductoListNew.contains(pp)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<>();
                    }
                    illegalOrphanMessages.add("No puedes eliminar PedidoProducto " + pp + " porque su campo pedido no puede ser nulo.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }

            if (idUsuarioNew != null) {
                idUsuarioNew = em.getReference(idUsuarioNew.getClass(), idUsuarioNew.getIdUsuario());
                pedido.setIdUsuario(idUsuarioNew);
            }

            List<PedidoProducto> attachedList = new ArrayList<>();
            for (PedidoProducto pp : pedidoProductoListNew) {
                pp = em.getReference(pp.getClass(), pp.getPedidoProductoPK());
                attachedList.add(pp);
            }
            pedidoProductoListNew = attachedList;
            pedido.setPedidoProductoList(pedidoProductoListNew);

            pedido = em.merge(pedido);

            if (idUsuarioOld != null && !idUsuarioOld.equals(idUsuarioNew)) {
                idUsuarioOld.getPedidoList().remove(pedido);
                em.merge(idUsuarioOld);
            }
            if (idUsuarioNew != null && !idUsuarioNew.equals(idUsuarioOld)) {
                idUsuarioNew.getPedidoList().add(pedido);
                em.merge(idUsuarioNew);
            }

            for (PedidoProducto pp : pedidoProductoListNew) {
                if (!pedidoProductoListOld.contains(pp)) {
                    Pedido oldPedido = pp.getPedido();
                    pp.setPedido(pedido);
                    pp = em.merge(pp);
                    if (oldPedido != null && !oldPedido.equals(pedido)) {
                        oldPedido.getPedidoProductoList().remove(pp);
                        em.merge(oldPedido);
                    }
                }
            }

            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = pedido.getIdPedido();
                if (findPedido(id) == null) {
                    throw new NonexistentEntityException("El pedido con id " + id + " ya no existe.");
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

            Pedido pedido;
            try {
                pedido = em.getReference(Pedido.class, id);
                pedido.getIdPedido();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("El pedido con id " + id + " ya no existe.", enfe);
            }

            List<String> illegalOrphanMessages = null;
            for (PedidoProducto pp : pedido.getPedidoProductoList()) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<>();
                }
                illegalOrphanMessages.add("No se puede eliminar el Pedido porque PedidoProducto " + pp + " tiene referencia no nula.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }

            Usuario idUsuario = pedido.getIdUsuario();
            if (idUsuario != null) {
                idUsuario.getPedidoList().remove(pedido);
                em.merge(idUsuario);
            }

            em.remove(pedido);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Pedido> findPedidoEntities() {
        return findPedidoEntities(true, -1, -1);
    }

    public List<Pedido> findPedidoEntities(int maxResults, int firstResult) {
        return findPedidoEntities(false, maxResults, firstResult);
    }

    private List<Pedido> findPedidoEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Pedido.class));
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

    public Pedido findPedido(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Pedido.class, id);
        } finally {
            em.close();
        }
    }

    public int getPedidoCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Pedido> rt = cq.from(Pedido.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public List<Pedido> findByUsuario(int idUsuario) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Pedido.findListaPedidosAsc", Pedido.class)
                    .setParameter("idUsuario", idUsuario)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
