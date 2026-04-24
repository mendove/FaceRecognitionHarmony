@Component
export struct SettingLabelWithValueItem {

  @Prop label: string = ''
  @Prop value: string = ''

  build() {
    Row() {
      Text(this.label) {

      }
      .alignSelf(ItemAlign.Auto)
      .fontSize(16)
      .margin({ left: 10 })
      .fontColor(Color.White)

      // 关键：使用 Blank 占位，将 value 推到最右侧
      Blank()
        .layoutWeight(1) // 占据剩余空间

      Text(this.value) {

      }
      .alignSelf(ItemAlign.Auto)
      .fontSize(16)
      .fontColor(Color.White)

      Image($r('app.media.ic_arrow_right'))
      .height(24)
      .width(24)
      .margin({right : 12})
    }
    .width('93%')
    .height(56)
    .borderRadius(8)
    .border({  // 边框
      width: 1,
      color: $r('app.color.color_home_bg'),
      radius: 12
    })
    .margin({left : '3.5%', right : '3.5%'})
    .backgroundColor(Color.Black)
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
      SettingLabelWithValueItem()
    }
    .width('100%')
    .height('100%')
    .justifyContent(FlexAlign.Center)
    .alignItems(HorizontalAlign.Center)
    .backgroundColor('#F5F5F5')
  }
}