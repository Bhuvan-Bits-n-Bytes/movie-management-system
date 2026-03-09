	package dao;

import java.util.List;

import org.springframework.stereotype.Component;

import entity.Movie;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.EntityTransaction;
import jakarta.persistence.Persistence;

@Component
public class MovieDao {

	EntityManagerFactory factory = Persistence.createEntityManagerFactory("dev");
	EntityManager manager=factory.createEntityManager();
	EntityTransaction transaction = manager.getTransaction();
	
	public void save(Movie movie) {
		transaction.begin();
		manager.persist(movie);
		transaction.commit();
	} 
	
	public List<Movie> fetchMovies(){
		return manager.createNativeQuery("select * 	from movie", Movie.class).getResultList();
	}
	
	public Movie findById(Long id) {
		return manager.find(Movie.class, id);
	}
	
	public void deleteById(Long id) {
		Movie movie=findById(id);
		transaction.begin();
		manager.remove(movie);
		transaction.commit();	
	}
	
	public void update(Movie movie) {
		transaction.begin();
		manager.merge(movie);
		transaction.commit();
	} 
	
}
