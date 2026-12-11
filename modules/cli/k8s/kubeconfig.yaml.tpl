apiVersion: v1
clusters:
- cluster:
    certificate-authority-data: "op://Personal/home Cluster/keys/certificate authority data"
    server: https://home-sv01:6443
  name: default
contexts:
- context:
    cluster: default
    user: default
  name: default
current-context: default
kind: Config
users:
- name: default
  user:
    client-certificate-data: "op://Personal/home Cluster/keys/client certificate data"
    client-key-data: "op://Personal/home Cluster/keys/client key data"
