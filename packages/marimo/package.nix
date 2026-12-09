{
  lib,
  buildPythonPackage,
  fetchPypi,
  uv-build,
  click,
  docutils,
  itsdangerous,
  jedi,
  markdown,
  msgspec,
  narwhals,
  packaging,
  psutil,
  pygments,
  pymdown-extensions,
  python-multipart,
  pyyaml,
  pyzmq,
  starlette,
  tomlkit,
  uvicorn,
  websockets,
  versionCheckHook,
}:
buildPythonPackage (finalAttrs: {
  pname = "marimo";
  version = "0.26.1";
  pyproject = true;

  # The GitHub archive does not include the prebuilt frontend assets.
  src = fetchPypi {
    inherit (finalAttrs) pname version;
    hash = "sha256-XCQB5HO4SXV5wdTI/48Y23zQ8ENPTRHg30wB9lh3ndY=";
  };

  build-system = [ uv-build ];

  pythonRelaxDeps = [ "jedi" ];

  dependencies = [
    click
    docutils
    itsdangerous
    jedi
    markdown
    msgspec
    narwhals
    packaging
    psutil
    pygments
    pymdown-extensions
    python-multipart
    pyyaml
    pyzmq
    starlette
    tomlkit
    uvicorn
    websockets
  ];

  pythonImportsCheck = [ "marimo" ];

  # The PyPI archive has no tests.
  nativeCheckInputs = [ versionCheckHook ];

  meta = {
    description = "Reactive Python notebook that's reproducible, git-friendly, and deployable as scripts or apps";
    homepage = "https://github.com/marimo-team/marimo";
    changelog = "https://github.com/marimo-team/marimo/releases/tag/${finalAttrs.version}";
    license = lib.licenses.asl20;
    mainProgram = "marimo";
  };
})
