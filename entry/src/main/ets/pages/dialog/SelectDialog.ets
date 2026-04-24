// xxx.ets
@CustomDialog
@Component
export struct CustomSelectDialog {
  // 1. 必须声明 controller 属性
  controller: CustomDialogController;
  // 2. 自定义参数
  title?: string;
  items?: string[];

  onSelect: (item: string) => void = () => {

  };

  // 3. 构造函数（可选）
  constructor(title?: string, items?: string[], callback: (item: string) => void = () => {
  }) {
    super();
    this.title = title;
    this.items = items;
    this.onSelect = callback;
  }

  build() {
    Column() {
      // 标题
      Text(this.title)
        .fontSize(20)
        .fontColor(Color.Black)
        .textAlign(TextAlign.Center)
        .width('100%')
        .padding(20)

      // 菜单项
      ForEach(this.items, (item: string) => {
        Text(item)
          .fontSize(16)
          .fontColor(Color.Blue)
          .textAlign(TextAlign.Center)
          .width('100%')
          .padding(15)
          .backgroundColor(Color.White)
          .onClick(() => {
            this.onSelect(item);
            this.controller.close(); // 使用 controller 关闭弹窗
          })
      })

      // 分隔线
      Divider().color('#EEEEEE')

      // 取消按钮
      Text('取消')
        .fontSize(16)
        .fontColor(Color.Gray)
        .textAlign(TextAlign.Center)
        .width('100%')
        .padding(15)
        .onClick(() => {
          this.controller.close(); // 使用 controller 关闭弹窗
        })
    }
    .width('100%')
    .height(300)
    .borderRadius(20)
    .clip(true)
  }
}
