.class public abstract Lek/a;
.super Lk/d;
.source "SourceFile"


# instance fields
.field public d:Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .locals 1

    const-string v0, "com.samsung.android.cocktailbar.SemAbsCocktailLoadablePanel$OnCocktailClickHandler"

    invoke-direct {p0, v0}, Lk/d;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final g(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;
    .locals 10

    invoke-virtual {p2}, Ljava/lang/reflect/Method;->getName()Ljava/lang/String;

    move-result-object v0

    const-string v1, "onClickHandler"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    iput-object p1, p0, Lek/a;->d:Ljava/lang/Object;

    const/4 p1, 0x0

    aget-object p2, p3, p1

    check-cast p2, Landroid/view/View;

    const/4 v0, 0x1

    aget-object p3, p3, v0

    check-cast p3, Landroid/app/PendingIntent;

    check-cast p0, Lcl/p;

    const-string v1, "Edge.AbstractProxyReflection"

    const-string v2, "onClickHandler() send PendingIntent "

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object p0, p0, Lcl/p;->e:Lcl/q;

    iget-object p2, p0, Lcl/f;->b:Lcom/samsung/android/cocktailbar/Cocktail;

    invoke-static {p2}, Lhi/a;->H(Lcom/samsung/android/cocktailbar/Cocktail;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v0}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->setIsPanelClicked(Z)V

    iget-object p0, p0, Lcl/f;->a:Landroid/content/Context;

    const-string v4, "EG_0006"

    invoke-static {p0, v4, p2}, Lcom/samsung/app/honeyspace/edge/common/logging/SALoggingUtils;->sendEventLogWithoutSI(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;)V

    const/4 p0, 0x0

    :try_start_0
    invoke-static {p3, v3, p0}, Lhi/a;->c1(Landroid/app/PendingIntent;Landroid/content/Context;Landroid/content/Intent;)Z

    move-result p0
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    :try_start_1
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p3}, Landroid/app/PendingIntent;->getIntentSender()Landroid/content/IntentSender;

    move-result-object v4

    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    const/high16 v6, 0x10000000

    const/high16 v7, 0x10000000

    const/4 v8, 0x0

    invoke-static {v3}, Lhi/a;->y(Landroid/content/Context;)Landroid/os/Bundle;

    move-result-object v9

    invoke-virtual/range {v3 .. v9}, Landroid/content/Context;->startIntentSender(Landroid/content/IntentSender;Landroid/content/Intent;IIILandroid/os/Bundle;)V
    :try_end_1
    .catch Landroid/content/IntentSender$SendIntentException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    :goto_0
    move p1, v0

    goto :goto_1

    :catch_0
    move-exception p0

    const-string p2, "Cannot send pending intent due to unknown exception: "

    invoke-static {v1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :catch_1
    move-exception p0

    const-string p2, "Cannot send pending intent: "

    invoke-static {v1, p2, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_1

    :catch_2
    move-exception p0

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_1
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :cond_1
    invoke-super {p0, p1, p2, p3}, Lk/d;->g(Ljava/lang/Object;Ljava/lang/reflect/Method;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
