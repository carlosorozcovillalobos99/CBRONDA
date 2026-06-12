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
import com.mycompany.cbronda_carlosorozco.DTO.Inscripcion;
import com.mycompany.cbronda_carlosorozco.DTO.Jugador;
import com.mycompany.cbronda_carlosorozco.DTO.Carrito;
import java.util.ArrayList;
import java.util.List;
import com.mycompany.cbronda_carlosorozco.DTO.Pedido;
import com.mycompany.cbronda_carlosorozco.DTO.Usuario;
import javax.persistence.EntityManager;
import javax.persistence.EntityManagerFactory;

/**
 *
 * @author carlo
 */
public class UsuarioJpaController implements Serializable {

    public UsuarioJpaController(EntityManagerFactory emf) {
        this.emf = emf;
    }
    private EntityManagerFactory emf = null;

    public EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public void create(Usuario usuario) {
        if (usuario.getCarritoList() == null) {
            usuario.setCarritoList(new ArrayList<Carrito>());
        }
        if (usuario.getPedidoList() == null) {
            usuario.setPedidoList(new ArrayList<Pedido>());
        }
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Inscripcion inscripcion = usuario.getInscripcion();
            if (inscripcion != null) {
                inscripcion = em.getReference(inscripcion.getClass(), inscripcion.getIdInscripcion());
                usuario.setInscripcion(inscripcion);
            }
            Jugador jugador = usuario.getJugador();
            if (jugador != null) {
                jugador = em.getReference(jugador.getClass(), jugador.getIdJugador());
                usuario.setJugador(jugador);
            }
            List<Carrito> attachedCarritoList = new ArrayList<Carrito>();
            for (Carrito carritoListCarritoToAttach : usuario.getCarritoList()) {
                carritoListCarritoToAttach = em.getReference(carritoListCarritoToAttach.getClass(), carritoListCarritoToAttach.getIdCarrito());
                attachedCarritoList.add(carritoListCarritoToAttach);
            }
            usuario.setCarritoList(attachedCarritoList);
            List<Pedido> attachedPedidoList = new ArrayList<Pedido>();
            for (Pedido pedidoListPedidoToAttach : usuario.getPedidoList()) {
                pedidoListPedidoToAttach = em.getReference(pedidoListPedidoToAttach.getClass(), pedidoListPedidoToAttach.getIdPedido());
                attachedPedidoList.add(pedidoListPedidoToAttach);
            }
            usuario.setPedidoList(attachedPedidoList);
            em.persist(usuario);
            if (inscripcion != null) {
                Usuario oldIdUsuarioOfInscripcion = inscripcion.getIdUsuario();
                if (oldIdUsuarioOfInscripcion != null) {
                    oldIdUsuarioOfInscripcion.setInscripcion(null);
                    oldIdUsuarioOfInscripcion = em.merge(oldIdUsuarioOfInscripcion);
                }
                inscripcion.setIdUsuario(usuario);
                inscripcion = em.merge(inscripcion);
            }
            if (jugador != null) {
                Usuario oldIdUsuarioOfJugador = jugador.getIdUsuario();
                if (oldIdUsuarioOfJugador != null) {
                    oldIdUsuarioOfJugador.setJugador(null);
                    oldIdUsuarioOfJugador = em.merge(oldIdUsuarioOfJugador);
                }
                jugador.setIdUsuario(usuario);
                jugador = em.merge(jugador);
            }
            for (Carrito carritoListCarrito : usuario.getCarritoList()) {
                Usuario oldIdUsuarioOfCarritoListCarrito = carritoListCarrito.getIdUsuario();
                carritoListCarrito.setIdUsuario(usuario);
                carritoListCarrito = em.merge(carritoListCarrito);
                if (oldIdUsuarioOfCarritoListCarrito != null) {
                    oldIdUsuarioOfCarritoListCarrito.getCarritoList().remove(carritoListCarrito);
                    oldIdUsuarioOfCarritoListCarrito = em.merge(oldIdUsuarioOfCarritoListCarrito);
                }
            }
            for (Pedido pedidoListPedido : usuario.getPedidoList()) {
                Usuario oldIdUsuarioOfPedidoListPedido = pedidoListPedido.getIdUsuario();
                pedidoListPedido.setIdUsuario(usuario);
                pedidoListPedido = em.merge(pedidoListPedido);
                if (oldIdUsuarioOfPedidoListPedido != null) {
                    oldIdUsuarioOfPedidoListPedido.getPedidoList().remove(pedidoListPedido);
                    oldIdUsuarioOfPedidoListPedido = em.merge(oldIdUsuarioOfPedidoListPedido);
                }
            }
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public void edit(Usuario usuario) throws IllegalOrphanException, NonexistentEntityException, Exception {
        EntityManager em = null;
        try {
            em = getEntityManager();
            em.getTransaction().begin();
            Usuario persistentUsuario = em.find(Usuario.class, usuario.getIdUsuario());
            Inscripcion inscripcionOld = persistentUsuario.getInscripcion();
            Inscripcion inscripcionNew = usuario.getInscripcion();
            Jugador jugadorOld = persistentUsuario.getJugador();
            Jugador jugadorNew = usuario.getJugador();
            List<Carrito> carritoListOld = persistentUsuario.getCarritoList();
            List<Carrito> carritoListNew = usuario.getCarritoList();
            List<Pedido> pedidoListOld = persistentUsuario.getPedidoList();
            List<Pedido> pedidoListNew = usuario.getPedidoList();
            List<String> illegalOrphanMessages = null;
            if (inscripcionOld != null && !inscripcionOld.equals(inscripcionNew)) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("You must retain Inscripcion " + inscripcionOld + " since its idUsuario field is not nullable.");
            }
            if (jugadorOld != null && !jugadorOld.equals(jugadorNew)) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("You must retain Jugador " + jugadorOld + " since its idUsuario field is not nullable.");
            }
            for (Carrito carritoListOldCarrito : carritoListOld) {
                if (!carritoListNew.contains(carritoListOldCarrito)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain Carrito " + carritoListOldCarrito + " since its idUsuario field is not nullable.");
                }
            }
            for (Pedido pedidoListOldPedido : pedidoListOld) {
                if (!pedidoListNew.contains(pedidoListOldPedido)) {
                    if (illegalOrphanMessages == null) {
                        illegalOrphanMessages = new ArrayList<String>();
                    }
                    illegalOrphanMessages.add("You must retain Pedido " + pedidoListOldPedido + " since its idUsuario field is not nullable.");
                }
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            if (inscripcionNew != null) {
                inscripcionNew = em.getReference(inscripcionNew.getClass(), inscripcionNew.getIdInscripcion());
                usuario.setInscripcion(inscripcionNew);
            }
            if (jugadorNew != null) {
                jugadorNew = em.getReference(jugadorNew.getClass(), jugadorNew.getIdJugador());
                usuario.setJugador(jugadorNew);
            }
            List<Carrito> attachedCarritoListNew = new ArrayList<Carrito>();
            for (Carrito carritoListNewCarritoToAttach : carritoListNew) {
                carritoListNewCarritoToAttach = em.getReference(carritoListNewCarritoToAttach.getClass(), carritoListNewCarritoToAttach.getIdCarrito());
                attachedCarritoListNew.add(carritoListNewCarritoToAttach);
            }
            carritoListNew = attachedCarritoListNew;
            usuario.setCarritoList(carritoListNew);
            List<Pedido> attachedPedidoListNew = new ArrayList<Pedido>();
            for (Pedido pedidoListNewPedidoToAttach : pedidoListNew) {
                pedidoListNewPedidoToAttach = em.getReference(pedidoListNewPedidoToAttach.getClass(), pedidoListNewPedidoToAttach.getIdPedido());
                attachedPedidoListNew.add(pedidoListNewPedidoToAttach);
            }
            pedidoListNew = attachedPedidoListNew;
            usuario.setPedidoList(pedidoListNew);
            usuario = em.merge(usuario);
            if (inscripcionNew != null && !inscripcionNew.equals(inscripcionOld)) {
                Usuario oldIdUsuarioOfInscripcion = inscripcionNew.getIdUsuario();
                if (oldIdUsuarioOfInscripcion != null) {
                    oldIdUsuarioOfInscripcion.setInscripcion(null);
                    oldIdUsuarioOfInscripcion = em.merge(oldIdUsuarioOfInscripcion);
                }
                inscripcionNew.setIdUsuario(usuario);
                inscripcionNew = em.merge(inscripcionNew);
            }
            if (jugadorNew != null && !jugadorNew.equals(jugadorOld)) {
                Usuario oldIdUsuarioOfJugador = jugadorNew.getIdUsuario();
                if (oldIdUsuarioOfJugador != null) {
                    oldIdUsuarioOfJugador.setJugador(null);
                    oldIdUsuarioOfJugador = em.merge(oldIdUsuarioOfJugador);
                }
                jugadorNew.setIdUsuario(usuario);
                jugadorNew = em.merge(jugadorNew);
            }
            for (Carrito carritoListNewCarrito : carritoListNew) {
                if (!carritoListOld.contains(carritoListNewCarrito)) {
                    Usuario oldIdUsuarioOfCarritoListNewCarrito = carritoListNewCarrito.getIdUsuario();
                    carritoListNewCarrito.setIdUsuario(usuario);
                    carritoListNewCarrito = em.merge(carritoListNewCarrito);
                    if (oldIdUsuarioOfCarritoListNewCarrito != null && !oldIdUsuarioOfCarritoListNewCarrito.equals(usuario)) {
                        oldIdUsuarioOfCarritoListNewCarrito.getCarritoList().remove(carritoListNewCarrito);
                        oldIdUsuarioOfCarritoListNewCarrito = em.merge(oldIdUsuarioOfCarritoListNewCarrito);
                    }
                }
            }
            for (Pedido pedidoListNewPedido : pedidoListNew) {
                if (!pedidoListOld.contains(pedidoListNewPedido)) {
                    Usuario oldIdUsuarioOfPedidoListNewPedido = pedidoListNewPedido.getIdUsuario();
                    pedidoListNewPedido.setIdUsuario(usuario);
                    pedidoListNewPedido = em.merge(pedidoListNewPedido);
                    if (oldIdUsuarioOfPedidoListNewPedido != null && !oldIdUsuarioOfPedidoListNewPedido.equals(usuario)) {
                        oldIdUsuarioOfPedidoListNewPedido.getPedidoList().remove(pedidoListNewPedido);
                        oldIdUsuarioOfPedidoListNewPedido = em.merge(oldIdUsuarioOfPedidoListNewPedido);
                    }
                }
            }
            em.getTransaction().commit();
        } catch (Exception ex) {
            String msg = ex.getLocalizedMessage();
            if (msg == null || msg.length() == 0) {
                Integer id = usuario.getIdUsuario();
                if (findUsuario(id) == null) {
                    throw new NonexistentEntityException("The usuario with id " + id + " no longer exists.");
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
            Usuario usuario;
            try {
                usuario = em.getReference(Usuario.class, id);
                usuario.getIdUsuario();
            } catch (EntityNotFoundException enfe) {
                throw new NonexistentEntityException("The usuario with id " + id + " no longer exists.", enfe);
            }
            List<String> illegalOrphanMessages = null;
            Inscripcion inscripcionOrphanCheck = usuario.getInscripcion();
            if (inscripcionOrphanCheck != null) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Usuario (" + usuario + ") cannot be destroyed since the Inscripcion " + inscripcionOrphanCheck + " in its inscripcion field has a non-nullable idUsuario field.");
            }
            Jugador jugadorOrphanCheck = usuario.getJugador();
            if (jugadorOrphanCheck != null) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Usuario (" + usuario + ") cannot be destroyed since the Jugador " + jugadorOrphanCheck + " in its jugador field has a non-nullable idUsuario field.");
            }
            List<Carrito> carritoListOrphanCheck = usuario.getCarritoList();
            for (Carrito carritoListOrphanCheckCarrito : carritoListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Usuario (" + usuario + ") cannot be destroyed since the Carrito " + carritoListOrphanCheckCarrito + " in its carritoList field has a non-nullable idUsuario field.");
            }
            List<Pedido> pedidoListOrphanCheck = usuario.getPedidoList();
            for (Pedido pedidoListOrphanCheckPedido : pedidoListOrphanCheck) {
                if (illegalOrphanMessages == null) {
                    illegalOrphanMessages = new ArrayList<String>();
                }
                illegalOrphanMessages.add("This Usuario (" + usuario + ") cannot be destroyed since the Pedido " + pedidoListOrphanCheckPedido + " in its pedidoList field has a non-nullable idUsuario field.");
            }
            if (illegalOrphanMessages != null) {
                throw new IllegalOrphanException(illegalOrphanMessages);
            }
            em.remove(usuario);
            em.getTransaction().commit();
        } finally {
            if (em != null) {
                em.close();
            }
        }
    }

