# mengfox-xboard-one-click

Xboard 国内网络环境部署优化脚本。

## 已修复

- SQLite 路径错误：`DB_DATABASE=.docker/.data/database.sqlite`
- 缺少 `v2_plugins` 表自动修复
- GHCR 使用南京大学镜像：`ghcr.nju.edu.cn`
- GitHub 使用 `v4.gh-proxy.org`
- Docker Hub 使用 DaoCloud 镜像
- 优先识别服务器内网 IP

## 修复数据库

```bash
chmod +x repair-xboard-sqlite.sh
./repair-xboard-sqlite.sh
```
