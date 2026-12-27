<p align="center">
  <img src="assets/jogbridge.png" alt="" width="72">
</p>
<h1 align="center">JogBridge コミュニティ</h1>
<p align="center"><a href="README.md">English</a> · <strong>日本語</strong> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a></p>
<p align="center">機種のリクエスト、不具合の報告、使い方の相談を日本語で受け付けています。</p>

| やりたいこと | どこから始める？ |
| --- | --- |
| 自分の機種を探す | [同梱の105機種を検索](https://jogbridge.riyo.me/?lang=ja#controllers) |
| 新しい機種や別の世代に対応してほしい | [既存のリクエストを検索](https://github.com/JogBridge/community/issues?q=is%3Aissue+label%3A%22controller+request%22) · [機種をリクエスト](https://github.com/JogBridge/community/issues/new?template=01-controller-ja.yml) |
| 操作や点灯、表示に問題がある | [不具合を報告](https://github.com/JogBridge/community/issues/new?template=02-bug-ja.yml) |
| 実機で動作を確認した | [実機テストの結果を送る](https://github.com/JogBridge/community/issues/new?template=03-hardware-test-ja.yml) |
| 設定を相談したい、使い方を紹介したい | [Discussionsで話す](https://github.com/JogBridge/community/discussions) |

機種のリクエストは、メーカーと正確な型番だけでも送れます。MK1、MK2などの世代が分かる場合は併記してください。すでに同じ機種のIssueがあれば、そこに情報を追加できます。

## 入力の記録を共有するには

1. 「入力機器」でコントローラーを選び、「開始」を押す前の停止状態で「入力モニター」を開きます。
2. 履歴を消してから、部品をひとつだけ操作します。ジョグなら左右に少しずつ回し、パッドなら一度押して離します。
3. 部品名、操作、表示された値を記録します。例として、左のパッドを押すと `MIDI ch1 note 36` が `127`、離すと `0` になった、と書くと動きが伝わります。
4. レイアウト作成には、真上から撮った写真やメーカーの寸法図へのリンクが役立ちます。幅と奥行きが分かればmm単位で添えてください。

> [!IMPORTANT]
> Issueと添付ファイルは一般に公開されます。写真は機材部分だけを切り抜き、シリアル番号、USBのパス、ユーザー名、顔、個人の割り当てを隠してください。ログは該当する数行だけで十分です。設定ファイル、プロファイル、機器の全データは手元で保管してください。

## よくある質問

**専用パックができる前でも使えますか？**

はい。「入力機器」で機器を選び、ジョグやボタンを操作してください。検出された入力の行を選ぶと、操作を割り当てられます。「自動配置」で編集用のレイアウトを作れます。

**「開始」を押してもLEDが光らないのはなぜですか？**

「開始」はPCへの操作出力を有効にします。実機への点灯は「ライティング」で出力先を確認し、「Live」を選んでください。MIDI機器の場合は「設定」の「MIDI 出力」も確認してください。画面だけが光る場合は、Liveの下に表示されたメッセージを報告に添えてください。

**Windows版はどこで入手できますか？**

[公式サイトからダウンロード](https://jogbridge.riyo.me/?lang=ja#download)できます。[インストールと更新の手順](https://github.com/JogBridge/releases/blob/main/README.ja.md)もご覧ください。
