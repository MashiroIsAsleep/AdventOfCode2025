import scala.io.Source

object Main {
  def main(args: Array[String]): Unit = {
    val pts = Source.fromFile("input.txt").getLines().filter(_.nonEmpty).map { s =>
      val a = s.split(",")
      (a(0).toLong, a(1).toLong)
    }.toArray
    var ans = 0L
    val n = pts.length
    var i = 0
    while (i < n) {
      var j = 0
      val (x1,y1) = pts(i)
      while (j < i) {
        val (x2,y2) = pts(j)
        val area = (math.abs(x1 - x2) + 1L) * (math.abs(y1 - y2) + 1L)
        if (area > ans) ans = area
        j += 1
      }
      i += 1
    }
    println(ans)
  }
}