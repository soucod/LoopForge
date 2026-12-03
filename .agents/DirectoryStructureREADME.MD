# go overlay 要拷的文件

- `.ide/Dockerfile`、`.cnb/settings.yml`：云开发
- `.cnb.yml`、`.cnb/build.sh`、`.cnb/publish.sh`：构建与发布
- 如需 GitHub 提交后同步到 CNB：再拷 `cnb-overlay/_shared/notify-cnb-pull.yml`、`sync-to-cnb.yml` 到 `.github/workflows/`，并合并 pull 片段
- 先替换 `<GITHUB_OWNER>`、`<REPO_NAME>`、`<CNB_REPO_SLUG>` 等占位符
