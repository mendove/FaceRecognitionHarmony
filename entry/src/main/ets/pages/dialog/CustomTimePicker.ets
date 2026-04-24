@CustomDialog
@Component
export struct CustomTimePicker {
  @Link title: string;
  controller?: CustomDialogController;
  private selectedTime: Date = new Date('2022-07-22T08:00:00');

  build() {
    Column() {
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

        TimePicker({
          selected: this.selectedTime
        })
          .width('60%')
          .disappearTextStyle({ color: Color.White, font: { size: 24, weight: FontWeight.Lighter } })
          .textStyle({ color: Color.White, font: { size: 26, weight: FontWeight.Normal } })
          .selectedTextStyle({ color: Color.White, font: { size: 30, weight: FontWeight.Bolder } })
          .onChange((value: TimePickerResult) => {
            if (value.hour >= 0) {
              this.selectedTime.setHours(value.hour, value.minute);
              console.info('select current date is: ' + JSON.stringify(value));
            }
          })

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
      })
    }
  }
}