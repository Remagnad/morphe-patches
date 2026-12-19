.class public abstract Lf9/o;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Lmm/j;

.field public static final b:Lmm/j;

.field public static final c:Lmm/j;

.field public static d:Ljava/lang/Boolean;

.field public static final e:Landroid/net/Uri;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lf9/n;->h:Lf9/n;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lf9/o;->a:Lmm/j;

    sget-object v0, Lf9/n;->j:Lf9/n;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    sget-object v0, Lf9/n;->i:Lf9/n;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    sget-object v0, Lf9/n;->l:Lf9/n;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lf9/o;->b:Lmm/j;

    sget-object v0, Lf9/n;->k:Lf9/n;

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    sput-object v0, Lf9/o;->c:Lmm/j;

    const-string v0, "content://com.samsung.android.scs.ai.search/v1"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lf9/o;->e:Landroid/net/Uri;

    return-void
.end method

.method public static a()Z
    .locals 1

    sget-object v0, Lf9/o;->a:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static b(Landroid/content/res/Configuration;)Z
    .locals 3

    sget-object v0, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_TABLET_TYPE()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_2

    invoke-virtual {v0}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Landroid/content/res/Configuration;->semDisplayDeviceType:I

    if-eqz v0, :cond_2

    :cond_0
    iget p0, p0, Landroid/content/res/Configuration;->semDesktopModeEnabled:I

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    move p0, v0

    goto :goto_0

    :cond_1
    move p0, v2

    :goto_0
    if-nez p0, :cond_2

    move v2, v0

    :cond_2
    return v2
.end method

.method public static c()Z
    .locals 1

    sget-object v0, Lf9/o;->b:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    return v0
.end method

.method public static d(Landroid/content/Context;)Z
    .locals 6

    const-string v0, "context"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object v0, Lf9/o;->d:Ljava/lang/Boolean;

    const/4 v1, 0x0

    const-string v2, "DeviceFeature"

    if-nez v0, :cond_2

    invoke-static {}, Len/d;->a()J

    move-result-wide v3

    sget-object v0, Lf9/o;->e:Landroid/net/Uri;

    invoke-virtual {v0}, Landroid/net/Uri;->getAuthority()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const/16 v5, 0x80

    invoke-virtual {p0, v0, v5}, Landroid/content/pm/PackageManager;->resolveContentProvider(Ljava/lang/String;I)Landroid/content/pm/ProviderInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    move p0, v1

    :goto_0
    invoke-static {p0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    sput-object p0, Lf9/o;->d:Ljava/lang/Boolean;

    :cond_1
    invoke-static {v3, v4}, Len/e;->a(J)J

    move-result-wide v3

    invoke-static {v3, v4}, Len/a;->f(J)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Lucene took "

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :cond_2
    sget-object p0, Lf9/o;->d:Ljava/lang/Boolean;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "supportBixbySearch: "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    sget-object p0, Lf9/o;->d:Ljava/lang/Boolean;

    if-eqz p0, :cond_3

    invoke-virtual {p0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    :cond_3
    return v1
.end method
