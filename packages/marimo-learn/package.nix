{
  lib,
  buildPythonPackage,
  fetchPypi,
  hatchling,
  anywidget,
  marimo,
  traitlets,
  pytestCheckHook,
  pytest-asyncio,
}:
buildPythonPackage (finalAttrs: {
  pname = "marimo-learn";
  version = "0.14.0";
  pyproject = true;

  # The sdist ships the prebuilt widget JavaScript under src/marimo_learn/static.
  src = fetchPypi {
    pname = "marimo_learn";
    inherit (finalAttrs) version;
    hash = "sha256-u3XTGnzpIwAD0XgowS7YhufvuiaogGv0DjxpthSsSfE=";
  };

  build-system = [ hatchling ];

  dependencies = [
    anywidget
    marimo
    traitlets
  ];

  pythonImportsCheck = [ "marimo_learn" ];

  nativeCheckInputs = [
    pytestCheckHook
    pytest-asyncio
  ];

  meta = {
    description = "Formative assessment widgets for marimo notebooks";
    homepage = "https://github.com/marimo-team/learn";
    license = lib.licenses.mit;
  };
})
