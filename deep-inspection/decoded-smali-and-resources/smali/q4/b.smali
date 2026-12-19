.class public final Lq4/b;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/android/homescreen/settings/AboutPageActivity;


# direct methods
.method public constructor <init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lq4/b;->e:Lcom/android/homescreen/settings/AboutPageActivity;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 0

    new-instance p1, Lq4/b;

    iget-object p0, p0, Lq4/b;->e:Lcom/android/homescreen/settings/AboutPageActivity;

    invoke-direct {p1, p0, p2}, Lq4/b;-><init>(Lcom/android/homescreen/settings/AboutPageActivity;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lq4/b;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lq4/b;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lq4/b;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p0, p0, Lq4/b;->e:Lcom/android/homescreen/settings/AboutPageActivity;

    iget-object p0, p0, Lcom/android/homescreen/settings/AboutPageActivity;->p:Lq4/e1;

    if-eqz p0, :cond_2

    iget-object p1, p0, Lq4/e1;->b:Ljava/lang/String;

    :try_start_0
    iget-object v0, p0, Lq4/e1;->d:Lcom/honeyspace/common/stub/ExtukManager;

    if-eqz v0, :cond_1

    iget-object v1, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-object v1, p0, Lq4/e1;->a:Landroid/content/Context;

    invoke-virtual {v0}, Lcom/honeyspace/common/stub/ExtukManager;->getExtuk()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {v2}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v2}, Lcom/honeyspace/common/stub/SamsungAccountManager;->getCountryCode()Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v0, v2}, Lcom/honeyspace/common/stub/StubUtils;->getUpdateCheckUri(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {v1}, Lcom/honeyspace/common/stub/SamsungAccountManager;->getAccessToken()Ljava/lang/String;

    move-result-object v1

    iget-object p0, p0, Lq4/e1;->c:Lcom/honeyspace/common/stub/SamsungAccountManager;

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/honeyspace/common/stub/SamsungAccountManager;->getAuthServerUrl()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, v1, p0}, Lcom/honeyspace/common/stub/StubUtils;->createHttpConnection(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p0

    new-instance v0, Landroid/support/v4/media/n;

    const-string v1, "url"

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v0, p0}, Landroid/support/v4/media/n;-><init>(Ljava/net/HttpURLConnection;)V

    invoke-virtual {v0}, Landroid/support/v4/media/n;->i()I

    move-result p0
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_0

    :catch_1
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1
    :goto_0
    const/16 p0, -0x3e8

    :goto_1
    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxInt(I)Ljava/lang/Integer;

    move-result-object p0

    goto :goto_2

    :cond_2
    const/4 p0, 0x0

    :goto_2
    return-object p0
.end method
