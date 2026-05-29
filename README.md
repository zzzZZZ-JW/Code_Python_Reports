# Python 实验报告与资料

这个仓库用于整理和保存 Python 相关课程的实验报告、课程资料和教学示例文件。

## 目录说明

| 目录 | 说明 |
| --- | --- |
| `Python程序设计` | Python 程序设计课程实验报告 |
| `Python程序设计实践` | Python 程序设计实践课程实验报告 |
| `资料` | 课程资料、规范文档和教学示例 |

## 备注

仓库中包含课程报告文档、PDF 资料和示例代码。系统缓存文件和本地工具配置不会提交。

## 一键同步

在本机更新 OneDrive 中的实验报告后，可以运行：

```bash
./sync_reports.sh
```

脚本会从 `/Users/zhangjiawei/Library/CloudStorage/OneDrive-个人/资料/Python` 同步内容，自动提交并推送到 GitHub。如果没有变化，则不会创建新提交。

也可以自定义提交信息：

```bash
./sync_reports.sh "Update experiment reports"
```
