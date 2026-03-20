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

    localStorage.setItem("usuarioActual", JSON.stringify(data));

    setTimeout(() => {
      window.location.href = "dashboard.html";
    }, 800);
  } catch (err) {
    loginMessage.textContent = "Error: " + err.message;
    loginMessage.classList.add("error");
  }
});

btnRecuperar.addEventListener("click", () => {
  recoverModal.classList.remove("hidden");
});

closeRecover.addEventListener("click", () => {
  recoverModal.classList.add("hidden");
  recoverMessage.textContent = "";
  recoverMessage.className = "message";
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
    recoverMessage.textContent = typeof res === "string" ? res : "Código enviado al correo.";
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
    recoverMessage.textContent = typeof res === "string" ? res : "Contraseña actualizada.";
    recoverMessage.classList.add("success");
  } catch (err) {
    recoverMessage.textContent = "Error: " + err.message;
    recoverMessage.classList.add("error");
  }
});
