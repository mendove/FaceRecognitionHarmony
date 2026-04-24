import { SettingLabelWithValueItem } from './item/SettingLabelWithValueItem';
import { LabWithValueBean } from '../bean/LabelWithValueBean';
import { InputDialog } from './dialog/InputDialog'
import { CustomSelectDialog } from './dialog/SelectDialog';
import { BottomSelectDialogNew } from './dialog/CustomSelectDialog';
import { SliderDialog } from './dialog/SliderDialog';
import { CustomTimePicker } from './dialog/CustomTimePicker';
import { CustomTextPickerDialog } from './dialog/CustomTextPickerDialog';
import { CustomDatePickerDialog } from './dialog/CustomDatePickerDialog';
import { SettingLabelWithSwitchItem } from './item/SettingLabelWithSwitchItem';
import preferencesHelper from '../utils/PreferencesHelper';

const RECOGNITION_THRESHOLD_KEY: string = 'recognition_threshold';

@Entry
@Component
struct SettingRecognitionPage {
  private contacts: Array<LabWithValueBean> = [
    new LabWithValueBean(0,"可通行人员","已注册用户"),
    new LabWithValueBean(0,"识别置信度", "智能调节"),
    new LabWithValueBean(1,"刷卡模式", "关闭"),
    new LabWithValueBean(0,"卡号类型", "十进制"),
    new LabWithValueBean(0,"卡号输入方式", "232输入"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
    new LabWithValueBean(0,"可通行人员", "已注册用户"),
  ];
  @State outSetValueOne: number = 40;

  aboutToAppear(): void {
    this.outSetValueOne = preferencesHelper.getNumber(RECOGNITION_THRESHOLD_KEY, 40);
  }

  build() {
    Column() {

      Row() {
        Slider({
          value: this.outSetValueOne,
          min: 0,
          max: 100,
          style: SliderStyle.OutSet
        })
          .showTips(false)
          .onChange((value: number, mode: SliderChangeMode) => {
            this.outSetValueOne = value;
            preferencesHelper.put(RECOGNITION_THRESHOLD_KEY, value);
            console.info('value:' + value + 'mode:' + mode.toString());
          })
        // toFixed(0)将滑动条返回值处理为整数精度
        Text(this.outSetValueOne.toFixed(0)).fontSize(12)
      }
      .margin({ top: 80, bottom: 80 })
      .width('80%')

      Row() {
        Slider({
          value: this.outSetValueOne,
          min: 0,
          max: 100,
          style: SliderStyle.InSet
        })
          .showTips(false)
          .onChange((value: number, mode: SliderChangeMode) => {
            this.outSetValueOne = value;
            preferencesHelper.put(RECOGNITION_THRESHOLD_KEY, value);
            console.info('value:' + value + 'mode:' + mode.toString());
          })
        // toFixed(0)将滑动条返回值处理为整数精度
        Text(this.outSetValueOne.toFixed(0)).fontSize(12)
      }
      .margin({ top: 80, bottom: 80 })
      .width('80%')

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
          } else  {
            ListItem() {
              SettingLabelWithSwitchItem({ label: item.label, open : item.open })
            }
          }
        }, (item: LabWithValueBean) => item.key)
      }.listDirection(Axis.Vertical)

    }
  }

  @State textValue: string = ''
  @State inputValue: string = 'click me'

  onCancel() {
    console.info('Callback when the first button is clicked');
  }

  onAccept() {
    console.info('Callback when the second button is clicked');
  }

  @State selectTime: Date = new Date('2023-12-25T08:30:00');

  private selectedDate: Date = new Date('2024-04-23');

  // 处理点击事件的方法
  private handleItemClick(item: LabWithValueBean) {
    console.log(`处理点击: ${item.label}`);

    // 可以根据不同的 label 执行不同的操作
    switch (item.label) {
      case "可通行人员":
        this.dialogController?.open()
        // router.pushUrl(...)
        break;
      case "识别置信度":
        this.sliderDialogController?.open()
        console.log("跳转到识别置信度设置页面");
        break;
      case "刷卡模式":
        console.log("跳转到刷卡模式设置页面");
        this.timePickerDialogController?.open()
        break;
      case "卡号类型":
        // CalendarPickerDialog.show({
        //   selected: this.selectedDate,
        //   acceptButtonStyle: {
        //     fontColor: '#2787d9',
        //     fontSize: '16fp',
        //     backgroundColor: '#f7f7f7',
        //     borderRadius: 10
        //   },
        //   cancelButtonStyle: {
        //     fontColor: Color.Red,
        //     fontSize: '16fp',
        //     backgroundColor: '#f7f7f7',
        //     borderRadius: 10
        //   },
        //   onAccept: (date: Date) => {
        //     // 当弹出框再次弹出时显示选中的是上一次确定的日期
        //     this.selectedDate = date;
        //   }
        // })
        this.textPickerDialogController?.open()
        break;
      case "卡号输入方式":
        this.datePickerDialogController?.open()
        break;
      default:
        console.log("默认处理");
    }
  }

  selectDialog: CustomDialogController | null = new CustomDialogController({
    builder: CustomSelectDialog({})
  })
  dialogController: CustomDialogController | null = new CustomDialogController({
    builder: InputDialog({
      cancel: () => {
        this.onCancel();
      },
      confirm: () => {
        this.onAccept();
        console.log(`输入了 ${this.textValue}`);
      },
      textValue: this.textValue,
      inputValue: this.inputValue,
    })
  })
  // 滑动条取值状态
  @State dialogSetValueOne: number = 40;
  @State timePickerDialogTitle: string = '开始时间'
  sliderDialogController: CustomDialogController | null =
    new CustomDialogController({
      builder: SliderDialog({
        outSetValueOne: this.dialogSetValueOne
      }),
      alignment: DialogAlignment.Center,
      customStyle: true,
    })
  timePickerDialogController: CustomDialogController | null =
    new CustomDialogController({
      builder: CustomTimePicker({
        title: this.timePickerDialogTitle
      }),
      alignment: DialogAlignment.Center,
      // customStyle: true,
    })

  @State textPickerDialogTitle: string = '设备对接方式'

  textPickerDialogController: CustomDialogController | null =
    new CustomDialogController({
      builder: CustomTextPickerDialog({
        title: this.textPickerDialogTitle
      }),
      alignment: DialogAlignment.Bottom,
      customStyle: true,
    })

  @State datePickerDialogTitle: string = '选择日期'
  datePickerDialogController: CustomDialogController | null =
    new CustomDialogController({
      builder: CustomDatePickerDialog({
        title: this.datePickerDialogTitle
      }),
      alignment: DialogAlignment.Center,
      autoCancel : false  // 控制点击空白处消失
      // customStyle: true,
    })

  @State items: string[] = ['1', '2'];
  @State selectedValue: string = '未选择';
  // 创建 controller，builder 设置为返回 dialog 实例的函数

  // selectController: CustomDialogController | null = new CustomDialogController({
  //   builder: BottomSelectDialogNew({
  //     title: '请选择城市',
  //     items : this.items,
  //     selectedIndex: 0,
  //     onConfirm: (selectedItem) => {
  //       if (selectedItem) {
  //         console.info('选择了: ' + selectedItem);
  //         this.selectedValue = selectedItem;
  //         // 这里可以执行后续操作
  //       } else {
  //         console.info('未选择');
  //       }
  //     },
  //     cancel :this.onCancel
  //   }),
  // })

  // selectController = new CustomDialogController({
  //   builder: () => {
  //     return new BottomSelectDialogNew(
  //       '请选择城市',
  //       this.items,
  //       (selectedItem) => {
  //         if (selectedItem) {
  //           console.info('选择了: ' + selectedItem);
  //           this.selectedValue = selectedItem;
  //           // 这里可以执行后续操作
  //         } else {
  //           console.info('未选择');
  //         }
  //       }
  //     );
  //   },
  //   customStyle: true,
  //   alignment: DialogAlignment.Bottom, // 底部对齐
  //   backgroundColor: Color.Transparent // 背景透明
  // });

  // 显示底部选择框
  // showBottomSelect() {
  //   const items = ['北京', '上海', '广州', '深圳', '杭州', '成都', '武汉', '南京', '西安'];
  //
  //   // 创建 controller，builder 设置为返回 dialog 实例的函数
  //   const controller = new CustomDialogController({
  //     builder: () => {
  //       return new BottomSelectDialogNew(
  //         '请选择城市',
  //         items,
  //         (selectedItem) => {
  //           if (selectedItem) {
  //             console.info('选择了: ' + selectedItem);
  //             this.selectedValue = selectedItem;
  //             // 这里可以执行后续操作
  //           } else {
  //             console.info('未选择');
  //           }
  //         }
  //       );
  //     },
  //     customStyle: true,
  //     alignment: DialogAlignment.Bottom, // 底部对齐
  //     backgroundColor: Color.Transparent // 背景透明
  //   });
  //
  //   // open() 方法不需要参数
  //   controller.open();
  // }


}
