export async function obterSaudeApi() {
  const resposta = await fetch('/api/health');

  if (!resposta.ok) {
    throw new Error(`Erro ao consultar a API (${resposta.status})`);
  }

  return resposta.json();
}
