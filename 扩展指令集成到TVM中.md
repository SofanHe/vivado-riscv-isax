## 说明

1. Rocket的顶层模块有BaseConfig和AbstractConfig。参考vivado-risc-v仓库中的配置，可以发现只需要用到BaseConfig即可。
   1. 在BaseConfig中存在一个WithDefaultMemPort和一个WithDefaultMMIOPort，它们的地址空间分别对应到了8000_0000~8999_9999和6000_0000~7999_9999。这个是可以直接使用的。
2. Bootrom的设计，可以设计为中断向量触发的设计，也可以改成轮询某个固定地址的设计。在触发启动后，跳转到对应的主函数中。