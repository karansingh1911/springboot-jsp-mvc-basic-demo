<%@page language ="java" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>Coffee Form</title>
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="flex items-center justify-center min-h-screen bg-[#f3e5ab]">
  <form class="bg-[#d7bfa3] shadow-lg rounded-2xl p-8 w-80 border-2 border-[#b48a68]" action="add">
    <h1 class="text-2xl font-bold text-[#5c4033] mb-6 text-center">🧮 Add two numbers </h1>
    <div class="mb-4">
      <label for="num1" class="block text-[#5c4033] font-semibold mb-1">Enter first number</label>
      <input type="number" id="num1" name="num1"
             class="w-full px-3 py-2 border border-[#b48a68] rounded-lg focus:outline-none focus:ring-2 focus:ring-[#a67b5b]">
    </div>
    <div class="mb-6">
      <label for="num2" class="block text-[#5c4033] font-semibold mb-1">Enter the second number</label>
      <input type="number" id="num2" name="num2"
             class="w-full px-3 py-2 border border-[#b48a68] rounded-lg focus:outline-none focus:ring-2 focus:ring-[#a67b5b]">
    </div>
    <button type="submit"
            class="w-full bg-[#a67b5b] text-white font-semibold py-2 rounded-lg hover:bg-[#8b5e3c] transition-colors">
      Submit
    </button>
  </form>

</body>
</html>
