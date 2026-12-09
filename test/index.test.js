import test from 'node:test';
import assert from 'node:assert/strict';
import { greet } from '../src/index.js';

test('greet returns default message', () => {
  assert.equal(greet(), 'Hello, GitHub! All GitHub power features are ready.');
});

test('greet trims custom names', () => {
  assert.equal(greet('  Antigravity  '), 'Hello, Antigravity! All GitHub power features are ready.');
});

test('greet falls back to GitHub on blank input', () => {
  assert.equal(greet('   '), 'Hello, GitHub! All GitHub power features are ready.');
});
