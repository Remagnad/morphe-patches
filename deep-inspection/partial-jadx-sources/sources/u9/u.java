package u9;

import android.R;
import android.text.TextUtils;
import android.view.ContextThemeWrapper;
import android.webkit.CookieManager;
import android.webkit.WebSettings;
import android.webkit.WebView;
import android.widget.FrameLayout;
import android.widget.ImageView;
import androidx.databinding.ViewDataBinding;
import com.honeyspace.common.constants.ParserConstants;
import d9.n1;
import kotlinx.coroutines.CoroutineScope;

/* JADX INFO: loaded from: classes.dex */
public final class u extends h {

    /* JADX INFO: renamed from: j, reason: collision with root package name */
    public final n1 f23778j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f23779k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public WebView f23780l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final t f23781m;

    public u(n1 n1Var) {
        super(n1Var);
        this.f23778j = n1Var;
        this.f23781m = new t(0, this);
    }

    @Override // com.honeyspace.common.log.LogTag
    public final String getTag() {
        return "WebSearchCardItemViewHolder";
    }

    @Override // u9.h
    public final ViewDataBinding q() {
        return this.f23778j;
    }

    @Override // u9.h
    public final ImageView r() {
        return null;
    }

    @Override // u9.h
    public final void t(c cVar, CoroutineScope coroutineScope) {
        gi.k.m(cVar, ParserConstants.TAG_ITEM);
        WebView webView = this.f23780l;
        n1 n1Var = this.f23778j;
        if (webView != null) {
            webView.stopLoading();
            webView.setWebChromeClient(null);
            webView.setDownloadListener(null);
            webView.destroy();
            n1Var.f8533e.removeView(this.f23780l);
        }
        WebView webView2 = new WebView(new ContextThemeWrapper(n1Var.getRoot().getContext(), R.style.Theme.DeviceDefault.DayNight));
        webView2.setWebViewClient(this.f23781m);
        webView2.setVerticalScrollBarEnabled(false);
        webView2.setHorizontalScrollBarEnabled(true);
        WebSettings settings = webView2.getSettings();
        settings.setMixedContentMode(0);
        settings.setDomStorageEnabled(true);
        settings.setCacheMode(2);
        settings.setJavaScriptEnabled(true);
        settings.setOffscreenPreRaster(true);
        settings.setUseWideViewPort(true);
        settings.setLoadWithOverviewMode(true);
        settings.setTextZoom(100);
        settings.setAlgorithmicDarkeningAllowed(true);
        CookieManager cookieManager = CookieManager.getInstance();
        cookieManager.setAcceptCookie(true);
        cookieManager.setAcceptThirdPartyCookies(webView2, true);
        n1Var.f8533e.addView(webView2, new FrameLayout.LayoutParams(-1, -1));
        this.f23780l = webView2;
        y(false);
        String str = cVar.f23716j;
        if (str == null || TextUtils.isEmpty(str)) {
            return;
        }
        this.f23779k = false;
        WebView webView3 = this.f23780l;
        if (webView3 != null) {
            webView3.loadUrl(str);
        }
    }

    @Override // u9.h
    public final void v(c cVar) {
        gi.k.m(cVar, "cardItem");
        this.f23778j.getClass();
    }

    @Override // u9.h
    public final void w(String str) {
    }

    public final void y(boolean z2) {
        n1 n1Var = this.f23778j;
        n1Var.getRoot().setVisibility(0);
        n1Var.f8534h.setVisibility(z2 ? 8 : 0);
        n1Var.f8535i.setVisibility(z2 ? 8 : 0);
        WebView webView = this.f23780l;
        if (webView == null) {
            return;
        }
        webView.setVisibility(z2 ? 0 : 8);
    }
}
