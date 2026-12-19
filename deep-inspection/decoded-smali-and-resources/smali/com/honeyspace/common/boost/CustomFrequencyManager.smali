.class public final Lcom/honeyspace/common/boost/CustomFrequencyManager;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/boost/CustomFrequencyManager$Companion;
    }
.end annotation

.annotation runtime Ljavax/inject/Singleton;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/boost/CustomFrequencyManager$Companion;

.field private static final SERVICE:Ljava/lang/String; = "CustomFrequencyManagerService"

.field private static final SET_GPIS_HINT_METHOD:Ljava/lang/String; = "setGpisHint"


# instance fields
.field private final customFreqManager$delegate:Lmm/d;

.field private final methodSetGpisHint$delegate:Lmm/d;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/boost/CustomFrequencyManager$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/boost/CustomFrequencyManager$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->Companion:Lcom/honeyspace/common/boost/CustomFrequencyManager$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "CustomFrequencyManager"

    iput-object v0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->tag:Ljava/lang/String;

    new-instance v0, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/common/boost/CustomFrequencyManager$customFreqManager$2;-><init>(Lcom/honeyspace/common/boost/CustomFrequencyManager;Landroid/content/Context;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->customFreqManager$delegate:Lmm/d;

    new-instance p1, Lcom/honeyspace/common/boost/CustomFrequencyManager$methodSetGpisHint$2;

    invoke-direct {p1, p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager$methodSetGpisHint$2;-><init>(Lcom/honeyspace/common/boost/CustomFrequencyManager;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->methodSetGpisHint$delegate:Lmm/d;

    return-void
.end method

.method public static final synthetic access$getDeclaredMethodSetGpisHint(Lcom/honeyspace/common/boost/CustomFrequencyManager;)Ljava/lang/reflect/Method;
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->getDeclaredMethodSetGpisHint()Ljava/lang/reflect/Method;

    move-result-object p0

    return-object p0
.end method

.method public static final synthetic access$getSystemService(Lcom/honeyspace/common/boost/CustomFrequencyManager;Landroid/content/Context;)V
    .locals 0

    invoke-direct {p0, p1}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->getSystemService(Landroid/content/Context;)V

    return-void
.end method

.method private final getCustomFreqManager()Ljava/lang/Object;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->customFreqManager$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method private final getDeclaredMethodSetGpisHint()Ljava/lang/reflect/Method;
    .locals 7

    const/4 v0, 0x0

    :try_start_0
    invoke-direct {p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->getCustomFreqManager()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    const-string v3, "setGpisHint"

    new-array v4, v2, [Ljava/lang/Class;

    sget-object v5, Ljava/lang/Boolean;->TYPE:Ljava/lang/Class;

    const/4 v6, 0x0

    aput-object v5, v4, v6

    invoke-virtual {v1, v3, v4}, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v0

    :cond_0
    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    invoke-virtual {v0, v2}, Ljava/lang/reflect/AccessibleObject;->setAccessible(Z)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "not support gpis hint: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :goto_0
    return-object v0
.end method

.method private final getMethodSetGpisHint()Ljava/lang/reflect/Method;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->methodSetGpisHint$delegate:Lmm/d;

    invoke-interface {p0}, Lmm/d;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/reflect/Method;

    return-object p0
.end method

.method private final getSystemService(Landroid/content/Context;)V
    .locals 0

    const-string p0, "CustomFrequencyManagerService"

    invoke-virtual {p1, p0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final enableGpisHint(Z)V
    .locals 4

    const-string v0, "enableGpisHint: "

    :try_start_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->getMethodSetGpisHint()Ljava/lang/reflect/Method;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-direct {p0}, Lcom/honeyspace/common/boost/CustomFrequencyManager;->getCustomFreqManager()Ljava/lang/Object;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    const/4 v3, 0x0

    aput-object p1, v2, v3

    invoke-virtual {v0, v1, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fail to set gpis hint: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/boost/CustomFrequencyManager;->tag:Ljava/lang/String;

    return-object p0
.end method
