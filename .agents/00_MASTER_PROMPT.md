# cnb-overlay/go

Go 语言 CNB 适配 overlay：检测/编译后把二进制或归档发到 CNB 附件（官方暂无 Go module 制品库）。

你在给**已有仓库**适配 CNB，只拷本目录（及需要的 `cnb-overlay/_shared` 同步文件）到目标仓根目录，不要覆盖业务源码，不要把本包扩成 AVWQ 产品五端骨架。

云开发：`.ide/Dockerfile`（基础镜像 CentOS Stream 10）+ `.cnb/settings.yml`（16 核）。发布与同步约定见本目录 `README.md` 和 `cnb-overlay/README.md`。
