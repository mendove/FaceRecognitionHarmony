@Component
export struct SettingLabelWithSwitchItem {
  @Prop label: string = ''
  @Prop open: boolean = false

  build() {
    Row() {
      Text(this.label)
        .alignSelf(ItemAlign.Auto)
        .fontSize(16)
        .margin({ left: 10 })
        .fontColor(Color.White)

      // 关键：使用 Blank 占位，将 value 推到最右侧
      Blank()
        .layoutWeight(1) // 占据剩余空间

      Toggle({ type: ToggleType.Switch, isOn: this.open })
        .selectedColor('#007DFF')
        .switchPointColor('#FFFFFF')
        .onChange((isOn: boolean) => {
          console.info('Component status:' + isOn);
        })
        .margin({ right: 16 })
    }
    .width('93%')
    .height(56)
    .borderRadius(8)
    .border({
      // 边框
      width: 1,
      color: $r('app.color.color_home_bg'),
      radius: 12
    })
    .margin({ left: '3.5%', right: '3.5%' })
    .linearGradient({
      direction: GradientDirection.Top, // 左到右渐变
      colors: [
        [$r('app.color.setting_label_with_value_start'), 0.0],
        [$r('app.color.setting_label_with_value_end'), 1.0]
      ]
    })
  }
}

// =============== 添加以下预览代码 ===============
// 1. 创建预览组件（注意：一个文件中只能有一个 @Entry）
// 使用 @Preview 装饰器来预览组件
@Preview
@Component
struct SettingLabelWithValueItemPreview {
  build() {
    Column() {
      SettingLabelWithSwitchItem()
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#F5F5F5')
  }
}