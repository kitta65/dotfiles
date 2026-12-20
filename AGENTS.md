# Cloud Agent

Cloud 環境のデフォルトシェルは zsh ではない。エージェントのコマンドは bash で動く。

`./init.zsh` と mise の bootstrap は zsh に activation を入れる。そのため、bash では mise が入れたツールが見つからないことがある。確認するときは `mise exec --` を使う。zsh の環境で確認するときは `zsh -lc` を使う。
