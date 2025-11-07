/@WOFF/{
	# @WOFFを見つけたのでその後、9行読み込む。
	gsub(/\r/,"",$0)
	all_str0 = $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str1 = all_str0 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str2 = all_str1 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str3 = all_str2 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str4 = all_str3 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str5 = all_str4 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str6 = all_str5 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str7 = all_str6 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str8 = all_str7 $0 ","
	getline
	gsub(/\r/,"",$0)
	all_str = all_str8 $0

	# "@WOFF,["を見つけて"{"に置き換える。
	gsub(/@WOFF,\[/, "{", all_str)

	# タイムスタンプ"\[ 0-9\:\.\]"を削除する。
	gsub(/\[[0-9\-: .]+\]/, "", all_str)

	# {と]を削除する。
	gsub(/\[/, "", all_str)
	gsub(/\]/, "", all_str)
	gsub(/\{/, "", all_str)

	# D05、@TU、@WONを削除する。
	gsub(/D05/, "", all_str)
	gsub(/@TU/, "", all_str)
	gsub(/@WON/, "", all_str)

	# スペースを削除する。
	gsub(/ +/, " ", all_str)

	# 連続するカンマを削除する。
	gsub(/, ,/, ",,", all_str)
	gsub(/, ,/, ",,", all_str)
	gsub(/,+/, ",", all_str)
	gsub(/, /, ",", all_str)

	print all_str
}
