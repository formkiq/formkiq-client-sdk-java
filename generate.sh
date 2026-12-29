#!/bin/bash
set -euo pipefail

OPENAPI_SPEC="${OPENAPI_SPEC:-https://raw.githubusercontent.com/formkiq/formkiq-core/refs/heads/master/docs/openapi/openapi-jwt.yaml}"

rm -r -f src

generator_args=(
  -g java -i "$OPENAPI_SPEC" -o .
  --additional-properties apiPackage=com.formkiq.client.api
  --additional-properties invokerPackage=com.formkiq.client.invoker
  --additional-properties modelPackage=com.formkiq.client.model
  --additional-properties groupId=com.formkiq
  --additional-properties artifactId=client
  --additional-properties withAWSV4Signature=true
  --additional-properties useOneOfDiscriminatorLookup=true
)

openapi-generator generate "${generator_args[@]}"

# Only these queries distinguish omitted collections from explicit empty values.
openapi-generator generate "${generator_args[@]}" \
  --global-property models=SearchAnalyticsRequest:AnalyticsFilter:AnalyticsHaving,modelDocs=false,modelTests=false \
  --additional-properties containerDefaultToNull=true

sh patches/apply-mapping-attribute-discriminator-validation.sh
sh patches/hide-gson-helpers-from-javadoc.sh

git restore build.gradle gradle/wrapper/gradle-wrapper.properties

./gradlew clean build

printf '\nGenerated client using OPENAPI_SPEC: %s\n' "$OPENAPI_SPEC"
