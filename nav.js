document.addEventListener('DOMContentLoaded', function () {
    var toggle = document.querySelector('.nav-toggle');
    var links = document.querySelector('.nav-links');

    if (toggle && links) {
        toggle.addEventListener('click', function () {
            var isOpen = links.classList.toggle('open');
            toggle.setAttribute('aria-expanded', isOpen ? 'true' : 'false');
        });

        links.querySelectorAll('a:not([href="#"])').forEach(function (link) {
            link.addEventListener('click', function () {
                links.classList.remove('open');
                toggle.setAttribute('aria-expanded', 'false');
            });
        });
    }

    var yearEl = document.getElementById('year');
    if (yearEl) yearEl.textContent = new Date().getFullYear();
});

// Conversion tracking (GA4). `download_click` is the key event for app installs.
// Parameters: product (screener | backtester), store (google_play | app_store |
// microsoft_store), page_type (see bitlogicPageType). No personal data is sent;
// country comes from GA4's own geography reports.
var BITLOGIC_COMPARISON = ['free-tradingview-alternative-crypto-alerts', 'bitlogic-vs-tradingview-vs-3commas',
    'tradingview-strategy-tester-alternative'];
var BITLOGIC_EXCHANGE = ['binance-crypto-screener', 'binance-us-screener', 'bitstamp-screener-alerts',
    'bybit-futures-screener', 'coinbase-custom-alerts', 'crypto-alerts-for-us-traders', 'kraken-crypto-screener',
    'krypto-screener-mit-alarmen', 'kucoin-altcoin-screener', 'okx-crypto-screener', 'upbit-screener-korean-market',
    'valr-crypto-screener', 'how-to-screen-crypto-on-coindcx', 'crypto-screener-india-coindcx'];
var BITLOGIC_BACKTESTING = ['what-is-backtesting-without-coding', 'how-much-data-and-trades-for-backtesting',
    'good-win-rate-profit-factor-sharpe-drawdown', 'why-backtest-wins-but-loses-live',
    'stop-loss-take-profit-best-indicators', 'walk-forward-out-of-sample-testing', 'paper-trading-vs-backtesting',
    'crypto-backtester', 'no-code-crypto-backtesting', 'crypto-strategy-optimizer-walk-forward-testing'];

// Spanish pages live under /es/ and use the same page types as their English twins.
BITLOGIC_COMPARISON.push('alternativa-tradingview-gratis', 'alternativa-strategy-tester-tradingview');
BITLOGIC_EXCHANGE.push('screener-binance', 'screener-futuros-bybit', 'screener-okx', 'screener-kucoin',
    'screener-kraken', 'alertas-coinbase', 'screener-bitstamp', 'alertas-cripto-estados-unidos', 'screener-binance-us',
    'screener-upbit');
BITLOGIC_BACKTESTING.push('backtesting-criptomonedas-sin-codigo', 'profit-factor-sharpe-drawdown',
    'por-que-backtest-falla-en-real', 'walk-forward-fuera-de-muestra', 'paper-trading-o-backtesting',
    'cuantos-datos-operaciones-backtesting', 'stop-loss-take-profit-indicadores', 'que-es-backtesting',
    'optimizador-estrategias-cripto');

// German (/de/) and Turkish (/tr/) pages, same idea.
BITLOGIC_COMPARISON.push('tradingview-alternative-kostenlos', 'ucretsiz-tradingview-alternatifi');
BITLOGIC_EXCHANGE.push('binance-tarayici', 'binance-screener', 'bybit-vadeli-tarayici', 'kraken-screener', 'okx-screener', 'kucoin-screener', 'kraken-tarayici', 'okx-tarayici', 'kucoin-tarayici');
BITLOGIC_BACKTESTING.push('krypto-backtesting-ohne-code', 'kodsuz-kripto-backtest', 'was-ist-backtesting', 'walk-forward-test',
    'backtest-nedir', 'walk-forward-testi', 'warum-backtest-live-verliert', 'wie-viele-daten-trades-backtesting',
    'paper-trading-oder-backtesting', 'backtest-neden-gercekte-kaybeder', 'backtest-icin-kac-islem-gerekir',
    'paper-trading-mi-backtest-mi', 'stop-loss-take-profit-indikatoren', 'krypto-strategie-optimierer',
    'zarar-durdur-kar-al-indikatorler', 'kripto-strateji-optimizasyonu');
BITLOGIC_COMPARISON.push('tradingview-strategy-tester-alternatifi');

// Portuguese (/pt/) and French (/fr/): the Portuguese comparison page shares its slug with the Spanish one.
BITLOGIC_COMPARISON.push('alternative-tradingview-gratuite', 'gratis-tradingview-alternatief', 'gratis-tradingview-alternativ', 'tradingview-alternative');

