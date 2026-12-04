document.querySelectorAll('form[data-confirm]').forEach(function (f) {
  f.addEventListener('submit', function (e) {
    if (!confirm(f.getAttribute('data-confirm'))) e.preventDefault();
  });
});


(function () {
  var form = document.getElementById('orderForm');
  if (!form) return;
  var GST = 18;
  function fmt(n) { return n.toLocaleString('en-IN', { minimumFractionDigits: 2, maximumFractionDigits: 2 }); }

  function recalc() {
    var sub = 0, pieces = 0;
    document.querySelectorAll('.item-row').forEach(function (row) {
      var price = parseFloat(row.dataset.price);
      var qty = parseInt(row.querySelector('.qty').value, 10) || 0;
      if (qty < 0) qty = 0;
      row.querySelector('.line-amount').textContent = fmt(price * qty);
      sub += price * qty;
      pieces += qty;
    });
    var d = parseFloat(document.getElementById('discount').value) || 0;
    d = Math.max(0, Math.min(100, d));
    var disc = sub * d / 100, taxable = sub - disc, gst = taxable * GST / 100;
    document.getElementById('sumPieces').textContent = pieces;
    document.getElementById('sumSub').textContent = fmt(sub);
    document.getElementById('sumDisc').textContent = fmt(disc);
    document.getElementById('sumGst').textContent = fmt(gst);
    document.getElementById('sumTotal').textContent = fmt(taxable + gst);
  }
  form.addEventListener('input', recalc);
  form.addEventListener('submit', function (e) {
    var pieces = parseInt(document.getElementById('sumPieces').textContent, 10);
    if (!pieces) { e.preventDefault(); alert('Please enter quantity for at least one item.'); }
  });
  recalc();
})();
