import express from 'express';
const app = express();
const PORT = process.env.PORT || 3001;
app.get('/api/health', (req, res) => {
  const agora = new Date();
  res.json({
    status: 'OK',
    message: 'API funcionando perfeitamente!',
    dataHora: agora.toLocaleString('pt-BR', {
      timeZone: 'America/Sao_Paulo',
    }),
  });
});
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
