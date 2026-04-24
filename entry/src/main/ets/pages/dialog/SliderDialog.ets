@CustomDialog
@Component
export struct SliderDialog {
  controller?: CustomDialogController;
  @Link outSetValueOne: number;

  build() {
    Column() {

      Text('自定义 - 建议值 : 65')
        .width('90%')
        .fontSize(20)
        .fontColor(Color.Black)
        .fontWeight(FontWeight.Bold)
        .textAlign(TextAlign.Start)
        .margin({ top: 12 })

      Row() {
        Slider({
          value: this.outSetValueOne,
          min: 0,
          max: 100,
          style: SliderStyle.InSet
        })
          .onChange((value: number, mode: SliderChangeMode) => {
            this.outSetValueOne = value;
            console.info('value:' + value + 'mode:' + mode.toString());
          })
        // toFixed(0)将滑动条返回值处理为整数精度
        // Text(this.outSetValueOne.toFixed(0)).fontSize(12)
      }
      .width('95%')
      .margin({ top: 16 })

      Flex({ justifyContent: FlexAlign.SpaceBetween }) {
        Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
          Button('-')
            .width(40)
            .height(40)
            .backgroundColor(Color.Blue)
            .fontColor(Color.White)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(0)
            .border({
              radius: 20
            })
            .onClick(() => {
              if (this.outSetValueOne > 0) {
                this.outSetValueOne -= 1
              }
            })

          Text(this.outSetValueOne.toFixed(0))
            .fontSize(28)
            .margin({ top: 4 })
            .fontColor(Color.Black)
            .fontWeight(FontWeight.Bold)

          Button('+')
            .width(40)
            .height(40)
            .backgroundColor(Color.Blue)
            .fontColor(Color.White)
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .padding(0)
            .border({
              radius: 20
            })
            .onClick(() => {
              if (this.outSetValueOne < 100) {
                this.outSetValueOne += 1
              }
            })
        }
        .width('40%')

        Flex({ justifyContent: FlexAlign.SpaceEvenly }) {
          Text('取消')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.Blue)

          Text('确定')
            .fontSize(24)
            .fontWeight(FontWeight.Bold)
            .fontColor(Color.Blue)

        }
        .margin({top : 6})
        .width('36%')
      }
      .width('96%')
      .margin({ top: 16, bottom: 20 })

    }
    .backgroundColor(Color.White)
    .width('90%')
    .border({
      radius: 10
    })
  }
}