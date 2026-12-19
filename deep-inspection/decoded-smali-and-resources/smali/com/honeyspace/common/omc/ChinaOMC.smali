.class public final Lcom/honeyspace/common/omc/ChinaOMC;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/omc/OpenMarketCustomization;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/omc/ChinaOMC$Companion;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.android.preloadappprovider"

.field private static final AVAILABLE_TITLE_ICON_PATH:Ljava/lang/String; = "available_title_icon"

.field public static final Companion:Lcom/honeyspace/common/omc/ChinaOMC$Companion;

.field private static final OMC_URI:Landroid/net/Uri;

.field private static final SAMSUNG_APPS_DETAILS_PAGE:Ljava/lang/String; = "http://apps.samsung.com/appquery/appDetail.as?appId="

.field private static final STATE_REMOVED:I = -0x194


# instance fields
.field private final context:Landroid/content/Context;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/omc/ChinaOMC$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/omc/ChinaOMC$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/omc/ChinaOMC;->Companion:Lcom/honeyspace/common/omc/ChinaOMC$Companion;

    const-string v0, "content://com.samsung.android.preloadappprovider/available_title_icon"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/omc/ChinaOMC;->OMC_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/omc/ChinaOMC;->context:Landroid/content/Context;

    const-string p1, "ChinaOMC"

    iput-object p1, p0, Lcom/honeyspace/common/omc/ChinaOMC;->tag:Ljava/lang/String;

    return-void
.end method

.method private final getSamsungAppsPackageName()Ljava/lang/String;
    .locals 2

    const-string p0, "Y29tLnNlYy5hbmRyb2lkLmFwcC5zYW1zdW5nYXBwcw=="

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    const-string v0, "decode(SAMSUNG_APPS, Base64.DEFAULT)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/ChinaOMC;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getOMCIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 3

    const-string v0, "android.intent.action.VIEW"

    const-string v1, "http://apps.samsung.com/appquery/appDetail.as?appId="

    if-nez p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0}, Lcom/honeyspace/common/omc/ChinaOMC;->getSamsungAppsPackageName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_1

    :cond_0
    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Landroid/content/Intent;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-direct {p0}, Lcom/honeyspace/common/omc/ChinaOMC;->getSamsungAppsPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v0

    if-lez v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    if-eqz v0, :cond_2

    const-string v0, "package"

    invoke-virtual {v2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "Omc Intent created. : "

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    move-object p1, v2

    :goto_1
    return-object p1
.end method

.method public getState()I
    .locals 0

    const/16 p0, -0x194

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/ChinaOMC;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 0

    sget-object p0, Lcom/honeyspace/common/omc/ChinaOMC;->OMC_URI:Landroid/net/Uri;

    return-object p0
.end method
