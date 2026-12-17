# Roost

离线的租房房源收集、归类与比较应用（iOS 与 Android）。

## 天地图地址回填

地址回填使用天地图逆地理编码。Key 不提交到仓库，运行时通过编译参数注入：

```sh
flutter run --dart-define=TIANDITU_TK=你的Key
```

未注入 Key 时仍可定位并保存坐标，只是地址回填不可用。
