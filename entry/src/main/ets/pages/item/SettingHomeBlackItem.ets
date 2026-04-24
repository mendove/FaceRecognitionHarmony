@Component
export  struct  SettingHomeBlackItem {

  @Prop label: string = '';
  @Prop icon: Resource = $r('app.media.ic_device_setting');

  build() {
    Stack() {
      // 1. 背景图片层
      Image($r('app.media.bg_setting_box'))  // 使用资源图片
        .width('100%')
        .height('100%')
        .objectFit(ImageFit.Cover)  // 图片填充方式
        .borderRadius(8)  // 如果需要圆角

      // 2. 内容层
      Column() {
        Image(this.icon)
          .width(60)
          .height(60)
          .margin({ top: 24 })

        Text(this.label)
          .fontSize(28)
          .fontColor(Color.White)
          .margin({ top: 16 })
      }
      .width(164)
      .height(164)
      // 子组件水平居中
      .alignItems(HorizontalAlign.Center)
    }
    .width(164)
    .height(164)
  }
}