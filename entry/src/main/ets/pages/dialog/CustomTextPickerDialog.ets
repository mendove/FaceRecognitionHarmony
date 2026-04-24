import { LengthMetrics } from "@kit.ArkUI";

@CustomDialog
@Component
export struct CustomTextPickerDialog {
  @Link title: string;
  controller?: CustomDialogController;

  private select: number = 1;
  private apfruits: string[] = ['任何人', '已注册用户', '在线验证'];

  private singleColumnWidths: LengthMetrics[] = [
    LengthMetrics.percent(50)
  ];

  build() {
    Column() {
      Column() {
        Text(this.title)
          .height('100%')
          .fontSize(20)
          .fontWeight(FontWeight.Bold)
          .textAlign(TextAlign.Center)
          .fontColor($r('app.color.bg_item_light_setting_home'))
      }
      .width('100%')
      .height(52)
      .backgroundImage($r('app.media.bg_edit_text_dialog_title'))
      .backgroundImageSize(ImageSize.Cover)
      .backgroundImagePosition(Alignment.Center)

      TextPicker({ range: this.apfruits, selected: this.select, columnWidths: this.singleColumnWidths })
        .width('80%')
        .canLoop(false)  // 是否循环
        .onChange((value: string | string[], index: number | number[]) => {
          console.info('Picker item changed, value: ' + value + ', index: ' + index);
        })
        .onScrollStop((value: string | string[], index: number | number[]) => {
          console.info('Picker scroll stopped, value: ' + value + ', index: ' + index);
        })
        .margin(10)
        .textStyle({ color: Color.White, font: { size: 18} })
        .selectedTextStyle({ color: Color.White, font: { size: 24, weight: FontWeight.Bolder } })
        .divider({
          strokeWidth: 1,
          color: Color.Blue
        } as DividerOptions)
      // .onEnterSelectedArea((value: string | string[], index: number | number[]) => {
      //   console.info('Picker item enter selected area, value: ' + value + ', index: ' + index);
      // })

      // justifyContent 弹性布局主轴对齐方式
      Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
        Button('取消')
          .onClick(() => {
            if (this.controller != undefined) {
              this.controller.close();
            }
          })
          .width(108)
          .height(44)
          .backgroundColor($r('app.color.bg_edit_text_dialog'))
          .fontColor(Color.White)
          .border({
            // 边框
            width: 1,
            color: $r('app.color.btn_padding_line'),
            radius: 22
          })
        Button('确认')
          .onClick(() => {
            if (this.controller != undefined) {
              this.controller.close();
            }
          })
          .width(108)
          .height(44)
          .backgroundColor(Color.Blue)
          .fontColor(Color.White)
          .border({
            // 边框
            width: 1,
            color: $r('app.color.btn_padding_line'),
            radius: 22
          })
      }
      .margin({ bottom: 24 ,top : 36})
    }
    .backgroundColor($r('app.color.bg_edit_text_dialog'))
    .border({
      // 边框
      width: 1,
      color: $r('app.color.stroke_edit_text_dialog'),
      radius: 16
    })
    .width('92%')
    .margin({bottom : 8})
  }
}