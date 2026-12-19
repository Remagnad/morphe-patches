.class public final Lg9/n0;
.super Lg9/f0;
.source "SourceFile"


# instance fields
.field public final A:I

.field public final B:I

.field public final C:Ljava/lang/String;

.field public D:I

.field public final k:Lcom/honeyspace/sdk/HoneySystemSource;

.field public final l:Ljava/lang/String;

.field public final m:Ljava/lang/String;

.field public final n:I

.field public final o:Ljava/lang/String;

.field public final p:Ljava/lang/String;

.field public final q:Ljava/lang/String;

.field public final r:Ljava/lang/String;

.field public final s:Ljava/lang/String;

.field public final t:Ljava/lang/String;

.field public final u:Ljava/lang/String;

.field public final v:Ljava/lang/String;

.field public final w:Ljava/lang/String;

.field public final x:I

.field public final y:I

.field public final z:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/honeyspace/sdk/HoneySystemSource;)V
    .locals 1

    const-string v0, "honeySystemSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-direct {p0, v0, p1}, Lg9/f0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iput-object p2, p0, Lg9/n0;->k:Lcom/honeyspace/sdk/HoneySystemSource;

    const-string p1, "SearchEngineAppStoreSamsung"

    iput-object p1, p0, Lg9/n0;->l:Ljava/lang/String;

    const-string p1, "sKeyword"

    iput-object p1, p0, Lg9/n0;->m:Ljava/lang/String;

    const/16 p1, 0x14

    iput p1, p0, Lg9/n0;->n:I

    const-string p1, "GT-I9300"

    iput-object p1, p0, Lg9/n0;->o:Ljava/lang/String;

    sget-object p1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    iput-object p1, p0, Lg9/n0;->p:Ljava/lang/String;

    const-string p1, "bestMatch"

    iput-object p1, p0, Lg9/n0;->q:Ljava/lang/String;

    const-string p1, ""

    iput-object p1, p0, Lg9/n0;->r:Ljava/lang/String;

    iput-object p1, p0, Lg9/n0;->s:Ljava/lang/String;

    const-string p1, "SFINDER"

    iput-object p1, p0, Lg9/n0;->t:Ljava/lang/String;

    const-string p1, "GALAXYAPPS"

    iput-object p1, p0, Lg9/n0;->u:Ljava/lang/String;

    const-string p1, "2302"

    iput-object p1, p0, Lg9/n0;->v:Ljava/lang/String;

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lg9/n0;->w:Ljava/lang/String;

    const/16 p1, 0x87

    iput p1, p0, Lg9/n0;->x:I

    const/4 p1, 0x1

    iput p1, p0, Lg9/n0;->y:I

    const/16 p1, 0x28

    iput p1, p0, Lg9/n0;->z:I

    const/16 p1, 0x1388

    iput p1, p0, Lg9/n0;->A:I

    iput p1, p0, Lg9/n0;->B:I

    const-string p1, "|"

    iput-object p1, p0, Lg9/n0;->C:Ljava/lang/String;

    return-void
.end method

