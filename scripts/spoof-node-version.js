try {
  Object.defineProperty(process, 'version', {
    value: 'v23.0.0',
    writable: true,
    configurable: true
  });
  
  if (process.versions) {
    Object.defineProperty(process.versions, 'node', {
      value: '23.0.0',
      writable: true,
      configurable: true
    });
  }
} catch (err) {}
