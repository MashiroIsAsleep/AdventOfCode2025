package main

import (
	"fmt"
	"math/big"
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
	tot := big.NewInt(0)
	for _, sg := range segs {
		var nums []*big.Int
		for c := sg.l; c <= sg.r; c++ {
			var sb []byte
			for r := 0; r < h-1; r++ {
				if unicode.IsDigit(rune(g[r][c])) {
					sb = append(sb, g[r][c])
				}
			}
			if len(sb) == 0 {
				continue
			}
			x, ok := new(big.Int).SetString(string(sb), 10)
			if !ok {
				continue
			}
			nums = append(nums, x)
		}
		if len(nums) == 0 {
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
		res := new(big.Int).Set(nums[0])
		if op == '+' {
			for i := 1; i < len(nums); i++ {
				res.Add(res, nums[i])
			}
		} else {
			for i := 1; i < len(nums); i++ {
				res.Mul(res, nums[i])
			}
		}
		tot.Add(tot, res)
	}
	fmt.Println(tot.String())
}
