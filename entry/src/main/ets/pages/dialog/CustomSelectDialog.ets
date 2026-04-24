// BottomSelectDialog.ets
@CustomDialog
@CustomDialog
export struct BottomSelectDialogNew {
  controller: CustomDialogController;

  build() {
    Column() {
      Text('Hello Dialog')
        .fontSize(30)
        .padding(50)
    }
    .backgroundColor(Color.White)
    .borderRadius(20)
  }
}
// export struct BottomSelectDialogNew {
//   @Link title: string;
//   @Link items: string[];
//   @Link selectedIndex: number | 0;
//
//   controller?: CustomDialogController;
//   onConfirm: (selectedItem: string | null) => void = () => {
//
//   };
//
//   cancel: () => void = () => {
//   }
//
//
//   build() {
//     Column() {
//       // 标题栏
//       Row({ space: 12 }) {
//         // 取消按钮
//         Text('取消')
//           .fontSize(16)
//           .fontColor('#666')
//           .onClick(() => {
//             this.cancel();
//           })
//
//         // 标题
//         Text(this.title)
//           .fontSize(18)
//           .fontColor(Color.Black)
//           .flexGrow(1)
//           .textAlign(TextAlign.Center)
//
//         // 确认按钮
//         Text('确定')
//           .fontSize(16)
//           .fontColor(this.selectedIndex >= 0 ? '#007DFF' : '#CCCCCC')
//           .onClick(() => {
//             if (this.selectedIndex >= 0) {
//               const selectedItem = this.items[this.selectedIndex];
//               this.onConfirm(selectedItem);
//             } else {
//               this.onConfirm(null);
//             }
//           })
//       }
//       .width('100%')
//       .padding({
//         left: 16,
//         right: 16,
//         top: 12,
//         bottom: 12
//       })
//       .border({ width: { bottom: 1 }, color: '#F0F0F0' })
//
//       // 可滑动列表
//       List({ space: 0 }) {
//         ForEach(this.items, (item: string, index: number) => {
//           ListItem() {
//             Row({ space: 12 }) {
//               Text(item)
//                 .fontSize(16)
//                 .fontColor(this.selectedIndex === index ? '#007DFF' : Color.Black)
//                 .flexGrow(1)
//
//             }
//             .width('100%')
//             .padding({
//               left: 16,
//               right: 16,
//               top: 16,
//               bottom: 16
//             })
//             .onClick(() => {
//               this.selectedIndex = index;
//             })
//           }
//         }, (item: string) => item)
//       }
//       .width('100%')
//       .height(300) // 固定高度，可滑动
//       .divider({ strokeWidth: 1, color: '#F0F0F0' })
//       .scrollBar(BarState.Auto) // 显示滚动条
//     }
//     .width('100%')
//     .backgroundColor(Color.White)
//     .borderRadius({ topLeft: 20, topRight: 20 })
//     .clip(true)
//     .shadow({
//       radius: 20,
//       color: '#1A000000',
//       offsetX: 0,
//       offsetY: -2
//     }) // 阴影效果
//   }
// }