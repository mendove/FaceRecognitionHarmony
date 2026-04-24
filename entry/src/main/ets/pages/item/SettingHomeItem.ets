@Component
export  struct  SettingHomeItem {

  @Prop icon: Resource = $r('app.media.ic_light_setting_home_common');
  @Prop label: string = '识别设置';
  @Prop bgColor: ResourceColor = $r('app.color.bg_item_light_setting_home');
  @Prop textColor: ResourceColor = $r('app.color.color_on_surface');

  build() {
    Row() {
      // 图标
      Image(this.icon)
        .width(96)
        .height(96)
        .margin({ left: 81 })

      // 占位空间（相当于Android的Space）
      Blank()
        .layoutWeight(1)

      // 文本
      Text(this.label)
        .fontSize(36)
        .fontColor(this.textColor)
        .margin({ right: 81 })
        .lineHeight(56)
    }
    .width('100%')
    .height(136)
    .backgroundColor(this.bgColor)
    .justifyContent(FlexAlign.Center)
    .alignItems(VerticalAlign.Center)
    .margin({ left: 60, right: 60 })
    // .borderRadius($r('app.float.corner_radius_medium')) // 如果背景是可绘制形状，可能需要圆角
  }
}