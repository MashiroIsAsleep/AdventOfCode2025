import Data.Bits
import Data.Char
import Data.List
import System.IO

type Cell = (Int,Int)
type Mask = Integer

data Shape = Shape { shArea :: Int, shOrients :: [[Cell]] }

main :: IO ()
main = do
  s <- readFile "input.txt"
  let ls = lines s
      (shapePart, regionPart) = span (not . isRegionLine) ls
      shapes = buildShapes shapePart
      regions = filter isRegionLine regionPart
      ans = length [ () | l <- regions, canFit shapes l ]
  print ans

isRegionLine :: String -> Bool
isRegionLine l = 'x' `elem` l && ':' `elem` l


buildShapes :: [String] -> [Shape]
buildShapes ls =
  let groups = filter (not . null) (splitOnBlank ls)
      parsed :: [(Int,Shape)]
      parsed =
        [ (idx, mkShape (tail g))
        | g@(h:_) <- groups
        , let idx = read (takeWhile isDigit h)
        ]
  in map snd (sortOn fst parsed)

mkShape :: [String] -> Shape
mkShape pat =
  let cs = [ (x,y)
           | (y,row) <- zip [0..] pat
           , (x,ch)  <- zip [0..] row
           , ch == '#'
           ]
      os = allOrients cs
  in Shape { shArea = length cs, shOrients = os }

splitOnBlank :: [String] -> [[String]]
splitOnBlank [] = []
splitOnBlank xs =
  let (pre, rest) = break null xs
  in pre : case rest of
              []     -> []
              (_:rs) -> splitOnBlank rs

normalize :: [Cell] -> [Cell]
normalize cs =
  let xs = map fst cs
      ys = map snd cs
      mx = minimum xs
      my = minimum ys
  in sort [ (x-mx,y-my) | (x,y) <- cs ]

allOrients :: [Cell] -> [[Cell]]
allOrients cs =
  nub [ normalize [ flipF (rotF (x,y)) | (x,y) <- cs ]
      | rotF <- rots
      , flipF <- flips ]
  where
    rots = [ \(x,y)->(x,y)
           , \(x,y)->(-y,x)
           , \(x,y)->(-x,-y)
           , \(x,y)->(y,-x) ]
    flips = [ \(x,y)->(x,y)
            , \(x,y)->(-x,y) ]


canFit :: [Shape] -> String -> Bool
canFit shapes line =
  let (whPart, rest) = span (/=':') line
      right = drop 1 rest     -- skip ':'
      (wStr, hStr0) = break (=='x') whPart
      hStr = drop 1 hStr0
      w = read wStr :: Int
      h = read hStr :: Int
      rawCnts = map read (words right) :: [Int]
      nShapes = length shapes
      cnts = take nShapes (rawCnts ++ repeat 0)
      areas = map shArea shapes
      totalArea = sum [ c * a | (c,a) <- zip cnts areas ]
  in if totalArea > w*h then False
     else
       let pls = [ placements w h sh | sh <- shapes ]
           impossible = or [ cnts !! i > 0 && null (pls !! i)
                           | i <- [0..nShapes-1] ]
       in if impossible then False
          else
            let pieces = concat [ replicate c i
                                | (i,c) <- zip [0..] cnts, c > 0 ]
                pieces' = sortOn (\i -> length (pls !! i)) pieces
                remArea0 = sum [ areas !! i | i <- pieces' ]
                boardArea = w * h
            in dfs pls areas pieces' 0 0 remArea0 boardArea


placements :: Int -> Int -> Shape -> [Mask]
placements w h (Shape _ os) =
  concatMap placeOrient os
  where
    placeOrient cs =
      let xs = map fst cs
          ys = map snd cs
          maxx = maximum xs
          maxy = maximum ys
      in [ maskAt x0 y0
         | y0 <- [0 .. h-1-maxy]
         , x0 <- [0 .. w-1-maxx]
         ]
      where
        maskAt x0 y0 =
          foldl' (\m (dx,dy) ->
                   m .|. bit ((y0+dy)*w + (x0+dx))) 0 cs


dfs :: [[Mask]] -> [Int] -> [Int]
    -> Mask -> Int -> Int -> Int -> Bool
dfs _ _ [] _ _ _ _ = True
dfs pls areas (s:ss) used usedCells remArea boardArea
  | usedCells + remArea > boardArea = False
  | otherwise =
      let aS = areas !! s
          rem' = remArea - aS
          usedCells' = usedCells + aS
          ps = pls !! s
      in any (\m -> (m .&. used) == 0 &&
                    dfs pls areas ss (used .|. m) usedCells' rem' boardArea) ps