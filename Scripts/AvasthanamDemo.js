(function () {
  'use strict';
  function go(path) { window.location.href = path; }
  function rolePath(role, page) { return '../' + role + '/' + page + '.aspx'; }
  function text(el) { return (el.textContent || '').replace(/\s+/g, ' ').trim(); }
  function notice(message) {
    var old = document.querySelector('.demo-notice');
    if (old) old.remove();
    var box = document.createElement('div');
    box.className = 'demo-notice'; box.textContent = message;
    box.style.cssText = 'position:fixed;right:22px;bottom:22px;z-index:9999;background:#3d2a22;color:#fff;padding:13px 18px;border-radius:9px;box-shadow:0 8px 25px #0004;font:13px sans-serif';
    document.body.appendChild(box); setTimeout(function(){ box.remove(); }, 2300);
  }

  var path = window.location.pathname.toLowerCase();
  var isGuest = path.indexOf('/guest/') >= 0;
  var isStudent = path.indexOf('/student/') >= 0;

  document.querySelectorAll('a').forEach(function (a) {
    var label = text(a).toLowerCase();
    var href = a.getAttribute('href');
    if (isStudent && href) {
      var studentRoutes = ['Explore','Compare','About','Contact','PropertyDetails'];
      studentRoutes.forEach(function(page){ if (href.indexOf('../Guest/' + page + '.aspx') >= 0) a.setAttribute('href', page + '.aspx'); });
      href = a.getAttribute('href');
    }
    if (href && href !== '#') return;
    if (label === 'view' && isStudent) a.href = 'BookingDetails.aspx';
    else if (label.indexOf('view details') >= 0) a.href = isStudent ? '../Guest/PropertyDetails.aspx' : (isGuest ? 'PropertyDetails.aspx' : '#');
    else if (label.indexOf('compare') >= 0) a.href = isStudent ? '../Guest/Compare.aspx' : (isGuest ? 'Compare.aspx' : '#');
    else if (label.indexOf('view all') >= 0 || label.indexOf('find near my college') >= 0) a.href = isGuest ? 'Explore.aspx' : '../Guest/Explore.aspx';
    else if (label === 'privacy policy' || label === 'terms & conditions') a.href = isGuest ? 'About.aspx' : '../Guest/About.aspx';
  });

  var loginBox = document.querySelector('.auth-box');
  if (loginBox) {
    var selectedRole = 'Student';
    var tabs = loginBox.querySelectorAll('.role-tabs button');
    var submit = loginBox.querySelector('button.submit');
    tabs.forEach(function (tab) {
      tab.addEventListener('click', function () {
        selectedRole = text(tab); tabs.forEach(function(x){x.classList.remove('selected');});
        tab.classList.add('selected'); submit.textContent = 'Sign In as ' + selectedRole;
      });
    });
    if (tabs[0]) tabs[0].classList.add('selected');
    [submit, loginBox.querySelector('button.demo')].forEach(function (btn) {
      if (!btn) return; btn.type = 'button'; btn.addEventListener('click', function () {
        go(selectedRole === 'Owner' ? rolePath('Owner','Dashboard') : rolePath('Student','Home'));
      });
    });
    var admin = Array.from(loginBox.querySelectorAll('a')).find(function(a){return text(a).indexOf('Admin Login') >= 0;});
    if (admin) admin.href = '../Admin/Login.aspx';
  }

  var register = document.querySelector('.register-page');
  if (register) {
    var account = 'Student';
    var choices = register.querySelectorAll('.account-types button');
    choices.forEach(function (choice) { choice.addEventListener('click', function () {
      account = choice.querySelector('b').textContent.trim(); choices.forEach(function(x){x.classList.remove('selected');}); choice.classList.add('selected');
      var college = register.querySelector('input[placeholder="Your college name"]');
      if (college) college.closest('label').style.display = account === 'Owner' ? 'none' : '';
    }); });
    if (choices[0]) choices[0].classList.add('selected');
    var create = register.querySelector('button.submit');
    if (create) { create.type='button'; create.addEventListener('click', function(){ notice(account + ' account form submitted (GUI demo).'); setTimeout(function(){go('Login.aspx');},700); }); }
  }

  document.querySelectorAll('button').forEach(function (btn) {
    if (btn.dataset.wired || btn.closest('.role-tabs,.account-types') || btn.classList.contains('submit') || btn.classList.contains('demo') || btn.classList.contains('menu-toggle') || btn.classList.contains('faq-question')) return;
    var label = text(btn);
    if (/Send Accommodation Request/i.test(label)) { btn.type='button'; btn.addEventListener('click',function(){go(isStudent ? 'Requests.aspx' : 'Login.aspx');}); return; }
    if (/View Details/i.test(label) && isStudent) { btn.type='button'; btn.addEventListener('click',function(){go('BookingDetails.aspx');}); return; }
    if (/Cancel Request|Delete|Remove|Reject|Block|Deactivate/i.test(label)) { btn.type='button'; btn.addEventListener('click',function(){if(confirm(label + '?')){notice(label + ' completed in GUI demo.');}}); return; }
    if (/Accept|Approve|Unblock|Save|Update|Submit|Post|Add Room|Add Property|Mark all/i.test(label)) { btn.type='button'; btn.addEventListener('click',function(){notice(label + ' completed in GUI demo.');}); }
  });
})();
