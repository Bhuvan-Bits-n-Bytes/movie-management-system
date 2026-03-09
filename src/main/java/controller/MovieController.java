package controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
//import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import dao.MovieDao;
import entity.Movie;

@Controller //we write mapping logic here in controller
public class MovieController {
	
	@Autowired
	MovieDao movieDao;
	
	@GetMapping("/")
	public String loadMain() {
		return "main.jsp";
	}
	@GetMapping("/add")
	public String loadAdd() {
		return "add.jsp";
	}
	
	@PostMapping("/add")
	public  String add(Movie movie, ModelMap map) {
		movieDao.save(movie);
		map.put("messsage", "Data Added Success");
		return "main.jsp";
	}
	
	@GetMapping("/manage")
	public String viewManage(ModelMap map) {
		map.put("movies", movieDao.fetchMovies());
		return "view.jsp";
	}
	
	@GetMapping("/delete")
	public String delete(@RequestParam("id") Long id, ModelMap map) {
		movieDao.deleteById(id);
		map.put("message", "Record Deleted Succesfully");
		return "main.jsp";
	}
	
	@GetMapping("/edit")
	public String loadEdit(@RequestParam("id") Long id, ModelMap map) {
		Movie movie=movieDao.findById(id);
		map.put("movie", movie);
		return "edit.jsp";
	}
	
	@PostMapping("/update")
	public String update(Movie movie, ModelMap map) {
		movieDao.update(movie);
		map.put("message", "Data Updated Successfully");
		return "main.jsp";
	}
}
