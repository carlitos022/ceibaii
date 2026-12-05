import http from 'node:http';
import { pathToFileURL } from 'node:url';

export function createLabServer() {
  return http.createServer((request, response) => {
    response.setHeader('content-type', 'application/json; charset=utf-8');
    if (request.method === 'GET' && request.url === '/health') {
      response.writeHead(200);
      response.end(JSON.stringify({ project: 'csrs-linux-lab', phase: 'workspace-bootstrap', platform: process.platform, mdvrCompatibility: 'unverified' }));
      return;
    }
    if (request.method === 'GET' && request.url === '/ready') {
      response.writeHead(503);
      response.end(JSON.stringify({ ready: false, reason: 'mdvr_adapter_not_implemented' }));
      return;
    }
    response.writeHead(404);
    response.end(JSON.stringify({ error: 'not_found' }));
  });
}

if (process.argv[1] && pathToFileURL(process.argv[1]).href === import.meta.url) {
  const server = createLabServer();
  const port = Number(process.env.PORT || 3400);
  server.listen(port, '127.0.0.1', () => console.log(JSON.stringify({ event: 'listening', address: '127.0.0.1', port, platform: process.platform })));
  for (const signal of ['SIGINT', 'SIGTERM']) process.once(signal, () => server.close());
}
