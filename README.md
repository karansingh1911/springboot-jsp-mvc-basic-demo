# ☕ Spring Boot Addition App

A simple Spring Boot web application that takes two numbers from the user and displays their sum.  
This project was built to understand **Spring MVC**, **JSP**, **Model**, and **ModelAndView** concepts in depth.

---

## 📘 Project Summary

- Landing page (`/`) shows a Tailwind-styled form.
- User inputs two numbers → form submits to `/add`.
- Controller processes numbers, calculates sum, and returns a JSP view.
- Data is passed using **Model**, **Session**, and **ModelAndView** approaches.

---

## 📚 What I Learned (Key Concepts)

### **1. Spring Boot Application Setup**
- Used `@SpringBootApplication` for auto-configuration.
- Learned how Spring Boot launches an **embedded Tomcat server** via `SpringApplication.run()`.

---

### **2. Creating Controllers**
- Used `@Controller` and `@RequestMapping` to map URLs to methods.
- Understood how **DispatcherServlet** directs incoming requests.

---

### **3. Multiple Ways to Handle Form Data**

#### ✔ **(a) Using Servlet API**
- Retrieved form values using `HttpServletRequest`.
- Stored results using `HttpSession`.

#### ✔ **(b) Using `@RequestParam` (Spring Way)**
- Cleaner alternative to the servlet approach.
- Automatically binds HTML form parameters to controller method variables.

#### ✔ **(c) Using `Model` and `ModelAndView`**
- `Model` helps pass dynamic data to JSP.
- `ModelAndView` bundles both **model data** + **view name** together.

---

### **4. MVC Architecture Breakdown**
- **Model** → data passed to the view
- **View (JSP)** → UI rendering using Expression Language
- **Controller** → processing the logic and connecting everything

Gained clarity on how Spring MVC cleanly separates responsibilities.

---

### **5. Working With ModelAndView**
- Added attributes using `addObject()`.
- Set view name using `setViewName()`.
- Returned it as the response to the DispatcherServlet.

---

### **6. Configuring JSP View Resolver**
Configured in `application.properties`:

```properties
spring.mvc.view.prefix=/views/
spring.mvc.view.suffix=.jsp
