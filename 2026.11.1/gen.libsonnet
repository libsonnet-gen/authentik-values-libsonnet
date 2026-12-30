{
  // Authentik configuration. See the [authentik configuration docs] for details about which values are accepted here. See the note at the top of that page for details about transforming environment variable names into values here. (default: See [values.yaml])
  authentik: {
    email: {
      // Email from address, can either be in the format "foo@bar.baz" or "authentik <foo@bar.baz>"
      //
      // Default: `""`
      withFrom(from): { authentik+: { email+: { from: from } } },
      // SMTP Server emails are sent from, fully optional
      //
      // Default: `""`
      withHost(host): { authentik+: { email+: { host: host } } },
      // SMTP credentials, when left empty, no authentication will be done
      //
      // Default: `""`
      withPassword(password): { authentik+: { email+: { password: password } } },
      // SMTP server port
      //
      // Default: `587`
      withPort(port): { authentik+: { email+: { port: port } } },
      // Connection timeout
      //
      // Default: `30`
      withTimeout(timeout): { authentik+: { email+: { timeout: timeout } } },
      // Use SSL. Enable either use_tls or use_ssl, they can't be enabled at the same time.
      //
      // Default: `false`
      withUseSsl(useSsl): { authentik+: { email+: { use_ssl: useSsl } } },
      // Use StartTLS. Enable either use_tls or use_ssl, they can't be enabled at the same time.
      //
      // Default: `false`
      withUseTls(useTls): { authentik+: { email+: { use_tls: useTls } } },
      // SMTP credentials, when left empty, no authentication will be done
      //
      // Default: `""`
      withUsername(username): { authentik+: { email+: { username: username } } },
    },
    errorReporting: {
      // This sends anonymous usage-data, stack traces on errors and performance data to sentry.beryju.org, and is fully opt-in
      //
      // Default: `false`
      withEnabled(enabled): { authentik+: { error_reporting+: { enabled: enabled } } },
      // This is a string that is sent to sentry with your error reports
      //
      // Default: `"k8s"`
      withEnvironment(environment): { authentik+: { error_reporting+: { environment: environment } } },
      // Send PII (Personally identifiable information) data to sentry
      //
      // Default: `false`
      withSendPii(sendPii): { authentik+: { error_reporting+: { send_pii: sendPii } } },
    },
    events: {
      contextProcessors: {
        // Path for the GeoIP ASN database. If the file doesn't exist, GeoIP features are disabled.
        //
        // Default: `"/geoip/dbip-asn-lite.mmdb"`
        withAsn(asn): { authentik+: { events+: { context_processors+: { asn: asn } } } },
        // Path for the GeoIP City database. If the file doesn't exist, GeoIP features are disabled.
        //
        // Default: `"/geoip/dbip-city-lite.mmdb"`
        withGeoip(geoip): { authentik+: { events+: { context_processors+: { geoip: geoip } } } },
      },
      withContextProcessors(contextProcessors): { authentik+: { events+: { context_processors: contextProcessors } } },
      // **Note:** This function merges passed data with existing values
      withContextProcessorsMixin(contextProcessors): { authentik+: { events+: { context_processors+: contextProcessors } } },
    },
    existingSecret: {
      // name of an existing secret to use for authentik configuration. This secret must contain keys matching configuration option names, see the docs for the full list of configuration options https://docs.goauthentik.io/install-config/configuration/
      //
      // Default: `""`
      withSecretName(secretName): { authentik+: { existingSecret+: { secretName: secretName } } },
    },
    outposts: {
      // Template used for managed outposts. The following placeholders can be used %(type)s - the type of the outpost %(version)s - version of your authentik install %(build_hash)s - only for beta versions, the build hash of the image
      //
      // Default: `"ghcr.io/goauthentik/%(type)s:%(version)s"`
      withContainerImageBase(containerImageBase): { authentik+: { outposts+: { container_image_base: containerImageBase } } },
    },
    postgresql: {
      // set the postgresql hostname to talk to if unset and .Values.postgresql.enabled == true, will generate the default (default: `{{ .Release.Name }}-postgresql`)
      //
      // Default: `"{{ .Release.Name }}-postgresql"`
      withHost(host): { authentik+: { postgresql+: { host: host } } },
      // postgresql Database name (default: `authentik`)
      //
      // Default: `"authentik"`
      withName(name): { authentik+: { postgresql+: { name: name } } },
      // postgresql password
      //
      // Default: `""`
      withPassword(password): { authentik+: { postgresql+: { password: password } } },
      // postgresql port
      //
      // Default: `5432`
      withPort(port): { authentik+: { postgresql+: { port: port } } },
      // postgresql Username (default: `authentik`)
      //
      // Default: `"authentik"`
      withUser(user): { authentik+: { postgresql+: { user: user } } },
    },
    web: {
      // Relative path the authentik instance will be available at. Value _must_ contain both a leading and trailing slash.
      //
      // Default: `"/"`
      withPath(path): { authentik+: { web+: { path: path } } },
    },
    withEmail(email): { authentik+: { email: email } },
    // **Note:** This function merges passed data with existing values
    withEmailMixin(email): { authentik+: { email+: email } },
    // whether to create the authentik configuration secret
    //
    // Default: `true`
    withEnabled(enabled): { authentik+: { enabled: enabled } },
    withErrorReporting(errorReporting): { authentik+: { error_reporting: errorReporting } },
    // **Note:** This function merges passed data with existing values
    withErrorReportingMixin(errorReporting): { authentik+: { error_reporting+: errorReporting } },
    withEvents(events): { authentik+: { events: events } },
    // **Note:** This function merges passed data with existing values
    withEventsMixin(events): { authentik+: { events+: events } },
    withExistingSecret(existingSecret): { authentik+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { authentik+: { existingSecret+: existingSecret } },
    // Log level for server and worker
    //
    // Default: `"info"`
    withLogLevel(logLevel): { authentik+: { log_level: logLevel } },
    withOutposts(outposts): { authentik+: { outposts: outposts } },
    // **Note:** This function merges passed data with existing values
    withOutpostsMixin(outposts): { authentik+: { outposts+: outposts } },
    withPostgresql(postgresql): { authentik+: { postgresql: postgresql } },
    // **Note:** This function merges passed data with existing values
    withPostgresqlMixin(postgresql): { authentik+: { postgresql+: postgresql } },
    // Secret key used for cookie singing and unique user IDs, don't change this after the first install
    //
    // Default: `""`
    withSecretKey(secretKey): { authentik+: { secret_key: secretKey } },
    withWeb(web): { authentik+: { web: web } },
    // **Note:** This function merges passed data with existing values
    withWebMixin(web): { authentik+: { web+: web } },
  },
  blueprints: {
    // Transforms each element using the function f.
    mapConfigMaps(f): { blueprints+: { configMaps: std.map(f, super.configMaps) } },
    // Transforms each element using the function f.
    mapSecrets(f): { blueprints+: { secrets: std.map(f, super.secrets) } },
    // List of config maps to mount blueprints from. Only keys in the configMap ending with `.yaml` will be discovered and applied.
    withConfigMaps(configMaps): { blueprints+: { configMaps: if std.isArray(v=configMaps) then configMaps else [configMaps] } },
    // List of config maps to mount blueprints from. Only keys in the configMap ending with `.yaml` will be discovered and applied.
    //
    // **Note:** This function appends passed data to existing values
    withConfigMapsMixin(configMaps): { blueprints+: { configMaps+: if std.isArray(v=configMaps) then configMaps else [configMaps] } },
    // List of secrets to mount blueprints from. Only keys in the secret ending with `.yaml` will be discovered and applied.
    withSecrets(secrets): { blueprints+: { secrets: if std.isArray(v=secrets) then secrets else [secrets] } },
    // List of secrets to mount blueprints from. Only keys in the secret ending with `.yaml` will be discovered and applied.
    //
    // **Note:** This function appends passed data to existing values
    withSecretsMixin(secrets): { blueprints+: { secrets+: if std.isArray(v=secrets) then secrets else [secrets] } },
  },
  geoip: {
    existingSecret: {
      // key in the secret containing the account ID
      //
      // Default: `"account_id"`
      withAccountId(accountId): { geoip+: { existingSecret+: { accountId: accountId } } },
      // key in the secret containing the license key
      //
      // Default: `"license_key"`
      withLicenseKey(licenseKey): { geoip+: { existingSecret+: { licenseKey: licenseKey } } },
      // name of an existing secret to use instead of values above
      //
      // Default: `""`
      withSecretName(secretName): { geoip+: { existingSecret+: { secretName: secretName } } },
    },
    image: {
      // If defined, an image digest for GeoIP images
      //
      // Default: `""`
      withDigest(digest): { geoip+: { image+: { digest: digest } } },
      // If defined, an imagePullPolicy for GeoIP images
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { geoip+: { image+: { pullPolicy: pullPolicy } } },
      // If defined, a repository for GeoIP images
      //
      // Default: `"ghcr.io/maxmind/geoipupdate"`
      withRepository(repository): { geoip+: { image+: { repository: repository } } },
      // If defined, a tag for GeoIP images
      //
      // Default: `"v7.1.1"`
      withTag(tag): { geoip+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { geoip+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { geoip+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { geoip+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // sign up under https://www.maxmind.com/en/geolite2/signup
    //
    // Default: `""`
    withAccountId(accountId): { geoip+: { accountId: accountId } },
    // GeoIP container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { geoip+: { containerSecurityContext: containerSecurityContext } },
    // GeoIP container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { geoip+: { containerSecurityContext+: containerSecurityContext } },
    // Default: `"GeoLite2-City GeoLite2-ASN"`
    withEditionIds(editionIds): { geoip+: { editionIds: editionIds } },
    // enable GeoIP sidecars for the authentik server and worker pods
    //
    // Default: `false`
    withEnabled(enabled): { geoip+: { enabled: enabled } },
    // Environment variables to pass to the GeoIP containers (default: `[]` (See [values.yaml]))
    withEnv(env): { geoip+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to the GeoIP containers (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { geoip+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the GeoIP containers (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { geoip+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to the GeoIP containers (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { geoip+: { env+: if std.isArray(v=env) then env else [env] } },
    withExistingSecret(existingSecret): { geoip+: { existingSecret: existingSecret } },
    // **Note:** This function merges passed data with existing values
    withExistingSecretMixin(existingSecret): { geoip+: { existingSecret+: existingSecret } },
    withImage(image): { geoip+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { geoip+: { image+: image } },
    // sign up under https://www.maxmind.com/en/geolite2/signup
    //
    // Default: `""`
    withLicenseKey(licenseKey): { geoip+: { licenseKey: licenseKey } },
    // Resource limits and requests for GeoIP containers
    withResources(resources): { geoip+: { resources: resources } },
    // Resource limits and requests for GeoIP containers
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { geoip+: { resources+: resources } },
    // GeoIP update frequency, in hours
    //
    // Default: `8`
    withUpdateInterval(updateInterval): { geoip+: { updateInterval: updateInterval } },
    // Additional volumeMounts to the GeoIP containers. Make sure the volumes exists for the server and the worker.
    withVolumeMounts(volumeMounts): { geoip+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the GeoIP containers. Make sure the volumes exists for the server and the worker.
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { geoip+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
  },
  global: {
    affinity: {
      nodeAffinity: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { global+: { affinity+: { nodeAffinity+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Default match expressions for node affinity
        withMatchExpressions(matchExpressions): { global+: { affinity+: { nodeAffinity+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // Default match expressions for node affinity
        //
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { global+: { affinity+: { nodeAffinity+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // Default node affinity rules. Either `none`, `soft` or `hard`
        //
        // Default: `"hard"`
        withType(type): { global+: { affinity+: { nodeAffinity+: { type: type } } } },
      },
      withNodeAffinity(nodeAffinity): { global+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { global+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      // Default pod anti-affinity rules. Either: `none`, `soft` or `hard`
      //
      // Default: `"soft"`
      withPodAntiAffinity(podAntiAffinity): { global+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
    },
    image: {
      // If defined, an image digest applied to all authentik deployments
      //
      // Default: `""`
      withDigest(digest): { global+: { image+: { digest: digest } } },
      // If defined, an imagePullPolicy applied to all authentik deployments
      //
      // Default: `"IfNotPresent"`
      withPullPolicy(pullPolicy): { global+: { image+: { pullPolicy: pullPolicy } } },
      // If defined, a repository applied to all authentik deployments
      //
      // Default: `"ghcr.io/goauthentik/server"`
      withRepository(repository): { global+: { image+: { repository: repository } } },
      // Overrides the global authentik whose default is the chart appVersion
      //
      // Default: `""`
      withTag(tag): { global+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { global+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { global+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { global+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { global+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { global+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { global+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { global+: { volumes: std.map(f, super.volumes) } },
    security: {
      // Default: `true`
      withAllowInsecureImages(allowInsecureImages): { global+: { security+: { allowInsecureImages: allowInsecureImages } } },
    },
    // Add Prometheus scrape annotations to all metrics services. This can be used as an alternative to the ServiceMonitors.
    //
    // Default: `false`
    withAddPrometheusAnnotations(addPrometheusAnnotations): { global+: { addPrometheusAnnotations: addPrometheusAnnotations } },
    // Common labels for all resources.
    withAdditionalLabels(additionalLabels): { global+: { additionalLabels: additionalLabels } },
    // Common labels for all resources.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { global+: { additionalLabels+: additionalLabels } },
    withAffinity(affinity): { global+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { global+: { affinity+: affinity } },
    // Annotations for all deployed Deployments
    withDeploymentAnnotations(deploymentAnnotations): { global+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations for all deployed Deployments
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { global+: { deploymentAnnotations+: deploymentAnnotations } },
    // Deployment strategy for all deployed Deployments
    withDeploymentStrategy(deploymentStrategy): { global+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy for all deployed Deployments
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { global+: { deploymentStrategy+: deploymentStrategy } },
    // Environment variables to pass to all deployed Deployments. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    withEnv(env): { global+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to all deployed Deployments. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { global+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to all deployed Deployments. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { global+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to all deployed Deployments. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { global+: { env+: if std.isArray(v=env) then env else [env] } },
    // String to fully override `"authentik.fullname"`
    //
    // Default: `""`
    withFullnameOverride(fullnameOverride): { global+: { fullnameOverride: fullnameOverride } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    withHostAliases(hostAliases): { global+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { global+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    // Secrets with credentials to pull images from a private registry
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Provide a name in place of `authentik`
    //
    // Default: `""`
    withNameOverride(nameOverride): { global+: { nameOverride: nameOverride } },
    // A custom namespace to override the default namespace for the deployed resources.
    //
    // Default: `""`
    withNamespaceOverride(namespaceOverride): { global+: { namespaceOverride: namespaceOverride } },
    // Default node selector for all components
    withNodeSelector(nodeSelector): { global+: { nodeSelector: nodeSelector } },
    // Default node selector for all components
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { global+: { nodeSelector+: nodeSelector } },
    // Annotations for all deployed pods
    withPodAnnotations(podAnnotations): { global+: { podAnnotations: podAnnotations } },
    // Annotations for all deployed pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { global+: { podAnnotations+: podAnnotations } },
    // Labels for all deployed pods
    withPodLabels(podLabels): { global+: { podLabels: podLabels } },
    // Labels for all deployed pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { global+: { podLabels+: podLabels } },
    // Default priority class for all components
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
    // Default: `3`
    withRevisionHistoryLimit(revisionHistoryLimit): { global+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Annotations for all deployed secrets
    withSecretAnnotations(secretAnnotations): { global+: { secretAnnotations: secretAnnotations } },
    // Annotations for all deployed secrets
    //
    // **Note:** This function merges passed data with existing values
    withSecretAnnotationsMixin(secretAnnotations): { global+: { secretAnnotations+: secretAnnotations } },
    withSecurity(security): { global+: { security: security } },
    // Toggle and define pod-level security context. (default: `{}` (See [values.yaml]))
    withSecurityContext(securityContext): { global+: { securityContext: securityContext } },
    // Toggle and define pod-level security context. (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { global+: { securityContext+: securityContext } },
    // **Note:** This function merges passed data with existing values
    withSecurityMixin(security): { global+: { security+: security } },
    // Default tolerations for all components
    withTolerations(tolerations): { global+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Default tolerations for all components
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { global+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Default [TopologySpreadConstraints] rules for all components Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
    withTopologySpreadConstraints(topologySpreadConstraints): { global+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Default [TopologySpreadConstraints] rules for all components Ref: https://kubernetes.io/docs/concepts/workloads/pods/pod-topology-spread-constraints/
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { global+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to all deployed Deployments. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    withVolumeMounts(volumeMounts): { global+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to all deployed Deployments. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { global+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to all deployed Deployments. (default: `[]` (See [values.yaml]))
    withVolumes(volumes): { global+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to all deployed Deployments. (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { global+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  // Transforms each element using the function f.
  mapAdditionalObjects(f): { additionalObjects: std.map(f, super.additionalObjects) },
  postgresql: {
    auth: {
      // Default: `"authentik"`
      withDatabase(database): { postgresql+: { auth+: { database: database } } },
      // Default: `"authentik"`
      withUsername(username): { postgresql+: { auth+: { username: username } } },
    },
    backup: {
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { backup+: { resourcesPreset: resourcesPreset } } },
    },
    image: {
      // Default: `"docker.io"`
      withRegistry(registry): { postgresql+: { image+: { registry: registry } } },
      // Default: `"library/postgres"`
      withRepository(repository): { postgresql+: { image+: { repository: repository } } },
      // Default: `"17.11-trixie"`
      withTag(tag): { postgresql+: { image+: { tag: tag } } },
    },
    metrics: {
      image: {
        // Default: `"prometheuscommunity/postgres-exporter"`
        withRepository(repository): { postgresql+: { metrics+: { image+: { repository: repository } } } },
        // Default: `"v0.19.1"`
        withTag(tag): { postgresql+: { metrics+: { image+: { tag: tag } } } },
      },
      withImage(image): { postgresql+: { metrics+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { postgresql+: { metrics+: { image+: image } } },
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { metrics+: { resourcesPreset: resourcesPreset } } },
    },
    passwordUpdateJob: {
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { passwordUpdateJob+: { resourcesPreset: resourcesPreset } } },
    },
    primary: {
      containerSecurityContext: {
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { postgresql+: { primary+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
      },
      // Helpers to construct a single item of `extraEnvVars`.
      extraEnvVars: {
        // Default: `"POSTGRES_DB"`
        withName(name): { name: name },
        // Default: `"{{ (include \"postgresql.v1.database\" .) }}"`
        withValue(value): { value: value },
      },
      // Helpers to construct a single item of `extraVolumeMounts`.
      extraVolumeMounts: {
        // Default: `"/var/run/postgresql"`
        withMountPath(mountPath): { mountPath: mountPath },
        // Default: `"postgresql-socket"`
        withName(name): { name: name },
      },
      // Helpers to construct a single item of `extraVolumes`.
      extraVolumes: {
        withEmptyDir(emptyDir): { emptyDir: emptyDir },
        // **Note:** This function merges passed data with existing values
        withEmptyDirMixin(emptyDir): { emptyDir+: emptyDir },
        // Default: `"postgresql-socket"`
        withName(name): { name: name },
      },
      // Transforms each element using the function f.
      mapArgs(f): { postgresql+: { primary+: { args: std.map(f, super.args) } } },
      // Transforms each element using the function f.
      mapExtraEnvVars(f): { postgresql+: { primary+: { extraEnvVars: std.map(f, super.extraEnvVars) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapExtraEnvVarsByName(name, transformFunc): { postgresql+: { primary+: { extraEnvVars: [if c.name == name then transformFunc(c) else c for c in super.extraEnvVars] } } },
      // Transforms each element using the function f.
      mapExtraVolumeMounts(f): { postgresql+: { primary+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapExtraVolumeMountsByName(name, transformFunc): { postgresql+: { primary+: { extraVolumeMounts: [if c.name == name then transformFunc(c) else c for c in super.extraVolumeMounts] } } },
      // Transforms each element using the function f.
      mapExtraVolumes(f): { postgresql+: { primary+: { extraVolumes: std.map(f, super.extraVolumes) } } },
      // Transforms the element whose `name` matches using transformFunc.
      mapExtraVolumesByName(name, transformFunc): { postgresql+: { primary+: { extraVolumes: [if c.name == name then transformFunc(c) else c for c in super.extraVolumes] } } },
      withArgs(args): { postgresql+: { primary+: { args: if std.isArray(v=args) then args else [args] } } },
      // **Note:** This function appends passed data to existing values
      withArgsMixin(args): { postgresql+: { primary+: { args+: if std.isArray(v=args) then args else [args] } } },
      // Default: `"listen_addresses = '*'\nport = '5432'\nwal_level = 'replica'\nfsync = 'on'\nhot_standby = 'on'\nlog_connections = 'fals...`
      withConfiguration(configuration): { postgresql+: { primary+: { configuration: configuration } } },
      withContainerSecurityContext(containerSecurityContext): { postgresql+: { primary+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { postgresql+: { primary+: { containerSecurityContext+: containerSecurityContext } } },
      // Default: `"max_connections = 500\n"`
      withExtendedConfiguration(extendedConfiguration): { postgresql+: { primary+: { extendedConfiguration: extendedConfiguration } } },
      withExtraEnvVars(extraEnvVars): { postgresql+: { primary+: { extraEnvVars: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      // **Note:** This function appends passed data to existing values
      withExtraEnvVarsMixin(extraEnvVars): { postgresql+: { primary+: { extraEnvVars+: if std.isArray(v=extraEnvVars) then extraEnvVars else [extraEnvVars] } } },
      withExtraVolumeMounts(extraVolumeMounts): { postgresql+: { primary+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumeMountsMixin(extraVolumeMounts): { postgresql+: { primary+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } } },
      withExtraVolumes(extraVolumes): { postgresql+: { primary+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // **Note:** This function appends passed data to existing values
      withExtraVolumesMixin(extraVolumes): { postgresql+: { primary+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } } },
      // Default: `"host     all             all             0.0.0.0/0               scram-sha-256\nhost     all             all           ...`
      withPgHbaConfiguration(pgHbaConfiguration): { postgresql+: { primary+: { pgHbaConfiguration: pgHbaConfiguration } } },
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { primary+: { resourcesPreset: resourcesPreset } } },
    },
    readReplicas: {
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { readReplicas+: { resourcesPreset: resourcesPreset } } },
    },
    volumePermissions: {
      image: {
        // Default: `"debian"`
        withRepository(repository): { postgresql+: { volumePermissions+: { image+: { repository: repository } } } },
        // Default: `"13-slim"`
        withTag(tag): { postgresql+: { volumePermissions+: { image+: { tag: tag } } } },
      },
      withImage(image): { postgresql+: { volumePermissions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { postgresql+: { volumePermissions+: { image+: image } } },
      // Default: `"none"`
      withResourcesPreset(resourcesPreset): { postgresql+: { volumePermissions+: { resourcesPreset: resourcesPreset } } },
    },
    withAuth(auth): { postgresql+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { postgresql+: { auth+: auth } },
    withBackup(backup): { postgresql+: { backup: backup } },
    // **Note:** This function merges passed data with existing values
    withBackupMixin(backup): { postgresql+: { backup+: backup } },
    // enable the Bitnami PostgreSQL chart. Refer to https://github.com/bitnami/charts/blob/main/bitnami/postgresql/ for possible values.
    //
    // Default: `false`
    withEnabled(enabled): { postgresql+: { enabled: enabled } },
    withImage(image): { postgresql+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { postgresql+: { image+: image } },
    withMetrics(metrics): { postgresql+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { postgresql+: { metrics+: metrics } },
    withPasswordUpdateJob(passwordUpdateJob): { postgresql+: { passwordUpdateJob: passwordUpdateJob } },
    // **Note:** This function merges passed data with existing values
    withPasswordUpdateJobMixin(passwordUpdateJob): { postgresql+: { passwordUpdateJob+: passwordUpdateJob } },
    withPrimary(primary): { postgresql+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { postgresql+: { primary+: primary } },
    withReadReplicas(readReplicas): { postgresql+: { readReplicas: readReplicas } },
    // **Note:** This function merges passed data with existing values
    withReadReplicasMixin(readReplicas): { postgresql+: { readReplicas+: readReplicas } },
    withVolumePermissions(volumePermissions): { postgresql+: { volumePermissions: volumePermissions } },
    // **Note:** This function merges passed data with existing values
    withVolumePermissionsMixin(volumePermissions): { postgresql+: { volumePermissions+: volumePermissions } },
  },
  prometheus: {
    rules: {
      // PrometheusRuleGroup additional annotations
      withAdditionalRuleGroupAnnotations(additionalRuleGroupAnnotations): { prometheus+: { rules+: { additionalRuleGroupAnnotations: additionalRuleGroupAnnotations } } },
      // PrometheusRuleGroup additional annotations
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalRuleGroupAnnotationsMixin(additionalRuleGroupAnnotations): { prometheus+: { rules+: { additionalRuleGroupAnnotations+: additionalRuleGroupAnnotations } } },
      // PrometheusRule annotations
      withAnnotations(annotations): { prometheus+: { rules+: { annotations: annotations } } },
      // PrometheusRule annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { prometheus+: { rules+: { annotations+: annotations } } },
      // Default: `false`
      withEnabled(enabled): { prometheus+: { rules+: { enabled: enabled } } },
      // PrometheusRule labels
      withLabels(labels): { prometheus+: { rules+: { labels: labels } } },
      // PrometheusRule labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { prometheus+: { rules+: { labels+: labels } } },
      // PrometheusRule namespace
      //
      // Default: `""`
      withNamespace(namespace): { prometheus+: { rules+: { namespace: namespace } } },
      // PrometheusRule selector
      withSelector(selector): { prometheus+: { rules+: { selector: selector } } },
      // PrometheusRule selector
      //
      // **Note:** This function merges passed data with existing values
      withSelectorMixin(selector): { prometheus+: { rules+: { selector+: selector } } },
    },
    withRules(rules): { prometheus+: { rules: rules } },
    // **Note:** This function merges passed data with existing values
    withRulesMixin(rules): { prometheus+: { rules+: rules } },
  },
  server: {
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { server+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      withBehavior(behavior): { server+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { server+: { autoscaling+: { behavior+: behavior } } },
      // Enable Horizontal Pod Autoscaler ([HPA]) for the authentik server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of replicas for the authentik server [HPA]
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { server+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Configures custom HPA metrics for the authentik server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      withMetrics(metrics): { server+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Configures custom HPA metrics for the authentik server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { server+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Minimum number of replicas for the authentik server [HPA]
      //
      // Default: `1`
      withMinReplicas(minReplicas): { server+: { autoscaling+: { minReplicas: minReplicas } } },
      // Average CPU utilization percentage for the authentik server [HPA]
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { server+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Average memory utilization percentage for the authentik server [HPA]
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { server+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    containerPorts: {
      // http container port
      //
      // Default: `9000`
      withHttp(http): { server+: { containerPorts+: { http: http } } },
      // https container port
      //
      // Default: `9443`
      withHttps(https): { server+: { containerPorts+: { https: https } } },
      // metrics container port
      //
      // Default: `9300`
      withMetrics(metrics): { server+: { containerPorts+: { metrics: metrics } } },
    },
    image: {
      // Digest to use to the authentik server (default: `""` (defaults to global.image.digest))
      //
      // Default: `""`
      withDigest(digest): { server+: { image+: { digest: digest } } },
      // Image pull policy to use to the authentik server (default: `""` (defaults to global.image.pullPolicy))
      //
      // Default: `""`
      withPullPolicy(pullPolicy): { server+: { image+: { pullPolicy: pullPolicy } } },
      // Repository to use to the authentik server (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { server+: { image+: { repository: repository } } },
      // Tag to use to the authentik server (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { server+: { image+: { tag: tag } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraPaths(f): { server+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapHosts(f): { server+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // Transforms each element using the function f.
      mapPaths(f): { server+: { ingress+: { paths: std.map(f, super.paths) } } },
      // Transforms each element using the function f.
      mapTls(f): { server+: { ingress+: { tls: std.map(f, super.tls) } } },
      // additional ingress annotations
      withAnnotations(annotations): { server+: { ingress+: { annotations: annotations } } },
      // additional ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { ingress+: { annotations+: annotations } } },
      // enable an ingress resource for the authentik server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { ingress+: { enabled: enabled } } },
      // additional ingress paths
      withExtraPaths(extraPaths): { server+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // additional ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { server+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // List of ingress hosts
      withHosts(hosts): { server+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // List of ingress hosts
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { server+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // uses `server.service.servicePortHttps` instead of `server.service.servicePortHttp`
      //
      // Default: `false`
      withHttps(https): { server+: { ingress+: { https: https } } },
      // defines which ingress controller will implement the resource
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { server+: { ingress+: { ingressClassName: ingressClassName } } },
      // additional ingress labels
      withLabels(labels): { server+: { ingress+: { labels: labels } } },
      // additional ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { ingress+: { labels+: labels } } },
      // Ingress path type. One of `Exact`, `Prefix` or `ImplementationSpecific`
      //
      // Default: `"Prefix"`
      withPathType(pathType): { server+: { ingress+: { pathType: pathType } } },
      // List of ingress paths
      withPaths(paths): { server+: { ingress+: { paths: if std.isArray(v=paths) then paths else [paths] } } },
      // List of ingress paths
      //
      // **Note:** This function appends passed data to existing values
      withPathsMixin(paths): { server+: { ingress+: { paths+: if std.isArray(v=paths) then paths else [paths] } } },
      // ingress TLS configuration
      withTls(tls): { server+: { ingress+: { tls: if std.isArray(v=tls) then tls else [tls] } } },
      // ingress TLS configuration
      //
      // **Note:** This function appends passed data to existing values
      withTlsMixin(tls): { server+: { ingress+: { tls+: if std.isArray(v=tls) then tls else [tls] } } },
    },
    livenessProbe: {
      httpGet: {
        // Default: `"{{ .Values.authentik.web.path }}-/health/live/"`
        withPath(path): { server+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http"`
        withPort(port): { server+: { livenessProbe+: { httpGet+: { port: port } } } },
      },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { server+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { server+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { server+: { livenessProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { server+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { server+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { server+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { server+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { server+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { server+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { server+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { server+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { server+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { server+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // metrics service annotations
        withAnnotations(annotations): { server+: { metrics+: { service+: { annotations: annotations } } } },
        // metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { metrics+: { service+: { annotations+: annotations } } } },
        // metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { server+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // metrics service labels
        withLabels(labels): { server+: { metrics+: { service+: { labels: labels } } } },
        // metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { server+: { metrics+: { service+: { labels+: labels } } } },
        // metrics service port name
        //
        // Default: `"metrics"`
        withPortName(portName): { server+: { metrics+: { service+: { portName: portName } } } },
        // metrics service port
        //
        // Default: `9300`
        withServicePort(servicePort): { server+: { metrics+: { service+: { servicePort: servicePort } } } },
        // metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { server+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { server+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { server+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { server+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { server+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { server+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus ServiceMonitor labels
        withLabels(labels): { server+: { metrics+: { serviceMonitor+: { labels: labels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { server+: { metrics+: { serviceMonitor+: { labels+: labels } } } },
        // Prometheus [MetricsRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { server+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricsRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { server+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { server+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { server+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { server+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { server+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrape timeout
        //
        // Default: `"3s"`
        withScrapeTimeout(scrapeTimeout): { server+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { server+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { server+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { server+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { server+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { server+: { metrics+: { enabled: enabled } } },
      withService(service): { server+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { server+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { server+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { server+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    pdb: {
      // Annotations to be added to the authentik server pdb
      withAnnotations(annotations): { server+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to the authentik server pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDistrubtionBudget] for the authentik server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { pdb+: { enabled: enabled } } },
      // Labels to be added to the authentik server pdb
      withLabels(labels): { server+: { pdb+: { labels: labels } } },
      // Labels to be added to the authentik server pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%) Has higher precedence over `server.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { server+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { server+: { pdb+: { minAvailable: minAvailable } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"{{ .Values.authentik.web.path }}-/health/ready/"`
        withPath(path): { server+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `"http"`
        withPort(port): { server+: { readinessProbe+: { httpGet+: { port: port } } } },
      },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { server+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { server+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { server+: { readinessProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { server+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    route: {
      main: {
        // Transforms each element using the function f.
        mapAdditionalRules(f): { server+: { route+: { main+: { additionalRules: std.map(f, super.additionalRules) } } } },
        // Transforms each element using the function f.
        mapFilters(f): { server+: { route+: { main+: { filters: std.map(f, super.filters) } } } },
        // Transforms each element using the function f.
        mapHostnames(f): { server+: { route+: { main+: { hostnames: std.map(f, super.hostnames) } } } },
        // Transforms each element using the function f.
        mapMatches(f): { server+: { route+: { main+: { matches: std.map(f, super.matches) } } } },
        // Transforms each element using the function f.
        mapParentRefs(f): { server+: { route+: { main+: { parentRefs: std.map(f, super.parentRefs) } } } },
        // Helpers to construct a single item of `matches`.
        //
        // Route matches
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"{{ .Values.authentik.web.path }}"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        // Additional custom rules that can be added to the route
        withAdditionalRules(additionalRules): { server+: { route+: { main+: { additionalRules: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } } },
        // Additional custom rules that can be added to the route
        //
        // **Note:** This function appends passed data to existing values
        withAdditionalRulesMixin(additionalRules): { server+: { route+: { main+: { additionalRules+: if std.isArray(v=additionalRules) then additionalRules else [additionalRules] } } } },
        // Route annotations
        withAnnotations(annotations): { server+: { route+: { main+: { annotations: annotations } } } },
        // Route annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { route+: { main+: { annotations+: annotations } } } },
        // Set the route apiVersion
        //
        // Default: `"gateway.networking.k8s.io/v1"`
        withApiVersion(apiVersion): { server+: { route+: { main+: { apiVersion: apiVersion } } } },
        // enable an HTTPRoute resource for the authentik server. Be aware that this is an early beta of this feature. We don't guarantee this works and is subject to change.
        //
        // Default: `false`
        withEnabled(enabled): { server+: { route+: { main+: { enabled: enabled } } } },
        // Route filters
        withFilters(filters): { server+: { route+: { main+: { filters: if std.isArray(v=filters) then filters else [filters] } } } },
        // Route filters
        //
        // **Note:** This function appends passed data to existing values
        withFiltersMixin(filters): { server+: { route+: { main+: { filters+: if std.isArray(v=filters) then filters else [filters] } } } },
        // Route hostnames
        withHostnames(hostnames): { server+: { route+: { main+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // Route hostnames
        //
        // **Note:** This function appends passed data to existing values
        withHostnamesMixin(hostnames): { server+: { route+: { main+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } } },
        // uses `server.service.servicePortHttps` instead of `server.service.servicePortHttp`
        //
        // Default: `false`
        withHttps(https): { server+: { route+: { main+: { https: https } } } },
        // Create http route for redirect (https://gateway-api.sigs.k8s.io/guides/http-redirect-rewrite/#http-to-https-redirects). Take care that you only enable this on the http listener of the gateway to avoid an infinite redirect. Matches, filters and additionalRules will be ignored if this is set to true
        //
        // Default: `false`
        withHttpsRedirect(httpsRedirect): { server+: { route+: { main+: { httpsRedirect: httpsRedirect } } } },
        // Set the route kind
        //
        // Default: `"HTTPRoute"`
        withKind(kind): { server+: { route+: { main+: { kind: kind } } } },
        // Route labels
        withLabels(labels): { server+: { route+: { main+: { labels: labels } } } },
        // Route labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { server+: { route+: { main+: { labels+: labels } } } },
        // Route matches
        withMatches(matches): { server+: { route+: { main+: { matches: if std.isArray(v=matches) then matches else [matches] } } } },
        // Route matches
        //
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { server+: { route+: { main+: { matches+: if std.isArray(v=matches) then matches else [matches] } } } },
        // Reference to parent gateways
        withParentRefs(parentRefs): { server+: { route+: { main+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
        // Reference to parent gateways
        //
        // **Note:** This function appends passed data to existing values
        withParentRefsMixin(parentRefs): { server+: { route+: { main+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } } },
      },
      withMain(main): { server+: { route+: { main: main } } },
      // **Note:** This function merges passed data with existing values
      withMainMixin(main): { server+: { route+: { main+: main } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExternalIPs(f): { server+: { service+: { externalIPs: std.map(f, super.externalIPs) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { server+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // authentik server service annotations
      withAnnotations(annotations): { server+: { service+: { annotations: annotations } } },
      // authentik server service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { service+: { annotations+: annotations } } },
      // authentik server service external IPs
      withExternalIPs(externalIPs): { server+: { service+: { externalIPs: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // authentik server service external IPs
      //
      // **Note:** This function appends passed data to existing values
      withExternalIPsMixin(externalIPs): { server+: { service+: { externalIPs+: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // Denotes if this service desires to route external traffic to node-local or cluster-wide endpoints
      //
      // Default: `""`
      withExternalTrafficPolicy(externalTrafficPolicy): { server+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // authentik server service labels
      withLabels(labels): { server+: { service+: { labels: labels } } },
      // authentik server service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { service+: { labels+: labels } } },
      // LoadBalancer will get created with the IP specified in this field
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { server+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Source IP ranges to allow access to service from
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { server+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Source IP ranges to allow access to service from
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { server+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // authentik server service http port for NodePort service type (only if `server.service.type` is set to `NodePort`)
      //
      // Default: `30080`
      withNodePortHttp(nodePortHttp): { server+: { service+: { nodePortHttp: nodePortHttp } } },
      // authentik server service https port for NodePort service type (only if `server.service.type` is set to `NodePort`)
      //
      // Default: `30443`
      withNodePortHttps(nodePortHttps): { server+: { service+: { nodePortHttps: nodePortHttps } } },
      // authentik server service http port
      //
      // Default: `80`
      withServicePortHttp(servicePortHttp): { server+: { service+: { servicePortHttp: servicePortHttp } } },
      // authentik server service http port name
      //
      // Default: `"http"`
      withServicePortHttpName(servicePortHttpName): { server+: { service+: { servicePortHttpName: servicePortHttpName } } },
      // authentik server service https port
      //
      // Default: `443`
      withServicePortHttps(servicePortHttps): { server+: { service+: { servicePortHttps: servicePortHttps } } },
      // authentik server service https port name
      //
      // Default: `"https"`
      withServicePortHttpsName(servicePortHttpsName): { server+: { service+: { servicePortHttpsName: servicePortHttpsName } } },
      // Used to maintain session affinity. Supports `ClientIP` and `None`
      //
      // Default: `""`
      withSessionAffinity(sessionAffinity): { server+: { service+: { sessionAffinity: sessionAffinity } } },
      // Session affinity configuration
      withSessionAffinityConfig(sessionAffinityConfig): { server+: { service+: { sessionAffinityConfig: sessionAffinityConfig } } },
      // Session affinity configuration
      //
      // **Note:** This function merges passed data with existing values
      withSessionAffinityConfigMixin(sessionAffinityConfig): { server+: { service+: { sessionAffinityConfig+: sessionAffinityConfig } } },
      // authentik server service type
      //
      // Default: `"ClusterIP"`
      withType(type): { server+: { service+: { type: type } } },
    },
    startupProbe: {
      httpGet: {
        // Default: `"{{ .Values.authentik.web.path }}-/health/live/"`
        withPath(path): { server+: { startupProbe+: { httpGet+: { path: path } } } },
        // Default: `"http"`
        withPort(port): { server+: { startupProbe+: { httpGet+: { port: port } } } },
      },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `60`
      withFailureThreshold(failureThreshold): { server+: { startupProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { server+: { startupProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { server+: { startupProbe+: { httpGet+: httpGet } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { server+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to the global.affinity preset))
    withAffinity(affinity): { server+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to the global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { server+: { affinity+: affinity } },
    // (bool) automount behavior for service account token in server pods. Only applies if server.serviceAccountName is set.
    withAutomountServiceAccountToken(automountServiceAccountToken): { server+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { server+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { server+: { autoscaling+: autoscaling } },
    withContainerPorts(containerPorts): { server+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { server+: { containerPorts+: containerPorts } },
    // authentik server container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { server+: { containerSecurityContext: containerSecurityContext } },
    // authentik server container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { server+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to the authentik server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { server+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to the authentik server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { server+: { deploymentAnnotations+: deploymentAnnotations } },
    // Deployment strategy to be added to the authentik server Deployment (default: `{}` (defaults to global.deploymentStrategy))
    withDeploymentStrategy(deploymentStrategy): { server+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the authentik server Deployment (default: `{}` (defaults to global.deploymentStrategy))
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { server+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { server+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { server+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for authentik server pods
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { server+: { dnsPolicy: dnsPolicy } },
    // whether to enable server resources
    //
    // Default: `true`
    withEnabled(enabled): { server+: { enabled: enabled } },
    // Environment variables to pass to the authentik server. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    withEnv(env): { server+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to the authentik server. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { server+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the authentik server. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { server+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to the authentik server. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { server+: { env+: if std.isArray(v=env) then env else [env] } },
    // Additional containers to be added to the authentik server pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { server+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the authentik server pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { server+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Host Network for authentik server pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { server+: { hostNetwork: hostNetwork } },
    withImage(image): { server+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { server+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { server+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { server+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withIngress(ingress): { server+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { server+: { ingress+: ingress } },
    // Init containers to add to the authentik server pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { server+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the authentik server pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { server+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Specify postStart and preStop lifecycle hooks for you authentik server container
    withLifecycle(lifecycle): { server+: { lifecycle: lifecycle } },
    // Specify postStart and preStop lifecycle hooks for you authentik server container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { server+: { lifecycle+: lifecycle } },
    withLivenessProbe(livenessProbe): { server+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { server+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { server+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { server+: { metrics+: metrics } },
    // authentik server name
    //
    // Default: `"server"`
    withName(name): { server+: { name: name } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { server+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { server+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { server+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { server+: { pdb+: pdb } },
    // Annotations to be added to the authentik server pods
    withPodAnnotations(podAnnotations): { server+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the authentik server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { server+: { podAnnotations+: podAnnotations } },
    // Labels to be added to the authentik server pods
    withPodLabels(podLabels): { server+: { podLabels: podLabels } },
    // Labels to be added to the authentik server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { server+: { podLabels+: podLabels } },
    // Prority class for the authentik server pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { server+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { server+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { server+: { readinessProbe+: readinessProbe } },
    // The number of server pods to run
    //
    // Default: `1`
    withReplicas(replicas): { server+: { replicas: replicas } },
    // Resource limits and requests for the authentik server
    withResources(resources): { server+: { resources: resources } },
    // Resource limits and requests for the authentik server
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { server+: { resources+: resources } },
    withRoute(route): { server+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { server+: { route+: route } },
    // authentik server pod-level security context (default: `{}` (See [values.yaml]))
    withSecurityContext(securityContext): { server+: { securityContext: securityContext } },
    // authentik server pod-level security context (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { server+: { securityContext+: securityContext } },
    withService(service): { server+: { service: service } },
    // serviceAccount to use for authentik server pods
    withServiceAccountName(serviceAccountName): { server+: { serviceAccountName: serviceAccountName } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { server+: { service+: service } },
    withStartupProbe(startupProbe): { server+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { server+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { server+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { server+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { server+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the authentik server (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { server+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the authentik server (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { server+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the authentik server main container
    withVolumeMounts(volumeMounts): { server+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the authentik server main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { server+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the authentik server pod
    withVolumes(volumes): { server+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the authentik server pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { server+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
  serviceAccount: {
    serviceAccountSecret: {
      // Default: `false`
      withEnabled(enabled): { serviceAccount+: { serviceAccountSecret+: { enabled: enabled } } },
    },
    // additional service account annotations
    withAnnotations(annotations): { serviceAccount+: { annotations: annotations } },
    // additional service account annotations
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { serviceAccount+: { annotations+: annotations } },
    // Create service account. Needed for managed outposts
    //
    // Default: `true`
    withCreate(create): { serviceAccount+: { create: create } },
    // Default: `"authentik"`
    withFullnameOverride(fullnameOverride): { serviceAccount+: { fullnameOverride: fullnameOverride } },
    withServiceAccountSecret(serviceAccountSecret): { serviceAccount+: { serviceAccountSecret: serviceAccountSecret } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountSecretMixin(serviceAccountSecret): { serviceAccount+: { serviceAccountSecret+: serviceAccountSecret } },
  },
  // additional resources to deploy. Those objects are templated.
  withAdditionalObjects(additionalObjects): { additionalObjects: if std.isArray(v=additionalObjects) then additionalObjects else [additionalObjects] },
  // additional resources to deploy. Those objects are templated.
  //
  // **Note:** This function appends passed data to existing values
  withAdditionalObjectsMixin(additionalObjects): { additionalObjects+: if std.isArray(v=additionalObjects) then additionalObjects else [additionalObjects] },
  // Authentik configuration. See the [authentik configuration docs] for details about which values are accepted here. See the note at the top of that page for details about transforming environment variable names into values here. (default: See [values.yaml])
  withAuthentik(authentik): { authentik: authentik },
  // Authentik configuration. See the [authentik configuration docs] for details about which values are accepted here. See the note at the top of that page for details about transforming environment variable names into values here. (default: See [values.yaml])
  //
  // **Note:** This function merges passed data with existing values
  withAuthentikMixin(authentik): { authentik+: authentik },
  withBlueprints(blueprints): { blueprints: blueprints },
  // **Note:** This function merges passed data with existing values
  withBlueprintsMixin(blueprints): { blueprints+: blueprints },
  // String to fully override `"authentik.fullname"`. Prefer using global.fullnameOverride if possible
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGeoip(geoip): { geoip: geoip },
  // **Note:** This function merges passed data with existing values
  withGeoipMixin(geoip): { geoip+: geoip },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Override the Kubernetes version, which is used to evaluate certain manifests
  //
  // Default: `""`
  withKubeVersionOverride(kubeVersionOverride): { kubeVersionOverride: kubeVersionOverride },
  // Provide a name in place of `authentik`. Prefer using global.nameOverride if possible
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  withPostgresql(postgresql): { postgresql: postgresql },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  withPrometheus(prometheus): { prometheus: prometheus },
  // **Note:** This function merges passed data with existing values
  withPrometheusMixin(prometheus): { prometheus+: prometheus },
  withServer(server): { server: server },
  // **Note:** This function merges passed data with existing values
  withServerMixin(server): { server+: server },
  withServiceAccount(serviceAccount): { serviceAccount: serviceAccount },
  // **Note:** This function merges passed data with existing values
  withServiceAccountMixin(serviceAccount): { serviceAccount+: serviceAccount },
  withWorker(worker): { worker: worker },
  // **Note:** This function merges passed data with existing values
  withWorkerMixin(worker): { worker+: worker },
  worker: {
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { worker+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      withBehavior(behavior): { worker+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { worker+: { autoscaling+: { behavior+: behavior } } },
      // Enable Horizontal Pod Autoscaler ([HPA]) for the authentik worker
      //
      // Default: `false`
      withEnabled(enabled): { worker+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of replicas for the authentik worker [HPA]
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { worker+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Configures custom HPA metrics for the authentik worker Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      withMetrics(metrics): { worker+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Configures custom HPA metrics for the authentik worker Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { worker+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Minimum number of replicas for the authentik worker [HPA]
      //
      // Default: `1`
      withMinReplicas(minReplicas): { worker+: { autoscaling+: { minReplicas: minReplicas } } },
      // Average CPU utilization percentage for the authentik worker [HPA]
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { worker+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Average memory utilization percentage for the authentik worker [HPA]
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { worker+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    containerPorts: {
      // http container port
      //
      // Default: `9000`
      withHttp(http): { worker+: { containerPorts+: { http: http } } },
      // metrics container port
      //
      // Default: `9300`
      withMetrics(metrics): { worker+: { containerPorts+: { metrics: metrics } } },
    },
    image: {
      // Digest to use to the authentik worker (default: `""` (defaults to global.image.digest))
      //
      // Default: `""`
      withDigest(digest): { worker+: { image+: { digest: digest } } },
      // Image pull policy to use to the authentik worker (default: `""` (defaults to global.image.pullPolicy))
      //
      // Default: `""`
      withPullPolicy(pullPolicy): { worker+: { image+: { pullPolicy: pullPolicy } } },
      // Repository to use to the authentik worker (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { worker+: { image+: { repository: repository } } },
      // Tag to use to the authentik worker (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { worker+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { worker+: { livenessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { worker+: { livenessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { worker+: { livenessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { worker+: { livenessProbe+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { worker+: { livenessProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { worker+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { worker+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { worker+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { worker+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { worker+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { worker+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { worker+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { worker+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { worker+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { worker+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { worker+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { worker+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // metrics service annotations
        withAnnotations(annotations): { worker+: { metrics+: { service+: { annotations: annotations } } } },
        // metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { worker+: { metrics+: { service+: { annotations+: annotations } } } },
        // metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { worker+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // metrics service labels
        withLabels(labels): { worker+: { metrics+: { service+: { labels: labels } } } },
        // metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { worker+: { metrics+: { service+: { labels+: labels } } } },
        // metrics service port name
        //
        // Default: `"metrics"`
        withPortName(portName): { worker+: { metrics+: { service+: { portName: portName } } } },
        // metrics service port
        //
        // Default: `9300`
        withServicePort(servicePort): { worker+: { metrics+: { service+: { servicePort: servicePort } } } },
        // metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { worker+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { worker+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { worker+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { worker+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { worker+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { worker+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { worker+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus ServiceMonitor labels
        withLabels(labels): { worker+: { metrics+: { serviceMonitor+: { labels: labels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { worker+: { metrics+: { serviceMonitor+: { labels+: labels } } } },
        // Prometheus [MetricsRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { worker+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricsRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { worker+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { worker+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { worker+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { worker+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { worker+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrape timeout
        //
        // Default: `"3s"`
        withScrapeTimeout(scrapeTimeout): { worker+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { worker+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { worker+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { worker+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { worker+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { worker+: { metrics+: { enabled: enabled } } },
      withService(service): { worker+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { worker+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { worker+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { worker+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    pdb: {
      // Annotations to be added to the authentik worker pdb
      withAnnotations(annotations): { worker+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to the authentik worker pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { worker+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDistrubtionBudget] for the authentik worker
      //
      // Default: `false`
      withEnabled(enabled): { worker+: { pdb+: { enabled: enabled } } },
      // Labels to be added to the authentik worker pdb
      withLabels(labels): { worker+: { pdb+: { labels: labels } } },
      // Labels to be added to the authentik worker pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { worker+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%) Has higher precedence over `worker.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { worker+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { worker+: { pdb+: { minAvailable: minAvailable } } },
    },
    readinessProbe: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { worker+: { readinessProbe+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { worker+: { readinessProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { worker+: { readinessProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { worker+: { readinessProbe+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { worker+: { readinessProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { worker+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { worker+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { worker+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    startupProbe: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { worker+: { startupProbe+: { exec+: { command: std.map(f, super.command) } } } },
        withCommand(command): { worker+: { startupProbe+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { worker+: { startupProbe+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { worker+: { startupProbe+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { worker+: { startupProbe+: { exec+: exec } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `60`
      withFailureThreshold(failureThreshold): { worker+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { worker+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { worker+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { worker+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `3`
      withTimeoutSeconds(timeoutSeconds): { worker+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to the global.affinity preset))
    withAffinity(affinity): { worker+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to the global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { worker+: { affinity+: affinity } },
    // (bool) automount behavior for service account token in worker pods. Only applies if worker.serviceAccountName is set.
    withAutomountServiceAccountToken(automountServiceAccountToken): { worker+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { worker+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { worker+: { autoscaling+: autoscaling } },
    withContainerPorts(containerPorts): { worker+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { worker+: { containerPorts+: containerPorts } },
    // authentik worker container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { worker+: { containerSecurityContext: containerSecurityContext } },
    // authentik worker container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { worker+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to the authentik worker Deployment
    withDeploymentAnnotations(deploymentAnnotations): { worker+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to the authentik worker Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { worker+: { deploymentAnnotations+: deploymentAnnotations } },
    // Deployment strategy to be added to the authentik worker Deployment (default: `{}` (defaults to global.deploymentStrategy))
    withDeploymentStrategy(deploymentStrategy): { worker+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the authentik worker Deployment (default: `{}` (defaults to global.deploymentStrategy))
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { worker+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { worker+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { worker+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for authentik worker pods
    //
    // Default: `""`
    withDnsPolicy(dnsPolicy): { worker+: { dnsPolicy: dnsPolicy } },
    // whether to enable worker resources
    //
    // Default: `true`
    withEnabled(enabled): { worker+: { enabled: enabled } },
    // Environment variables to pass to the authentik worker. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    withEnv(env): { worker+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to the authentik worker. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { worker+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the authentik worker. Does not apply to GeoIP (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { worker+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to the authentik worker. Does not apply to GeoIP See configuration options at https://goauthentik.io/docs/installation/configuration/ (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { worker+: { env+: if std.isArray(v=env) then env else [env] } },
    // Additional containers to be added to the authentik worker pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { worker+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the authentik worker pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { worker+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Host Network for authentik worker pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { worker+: { hostNetwork: hostNetwork } },
    withImage(image): { worker+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { worker+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { worker+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { worker+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the authentik worker pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { worker+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the authentik worker pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { worker+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Specify postStart and preStop lifecycle hooks for you authentik worker container
    withLifecycle(lifecycle): { worker+: { lifecycle: lifecycle } },
    // Specify postStart and preStop lifecycle hooks for you authentik worker container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { worker+: { lifecycle+: lifecycle } },
    withLivenessProbe(livenessProbe): { worker+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { worker+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { worker+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { worker+: { metrics+: metrics } },
    // authentik worker name
    //
    // Default: `"worker"`
    withName(name): { worker+: { name: name } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { worker+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { worker+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { worker+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { worker+: { pdb+: pdb } },
    // Annotations to be added to the authentik worker pods
    withPodAnnotations(podAnnotations): { worker+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the authentik worker pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { worker+: { podAnnotations+: podAnnotations } },
    // Labels to be added to the authentik worker pods
    withPodLabels(podLabels): { worker+: { podLabels: podLabels } },
    // Labels to be added to the authentik worker pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { worker+: { podLabels+: podLabels } },
    // Prority class for the authentik worker pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { worker+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { worker+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { worker+: { readinessProbe+: readinessProbe } },
    // The number of worker pods to run
    //
    // Default: `1`
    withReplicas(replicas): { worker+: { replicas: replicas } },
    // Resource limits and requests for the authentik worker
    withResources(resources): { worker+: { resources: resources } },
    // Resource limits and requests for the authentik worker
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { worker+: { resources+: resources } },
    // authentik worker pod-level security context (default: `{}` (See [values.yaml]))
    withSecurityContext(securityContext): { worker+: { securityContext: securityContext } },
    // authentik worker pod-level security context (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { worker+: { securityContext+: securityContext } },
    // serviceAccount to use for authentik worker pods. If set, overrides the value used when serviceAccount.create is true
    withServiceAccountName(serviceAccountName): { worker+: { serviceAccountName: serviceAccountName } },
    withStartupProbe(startupProbe): { worker+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { worker+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { worker+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { worker+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { worker+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the authentik worker (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { worker+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the authentik worker (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { worker+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the authentik worker main container
    withVolumeMounts(volumeMounts): { worker+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the authentik worker main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { worker+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the authentik worker pod
    withVolumes(volumes): { worker+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the authentik worker pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { worker+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
  },
}
