.class public final Lcom/honeyspace/common/omc/OpenOMC;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/omc/OpenMarketCustomization;
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/omc/OpenOMC$Companion;
    }
.end annotation


# static fields
.field private static final AUTHORITY:Ljava/lang/String; = "com.samsung.android.omcprovider/available_title_icon"

.field public static final Companion:Lcom/honeyspace/common/omc/OpenOMC$Companion;

.field private static final OMC_AGENT_ACTIVITY_NAME:Ljava/lang/String; = "Y29tLnNhbXN1bmcuYW5kcm9pZC5hcHAub21jYWdlbnQudWkuYXBwbGljYXRpb24uQXBwSW5zdGFsbGVyQWN0aXZpdHk="

.field private static final OMC_AGENT_PACKAGE_NAME:Ljava/lang/String; = "Y29tLnNhbXN1bmcuYW5kcm9pZC5hcHAub21jYWdlbnQ="

.field public static final OMC_INTENT_ACTION:Ljava/lang/String; = "com.samsung.intent.action.OMC_APP_DB_CHANGED"

.field private static final OMC_TARGET_ACTION:Ljava/lang/String; = "com.samsung.omcagent.intent.action.OMC_APP_MANAGER"

.field private static final OMC_URI:Landroid/net/Uri;

.field private static final STATE_REMOVED:I = 0x194


# instance fields
.field private final context:Landroid/content/Context;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/omc/OpenOMC$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/omc/OpenOMC$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/omc/OpenOMC;->Companion:Lcom/honeyspace/common/omc/OpenOMC$Companion;

    const-string v0, "content://com.samsung.android.omcprovider/available_title_icon"

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lcom/honeyspace/common/omc/OpenOMC;->OMC_URI:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenOMC;->context:Landroid/content/Context;

    const-string p1, "OpenOMC"

    iput-object p1, p0, Lcom/honeyspace/common/omc/OpenOMC;->tag:Ljava/lang/String;

    return-void
.end method

.method private final getOmcAgentActivityName()Ljava/lang/String;
    .locals 2

    const-string p0, "Y29tLnNhbXN1bmcuYW5kcm9pZC5hcHAub21jYWdlbnQudWkuYXBwbGljYXRpb24uQXBwSW5zdGFsbGVyQWN0aXZpdHk="

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    const-string v0, "decode(OMC_AGENT_ACTIVITY_NAME, Base64.DEFAULT)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method

.method private final getOmcAgentPackageName()Ljava/lang/String;
    .locals 2

    const-string p0, "Y29tLnNhbXN1bmcuYW5kcm9pZC5hcHAub21jYWdlbnQ="

    const/4 v0, 0x0

    invoke-static {p0, v0}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object p0

    const-string v0, "decode(OMC_AGENT_PACKAGE_NAME, Base64.DEFAULT)"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/String;

    sget-object v1, Ldn/a;->a:Ljava/nio/charset/Charset;

    invoke-direct {v0, p0, v1}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    return-object v0
.end method


# virtual methods
.method public final getContext()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenOMC;->context:Landroid/content/Context;

    return-object p0
.end method

.method public getOMCIntent(Ljava/lang/String;)Landroid/content/Intent;
    .locals 2

    if-nez p1, :cond_0

    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    new-instance v0, Landroid/content/ComponentName;

    invoke-direct {p0}, Lcom/honeyspace/common/omc/OpenOMC;->getOmcAgentPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-direct {p0}, Lcom/honeyspace/common/omc/OpenOMC;->getOmcAgentActivityName()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    goto :goto_1

    :cond_0
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "com.samsung.omcagent.intent.action.OMC_APP_MANAGER"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const v1, 0x8000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-lez v1, :cond_1

    const/4 v1, 0x1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    :goto_0
    if-eqz v1, :cond_2

    const-string v1, "package"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "Omc Intent created. : "

    invoke-virtual {v1, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_2
    move-object p1, v0

    :goto_1
    return-object p1
.end method

.method public getState()I
    .locals 0

    const/16 p0, 0x194

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/omc/OpenOMC;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getUri()Landroid/net/Uri;
    .locals 1

    sget-object p0, Lcom/honeyspace/common/omc/OpenOMC;->OMC_URI:Landroid/net/Uri;

    const-string v0, "OMC_URI"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0
.end method
