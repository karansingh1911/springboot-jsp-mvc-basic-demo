<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Coffee Result</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex items-center justify-center min-h-screen bg-[#f3e5ab]">

  <div class="bg-[#d7bfa3] shadow-lg rounded-2xl p-8 w-96 border-2 border-[#b48a68] text-center">
    <h1 class="text-2xl font-bold text-[#5c4033] mb-6">☕ Result</h1>

    <p class="text-lg text-[#5c4033] mb-4 font-semibold">
      The result of your addition is:
    </p>


    <!-- Replace this value dynamically in JSP -->
    <div class="text-4xl font-extrabold text-[#8b5e3c] mb-6">
    <!-- here we could have used servlet way in jsx way we could have used the value session.getAttribute("result")-->
      ${result}
    </div>

    <a href="/"
       class="inline-block bg-[#a67b5b] text-white font-semibold px-5 py-2 rounded-lg hover:bg-[#8b5e3c] transition-colors">
      🔙 Go Back
    </a>
  </div>

</body>
</html>
