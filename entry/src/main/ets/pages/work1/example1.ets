@Entry
@Component
struct Example1 {
  content:string = 'hello zengxiaotao'
  name:string = '2023030203041'
  @State message: string = this.content;
  @State btnName: string = this.name;
  isOn:boolean = false
  build() {
    Column({space:10}) {
      Text(this.message)
        .fontSize(30)
        .fontWeight(600);
      Button(this.btnName)
        .width('200')
        .fontSize(20)
        .fontWeight(600)
        .onClick(()=>{
          if (!this.isOn) {
            this.message = "你好，曾晓涛"
            this.btnName = "2023030203041"
          }else {
            this.message = this.content;
            this.btnName = this.name;
          }
          this.isOn = !this.isOn
        });
    }
    .justifyContent(FlexAlign.Center)
    .height('100%')
    .width('100%')
  }
}