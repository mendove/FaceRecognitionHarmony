import { LabWithValueBean } from '../bean/LabelWithValueBean';
import { LongConnectionDialog } from './dialog/LongConnectionDialog';
import { ServerAddressDialog } from './dialog/ServerAddressDialog';
import { CenterTitleToolbar } from './item/CenterTitleToolbar';
import { SettingLabelWithSwitchItem } from './item/SettingLabelWithSwitchItem';
import { SettingLabelWithValueItem } from './item/SettingLabelWithValueItem';

@Entry
@Component
struct SettingCommonPage {
  private contacts: Array<LabWithValueBean> = [
    new LabWithValueBean(0, "设备号", "F100001"),
    new LabWithValueBean(0, "测试外网链接", "查看详情"),
    new LabWithValueBean(0, "个性化设置", "关闭"),
    new LabWithValueBean(1, "访客呼叫"),
    new LabWithValueBean(0, "数据服务器 IP 与端口", ""),
    new LabWithValueBean(0, "webSocket 地址", ""),
  ];

  build() {
    Column() {


      List(
        // 间距
        { space: 10 }
      ) {
        ForEach(this.contacts, (item: LabWithValueBean) => {
          if (item.type == 0) {
            ListItem() {
              SettingLabelWithValueItem({ label: item.label, value: item.value })
            }
            // 添加点击事件
            .onClick(() => {
              console.log(`点击了: ${item.label} - ${item.value}`);
              this.handleItemClick(item);
            })
          } else {
            ListItem() {
              SettingLabelWithSwitchItem({ label: item.label, open: item.open })
            }
          }
        }, (item: LabWithValueBean) => item.key)
      }.listDirection(Axis.Vertical)

    }
  }

  // 处理点击事件的方法
  private handleItemClick(item: LabWithValueBean) {
    console.log(`处理点击: ${item.label}`);

    // 可以根据不同的 label 执行不同的操作
    switch (item.label) {
      case "数据服务器 IP 与端口":
        this.serverAddressDialogController?.open()
        // router.pushUrl(...)
        break;
      case "webSocket 地址" :
        this.longConnectionDialogController?.open()
        break;
    }
  }

  onCancel() {
    console.info('Callback when the first button is clicked');
  }

  onAccept() {
    console.info('Callback when the second button is clicked');
  }

  @State textValue: string = ''
  @State inputValue: string = 'click me'

  serverAddressDialogController: CustomDialogController | null = new CustomDialogController({
    builder: ServerAddressDialog({
      cancel: () => {
        this.onCancel();
      },
      confirm: () => {
        this.onAccept();
        console.log(`输入了 ${this.textValue}`);
      },
      textValue: this.textValue,
      inputValue: this.inputValue,
    }),
    alignment: DialogAlignment.Center,
    customStyle: true,
  })

  longConnectionDialogController: CustomDialogController | null = new CustomDialogController({
    builder: LongConnectionDialog({
      cancel: () => {
        this.onCancel();
      },
      confirm: () => {
        this.onAccept();
        console.log(`输入了 ${this.textValue}`);
      },
      textValue: this.textValue,
      inputValue: this.inputValue,
    }),
    alignment: DialogAlignment.Center,
    customStyle: true,
  })

}
