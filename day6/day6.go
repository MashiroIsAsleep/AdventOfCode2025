package main

import (
	"fmt"
	"os"
	"strings"
	"unicode"
)

func main() {
	b, err := os.ReadFile("input.txt")
	if err != nil {
		return
	}
	s := strings.ReplaceAll(string(b), "\r\n", "\n")
	lines := strings.Split(s, "\n")
	for len(lines) > 0 && len(strings.TrimSpace(lines[len(lines)-1])) == 0 {
		lines = lines[:len(lines)-1]
	}
	if len(lines) == 0 {
		fmt.Println(0)
		return
	}
	h := len(lines)
	w := 0
	for _, t := range lines {
		if len(t) > w {
			w = len(t)
		}
	}
	g := make([][]byte, h)
	for i, t := range lines {
		row := []byte(t)
		if len(row) < w {
			x := make([]byte, w)
			copy(x, row)
			for j := len(row); j < w; j++ {
				x[j] = ' '
			}
			row = x
		}
		g[i] = row
	}
	colEmpty := func(c int) bool {
		for r := 0; r < h; r++ {
			if g[r][c] != ' ' {
				return false
			}
		}
		return true
	}
	type seg struct{ l, r int }
	var segs []seg
	in := false
	st := 0
	for c := 0; c < w; c++ {
		e := colEmpty(c)
		if !e && !in {
			in = true
			st = c
		} else if e && in {
			in = false
			segs = append(segs, seg{st, c - 1})
		}
	}
	if in {
		segs = append(segs, seg{st, w - 1})
	}
	var ans int64
	for _, sg := range segs {
		var a []int64
		for r := 0; r < h-1; r++ {
			l := sg.l
			for l <= sg.r && !unicode.IsDigit(rune(g[r][l])) {
				l++
			}
			if l > sg.r {
				continue
			}
			rb := l
			for rb <= sg.r && unicode.IsDigit(rune(g[r][rb])) {
				rb++
			}
			var v int64
			for k := l; k < rb; k++ {
				v = v*10 + int64(g[r][k]-'0')
			}
			a = append(a, v)
		}
		if len(a) == 0 {
			continue
		}
		op := byte(0)
		for c := sg.l; c <= sg.r; c++ {
			if g[h-1][c] == '+' || g[h-1][c] == '*' {
				op = g[h-1][c]
				break
			}
		}
		if op == 0 {
			continue
		}
		val := a[0]
		if op == '+' {
			for i := 1; i < len(a); i++ {
				val += a[i]
			}
		} else {
			for i := 1; i < len(a); i++ {
				val *= a[i]
			}
		}
		ans += val
	}
	fmt.Println(ans)
}
