import java.io._
import scala.collection.mutable.ArrayBuffer

object Main {
  case class P(x: Long, y: Long)
  case class H(y: Long, x1: Long, x2: Long)
  case class V(x: Long, y1: Long, y2: Long)

  def main(args: Array[String]): Unit = {
    val br = new BufferedReader(new FileReader("input.txt"))
    val pts = ArrayBuffer[P]()
    var line: String = null
    while ({ line = br.readLine(); line != null }) {
      val s = line.trim
      if (s.nonEmpty) {
        val a = s.split(",")
        pts += P(a(0).toLong, a(1).toLong)
      }
    }
    br.close()

    val n = pts.length
    val xs = new Array[Long](n)
    val ys = new Array[Long](n)
    var i = 0
    while (i < n) {
      xs(i) = pts(i).x
      ys(i) = pts(i).y
      i += 1
    }

    val hs = ArrayBuffer[H]()
    val vs = ArrayBuffer[V]()
    i = 0
    while (i < n) {
      val j = (i + 1) % n
      val x1 = xs(i); val y1 = ys(i)
      val x2 = xs(j); val y2 = ys(j)
      if (x1 == x2) {
        val a = math.min(y1, y2); val b = math.max(y1, y2)
        vs += V(x1, a, b)
      } else {
        val a = math.min(x1, x2); val b = math.max(x1, x2)
        hs += H(y1, a, b)
      }
      i += 1
    }

    var ans = 0L
    i = 0
    while (i < n) {
      var j = 0
      val xi = xs(i); val yi = ys(i)
      while (j < i) {
        val xj = xs(j); val yj = ys(j)
        val x1 = math.min(xi, xj); val x2 = math.max(xi, xj)
        val y1 = math.min(yi, yj); val y2 = math.max(yi, yj)
        val area = (x2 - x1 + 1L) * (y2 - y1 + 1L)
        if (area > ans) {
          if (xi == xj || yi == yj) {
            ans = area
          } else {
            var ok = true
            var k = 0
            val hlen = hs.length
            while (k < hlen && ok) {
              val h = hs(k); k += 1
              if (y1 < h.y && h.y < y2) {
                val l = math.max(h.x1, x1)
                val r = math.min(h.x2, x2)
                if (l < r) ok = false
              }
            }
            k = 0
            val vlen = vs.length
            while (k < vlen && ok) {
              val v = vs(k); k += 1
              if (x1 < v.x && v.x < x2) {
                val b = math.max(v.y1, y1)
                val t = math.min(v.y2, y2)
                if (b < t) ok = false
              }
            }
            if (ok) ans = area
          }
        }
        j += 1
      }
      i += 1
    }
    println(ans)
  }
}