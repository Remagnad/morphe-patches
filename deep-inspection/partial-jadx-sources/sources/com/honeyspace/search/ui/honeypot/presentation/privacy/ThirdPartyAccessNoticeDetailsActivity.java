package com.honeyspace.search.ui.honeypot.presentation.privacy;

import android.os.Bundle;
import android.view.MenuItem;
import android.view.View;
import android.webkit.WebSettings;
import android.webkit.WebView;
import androidx.appcompat.app.a;
import androidx.appcompat.widget.Toolbar;
import com.google.api.client.googleapis.media.MediaHttpDownloader;
import com.honeyspace.common.constants.ParserConstants;
import com.sec.android.app.launcher.R;
import f.b;
import gi.k;
import u9.t;

/* JADX INFO: loaded from: classes.dex */
public final class ThirdPartyAccessNoticeDetailsActivity extends a {

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final /* synthetic */ int f6362i = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public WebView f6363e;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final t f6364h = new t(1, this);

    @Override // android.app.Activity
    public final void finish() {
        super.finish();
        overridePendingTransition(0, 0);
    }

    @Override // androidx.fragment.app.d0, androidx.activity.i, n0.m, android.app.Activity
    public final void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.activity_privacy_policy_details_layout);
        View viewFindViewById = findViewById(R.id.tool_bar);
        k.l(viewFindViewById, "findViewById(R.id.tool_bar)");
        setSupportActionBar((Toolbar) viewFindViewById);
        b supportActionBar = getSupportActionBar();
        if (supportActionBar != null) {
            supportActionBar.u(R.string.third_party_access_notice);
            supportActionBar.n(true);
            supportActionBar.r(true);
            supportActionBar.o();
        }
        WebView webView = (WebView) findViewById(R.id.web_view);
        webView.setScrollBarStyle(MediaHttpDownloader.MAXIMUM_CHUNK_SIZE);
        webView.setScrollbarFadingEnabled(true);
        WebSettings settings = webView.getSettings();
        settings.setUseWideViewPort(true);
        settings.setDomStorageEnabled(true);
        settings.setCacheMode(2);
        settings.setJavaScriptEnabled(true);
        settings.setLoadWithOverviewMode(true);
        webView.setWebViewClient(this.f6364h);
        webView.loadUrl("file:///android_asset/privacy/third_party_access_notice.html");
        this.f6363e = webView;
    }

    @Override // androidx.appcompat.app.a, androidx.fragment.app.d0, android.app.Activity
    public final void onDestroy() {
        super.onDestroy();
        WebView webView = this.f6363e;
        if (webView != null) {
            webView.stopLoading();
            webView.setWebChromeClient(null);
            webView.loadUrl("about:blank");
            webView.removeAllViews();
            webView.destroy();
        }
        this.f6363e = null;
    }

    @Override // android.app.Activity
    public final boolean onOptionsItemSelected(MenuItem menuItem) {
        k.m(menuItem, ParserConstants.TAG_ITEM);
        if (menuItem.getItemId() == 16908332) {
            finish();
        }
        return super.onOptionsItemSelected(menuItem);
    }
}
