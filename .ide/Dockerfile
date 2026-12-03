# CNB cloud IDE for a language overlay. Copy to repo root as .ide/Dockerfile.
FROM docker.cnb.cool/avwq/cnb.cool/cnb-avwq-default-dev-env-centos-stream:stream10
RUN curl -fsSL https://code-server.dev/install.sh | sh \
  && code-server --install-extension cnbcool.cnb-welcome \
  && code-server --install-extension redhat.vscode-yaml \
  && code-server --install-extension waderyan.gitblame \
  && code-server --install-extension mhutchie.git-graph \
  && code-server --install-extension donjayamanne.githistory \
  && code-server --install-extension tencent-cloud.coding-copilot \
  && echo done
RUN dnf update -y && dnf install -y git wget unzip openssh-server epel-release curl vim procps && dnf install -y atop btop htop iftop iotop cockpit
ENV GOTOOLCHAIN=local
ENV GOPATH=/opt/go
ENV PATH=/usr/local/go/bin:${GOPATH}/bin:${PATH}
RUN curl -fsSL https://go.dev/dl/go1.23.10.linux-amd64.tar.gz -o /tmp/go.tgz \
  && rm -rf /usr/local/go && tar -C /usr/local -xzf /tmp/go.tgz && rm /tmp/go.tgz
RUN ln -sf /usr/share/zoneinfo/Asia/Shanghai /etc/localtime && echo "Asia/Shanghai" > /etc/timezone
ENV LANG C.UTF-8
ENV LANGUAGE C.UTF-8
