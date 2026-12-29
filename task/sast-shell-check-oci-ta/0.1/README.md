# sast-shell-check-oci-ta task

The sast-shell-check task uses [shellcheck](https://www.shellcheck.net/) tool to perform Static Application Security Testing (SAST), a popular cloud-native application security platform. This task leverages the shellcheck wrapper (csmock-plugin-shellcheck-core) to run shellcheck on a directory tree.
ShellCheck is a static analysis tool, gives warnings and suggestions for bash/sh shell scripts. This task can run on x86 and arm.

## Parameters
|name|description|default value|required|
|---|---|---|---|
|EXCLUDE_DIRS|Directories in component's source code to leave out of the scan, relative to the source root (for example "vendor"). Multiple values should be separated with commas. Empty by default.|""|false|
|EXTRA_ARTIFACT_FILTER|Extended regex matching org.opencontainers.image.title and olot.layer.content.inlayerpath when present and FETCH_EXTRA_ARTIFACTS=true.|[.][a-z]*sh$|false|
|FETCH_EXTRA_ARTIFACTS|When "true", fetch files matching EXTRA_ARTIFACT_FILTER from image-url@image-digest into /var/workdir/source alongside the restored SOURCE_ARTIFACT. Supports raw OCI artifacts and titled layers in container images such as ModelCar.|false|false|
|IMP_FINDINGS_ONLY|Whether to include important findings only|true|false|
|KFP_GIT_URL|Known False Positives (KFP) git URL (optionally taking a revision delimited by \#). Defaults to "SITE_DEFAULT", which means the "kfp-gitlab-url" value from the konflux-info/cluster-config ConfigMap is used when present. If that value does not exist, KFP filtering is disabled. If set to an empty string, the KFP filtering is disabled.|SITE_DEFAULT|false|
|PROJECT_NAME|Name of the scanned project, used to find path exclusions. By default, the Konflux component name will be used.|""|false|
|RECORD_EXCLUDED|Whether to record the excluded findings (default to false). If `true`, the excluded findings will be stored in `excluded-findings.json`. |false|false|
|SKIP_JINJA|Whether to skip files containing Jinja2 template syntax ({{ }}, {% %}, {# #}). ShellCheck cannot parse Jinja2 constructs, so scanning such files produces unreliable findings.|true|false|
|SOURCE_ARTIFACT|The Trusted Artifact URI pointing to the artifact with the application source code.||true|
|TARGET_DIRS|Target directories in component's source code. Multiple values should be separated with commas.|.|false|
|caTrustConfigMapKey|The name of the key in the ConfigMap that contains the CA bundle data.|ca-bundle.crt|false|
|caTrustConfigMapName|The name of the ConfigMap to read CA bundle data from.|trusted-ca|false|
|image-digest|Image digest to report findings for.|""|false|
|image-url|Image URL.|""|false|

## Results
|name|description|
|---|---|
|TEST_OUTPUT|Tekton task test output.|


## Additional info

Set `FETCH_EXTRA_ARTIFACTS` to `"true"` to fetch matching shell scripts from raw OCI artifacts or titled ModelCar image layers before scanning.