    public List<Usuario> findUsuarioEntities() {
        return findUsuarioEntities(true, -1, -1);
    }

    public List<Usuario> findUsuarioEntities(int maxResults, int firstResult) {
        return findUsuarioEntities(false, maxResults, firstResult);
    }

    private List<Usuario> findUsuarioEntities(boolean all, int maxResults, int firstResult) {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            cq.select(cq.from(Usuario.class));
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

    public Usuario findUsuario(Integer id) {
        EntityManager em = getEntityManager();
        try {
            return em.find(Usuario.class, id);
        } finally {
            em.close();
        }
    }

    public int getUsuarioCount() {
        EntityManager em = getEntityManager();
        try {
            CriteriaQuery cq = em.getCriteriaBuilder().createQuery();
            Root<Usuario> rt = cq.from(Usuario.class);
            cq.select(em.getCriteriaBuilder().count(rt));
            Query q = em.createQuery(cq);
            return ((Long) q.getSingleResult()).intValue();
        } finally {
            em.close();
        }
    }

    public Usuario findByEmailYPass(String email, String password) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Usuario.findByEmailYPass", Usuario.class)
                    .setParameter("email", email)
                    .setParameter("password", password)
                    .getSingleResult();
        } catch (javax.persistence.NoResultException e) {
            return null;
        } finally {
            em.close();
        }
    }

    public Usuario findByEmail(String email) {
        EntityManager em = getEntityManager();
        try {
            return em.createNamedQuery("Usuario.findByEmail", Usuario.class)
                    .setParameter("email", email)
                    .getSingleResult();
        } catch (javax.persistence.NoResultException e) {
            return null;
        } finally {
            em.close();
        }
    }

}
