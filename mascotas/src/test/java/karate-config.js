function fn() {
  var env = karate.env || 'dev';
  karate.log('karate.env:', env);
  var config = {
    env: env,
    baseUrl: 'https://petstore.swagger.io/v2',
    nuevoId: function () {
      return 100000000 + Math.floor(Math.random() * 800000000);
    }
  };
  return config;
}
