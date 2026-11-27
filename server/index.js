import express from 'express';
const app = express();
const PORT = process.env.PORT || 3001;
app.use(express.json());
app.get('/api/health', (req, res) => {
  const agora = new Date();
  const timeZone = 'America/Sao_Paulo';
  const data = agora.toLocaleDateString('pt-BR',{
    timeZone,
    day: '2-digit',
    month: '2-digit',
    year: 'numeric',
  });
  const hora = agora.toLocaleTimeString('pt-BR', {
    timeZone,
    hour: '2-digit',
    minute: '2-digit',
    second: '2-digit',
  });
  res.json({
    status: 'OK',
    message: 'API funcionando perfeitamente!',
    data,
    hora,
    dataHora: `${data} ${hora}`,
    timestampISO: agora.toISOString(),
    timeZone,
  });
});
app.listen(PORT, () => {
  console.log(`Servidor rodando na porta ${PORT}`);
});
//Concluído
