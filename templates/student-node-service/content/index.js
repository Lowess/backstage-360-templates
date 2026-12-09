const http = require('node:http');

const port = Number(process.env.PORT || 3000);

http.createServer((_request, response) => {
  response.writeHead(200, { 'content-type': 'application/json' });
  response.end(JSON.stringify({ service: '${{ values.name }}', status: 'ok' }));
}).listen(port, () => {
  console.log(`Listening on port ${port}`);
});
