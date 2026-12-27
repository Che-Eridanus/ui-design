# 选择设计体系

先采用项目已有的视觉语言。没有明确依据时，按主要使用任务选择下列一项。只查目标场景需要的官方资料，保留项目自身的变量、单位和组件。这里的产品搭配属于建议。

## 桌面与工业工具

**[Microsoft Fluent 2](https://fluent2.microsoft.design/layout)** 适合 Windows 工具。按控件组、工具栏、工作区逐级增加间距，固定必要操作区，让内容区伸缩。其间距以 4 为基础，也保留 2、6、10 等光学对齐档位。不要把逻辑单位机械换成物理像素。

**[IBM Carbon](https://carbondesignsystem.com/building-blocks/foundations/spacing/overview)** 适合测试工装、协议分析和密集数据。小档用于行内关系，大档分隔任务区。日志和报文优先保证时间、方向、级别、数值与单位可扫读，等宽字符用于需要逐列比对的内容。保留足够工作行数和操作空间。

例如，Windows 桌面工具可沿用 Fluent 的布局，借鉴 Carbon 处理日志密度。以数据比对为主的分析工具可反过来选。固定触摸屏按真实分辨率、字库及可点区域取舍。

## 移动与面向用户的界面

**[Material Design 3](https://m3.material.io/foundations/layout/canonical-examples/overview)** 适合 Android 与多窗口。依据可用窗口空间选择布局。检查分屏、旋转、输入法遮挡及大字体。[列表与详情](https://developer.android.com/develop/ui/views/layout/canonical-layouts) 可在宽窗并排，窄窗下沿用产品既定导航，保留当前选中项和上下文。

**[Apple HIG](https://developer.apple.com/design/human-interface-guidelines/layout)** 适合 Apple 平台，也可参考其信息层级来设计产品展示页。重要内容顺应阅读方向，同级元素对齐，尊重安全区。为动态字号和长译文预留重排空间，避免照搬平台专属控件。

## 后台与多页面协作

**[Ant Design](https://ant.design/docs/spec/layout/)** 适合表单、管理后台与看板。先确定导航、筛选区和数据区的伸缩关系。已有栅格时沿用，采用 24 栏时统一列间距和起止列。密集表格可借鉴 Carbon 的留白规则。

**[Atlassian Design](https://atlassian.design/foundations/spacing/)** 适合多页面协作产品。为图标与文字、单元格、工具栏和区块定义可复用的间距角色。组内紧、组间松，同类页面复用同一组合。
