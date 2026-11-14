<?php
declare(strict_types=1);

require_once __DIR__ . DIRECTORY_SEPARATOR . '_auth.php';

if (!function_exists('h')) {
    function h(?string $s): string { return htmlspecialchars((string)$s, ENT_QUOTES | ENT_SUBSTITUTE, 'UTF-8'); }
}

$active = $active ?? '';
$user = current_user();
?>
<header class="site-header" id="top">
  <div class="container header-inner">
    <a href="index.php" class="logo logo--mark">
      <img class="logo__img" src="assets/images/logo-national-print-solution.svg" width="48" height="48" alt="" />
      <span class="logo__text">National <span>Print Solution</span></span>
    </a>
    <nav class="nav" aria-label="Primary">
      <button class="nav__toggle" type="button" aria-expanded="false" aria-controls="nav-menu" aria-label="Open menu">
        <span></span><span></span><span></span>
      </button>
      <ul class="nav__list" id="nav-menu">
        <li><a class="nav__link <?php echo $active === 'home' ? 'nav__link--active' : ''; ?>" href="index.php" data-i18n="nav.home">Home</a></li>
        <li><a class="nav__link <?php echo $active === 'about' ? 'nav__link--active' : ''; ?>" href="about.php" data-i18n="nav.about">About</a></li>
        <li><a class="nav__link <?php echo $active === 'products' ? 'nav__link--active' : ''; ?>" href="products.php" data-i18n="nav.products">Products</a></li>
        <li><a class="nav__link <?php echo $active === 'clients' ? 'nav__link--active' : ''; ?>" href="clients.php" data-i18n="nav.clients">Clients</a></li>
        <li><a class="nav__link <?php echo $active === 'faq' ? 'nav__link--active' : ''; ?>" href="faq.php" data-i18n="nav.faq">FAQ</a></li>
        <li><a class="nav__link <?php echo $active === 'contact' ? 'nav__link--active' : ''; ?>" href="contact.php" data-i18n="nav.contact">Contact</a></li>

        <?php if (!$user): ?>
          <li><a class="nav__link" href="register.php" data-i18n="nav.create_account">Create account</a></li>
          <li><a class="nav__link" href="login.php" data-i18n="nav.sign_in">Sign in</a></li>
        <?php else: ?>
          <?php if (($user['role'] ?? '') === 'admin'): ?>
            <li><a class="nav__link" href="admin/" data-i18n="nav.admin">Admin</a></li>
          <?php else: ?>
            <li><a class="nav__link" href="account.php" data-i18n="nav.my_account">My account</a></li>
          <?php endif; ?>
          <li>
            <form method="post" action="logout.php" style="margin:0">
              <button type="submit" class="nav__link" style="background:none;border:none;padding:0;cursor:pointer" data-i18n="nav.logout">Logout</button>
            </form>
          </li>
        <?php endif; ?>

        <li class="nav__tools">
          <div class="nav__controls">
            <label class="control-label" for="lang-switch" data-i18n="controls.language">Language</label>
            <select id="lang-switch" class="control-select" aria-label="Language switcher">
              <option value="en" data-i18n="lang.english">English</option>
              <option value="hi" data-i18n="lang.hindi">हिन्दी</option>
              <option value="gu" data-i18n="lang.gujarati">ગુજરાતી</option>
            </select>
          </div>
        </li>
        <li>
          <a class="btn btn--gold" href="https://wa.me/919898223383?text=Hello%20National%20Print%20Solution%2C%20I%20would%20like%20to%20enquire." target="_blank" rel="noopener noreferrer" data-i18n="nav.enquire_now">Enquire Now</a>
        </li>
      </ul>
    </nav>
  </div>
</header>

