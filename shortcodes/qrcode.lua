-- Shortcode {{< qrcode URL [size=450] >}}: QR kód jako SVG vykreslené v prohlížeči
-- (qrcode-generator 1.4.4, MIT), takže se po změně adresy nemusí přegenerovávat obrázky.
-- Mimo HTML formáty (ipynb, pdf) se místo QR kódu vloží jen odkaz.
--
-- Lekce ho načte ve front matteru:
--   shortcodes:
--     - ../shortcodes/qrcode.lua

local count = 0

return {
  ["qrcode"] = function(args, kwargs)
    local url = pandoc.utils.stringify(args[1])
    if not quarto.doc.is_format("html:js") then
      return pandoc.Link(url, url)
    end

    quarto.doc.add_html_dependency({
      name = "qrcode-generator",
      version = "1.4.4",
      scripts = { "qrcode-generator.min.js" },
    })

    count = count + 1
    local id = "qrcode-" .. count
    local size = math.floor(tonumber(pandoc.utils.stringify(kwargs["size"])) or 450)
    return pandoc.RawBlock("html", string.format([[
<div id="%s" class="qrcode" style="width: %dpx; max-width: 100%%; margin: 0 auto;"></div>
<script>
  (function () {
    var qr = qrcode(0, "M");
    qr.addData("%s");
    qr.make();
    var el = document.getElementById("%s");
    el.innerHTML = qr.createSvgTag({ cellSize: 1, margin: 4, scalable: true, title: "%s" });
    el.firstChild.style.cssText = "display: block; width: 100%%; height: auto; shape-rendering: crispEdges;";
  })();
</script>]], id, size, url, id, url))
  end
}
