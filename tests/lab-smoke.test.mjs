import test from 'node:test';
import assert from 'node:assert/strict';
import { once } from 'node:events';
import { createLabServer } from '../src/server.mjs';

test('el laboratorio arranca y conserva pendiente la compatibilidad MDVR', async () => {
  const server = createLabServer().listen(0, '127.0.0.1');
  await once(server, 'listening');
  try {
    const base = `http://127.0.0.1:${server.address().port}`;
    const health = await fetch(`${base}/health`);
    assert.equal(health.status, 200);
    const body = await health.json();
    assert.equal(body.platform, process.platform);
    assert.equal(body.mdvrCompatibility, 'unverified');
    const readiness = await fetch(`${base}/ready`);
    assert.equal(readiness.status, 503);
    assert.equal((await readiness.json()).ready, false);
  } finally {
    server.closeAllConnections();
    await new Promise(resolve => server.close(resolve));
  }
});
