@Component
export  struct  CenterTitleToolbar {

  @Prop title: string = '识别设置';

  build() {
    Text(this.title) {

    }
    .width('100%')
    .height(80)
    .fontSize(24)
    .fontColor($r('app.color.bg_item_light_setting_home'))
    .backgroundColor($r('app.color.color_on_surface'))
    .fontWeight(FontWeight.Bold)
    .textAlign(TextAlign.Center)
  }

}