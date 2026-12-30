{
  lib,
  buildPythonPackage,
  fetchFromGitHub,
  setuptools,

  # dependencies
  gitpython,
  pytz,
  types-pytz,
  lizard,

  # tests
  gitMinimal,
  mock,
  psutil,
  pytestCheckHook,
  unzip,
}:

buildPythonPackage (finalAttrs: {
  pname = "pydriller";
  version = "2.12";
  pyproject = true;

  src = fetchFromGitHub {
    owner = "ishepard";
    repo = "pydriller";
    tag = finalAttrs.version;
    hash = "sha256-5zBb9z2+Hvkf/XdA9SOMcEQwcSE/r4jg9vW+mpPc5wM=";
  };

  build-system = [ setuptools ];

  dependencies = [
    gitpython
    pytz
    types-pytz
    lizard
  ];

  nativeCheckInputs = [
    gitMinimal
    mock
    psutil
    pytestCheckHook
    unzip
  ];

  preCheck = ''
    unzip -q test-repos.zip
  '';

  disabledTests = [
    # require internet access
    "geerlingguy" # parameter of test_with_commits
    "test_both_local_and_remote_urls"
    "test_clone_repo_to"
    "test_deleted_files"
    "test_deletion_remotes"
    "test_include_remotes"
    "test_projectname_multiple_repos_remote"
    "test_simple_remote_url"
    "test_two_remote_urls"
  ];

  pythonImportsCheck = [ "pydriller" ];

  meta = {
    description = "Python Framework to analyse Git repositories";
    homepage = "https://pydriller.readthedocs.io/en/latest/";
    license = lib.licenses.asl20;
    maintainers = with lib.maintainers; [ felbinger ];
  };
})
