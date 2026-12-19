package u9;

import android.content.ActivityNotFoundException;
import android.content.Context;
import android.content.Intent;
import android.graphics.Bitmap;
import android.net.Uri;
import android.util.Log;
import android.webkit.WebResourceError;
import android.webkit.WebResourceRequest;
import android.webkit.WebView;
import android.webkit.WebViewClient;
import com.honeyspace.search.ui.honeypot.presentation.privacy.ThirdPartyAccessNoticeDetailsActivity;
import com.sec.android.app.launcher.R;

/* JADX INFO: loaded from: classes.dex */
public final class t extends WebViewClient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23776a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f23777b;

    public /* synthetic */ t(int i6, Object obj) {
        this.f23776a = i6;
        this.f23777b = obj;
    }

    @Override // android.webkit.WebViewClient
    public final void onPageFinished(WebView webView, String str) {
        int i6 = this.f23776a;
        Object obj = this.f23777b;
        switch (i6) {
            case 0:
                super.onPageFinished(webView, str);
                ((u) obj).f23779k = true;
                Log.i("WebSearchCardItemViewHolder", "web page load finished");
                break;
            default:
                gi.k.m(webView, "view");
                gi.k.m(str, "url");
                super.onPageFinished(webView, str);
                ThirdPartyAccessNoticeDetailsActivity thirdPartyAccessNoticeDetailsActivity = (ThirdPartyAccessNoticeDetailsActivity) obj;
                int i10 = ThirdPartyAccessNoticeDetailsActivity.f6362i;
                String string = thirdPartyAccessNoticeDetailsActivity.getString(R.string.third_party_access_notice);
                String string2 = thirdPartyAccessNoticeDetailsActivity.getString(R.string.legal_please_read_carefully_before_using_msg);
                String string3 = thirdPartyAccessNoticeDetailsActivity.getString(R.string.legal_service_provider);
                String string4 = thirdPartyAccessNoticeDetailsActivity.getString(R.string.legal_data_required_permissions);
                String string5 = thirdPartyAccessNoticeDetailsActivity.getString(R.string.legal_purpose);
                String string6 = thirdPartyAccessNoticeDetailsActivity.getString(R.string.legal_service_providers_terms_and_conditions_privacy_policy);
                StringBuilder sbM = i4.e.m("javascript:(function(){document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('THIRD_PARTY_ACCESS_NOTICE_TITLE','", string, "');document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('THIRD_PARTY_ACCESS_NOTICE_CONTENT','", string2, "');document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('SERVICE_PROVIDER','");
                android.support.v4.media.e.A(sbM, string3, "');document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('DATA_REQUIRED_PERMISSION','", string4, "');document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('PURPOSE','");
                sbM.append(string5);
                sbM.append("');document.getElementsByTagName('body')[0].innerHTML=document.getElementsByTagName('body')[0].innerHTML.replace('TERMS_AND_CONDITIONS','");
                sbM.append(string6);
                sbM.append("');})()");
                webView.loadUrl(sbM.toString());
                break;
        }
    }

    @Override // android.webkit.WebViewClient
    public final void onPageStarted(WebView webView, String str, Bitmap bitmap) {
        switch (this.f23776a) {
            case 0:
                super.onPageStarted(webView, str, bitmap);
                ((u) this.f23777b).y(true);
                Log.i("WebSearchCardItemViewHolder", "web page load started");
                break;
            default:
                super.onPageStarted(webView, str, bitmap);
                break;
        }
    }

    @Override // android.webkit.WebViewClient
    public final void onReceivedError(WebView webView, WebResourceRequest webResourceRequest, WebResourceError webResourceError) {
        switch (this.f23776a) {
            case 0:
                super.onReceivedError(webView, webResourceRequest, webResourceError);
                u uVar = (u) this.f23777b;
                uVar.getClass();
                Log.e("WebSearchCardItemViewHolder", "onReceivedError: error = " + ((Object) (webResourceError != null ? webResourceError.getDescription() : null)));
                if (!uVar.f23779k && webResourceRequest != null && webResourceRequest.isForMainFrame()) {
                    uVar.f23778j.getRoot().setVisibility(8);
                    break;
                }
                break;
            default:
                super.onReceivedError(webView, webResourceRequest, webResourceError);
                break;
        }
    }

    @Override // android.webkit.WebViewClient
    public final boolean shouldOverrideUrlLoading(WebView webView, WebResourceRequest webResourceRequest) {
        Context context;
        switch (this.f23776a) {
            case 0:
                if (webView != null) {
                    webView.stopLoading();
                }
                String strValueOf = String.valueOf(webResourceRequest != null ? webResourceRequest.getUrl() : null);
                if (dn.n.h0(strValueOf, "&nav=1", false)) {
                    strValueOf = dn.n.y0(strValueOf, "&nav=1", "");
                }
                ((u) this.f23777b).getClass();
                Log.d("WebSearchCardItemViewHolder", "loading url ".concat(strValueOf));
                try {
                    Intent intent = new Intent("android.intent.action.VIEW", Uri.parse(strValueOf));
                    intent.addFlags(268435456);
                    if (webView != null && (context = webView.getContext()) != null) {
                        context.startActivity(intent);
                    }
                } catch (ActivityNotFoundException unused) {
                    Log.e("WebSearchCardItemViewHolder", "Invalid URL " + (webResourceRequest != null ? webResourceRequest.getUrl() : null));
                }
                break;
        }
        return super.shouldOverrideUrlLoading(webView, webResourceRequest);
    }
}
