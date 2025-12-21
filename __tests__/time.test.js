const request = require('supertest');
const app = require('../app');

describe('GET /time', () => {
  it('should return a valid ISO timestamp', async () => {
    const res = await request(app).get('/time');
    expect(res.statusCode).toBe(200);

    // 檢查是否是合法 ISO8601 字串
    expect(() => new Date(res.body.now).toISOString()).not.toThrow();
  });
});
