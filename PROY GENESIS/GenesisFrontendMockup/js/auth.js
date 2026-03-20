const loginForm = document.getElementById("loginForm");
const loginMessage = document.getElementById("loginMessage");
const btnRecuperar = document.getElementById("btnRecuperar");
const recoverModal = document.getElementById("recoverModal");
const closeRecover = document.getElementById("closeRecover");
const sendCodeForm = document.getElementById("sendCodeForm");
const resetPassForm = document.getElementById("resetPassForm");
const recoverMessage = document.getElementById("recoverMessage");

loginForm.addEventListener("submit", async (e) => {
  e.preventDefault();
  loginMessage.textContent = "";
  loginMessage.className = "message";

  const email = document.getElementById("email").value.trim();
  const password = document.getElementById("password").value.trim();

  try {
    const data = await apiRequest("/auth/login", {
      method: "POST",
      body: JSON.stringify({ email, password })
    });

    loginMessage.textContent = "Ingreso correcto, redirigiendo...";
    loginMessage.classList.add("success");

    // Guardar info básica en localStorage
    localStorage.setItem("usuarioActual", JSON.stringify(data));

    setTimeout(() => {
      window.location.href = "dashboard.html";
    }, 1000);
  } catch (err) {
    loginMessage.textContent = "Error: " + err.message;
    loginMessage.classList.add("error");
  }
});

// Recuperación
btnRecuperar.addEventListener("click", () => {
  recoverModal.classList.remove("hidden");
});

closeRecover.addEventListener("click", () => {
  recoverModal.classList.add("hidden");
  recoverMessage.textContent = "";
});

sendCodeForm.addEventListener("submit", async (e) => {
  e.preventDefault();
  recoverMessage.textContent = "";
  recoverMessage.className = "message";
  const email = document.getElementById("recoverEmail").value.trim();

  try {
    const res = await apiRequest("/auth/send-code", {
      method: "POST",
      body: JSON.stringify({ email })
    });
    recoverMessage.textContent = res || "Código enviado al correo.";
    recoverMessage.classList.add("success");
  } catch (err) {
    recoverMessage.textContent = "Error: " + err.message;
    recoverMessage.classList.add("error");
  }
});

resetPassForm.addEventListener("submit", async (e) => {
  e.preventDefault();
  recoverMessage.textContent = "";
  recoverMessage.className = "message";

  const codigo = document.getElementById("code").value.trim();
  const nuevaPassword = document.getElementById("newPassword").value.trim();

  try {
    const res = await apiRequest("/auth/reset-password", {
      method: "POST",
      body: JSON.stringify({ codigo, nuevaPassword })
    });
    recoverMessage.textContent = res || "Contraseña actualizada.";
    recoverMessage.classList.add("success");
  } catch (err) {
    recoverMessage.textContent = "Error: " + err.message;
    recoverMessage.classList.add("error");
  }
});
