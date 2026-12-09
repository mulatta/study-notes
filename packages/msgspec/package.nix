{
  lib,
  buildPythonPackage,
  fetchPypi,
  setuptools,
  setuptools-scm,
}:
buildPythonPackage (finalAttrs: {
  pname = "msgspec";
  version = "0.23.0";
  pyproject = true;

  # The PyPI sdist has a stable hash; GitHub tarballs change after release
  # because of `$Format:%d$` in msgspec/_version.py.
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-oNV9PKdzRULraGHnLZdKsFHmz3PqawGyY/dxcFkzYr4=";
  };

  build-system = [
    setuptools
    setuptools-scm
  ];

  pythonImportsCheck = [ "msgspec" ];

  meta = {
    description = "Fast serialization and validation library with JSON, MessagePack, YAML and TOML support";
    homepage = "https://github.com/msgspec/msgspec";
    changelog = "https://github.com/msgspec/msgspec/releases/tag/${finalAttrs.version}";
    license = lib.licenses.bsd3;
  };
})
