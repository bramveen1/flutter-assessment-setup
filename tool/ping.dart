/// The ping server's answer for a path: a status code and a JSON body.
(int, String) ping(String path) => path == '/health'
    ? (200, '{"status":"ok"}')
    : (404, '{"detail":"Not found."}');
