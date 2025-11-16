package com.example.SpringBootWeb;

import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class HomeController {
    @RequestMapping("/")
    public String home(){
        System.out.println("home() method is called");
        return "index";
    }

    // there are two ways to get the data from form and pass it to add method 1.Using servlet 2. Using spring
    // HttpServletRequest provides it


//    public String add(HttpServletRequest request, HttpSession session){ => 1.servlet way
//        System.out.println("add method called");
//        int num1= Integer.parseInt(request.getParameter("num1"));
//        int num2= Integer.parseInt(request.getParameter("num2"));
//        int result= num1+num2; // now to manage data across multiple pages we use concept of session in Servlet
//        //System.out.println(result);
//        session.setAttribute("result",result); // attributeName,Data(value)
//
//        return "result.jsp"; // returns the logical view name used by View Resolver
//    }




//    public String add(@RequestParam("num1") int num1, @RequestParam("num2") int num2,HttpSession session ){ // =>2.good convention to use the annotation (we can rename params acc to use case) even tho this will work with num1,num2 as well
//        // spring way - directly fetching data from the URL and not using HTTPServlet Objects
//        int result = num1+num2;
//        session.setAttribute("result",result);
//        return "result.jsp";
//
//    }
    // implementing using model since in MVC the model helps to get data from the view to the controller

//    public String add(@RequestParam("num1") int num1, @RequestParam("num2") int num2, Model model ){ // =>2.good convention to use the annotation (we can rename params acc to use case) even tho this will work with num1,num2 as well
//        // spring way - directly fetching data from the URL and not using HTTPServlet Objects
//        int result = num1+num2;
//        model.addAttribute("result",result);
//        return "result"; // we can remove .jsp too => better practice if we use diff view technology
//
//    }
    @RequestMapping("add")
    public ModelAndView add(@RequestParam("num1") int num1, @RequestParam("num2") int num2, ModelAndView mv){
        int result = num1+num2;
        mv.addObject("result",result); // model part: result(name)-> result(value)
        mv.setViewName("result"); //  view part: once the attribute has been set now change the view on the UI
        return mv; // return both together to the DispatcherServlet
        // NOTE: Review how @ModelAttribute could be used here and its use cases
    }
}
