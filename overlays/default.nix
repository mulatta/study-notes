{
  lib,
  packagePath,
  pythonPackageNames,
  otherPackageNames,
}:
final: prev:
lib.genAttrs otherPackageNames (name: final.callPackage (packagePath name) { })
// {
  pythonPackagesExtensions = prev.pythonPackagesExtensions ++ [
    (
      pyfinal: _pyprev: lib.genAttrs pythonPackageNames (name: pyfinal.callPackage (packagePath name) { })
    )
  ];
}
