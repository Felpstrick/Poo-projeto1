/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model.bean;

import java.util.Objects;

/**
 *
 * @author Aluno
 */
public class Distribuidora {
    private int id;
    private String nome;
    private String pais;
    private String site;

    
    //Getters e Setters
    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNome() {
        return nome;
    }

    public void setNome(String nome) {
        this.nome = nome;
    }

    public String getPais() {
        return pais;
    }

    public void setPais(String pais) {
        this.pais = pais;
    }

    public String getSite() {
        return site;
    }

    public void setSite(String site) {
        this.site = site;
    }
    
    @Override
    public String toString(){
        return nome;
    }
    
    /* Os dois próximos métodos abaixo servem para poder comparar o Gênero do 
       meuFilme (na TelaFilme com os objetos de Gênero do combobox de Gênero */
    @Override
    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || getClass() != obj.getClass()) {
            return false;
        }
        Distribuidora distribuidora = (Distribuidora) obj;
        return this.id == distribuidora.id; // visto que id é um identificador único para o Genero
    }

    @Override
    public int hashCode() {
        return Objects.hash(id); // Utiliza o mesmo campo de comparação
    }
    
}
