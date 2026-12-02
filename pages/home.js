import { obterSaudeApi } from '../api.js';

export async function renderizarHome(container) {
  container.innerHTML = `
    <section>
      <h1>Projeto Integrador - ONG</h1>
      <p id="status-api">A carregar estado da API...</p>
    </section>
  `;

  const statusEl = container.querySelector('#status-api');

  try {
    const dados = await obterSaudeApi();
    statusEl.innerHTML = `
      Estado da API: <strong>${dados.status}</strong> — ${dados.message} (${dados.dataHora})
    `;
  } catch (erro) {
    statusEl.textContent = `Erro ao ligar à API: ${erro.message}`;
    console.error(erro);
  }
}
