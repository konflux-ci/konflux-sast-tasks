# sast-shell-check task

The sast-shell-check task uses [shellcheck](https://www.shellcheck.net/) tool to perform Static Application Security Testing (SAST), a popular cloud-native application security platform. This task leverages the shellcheck wrapper (csmock-plugin-shellcheck-core) to run shellcheck on a directory tree.
ShellCheck is a static analysis tool, gives warnings and suggestions for bash/sh shell scripts.

## Parameters
|name|description|default value|required|
|---|---|---|---|
|image-url|Image URL.|""|false|
|image-digest|Image digest to report findings for.|""|false|
|KFP_GIT_URL|Known False Positives (KFP) git URL (optionally taking a revision delimited by \#). Defaults to "SITE_DEFAULT", which means the "kfp-gitlab-url" value from the konflux-info/cluster-config ConfigMap is used when present. If that value does not exist, KFP filtering is disabled. If set to an empty string, the KFP filtering is disabled.|SITE_DEFAULT|false|
|PROJECT_NAME|Name of the scanned project, used to find path exclusions. By default, the Konflux component name will be used.|""|false|
|RECORD_EXCLUDED|Whether to record the excluded findings (default to false). If `true`, the excluded findings will be stored in `excluded-findings.json`. |false|false|
|IMP_FINDINGS_ONLY|Whether to include important findings only|true|false|
|TARGET_DIRS|Target directories in component's source code. Multiple values should be separated with commas.|.|false|
|EXCLUDE_DIRS|Directories in component's source code to leave out of the scan, relative to the source root (for example "vendor"). Multiple values should be separated with commas. Empty by default.|""|false|
|SKIP_JINJA|Whether to skip files containing Jinja2 template syntax. ShellCheck cannot parse Jinja2 constructs, so scanning such files produces unreliable findings.|true|false|
|caTrustConfigMapName|The name of the ConfigMap to read CA bundle data from.|trusted-ca|false|
|caTrustConfigMapKey|The name of the key in the ConfigMap that contains the CA bundle data.|ca-bundle.crt|false|

## Results
|name|description|
|---|---|
|TEST_OUTPUT|Tekton task test output.|

## Workspaces
|name|description|optional|
|---|---|---|
|workspace||false|

## Additional info

> NOTE: For path exclusions defined in the known-false-positives (KFP) repo to be applied to scan results, the component name should match the respective directory in KFP. By default this is sourced from the `"appstudio.openshift.io/component"` label, but the `PROJECT_NAME` parameter can be used to override this.

## Source repository for image

<https://github.com/konflux-ci/konflux-test>

## Additional links

* <https://www.shellcheck.net/wiki/Home>
* <https://github.com/koalaman/shellcheck>
* <https://github.com/csutils/csmock>
