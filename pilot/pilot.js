import http from 'k6/http';
import { Counter, Trend } from 'k6/metrics';

const LEVEL = parseInt(__ENV.LEVEL);
const payload = open('./mandate.json');
const accepted = new Counter('accepted');
const consumed = new Counter('consumed');
const registryLatency = new Trend('registry_latency_ms');

export const options = {
  scenarios: {
    pilot: {
      executor: 'per-vu-iterations',
      vus: LEVEL,
      iterations: 1,
      maxDuration: '30s',
    },
  },
};

export default function () {
  const res = http.post('http://127.0.0.1:18000/verify', payload, {
    headers: {
      Authorization: `Bearer ${__ENV.TOKEN}`,
      'Content-Type': 'application/json',
    },
  });
  const body = res.json();
  if (body.decision === 'accepted') accepted.add(1);
  if (body.decision === 'consumed') consumed.add(1);
  if (body.registry_latency_ms !== undefined) {
    registryLatency.add(body.registry_latency_ms);
  }
}