// The other guides in Portuguese, French, Dutch, Danish, Norwegian and Chinese.
BITLOGIC_COMPARISON.push('alternative-strategy-tester-tradingview', 'tradingview-strategy-tester-alternatief', 'alternativ-til-tradingview-strategy-tester');
BITLOGIC_EXCHANGE.push('screener-futures-bybit');
BITLOGIC_BACKTESTING.push('backtesting-cripto-sem-codigo', 'o-que-e-backtesting', 'teste-walk-forward',
    'por-que-backtest-falha-ao-vivo', 'quantos-dados-e-operacoes-backtest', 'paper-trading-ou-backtesting',
    'otimizador-estrategias-cripto', 'backtesting-crypto-sans-code', 'qu-est-ce-que-le-backtesting',
    'test-walk-forward', 'pourquoi-backtest-echoue-en-reel', 'combien-de-donnees-et-trades-backtest',
    'stop-loss-take-profit-indicateurs', 'optimiseur-strategie-crypto', 'crypto-backtesten-zonder-code',
    'wat-is-backtesten', 'waarom-backtest-live-faalt', 'hoeveel-data-en-trades-backtest',
    'paper-trading-of-backtesten', 'stop-loss-take-profit-indicatoren', 'crypto-strategie-optimaliseren',
    'krypto-backtesting-uden-kode', 'hvad-er-backtesting', 'hvorfor-backtest-fejler-live',
    'hvor-mange-data-og-handler-backtest', 'paper-trading-eller-backtesting', 'stop-loss-take-profit-indikatorer',
    'optimering-af-kryptostrategi', 'krypto-backtesting-uten-kode', 'hva-er-backtesting',
    'hvorfor-backtest-svikter-live', 'hvor-mye-data-og-handler-backtest', 'optimalisere-kryptostrategi',
    'what-is-backtesting', 'walk-forward-testing', 'why-backtest-fails-live',
    'how-much-data-for-backtesting', 'stop-loss-take-profit-indicators', 'crypto-strategy-optimizer');
BITLOGIC_EXCHANGE.push('alertas-cripto-eua', 'alertes-coinbase', 'alertes-crypto-etats-unis',
    'coinbase-alerts', 'bitstamp-screener', 'upbit-screener',
    'crypto-alerts-vs', 'coinbase-alarmer', 'kryptoalarmer-usa',
    'coinbase-varsler', 'kryptovarsler-usa', 'us-crypto-alerts',
    'coinbase-alarme', 'krypto-alarme-usa', 'coinbase-alarmlari',
    'bitstamp-tarayici', 'binance-us-tarayici', 'upbit-tarayici',
    'abd-kripto-alarmlari');

function bitlogicPageType(path) {
    path = path.replace(/index\.html$/, '');
    if (path === '/' || /^\/(?:es|pt|fr|de|nl|da|no|tr|zh)\/$/.test(path)) return 'homepage';
    if (/^\/(crypto-screener|backtester|what-is-bitlogic|es\/(?:screener-criptomonedas-gratis|backtester|que-es-bitlogic)|pt\/(?:screener-criptomoedas-gratis|o-que-e-bitlogic)|fr\/(?:screener-crypto-gratuit|qu-est-ce-que-bitlogic)|de\/(?:krypto-screener-kostenlos|backtester|was-ist-bitlogic)|nl\/(?:gratis-crypto-screener|wat-is-bitlogic)|(?:da|no)\/(?:gratis-krypto-screener|hvad-er-bitlogic|hva-er-bitlogic)|zh\/(?:crypto-screener|what-is-bitlogic)|(?:pt|fr|nl|da|no|zh)\/backtester|tr\/(?:ucretsiz-kripto-tarayici|backtester|bitlogic-nedir))\//.test(path)) return 'product_page';
    // About and Support in the other languages (the English ones are 'other' too)
    if (/^\/[a-z]{2}\/(?:a-propos|about|assistance|bitlogic-hakkinda|destek|om-bitlogic|over-bitlogic|sobre-bitlogic|soporte|suporte|support|ueber-bitlogic)\/$/.test(path)) return 'other';
    var m = path.match(/^\/(?:blog|es|pt|fr|de|nl|da|no|tr|zh)\/([^\/]+)\//);
    if (!m) return 'other';
    var slug = m[1];
    if (BITLOGIC_COMPARISON.indexOf(slug) !== -1) return 'comparison';
    if (BITLOGIC_EXCHANGE.indexOf(slug) !== -1) return 'exchange_guide';
    if (BITLOGIC_BACKTESTING.indexOf(slug) !== -1) return 'backtesting_guide';
    return 'strategy_guide';
}

document.addEventListener('click', function (e) {
    var a = e.target.closest ? e.target.closest('a[href]') : null;
    if (!a || typeof window.gtag !== 'function') return;

    var href = a.getAttribute('href') || '';
    var params = { link_url: a.href, page_path: location.pathname, page_type: bitlogicPageType(location.pathname) };
    // Which app the store link is for (the Backtester has its own Store listing).
    // `app` is kept alongside `product` so older reports keep working.
    params.product = href.toUpperCase().indexOf('9NMV7F8CNQCQ') !== -1 ? 'backtester' : 'screener';
    params.app = params.product;

    if (href.indexOf('play.google.com') !== -1) {
        params.store = 'google_play';
        window.gtag('event', 'download_click', params);
    } else if (href.indexOf('apps.microsoft.com') !== -1) {
        params.store = 'microsoft_store';
        window.gtag('event', 'download_click', params);
    } else if (href.indexOf('apps.apple.com') !== -1) {
        params.store = 'app_store';
        window.gtag('event', 'download_click', params);
    } else if (href.charAt(0) !== '#' && /^\/crypto-screener\/(app\.html)?$/.test(a.pathname)) {
        window.gtag('event', 'web_screener_launch', params);
    }
});