.method public static l(Lc9/k;Lg9/v;)Landroid/content/Intent;
    .locals 4

    iget-object v0, p1, Lg9/v;->d:Lg9/a;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v0, v0, Lg9/a;->a:Z

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-eqz v0, :cond_1

    goto :goto_1

    :cond_1
    iget-boolean v0, p0, Lc9/k;->v:Z

    if-eqz v0, :cond_3

    iget-object p1, p1, Lg9/v;->a:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    iget-object p0, p0, Lc9/k;->o:Ljava/lang/String;

    invoke-virtual {p1, p0}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    if-eqz p0, :cond_2

    const p1, 0x10008000

    invoke-virtual {p0, p1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    goto :goto_3

    :cond_2
    :goto_1
    const/4 p0, 0x0

    goto :goto_3

    :cond_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object p0, p0, Lc9/k;->o:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "samsungapps://ProductDetail/"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string p0, "source"

    const-string v2, "sfinder"

    invoke-virtual {v0, p0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object p0, p1, Lg9/v;->d:Lg9/a;

    if-eqz p0, :cond_4

    iget-boolean v1, p0, Lg9/a;->a:Z

    :cond_4
    if-nez v1, :cond_5

    const-string p0, "form"

    const-string p1, "popup"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_2

    :cond_5
    const/high16 p0, 0x10000000

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    :goto_2
    const/16 p0, 0x20

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const p0, 0x4000020

    invoke-virtual {v0, p0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-object p0, v0

    :goto_3
    return-object p0
.end method

.method public static m(Lg9/v;DLjava/lang/String;ZZZ)Ljava/lang/String;
    .locals 4

    const-wide/16 v0, 0x0

    cmpg-double v0, p1, v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-eqz v0, :cond_1

    iget-object p0, p0, Lg9/v;->a:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const p1, 0x7f130269

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object p0

    const-string p1, "searchContext.context.re\u2026string.search_price_free)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_1
    double-to-int p0, p1

    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    const-string v0, " "

    if-eqz p4, :cond_2

    :try_start_0
    new-instance p0, Ljava/text/DecimalFormat;

    const-string v3, "0.00"

    invoke-direct {p0, v3}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1, p2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    const-string v3, "{\n                    va\u2026(price)\n                }"

    invoke-static {p0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-object p0, v0

    :cond_2
    :goto_1
    if-eqz p5, :cond_4

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result p5

    const/4 v3, 0x3

    if-le p5, v3, :cond_4

    :try_start_1
    new-instance p0, Ljava/text/DecimalFormat;

    const-string p5, "#,###"

    invoke-direct {p0, p5}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    if-eqz p4, :cond_3

    new-instance p0, Ljava/text/DecimalFormat;

    const-string p4, "#,##0.00"

    invoke-direct {p0, p4}, Ljava/text/DecimalFormat;-><init>(Ljava/lang/String;)V

    :cond_3
    invoke-virtual {p0, p1, p2}, Ljava/text/NumberFormat;->format(D)Ljava/lang/String;

    move-result-object p0

    const-string p1, "format.format(price)"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    :cond_4
    move-object v0, p0

    :catch_1
    const-string p0, "format(format, *args)"

    const/4 p1, 0x2

    const-string p2, "%s%s"

    if-eqz p6, :cond_5

    new-array p4, p1, [Ljava/lang/Object;

    aput-object p3, p4, v2

    aput-object v0, p4, v1

    invoke-static {p4, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_2

    :cond_5
    new-array p4, p1, [Ljava/lang/Object;

    aput-object v0, p4, v2

    aput-object p3, p4, v1

    invoke-static {p4, p1}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_2
    move-object p0, p1

    :goto_3
    return-object p0
.end method

.method public static n(Landroid/content/Context;Ljava/lang/String;)Z
    .locals 1

    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v0, 0x80

    invoke-virtual {p0, p1, v0}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    const/4 p0, 0x1

    return p0

    :catch_0
    const/4 p0, 0x0

    return p0
.end method


# virtual methods
.method public final d(Lg9/v;)Ljava/lang/Object;
    .locals 6

    iget-object v0, p1, Lg9/v;->c:Lkotlinx/coroutines/CoroutineScope;

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lg9/m0;

    const/4 p1, 0x0

    invoke-direct {v3, p0, p1}, Lg9/m0;-><init>(Lg9/n0;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    iget-object p0, p0, Lg9/f0;->j:Lkotlinx/coroutines/flow/MutableSharedFlow;

    return-object p0
.end method

.method public final g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 1

    iget-object p2, p0, Lg9/f0;->e:Ljava/lang/String;

    invoke-virtual {p1}, Lg9/v;->d()Z

    move-result v0

    if-nez v0, :cond_0

    new-instance p1, Lc9/w0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    const-string p2, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-direct {p1, p2, p0}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_0
    :try_start_0
    iget-object v0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-virtual {p0, p1, v0}, Lg9/n0;->k(Lg9/v;Ljava/lang/String;)Ljava/net/URL;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0, p1, v0}, Lg9/n0;->j(Lg9/v;Ljava/net/URL;)Lc9/w0;

    move-result-object p1

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1
    new-instance p1, Lc9/v0;

    iget-object v0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, p2, v0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return-object p0

    :catch_0
    new-instance p1, Lc9/v0;

    iget-object p0, p0, Lg9/f0;->h:Ljava/lang/String;

    invoke-direct {p1, p2, p0}, Lc9/v0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public final j(Lg9/v;Ljava/net/URL;)Lc9/w0;
    .locals 21

    move-object/from16 v1, p0

    const-string v2, "IOException: "

    iget-object v3, v1, Lg9/n0;->l:Ljava/lang/String;

    new-instance v4, Lc9/w0;

    const-string v5, "com.sec.android.app.samsungapps/com.sec.android.app.samsungapps.SamsungAppsMainActivity"

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v4, v5, v6}, Lc9/w0;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v5, "Y29tLnNlYy5hbmRyb2lkLmFwcC5zYW1zdW5nYXBwcw=="

    const/4 v6, 0x0

    invoke-static {v5, v6}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v5

    const-string v7, "decode(encoded, Base64.DEFAULT)"

    invoke-static {v5, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v7, Ljava/lang/String;

    sget-object v8, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v7, v5, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v4, v7}, Lc9/w0;->n(Ljava/lang/String;)V

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    const-string v7, "samsungapps://SearchResult/"

    invoke-static {v7}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    iget-object v7, v1, Lg9/n0;->m:Ljava/lang/String;

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v5, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const v7, 0x14000020

    invoke-virtual {v5, v7}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    invoke-virtual {v4, v5}, Lc9/w0;->p(Landroid/content/Intent;)V

    invoke-virtual/range {p0 .. p0}, Lg9/f0;->b()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lc9/w0;->o(Ljava/lang/String;)V

    const/4 v5, 0x0

    :try_start_0
    invoke-virtual/range {p2 .. p2}, Ljava/net/URL;->openConnection()Ljava/net/URLConnection;

    move-result-object v7

    const-string v8, "null cannot be cast to non-null type java.net.HttpURLConnection"

    invoke-static {v7, v8}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v7, Ljava/net/HttpURLConnection;
    :try_end_0
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_0 .. :try_end_0} :catch_f
    .catch Ljava/net/SocketException; {:try_start_0 .. :try_end_0} :catch_d
    .catch Ljava/net/SocketTimeoutException; {:try_start_0 .. :try_end_0} :catch_b
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_9
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    :try_start_1
    const-string v8, "GET"

    invoke-virtual {v7, v8}, Ljava/net/HttpURLConnection;->setRequestMethod(Ljava/lang/String;)V

    const-string v8, "Content-Type"

    const-string v9, "text/xml"

    invoke-virtual {v7, v8, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    iget v8, v1, Lg9/n0;->A:I

    invoke-virtual {v7, v8}, Ljava/net/URLConnection;->setConnectTimeout(I)V

    iget v8, v1, Lg9/n0;->B:I

    invoke-virtual {v7, v8}, Ljava/net/URLConnection;->setReadTimeout(I)V

    invoke-virtual {v7, v6}, Ljava/net/URLConnection;->setUseCaches(Z)V

    const-string v8, "52.18.34.211"

    invoke-virtual/range {p2 .. p2}, Ljava/net/URL;->getAuthority()Ljava/lang/String;

    move-result-object v9

    invoke-static {v8, v9}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    const-string v8, "Host"

    const-string v9, "vas.samsungapps.com"

    invoke-virtual {v7, v8, v9}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v1, v0

    goto/16 :goto_18

    :catch_0
    move-exception v0

    move-object v1, v0

    goto/16 :goto_f

    :catch_1
    move-exception v0

    move-object v1, v0

    goto/16 :goto_11

    :catch_2
    move-exception v0

    move-object v1, v0

    goto/16 :goto_13

    :catch_3
    move-exception v0

    move-object v1, v0

    goto/16 :goto_15

    :cond_0
    :goto_0
    invoke-virtual {v7}, Ljava/net/URLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v8
    :try_end_1
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_1 .. :try_end_1} :catch_3
    .catch Ljava/net/SocketException; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/net/SocketTimeoutException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :try_start_2
    invoke-static {}, Lorg/xmlpull/v1/XmlPullParserFactory;->newInstance()Lorg/xmlpull/v1/XmlPullParserFactory;

    move-result-object v9

    const-string v10, "newInstance()"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v9}, Lorg/xmlpull/v1/XmlPullParserFactory;->newPullParser()Lorg/xmlpull/v1/XmlPullParser;

    move-result-object v9

    const-string v10, "factory.newPullParser()"

    invoke-static {v9, v10}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v9, v8, v5}, Lorg/xmlpull/v1/XmlPullParser;->setInput(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->getEventType()I

    move-result v5

    new-instance v10, Lc9/k;

    invoke-direct {v10}, Lc9/k;-><init>()V

    const-string v11, ""
    :try_end_2
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_2 .. :try_end_2} :catch_8
    .catch Ljava/net/SocketException; {:try_start_2 .. :try_end_2} :catch_7
    .catch Ljava/net/SocketTimeoutException; {:try_start_2 .. :try_end_2} :catch_6
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_5
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    move-object v12, v10

    move-object/from16 v20, v11

    move v10, v6

    move v11, v10

    :goto_1
    const/4 v14, 0x1

    if-eq v5, v14, :cond_1b

    const-string v13, "parser.name"

    const/4 v15, 0x2

    if-eq v5, v15, :cond_b

    const/4 v15, 0x3

    if-eq v5, v15, :cond_2

    :cond_1
    move-object/from16 v14, p1

    goto/16 :goto_9

    :cond_2
    :try_start_3
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v13, "content"

    invoke-static {v5, v13}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-virtual {v12}, Lc9/k;->o()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    if-ne v10, v14, :cond_3

    move/from16 v17, v14

    goto :goto_2

    :cond_3
    const/4 v5, 0x0

    move/from16 v17, v5

    :goto_2
    if-ne v11, v14, :cond_4

    move/from16 v18, v14

    goto :goto_3

    :cond_4
    const/4 v5, 0x0

    move/from16 v18, v5

    :goto_3
    if-ne v6, v14, :cond_5

    move/from16 v19, v14

    goto :goto_4

    :cond_5
    const/4 v5, 0x0

    move/from16 v19, v5

    :goto_4
    move-object/from16 v13, p1

    move v5, v14

    move-wide v14, v15

    move-object/from16 v16, v20

    invoke-static/range {v13 .. v19}, Lg9/n0;->m(Lg9/v;DLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v14

    const-string v13, "Y"

    invoke-virtual {v12}, Lc9/k;->m()Ljava/lang/String;

    move-result-object v15

    invoke-static {v13, v15}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_9

    invoke-virtual {v12}, Lc9/k;->n()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v15

    if-ne v10, v5, :cond_6

    move/from16 v17, v5

    goto :goto_5

    :cond_6
    const/4 v13, 0x0

    move/from16 v17, v13

    :goto_5
    if-ne v11, v5, :cond_7

    move/from16 v18, v5

    goto :goto_6

    :cond_7
    const/4 v13, 0x0

    move/from16 v18, v13

    :goto_6
    if-ne v6, v5, :cond_8

    goto :goto_7

    :cond_8
    const/4 v5, 0x0

    :goto_7
    move/from16 v19, v5

    move-object/from16 v13, p1

    move-object v5, v14

    move-wide v14, v15

    move-object/from16 v16, v20

    invoke-static/range {v13 .. v19}, Lg9/n0;->m(Lg9/v;DLjava/lang/String;ZZZ)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v14

    if-nez v14, :cond_a

    iget-object v14, v1, Lg9/n0;->C:Ljava/lang/String;

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v14

    goto :goto_8

    :cond_9
    move-object v5, v14

    :cond_a
    move-object v14, v5

    :goto_8
    const-string v5, "<set-?>"

    invoke-static {v14, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object v14, v12, Lc9/k;->r:Ljava/lang/String;

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v12}, Lc9/k;->l()Ljava/lang/String;

    move-result-object v13

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "samsungapps://ProductDetail/"

    invoke-virtual {v14, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v13

    invoke-virtual {v5, v13}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    const-string v13, "source"

    const-string v14, "sfinder"

    invoke-virtual {v5, v13, v14}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 v13, 0x20

    invoke-virtual {v5, v13}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const v13, 0x14000020

    invoke-virtual {v5, v13}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v12, v5}, Lc9/i0;->j(Landroid/content/Intent;)V

    invoke-virtual/range {p1 .. p1}, Lg9/v;->b()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v12}, Lc9/k;->l()Ljava/lang/String;

    move-result-object v13

    invoke-static {v5, v13}, Lg9/n0;->n(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    invoke-virtual {v12, v5}, Lc9/k;->t(Z)V

    invoke-virtual {v12}, Lc9/k;->k()Lc9/a;

    move-result-object v5

    move-object/from16 v14, p1

    invoke-static {v12, v14}, Lg9/n0;->l(Lc9/k;Lg9/v;)Landroid/content/Intent;

    move-result-object v13

    invoke-virtual {v5, v13}, Lc9/a;->a(Landroid/content/Intent;)V

    invoke-virtual {v4}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v5

    iget v12, v1, Lg9/n0;->n:I

    if-ge v5, v12, :cond_1b

    new-instance v5, Lc9/k;

    invoke-direct {v5}, Lc9/k;-><init>()V

    move-object v12, v5

    goto/16 :goto_9

    :catchall_1
    move-exception v0

    move-object v1, v0

    goto/16 :goto_a

    :cond_b
    move-object/from16 v14, p1

    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v5}, Ljava/lang/String;->hashCode()I

    move-result v13
    :try_end_3
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_3 .. :try_end_3} :catch_8
    .catch Ljava/net/SocketException; {:try_start_3 .. :try_end_3} :catch_7
    .catch Ljava/net/SocketTimeoutException; {:try_start_3 .. :try_end_3} :catch_6
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_5
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    const-string v15, "parser.nextText()"

    sparse-switch v13, :sswitch_data_0

    goto/16 :goto_9

    :sswitch_0
    :try_start_4
    const-string v13, "currencyUnitPrecedes"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_c

    goto/16 :goto_9

    :cond_c
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v6

    goto/16 :goto_9

    :sswitch_1
    const-string v13, "currencyUnit"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_1a

    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    move-object/from16 v20, v5

    goto/16 :goto_9

    :sswitch_2
    const-string v13, "productImgUrl"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    goto/16 :goto_9

    :cond_d
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->v(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_3
    const-string v13, "versionCode"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_e

    goto/16 :goto_9

    :cond_e
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_4
    const-string v13, "discountFlag"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_f

    goto/16 :goto_9

    :cond_f
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->q(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_5
    const-string v13, "sellerName"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_10

    goto/16 :goto_9

    :cond_10
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->y(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_6
    const-string v13, "realContentSize"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_11

    goto/16 :goto_9

    :cond_11
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_7
    const-string v13, "price"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_12

    goto/16 :goto_9

    :cond_12
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->u(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_8
    const-string v13, "appID"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_13

    goto/16 :goto_9

    :cond_13
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->p(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_9
    const-string v13, "discountPrice"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_14

    goto/16 :goto_9

    :cond_14
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->r(Ljava/lang/String;)V

    goto/16 :goto_9

    :sswitch_a
    const-string v13, "IAPSupportYn"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_15

    goto :goto_9

    :cond_15
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->s(Ljava/lang/String;)V

    goto :goto_9

    :sswitch_b
    const-string v13, "rating"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_16

    goto :goto_9

    :cond_16
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    const/4 v13, 0x2

    int-to-float v13, v13

    div-float/2addr v5, v13

    invoke-virtual {v12, v5}, Lc9/k;->x(F)V

    goto :goto_9

    :sswitch_c
    const-string v13, "currencyUnitDivision"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_17

    goto :goto_9

    :cond_17
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v11

    goto :goto_9

    :sswitch_d
    const-string v13, "currencyUnitHasPenny"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_18

    goto :goto_9

    :cond_18
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5

    move v10, v5

    goto :goto_9

    :sswitch_e
    const-string v13, "productName"

    invoke-virtual {v5, v13}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_19

    goto :goto_9

    :cond_19
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->nextText()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5, v15}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12, v5}, Lc9/k;->w(Ljava/lang/String;)V

    :cond_1a
    :goto_9
    invoke-interface {v9}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v5

    goto/16 :goto_1

    :cond_1b
    invoke-virtual {v4}, Lc9/w0;->b()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v4, v1}, Lc9/w0;->i(I)V
    :try_end_4
    .catch Lorg/xmlpull/v1/XmlPullParserException; {:try_start_4 .. :try_end_4} :catch_8
    .catch Ljava/net/SocketException; {:try_start_4 .. :try_end_4} :catch_7
    .catch Ljava/net/SocketTimeoutException; {:try_start_4 .. :try_end_4} :catch_6
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v8, :cond_20

    :try_start_5
    invoke-virtual {v8}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    goto/16 :goto_17

    :catch_4
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    goto/16 :goto_17

    :catch_5
    move-exception v0

    move-object v1, v0

    goto :goto_b

    :catch_6
    move-exception v0

    move-object v1, v0

    goto :goto_c

    :catch_7
    move-exception v0

    move-object v1, v0

    goto :goto_d

    :catch_8
    move-exception v0

    move-object v1, v0

    goto :goto_e

    :goto_a
    move-object v5, v8

    goto/16 :goto_18

    :goto_b
    move-object v5, v8

    goto :goto_f

    :goto_c
    move-object v5, v8

    goto :goto_11

    :goto_d
    move-object v5, v8

    goto/16 :goto_13

    :goto_e
    move-object v5, v8

    goto/16 :goto_15

    :catchall_2
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    goto/16 :goto_18

    :catch_9
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    :goto_f
    :try_start_6
    const-string v6, "network error"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v6, 0x0

    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_0

    if-eqz v5, :cond_1c

    :try_start_7
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_a

    goto :goto_10

    :catch_a
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1c
    :goto_10
    if-eqz v7, :cond_21

    goto/16 :goto_17

    :catch_b
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    :goto_11
    :try_start_8
    const-string v6, "network is too late"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v6, 0x0

    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_0

    if-eqz v5, :cond_1d

    :try_start_9
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_c

    goto :goto_12

    :catch_c
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1d
    :goto_12
    if-eqz v7, :cond_21

    goto :goto_17

    :catch_d
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    :goto_13
    :try_start_a
    const-string v6, "network is unavailable"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v6, 0x0

    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_0

    if-eqz v5, :cond_1e

    :try_start_b
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_b
    .catch Ljava/io/IOException; {:try_start_b .. :try_end_b} :catch_e

    goto :goto_14

    :catch_e
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1e
    :goto_14
    if-eqz v7, :cond_21

    goto :goto_17

    :catch_f
    move-exception v0

    move-object v1, v0

    move-object v7, v5

    :goto_15
    :try_start_c
    const-string v6, "xml parsing error"

    invoke-static {v3, v6}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {v1}, Ljava/lang/Throwable;->getStackTrace()[Ljava/lang/StackTraceElement;

    move-result-object v1

    const/4 v6, 0x0

    aget-object v1, v1, v6

    invoke-virtual {v1}, Ljava/lang/StackTraceElement;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_0

    if-eqz v5, :cond_1f

    :try_start_d
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_d
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_10

    goto :goto_16

    :catch_10
    move-exception v0

    move-object v1, v0

    invoke-virtual {v1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_1f
    :goto_16
    if-eqz v7, :cond_21

    :cond_20
    :goto_17
    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_21
    return-object v4

    :goto_18
    if-eqz v5, :cond_22

    :try_start_e
    invoke-virtual {v5}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catch Ljava/io/IOException; {:try_start_e .. :try_end_e} :catch_11

    goto :goto_19

    :catch_11
    move-exception v0

    move-object v4, v0

    invoke-virtual {v4}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4, v3}, Landroid/support/v4/media/e;->y(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :cond_22
    :goto_19
    if-eqz v7, :cond_23

    invoke-virtual {v7}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_23
    throw v1

    :sswitch_data_0
    .sparse-switch
        -0x58eb53e6 -> :sswitch_e
        -0x54a0e981 -> :sswitch_d
        -0x466ea2fe -> :sswitch_c
        -0x37ea4e63 -> :sswitch_b
        -0x330f2814 -> :sswitch_a
        -0x8bf9378 -> :sswitch_9
        0x58b7efc -> :sswitch_8
        0x65fb149 -> :sswitch_7
        0xb04639c -> :sswitch_6
        0x12e266aa -> :sswitch_5
        0x20bb604d -> :sswitch_4
        0x290b12e5 -> :sswitch_3
        0x2cb8047b -> :sswitch_2
        0x3bebcd35 -> :sswitch_1
        0x56da2c02 -> :sswitch_0
    .end sparse-switch
.end method

.method public final k(Lg9/v;Ljava/lang/String;)Ljava/net/URL;
    .locals 9

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lf9/g2;

    invoke-direct {v0}, Lf9/g2;-><init>()V

    invoke-virtual {v0}, Lf9/g2;->f()Z

    move-result v0

    new-instance v1, Lf9/g2;

    invoke-direct {v1}, Lf9/g2;-><init>()V

    invoke-static {}, Lf9/g2;->a()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lf9/g2;

    invoke-direct {v2}, Lf9/g2;-><init>()V

    invoke-virtual {p1}, Lg9/v;->b()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lf9/g2;->c(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v5

    sub-long/2addr v3, v5

    invoke-static {v3, v4}, Ljava/lang/String;->valueOf(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Lf9/g2;

    invoke-direct {v4}, Lf9/g2;-><init>()V

    invoke-virtual {p1}, Lg9/v;->b()Landroid/content/Context;

    move-result-object v4

    iget-object v5, p0, Lg9/n0;->r:Ljava/lang/String;

    invoke-static {v4, v5}, Lf9/g2;->d(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lf9/g2;

    invoke-direct {v5}, Lf9/g2;-><init>()V

    invoke-virtual {p1}, Lg9/v;->b()Landroid/content/Context;

    move-result-object p1

    iget-object v5, p0, Lg9/n0;->s:Ljava/lang/String;

    invoke-static {p1, v5}, Lf9/g2;->e(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v5, Lf9/g2;

    invoke-direct {v5}, Lf9/g2;-><init>()V

    invoke-static {}, Lf9/g2;->b()Ljava/lang/String;

    move-result-object v5

    const-string v6, "ro.build.version.oneui"

    const/4 v7, 0x0

    invoke-static {v6, v7}, Landroid/os/SemSystemProperties;->getInt(Ljava/lang/String;I)I

    move-result v6

    if-eqz v0, :cond_0

    const-string v7, "http://52.18.34.211/mercury/myApps/display/searchAppList.as?"

    goto :goto_0

    :cond_0
    const-string v7, "http://vas.samsungapps.com/myApps/display/searchAppList.as?"

    :goto_0
    const-string v8, "keyword="

    invoke-static {v7, v8, p2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v7, "&imgWidth="

    invoke-static {p2, v7}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v7, p0, Lg9/n0;->x:I

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v7, "&alignOrder="

    invoke-static {p2, v7}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget-object v7, p0, Lg9/n0;->q:Ljava/lang/String;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    if-eqz v0, :cond_1

    iget-object v0, p0, Lg9/n0;->o:Ljava/lang/String;

    goto :goto_1

    :cond_1
    iget-object v0, p0, Lg9/n0;->p:Ljava/lang/String;

    :goto_1
    const-string v7, "&deviceId="

    invoke-static {p2, v7, v0}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "&startNum="

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lg9/n0;->y:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "&endNum="

    invoke-static {p2, v0}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p2

    iget v0, p0, Lg9/n0;->z:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "&mcc="

    invoke-static {p2, v0, v4}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "&mnc="

    invoke-static {p2, v0, p1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "&csc="

    invoke-static {p1, p2, v5}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "&osVersion="

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lg9/n0;->w:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "&srcType="

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lg9/n0;->t:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "&clientType="

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lg9/n0;->u:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "&sdlVersion="

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    iget-object p2, p0, Lg9/n0;->v:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "&abiType="

    invoke-static {p1, p2, v1}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "&extuk="

    invoke-static {p1, p2, v2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "&systemId="

    invoke-static {p1, p2, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "&callerId=com.samsung.android.app.galaxyfinder"

    invoke-static {p1, p2}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "&oneUiVersion="

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :try_start_0
    new-instance p2, Ljava/net/URL;

    invoke-direct {p2, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_2

    :catchall_0
    move-exception p0

    throw p0

    :catch_0
    move-exception p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Fail to get update result: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lg9/n0;->l:Ljava/lang/String;

    invoke-static {p0, p1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    const/4 p2, 0x0

    :goto_2
    return-object p2
.end method
