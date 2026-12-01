/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.dao;
import conexao.Conexao;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import javax.swing.JOptionPane;
import model.bean.Jogo;
import model.bean.Conquista;

/**
 *
 * @author Aluno
 */
public class ConquistaDAO {
    public void create(Conquista e){
        Connection con = Conexao.getConexao();
        PreparedStatement stmt = null;
        try{
            String query = "INSERT INTO conquista(nome, descricao, pontos, raridade, id_jogo) VALUES(?,?,?,?,?)";
            stmt = con.prepareStatement(query);
            stmt.setString(1, e.getNome());
            stmt.setString(2, e.getDescricao());
            stmt.setInt(3, e.getPontos());
            stmt.setString(4, e.getRaridade());
            stmt.setInt(5, e.getJogo().getId());
            
            stmt.executeUpdate();
            
            JOptionPane.showMessageDialog(null, "Conquista cadastrado com sucesso!");
        }
        catch(SQLException ex){
            JOptionPane.showMessageDialog(null, "Falha ao cadastrar conquista. Erro: " + ex.getMessage());
        }
        finally{
            Conexao.fecharConexao(con, stmt);
                    
        }
    }
    
    public ArrayList<Conquista> read(){
        Connection con = Conexao.getConexao();
        PreparedStatement stmt = null;
        ResultSet rs = null;
        ArrayList<Conquista> listaConquistas = new ArrayList();
        
        try{
            String query = "SELECT * FROM conquista";
            stmt = con.prepareStatement(query);
            
            rs = stmt.executeQuery();
            
            while(rs.next()){
                Conquista e = new Conquista();
                e.setId(rs.getInt("id_conquista"));
                e.setNome(rs.getString("nome"));
                e.setDescricao(rs.getString("descricao"));
                e.setPontos(rs.getInt("pontos"));
                e.setRaridade(rs.getString("raridade"));
                
                JogoDAO daoJogo = new JogoDAO();
                Jogo es = daoJogo.read(rs.getInt("id_jogo"));
                e.setJogo(es);
                
                
                
                listaConquistas.add(e);
            }
        }
        catch(SQLException ex){
            JOptionPane.showMessageDialog(null, "Falha ao buscar conquistas. Erro: " + ex.getMessage());
        }
        finally{
            Conexao.fecharConexao(con, stmt, rs);
                    
        }
            
        return listaConquistas;
    }
    
    public Conquista read(int id){
        Connection con = Conexao.getConexao();
        PreparedStatement stmt = null;
        ResultSet rs = null;
        
        
        try{
            String query = "SELECT * FROM conquista WHERE id_conquista = ?";
            stmt = con.prepareStatement(query);
            stmt.setInt(1, id);
            
            rs = stmt.executeQuery();
            
            if(rs.next()){
                Conquista e = new Conquista();
                e.setId(rs.getInt("id_conquista"));
                e.setNome(rs.getString("nome"));
                e.setDescricao(rs.getString("descricao"));
                e.setPontos(rs.getInt("pontos"));
                e.setRaridade(rs.getString("raridade"));
                
                JogoDAO daoJogo = new JogoDAO();
                Jogo es = daoJogo.read(rs.getInt("id_jogo"));
                e.setJogo(es);
                
                return e;
            }
        }
        catch(SQLException ex){
            JOptionPane.showMessageDialog(null, "Falha ao buscar conquista. Erro: " + ex.getMessage());
        }
        finally{
            Conexao.fecharConexao(con, stmt, rs);
                    
        }
            
        return null;
    }
    
    public void update(Conquista e){
        Connection con = Conexao.getConexao();
        PreparedStatement stmt = null;
        try{
            String query = "UPDATE conquista SET nome = ?, descricao = ?, pontos = ?, raridade = ?, id_jogo = ? WHERE id_conquista = ?";
            stmt = con.prepareStatement(query);
            stmt.setString(1, e.getNome());
            stmt.setString(2, e.getDescricao());
            stmt.setInt(3, e.getPontos());
            stmt.setString(4, e.getRaridade());
            stmt.setInt(5, e.getJogo().getId());
            stmt.setInt(6, e.getId());
            
            stmt.executeUpdate();
            
            JOptionPane.showMessageDialog(null, "Conquista atualizado com sucesso!");
        }
        catch(SQLException ex){
            JOptionPane.showMessageDialog(null, "Falha ao editar conquista. Erro: " + ex.getMessage());
        }
        finally{
            Conexao.fecharConexao(con, stmt);
                    
        }
    }
    
    public void destroy(Conquista e){
        Connection con = Conexao.getConexao();
        PreparedStatement stmt = null;
        try{
            String query = "DELETE FROM conquista WHERE id_conquista = ?";
            stmt = con.prepareStatement(query);
            stmt.setInt(1, e.getId());  
            
            stmt.executeUpdate();
            
            JOptionPane.showMessageDialog(null, "Conquista deletado com sucesso!");
        }
        catch(SQLException ex){
            JOptionPane.showMessageDialog(null, "Falha ao deletar conquista. Erro: " + ex.getMessage());
        }
        finally{
            Conexao.fecharConexao(con, stmt);
                    
        }
    }
    
}
