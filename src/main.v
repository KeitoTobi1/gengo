module main

import os

fn calc_gengo(now_ad int, ad_year int) string {
	if now_ad >= 18680125 && now_ad <= 19120729 {
		year := ad_year - 1867
		if year == 1 {
			return '明治元年'
		} else {
			return '明治${year}年'
		}
	} else if now_ad >= 19120730 && now_ad <= 19261224 {
		year := ad_year - 1911
		if year == 1 {
			return '大正元年'
		} else {
			return '大正${year}年'
		}
	} else if now_ad >= 19261225 && now_ad <= 19890107 {
		year := ad_year - 1925
		if year == 1 {
			return '昭和元年'
		} else {
			return '昭和${year}年'
		}
	} else if now_ad >= 19890108 && now_ad <= 20190430 {
		year := ad_year - 1988
		if year == 1 {
			return '平成元年'
		} else {
			return '平成${year}年'
		}
	} else if now_ad >= 20190501 {
		year := ad_year - 2018
		if year == 1 {
			return '令和元年'
		} else {
			return '令和${year}年'
		}
	} else {
		return 'エラーです！'
	}
}

fn main() {
	year := os.input('年を入力してください:')
	month := os.input('月を入力してください:')
	day := os.input('日を入力してください:')
	now_ad := year.int()*10000+month.int()*100+day.int()
	println(calc_gengo(now_ad, year.int()))
}
