

@CustomDialog
@Component
export struct CustomDatePickerDialog {
  @Link title: string;
  controller?: CustomDialogController;

  private selectedDate: Date = new Date('2021-08-08')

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

        DatePicker({
          start: new Date('1970-1-1'),
          end: new Date('2100-1-1'),
          selected: this.selectedDate
        })
          .width('75%')
          .lunar(false)
          .disappearTextStyle({ color: Color.White, font: { size: '16fp', weight: FontWeight.Bold } })
          .textStyle({ color: Color.White, font: { size: '18fp', weight: FontWeight.Normal } })
          .selectedTextStyle({ color: Color.White, font: { size: '26fp', weight: FontWeight.Regular, family: "HarmonyOS Sans", style: FontStyle.Normal } })
          .onDateChange((value: Date) => {
            this.selectedDate = value;
            console.info('select current date is: ' + value.toString());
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