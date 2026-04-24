@CustomDialog
@Component
export struct  LongConnectionDialog {
  @Link inputValue: string;
  @Link textValue: string;
  controller?: CustomDialogController;

  cancel: () => void = () => {
  }
  confirm: () => void = () => {
  }

  build() {
    Column() {
      Column() {
        Text('WebSocket 子路径与端口')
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

      Row() {
        Checkbox({ name: 'checkbox1', group: 'checkboxGroup' })
          .select(false)
          .selectedColor(Color.Blue)
          .shape(CheckBoxShape.CIRCLE)
          .onChange((value: boolean) => {
            console.info('Checkbox1 change is' + value);
          })

        Text('使用数据服务器地址')
          .fontSize(17)
          .fontColor(Color.White)

        Checkbox({ name: 'checkbox2', group: 'checkboxGroup' })
          .select(false)
          .selectedColor(Color.Blue)
          .shape(CheckBoxShape.CIRCLE)
          .onChange((value: boolean) => {
            console.info('Checkbox1 change is' + value);
          })
          .margin({left : 12})

        Text('自定义')
          .fontSize(17)
          .fontColor(Color.White)
      }
      .margin({top : 32})
      .width('88%')

      Row() {
        Text('webSocket 服务器')
          .fontSize(16)
          .fontColor(Color.White)
          .textAlign(TextAlign.End)  // 水平右对齐
          .width('28%')
          .margin({top : 36})
          .textAlign(TextAlign.Center)  // 可选：让文字在 Text 组件内垂直居中
        TextInput({ placeholder: this.textValue })
          .height(60)
          .width('56%')
          .border({
            // 边框
            radius:5,
            width: 1,
            color: $r('app.color.start_window_background'),
          })
          .fontColor(Color.White)
          .margin({ top: 48 ,left : 16})
          .onChange((value: string) => {
            this.inputValue = value;
          })
      }


      Row() {
        Text('子路径(非必填)')
          .fontSize(17)
          .fontColor(Color.White)
          .width('28%')
          .textAlign(TextAlign.End)  // 水平右对齐
          .margin({top : 36})
        // .alignSelf(ItemAlign.Center)  // 垂直居中对齐
        TextInput({ placeholder: this.textValue })
          .height(60)
          .width('56%')
          .border({
            // 边框
            width: 1,
            radius:5,
            color: $r('app.color.start_window_background'),
          })
          .fontColor(Color.White)
          .margin({ top: 48 ,left : 16})
          .onChange((value: string) => {
            this.inputValue = value;
          })
      }

      Row() {
        Text('端口')
          .fontSize(17)
          .fontColor(Color.White)
          .width('28%')
          .textAlign(TextAlign.End)  // 水平右对齐
          .margin({top : 36})
        // .alignSelf(ItemAlign.Center)  // 垂直居中对齐
        TextInput({ placeholder: this.textValue })
          .height(60)
          .width('56%')
          .border({
            // 边框
            width: 1,
            radius:5,
            color: $r('app.color.start_window_background'),
          })
          .fontColor(Color.White)
          .margin({ top: 48 ,left : 16})
          .onChange((value: string) => {
            this.inputValue = value;
          })
      }

      // justifyContent 弹性布局主轴对齐方式
      Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
        Button('取消')
          .onClick(() => {
            if (this.controller != undefined) {
              this.controller.close();
              this.cancel();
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
              this.inputValue = this.textValue;
              this.controller.close();
              this.confirm();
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
    .width('90%')
    .border({
      radius: 10
    })
  }
}
