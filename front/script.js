// On appelle /api/items sur le même host (Nginx fera le proxy vers l'API)
fetch("/api/items")
  .then(res => res.json())
  .then(data => {
    const list = document.getElementById("items");
    data.forEach(item => {
      const li = document.createElement("li");
      li.textContent = item.name;
      list.appendChild(li);
    });
  })
  .catch(err => {
    console.error("Erreur lors de la récupération des items:", err);
  });
