.class public final Lu9/u;
.super Lu9/h;
.source "SourceFile"


# instance fields
.field public final j:Ld9/n1;

.field public k:Z

.field public l:Landroid/webkit/WebView;

.field public final m:Lu9/t;


# direct methods
.method public constructor <init>(Ld9/n1;)V
    .locals 1

    invoke-direct {p0, p1}, Lu9/h;-><init>(Landroidx/databinding/ViewDataBinding;)V

    iput-object p1, p0, Lu9/u;->j:Ld9/n1;

    new-instance p1, Lu9/t;

    const/4 v0, 0x0

    invoke-direct {p1, v0, p0}, Lu9/t;-><init>(ILjava/lang/Object;)V

    iput-object p1, p0, Lu9/u;->m:Lu9/t;

    return-void
.end method


# virtual methods
.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "WebSearchCardItemViewHolder"

    return-object p0
.end method

.method public final q()Landroidx/databinding/ViewDataBinding;
    .locals 0

    iget-object p0, p0, Lu9/u;->j:Ld9/n1;

    return-object p0
.end method

.method public final r()Landroid/widget/ImageView;
    .locals 0

    const/4 p0, 0x0

    return-object p0
.end method

.method public final t(Lu9/c;Lkotlinx/coroutines/CoroutineScope;)V
    .locals 5

    const-string p2, "item"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lu9/u;->l:Landroid/webkit/WebView;

    iget-object v0, p0, Lu9/u;->j:Ld9/n1;

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Landroid/webkit/WebView;->stopLoading()V

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    invoke-virtual {p2, v1}, Landroid/webkit/WebView;->setDownloadListener(Landroid/webkit/DownloadListener;)V

    invoke-virtual {p2}, Landroid/webkit/WebView;->destroy()V

    iget-object p2, v0, Ld9/n1;->e:Landroidx/cardview/widget/CardView;

    iget-object v1, p0, Lu9/u;->l:Landroid/webkit/WebView;

    invoke-virtual {p2, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_0
    new-instance p2, Landroid/webkit/WebView;

    new-instance v1, Landroid/view/ContextThemeWrapper;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x10302e3

    invoke-direct {v1, v2, v3}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-direct {p2, v1}, Landroid/webkit/WebView;-><init>(Landroid/content/Context;)V

    iget-object v1, p0, Lu9/u;->m:Lu9/t;

    invoke-virtual {p2, v1}, Landroid/webkit/WebView;->setWebViewClient(Landroid/webkit/WebViewClient;)V

    const/4 v1, 0x0

    invoke-virtual {p2, v1}, Landroid/view/View;->setVerticalScrollBarEnabled(Z)V

    const/4 v2, 0x1

    invoke-virtual {p2, v2}, Landroid/view/View;->setHorizontalScrollBarEnabled(Z)V

    invoke-virtual {p2}, Landroid/webkit/WebView;->getSettings()Landroid/webkit/WebSettings;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/webkit/WebSettings;->setMixedContentMode(I)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setDomStorageEnabled(Z)V

    const/4 v4, 0x2

    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setCacheMode(I)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setJavaScriptEnabled(Z)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setOffscreenPreRaster(Z)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setUseWideViewPort(Z)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setLoadWithOverviewMode(Z)V

    const/16 v4, 0x64

    invoke-virtual {v3, v4}, Landroid/webkit/WebSettings;->setTextZoom(I)V

    invoke-virtual {v3, v2}, Landroid/webkit/WebSettings;->setAlgorithmicDarkeningAllowed(Z)V

    invoke-static {}, Landroid/webkit/CookieManager;->getInstance()Landroid/webkit/CookieManager;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/webkit/CookieManager;->setAcceptCookie(Z)V

    invoke-virtual {v3, p2, v2}, Landroid/webkit/CookieManager;->setAcceptThirdPartyCookies(Landroid/webkit/WebView;Z)V

    new-instance v2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x1

    invoke-direct {v2, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v0, v0, Ld9/n1;->e:Landroidx/cardview/widget/CardView;

    invoke-virtual {v0, p2, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object p2, p0, Lu9/u;->l:Landroid/webkit/WebView;

    invoke-virtual {p0, v1}, Lu9/u;->y(Z)V

    iget-object p1, p1, Lu9/c;->j:Ljava/lang/String;

    if-eqz p1, :cond_1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_1

    iput-boolean v1, p0, Lu9/u;->k:Z

    iget-object p0, p0, Lu9/u;->l:Landroid/webkit/WebView;

    if-eqz p0, :cond_1

    invoke-virtual {p0, p1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public final v(Lu9/c;)V
    .locals 1

    const-string v0, "cardItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p0, p0, Lu9/u;->j:Ld9/n1;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final w(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final y(Z)V
    .locals 5

    iget-object v0, p0, Lu9/u;->j:Ld9/n1;

    invoke-virtual {v0}, Landroidx/databinding/ViewDataBinding;->getRoot()Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, v0, Ld9/n1;->h:Landroid/widget/ProgressBar;

    const/16 v3, 0x8

    if-eqz p1, :cond_0

    move v4, v3

    goto :goto_0

    :cond_0
    move v4, v2

    :goto_0
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, v0, Ld9/n1;->i:Landroid/view/View;

    if-eqz p1, :cond_1

    move v1, v3

    goto :goto_1

    :cond_1
    move v1, v2

    :goto_1
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object p0, p0, Lu9/u;->l:Landroid/webkit/WebView;

    if-nez p0, :cond_2

    goto :goto_3

    :cond_2
    if-eqz p1, :cond_3

    goto :goto_2

    :cond_3
    move v2, v3

    :goto_2
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    :goto_3
    return-void
.end method
