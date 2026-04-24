// Index.ets 或其他页面文件
import { SettingHomeBlackItem } from './item/SettingHomeBlackItem';
import { router } from '@kit.ArkUI';

@Entry
@Component
struct SettingHomePage {

  build() {
    RelativeContainer() {

      SettingHomeBlackItem({
        icon: $r('app.media.ic_public_setting'),
        label: '公共设置'
      })
        .alignRules({
          right: { anchor: 'guideline1', align: HorizontalAlign.End },
        })
        .onClick(() => {
          // 页面跳转
          router.pushUrl({
            url: 'pages/SettingRecognitionPage'  // 目标页面路径
          }).catch(() => {

          });
        })
        .id('common')
        .margin({ top: 120, right: 8 })

      SettingHomeBlackItem({
        icon: $r('app.media.ic_distinguish_setting'),
        label: '识别设置'
      })
        .alignRules({
          left: { anchor: 'guideline1', align: HorizontalAlign.End },
          top: { anchor: 'common', align: VerticalAlign.Top }
        })
        .onClick(() => {
          // 页面跳转
          router.pushUrl({
            url: 'pages/SettingRecognitionPage'  // 目标页面路径
          }).catch(() => {

          });
        })
        .margin({ left: 8 })
        .id('recognition')

      SettingHomeBlackItem({
        icon: $r('app.media.ic_device_setting'),
        label: '设备设置'
      })
        .alignRules({
          right: { anchor: 'guideline1', align: HorizontalAlign.End },
          top: { anchor: 'common', align: VerticalAlign.Bottom }
        })
        .margin({ right: 8, top: 16 })
        .id('device')

      SettingHomeBlackItem({
        icon: $r('app.media.ic_data_setting'),
        label: '数据管理'
      })
        .alignRules({
          left: { anchor: 'guideline1', align: HorizontalAlign.End },
          top: { anchor: 'device', align: VerticalAlign.Top }
        })
        .margin({ left: 8 })
        .id('data')

      // 其他设置
      Stack() {
        Image($r('app.media.bg_setting_rectangle'))  // 使用资源图片
          .width('100%')
          .height('100%')
          .objectFit(ImageFit.Cover)  // 图片填充方式
          .borderRadius(8) // 如果需要圆角

        // 2. 内容层
        Column() {
          Image($r('app.media.ic_other_setting'))
            .width(60)
            .height(60)
            .margin({ top: 24 })

          Text('其他设置')
            .fontSize(28)
            .fontColor(Color.White)
            .margin({ top: 16 })
        }
        .width(344)
        .height(164)
        // 子组件水平居中
        .alignItems(HorizontalAlign.Center)
      }
      .alignRules({
        top: { anchor: 'data', align: VerticalAlign.Bottom }
      })
      .width('100%')
      .height(164)
      .margin({ top: 16 })
    }
    .backgroundColor($r('app.color.color_home_bg'))
    .width('100%')
    .height('100%')
    // 垂直辅助线，水平方向居中
    .guideLine(
      [{ id: 'guideline1', direction: Axis.Vertical, position: { start: '50%' } }])
  }
}