// Hanceville Parks & Recreation — site scripts
// Bootstrap handles the menu, dropdowns, and collapse. This file only adds
// small touches that Bootstrap does not cover.

(function () {
  'use strict';

  // On touch/desktop, make the top-level dropdown label itself navigate
  // when the menu is already open (double-tap pattern) so nobody gets stuck.
  document.querySelectorAll('.site-menubar .dropdown-toggle').forEach(function (toggle) {
    toggle.addEventListener('keydown', function (e) {
      if (e.key === 'Escape') {
        var dd = bootstrap.Dropdown.getInstance(toggle);
        if (dd) dd.hide();
      }
    });
  });

  // Close the mobile menu after a link is tapped so the page isn't hidden behind it.
  var collapseEl = document.getElementById('mainNav');
  if (collapseEl) {
    collapseEl.querySelectorAll('a:not(.dropdown-toggle)').forEach(function (link) {
      link.addEventListener('click', function () {
        var bsCollapse = bootstrap.Collapse.getInstance(collapseEl);
        if (bsCollapse && collapseEl.classList.contains('show')) bsCollapse.hide();
      });
    });
  }

  /* ---------------------------------------------------- calendar ----
     Same calendar as EllisRec2026 (month grid, type filters, day agenda,
     rest-of-month list), rewritten without jQuery. data-source names a
     <script type="application/json"> written by Calendar.aspx. */
  var MONTHS = ['January', 'February', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December'];
  var MON = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  var DAYS = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  var TYPE_FILTER = { game: 'Games', practice: 'Practices', 'class': 'Classes', reserved: 'Reserved', deadline: 'Deadlines' };
  var TYPE_LABEL = { game: 'Game', practice: 'Practice', 'class': 'Class', reserved: 'Reserved', deadline: 'Deadline' };

  var today = new Date();
  today.setHours(0, 0, 0, 0);

  function parseDate(iso) {
    var p = iso.split('-');
    return new Date(+p[0], +p[1] - 1, +p[2]);
  }

  function toIso(d) {
    return d.getFullYear() + '-' + ('0' + (d.getMonth() + 1)).slice(-2) + '-' + ('0' + d.getDate()).slice(-2);
  }

  function esc(value) {
    return String(value == null ? '' : value)
      .replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;')
      .replace(/"/g, '&quot;').replace(/'/g, '&#39;');
  }

  function eventRow(e) {
    var d = parseDate(e.date);
    return (
      '<li class="agenda-item agenda-item--' + e.type + '">' +
        '<time class="agenda-date" datetime="' + e.date + '"><span>' + MON[d.getMonth()] + '</span><strong>' + d.getDate() + '</strong></time>' +
        '<div class="agenda-text">' +
          '<strong>' + esc(e.title) + '</strong>' +
          '<p>' + DAYS[d.getDay()] + (e.time ? ' &middot; ' + esc(e.time) : '') + (e.where ? ' &middot; ' + esc(e.where) : '') + '</p>' +
        '</div>' +
        '<span class="agenda-tag">' + TYPE_LABEL[e.type] + '</span>' +
      '</li>'
    );
  }

  function initCalendar(root) {
    var events = [];
    try {
      var src = document.getElementById(root.getAttribute('data-source'));
      events = JSON.parse((src && src.textContent) || '[]');
    } catch (err) { events = []; }

    var view = new Date(today.getFullYear(), today.getMonth(), 1);
    var selected = toIso(today);
    var hiddenTypes = {};
    // Optional: data-types = filters to offer; data-peek = event field shown in each day square.
    var types = root.getAttribute('data-types') ? root.getAttribute('data-types').split(',') : Object.keys(TYPE_FILTER);
    var peek = root.getAttribute('data-peek') || 'title';

    root.innerHTML =
      '<div class="cal">' +
        '<div class="cal-main">' +
          '<div class="cal-head">' +
            '<h2 class="cal-title" aria-live="polite"></h2>' +
            '<button type="button" class="cal-icon-btn" data-nav="-1" aria-label="Previous month">&#8592;</button>' +
            '<button type="button" class="cal-icon-btn" data-nav="1" aria-label="Next month">&#8594;</button>' +
            '<button type="button" class="btn btn-outline-primary btn-sm cal-today" data-today>Today</button>' +
          '</div>' +
          '<div class="cal-legend" role="group" aria-label="Show on calendar">' +
            types.map(function (t) {
              return '<button type="button" class="cal-chip is-active cal-chip--' + t + '" data-type="' + t + '" aria-pressed="true"><span class="cal-dot" aria-hidden="true"></span>' + TYPE_FILTER[t] + '</button>';
            }).join('') +
          '</div>' +
          '<table class="cal-grid"><thead><tr>' + DAYS.map(function (d) { return '<th scope="col">' + d + '</th>'; }).join('') + '</tr></thead><tbody></tbody></table>' +
        '</div>' +
        '<aside class="cal-side" aria-labelledby="cal-day-title">' +
          '<h2 id="cal-day-title" class="cal-day-title"></h2>' +
          '<ul class="agenda" data-day></ul>' +
          '<h3 class="cal-sub">Rest of the month</h3>' +
          '<ul class="agenda agenda--compact" data-month></ul>' +
        '</aside>' +
      '</div>';

    function q(sel) { return root.querySelector(sel); }
    function visible(e) { return !hiddenTypes[e.type]; }

    function draw() {
      var y = view.getFullYear();
      var m = view.getMonth();
      q('.cal-title').textContent = MONTHS[m] + ' ' + y;
      var first = new Date(y, m, 1).getDay();
      var daysIn = new Date(y, m + 1, 0).getDate();
      var html = '<tr>';
      var cell;
      for (cell = 0; cell < first; cell++) { html += '<td class="cal-empty"></td>'; }
      for (var day = 1; day <= daysIn; day++, cell++) {
        if (cell && cell % 7 === 0) { html += '</tr><tr>'; }
        var iso = toIso(new Date(y, m, day));
        var dayEvents = events.filter(function (e) { return e.date === iso && visible(e); });
        var dots = dayEvents.slice(0, 4).map(function (e) { return '<span class="cal-dot cal-dot--' + e.type + '"></span>'; }).join('');
        var cls = ['cal-day'];
        if (iso === toIso(today)) { cls.push('is-today'); }
        if (iso === selected) { cls.push('is-selected'); }
        if (dayEvents.length) { cls.push('has-events'); }
        var label = MONTHS[m] + ' ' + day + ', ' + (dayEvents.length ? dayEvents.length + (dayEvents.length === 1 ? ' event' : ' events') : 'no events');
        html += '<td><button type="button" class="' + cls.join(' ') + '" data-date="' + iso + '" aria-label="' + label + '"' + (iso === selected ? ' aria-current="date"' : '') + '>' +
          '<span class="cal-num">' + day + '</span>' +
          '<span class="cal-dots" aria-hidden="true">' + dots + '</span>' +
          (dayEvents.length ? '<span class="cal-peek" aria-hidden="true">' + esc(dayEvents[0][peek]) + '</span>' : '') +
          '</button></td>';
      }
      while (cell % 7 !== 0) { html += '<td class="cal-empty"></td>'; cell++; }
      html += '</tr>';
      q('.cal-grid tbody').innerHTML = html;
      drawSide();
    }

    function drawSide() {
      var d = parseDate(selected);
      q('.cal-day-title').textContent = DAYS[d.getDay()] + ', ' + MONTHS[d.getMonth()] + ' ' + d.getDate();
      var dayList = events.filter(function (e) { return e.date === selected && visible(e); });
      q('[data-day]').innerHTML = dayList.length ? dayList.map(eventRow).join('') : '<li class="agenda-none">Nothing scheduled this day.</li>';
      var prefix = toIso(view).slice(0, 7);
      var monthList = events.filter(function (e) { return e.date.indexOf(prefix) === 0 && e.date !== selected && visible(e); });
      q('[data-month]').innerHTML = monthList.length ? monthList.map(eventRow).join('') : '<li class="agenda-none">No other dates this month.</li>';
    }

    root.addEventListener('click', function (ev) {
      var btn = ev.target.closest('button');
      if (!btn || !root.contains(btn)) return;

      if (btn.hasAttribute('data-nav')) {
        view = new Date(view.getFullYear(), view.getMonth() + +btn.getAttribute('data-nav'), 1);
        selected = toIso(view);
        draw();
      } else if (btn.hasAttribute('data-today')) {
        view = new Date(today.getFullYear(), today.getMonth(), 1);
        selected = toIso(today);
        draw();
      } else if (btn.classList.contains('cal-day')) {
        selected = btn.getAttribute('data-date');
        root.querySelectorAll('.cal-day').forEach(function (b) { b.classList.remove('is-selected'); b.removeAttribute('aria-current'); });
        btn.classList.add('is-selected');
        btn.setAttribute('aria-current', 'date');
        drawSide();
      } else if (btn.classList.contains('cal-chip')) {
        var t = btn.getAttribute('data-type');
        hiddenTypes[t] = !hiddenTypes[t];
        btn.classList.toggle('is-active', !hiddenTypes[t]);
        btn.setAttribute('aria-pressed', String(!hiddenTypes[t]));
        draw();
      }
    });

    draw();
  }

  document.querySelectorAll('[data-render="calendar"]').forEach(initCalendar);
})();
