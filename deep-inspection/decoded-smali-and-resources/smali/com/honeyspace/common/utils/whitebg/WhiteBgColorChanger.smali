.class public final Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# annotations
.annotation runtime Lcom/honeyspace/common/di/HoneySpaceScoped;
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$Companion;,
        Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$Companion;

.field private static final EXTENSION_APPEARANCE_GRAY_STATUS_BARS:I = 0x8000


# instance fields
.field private final appContext:Landroid/content/Context;

.field private final openThemeDataSource:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

.field private final tag:Ljava/lang/String;

.field private final textColorAttr:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->Companion:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/sdk/source/OpenThemeDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "appContext"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "openThemeDataSource"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->appContext:Landroid/content/Context;

    iput-object p2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->openThemeDataSource:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    const-string p1, "WhiteBgColorChanger"

    iput-object p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->tag:Ljava/lang/String;

    new-instance p1, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;

    invoke-direct {p1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->textColorAttr:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;

    return-void
.end method

.method public static synthetic a(Ljava/lang/Object;Lum/c;)V
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag$lambda$1(Lum/c;Ljava/lang/Object;)V

    return-void
.end method

.method private final addColorFlag(Landroid/view/View;I)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$addColorFlag$1;

    invoke-direct {p1, p2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$addColorFlag$1;-><init>(I)V

    new-instance p2, Lu4/p0;

    const/4 v0, 0x2

    invoke-direct {p2, v0, p1}, Lu4/p0;-><init>(ILum/c;)V

    invoke-virtual {p0, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private static final addColorFlag$lambda$0(Lum/c;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static synthetic b(Ljava/lang/Object;Lum/c;)V
    .locals 0

    invoke-static {p1, p0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->addColorFlag$lambda$0(Lum/c;Ljava/lang/Object;)V

    return-void
.end method

.method private final removeColorFlag(Landroid/view/View;I)V
    .locals 1

    invoke-virtual {p1}, Landroid/view/View;->getWindowInsetsController()Landroid/view/WindowInsetsController;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Optional;->ofNullable(Ljava/lang/Object;)Ljava/util/Optional;

    move-result-object p0

    new-instance p1, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;

    invoke-direct {p1, p2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$removeColorFlag$1;-><init>(I)V

    new-instance p2, Lu4/p0;

    const/4 v0, 0x1

    invoke-direct {p2, v0, p1}, Lu4/p0;-><init>(ILum/c;)V

    invoke-virtual {p0, p2}, Ljava/util/Optional;->ifPresent(Ljava/util/function/Consumer;)V

    return-void
.end method

.method private static final removeColorFlag$lambda$1(Lum/c;Ljava/lang/Object;)V
    .locals 1

    const-string v0, "$tmp0"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {p0, p1}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final changeNavigationBarColor(Landroid/view/View;Z)V
    .locals 2

    const-string v0, "decorView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeNavigationBarColor, view = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 v0, 0x10

    if-eqz p2, :cond_0

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->addColorFlag(Landroid/view/View;I)V

    return-void

    :cond_0
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V

    return-void
.end method

.method public final changeStatusBarColor(Landroid/view/View;ZZ)V
    .locals 2

    const-string v0, "decorView"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeStatusBarColor, view = "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    const/16 v0, 0x8

    const v1, 0x8000

    if-eqz p2, :cond_0

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->addColorFlag(Landroid/view/View;I)V

    return-void

    :cond_0
    if-eqz p3, :cond_1

    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->addColorFlag(Landroid/view/View;I)V

    return-void

    :cond_1
    invoke-direct {p0, p1, v0}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V

    invoke-direct {p0, p1, v1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->removeColorFlag(Landroid/view/View;I)V

    return-void
.end method

.method public final changeTextColor(Lcom/honeyspace/sdk/source/entity/IconStyle;ZZ)V
    .locals 3

    const-string v0, "style"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "changeTextColor, "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->textColorAttr:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;

    iget-object v1, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->appContext:Landroid/content/Context;

    iget-object v2, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->openThemeDataSource:Lcom/honeyspace/sdk/source/OpenThemeDataSource;

    invoke-virtual {v0, v1, p2, p3, v2}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->setUp(Landroid/content/Context;ZZLcom/honeyspace/sdk/source/OpenThemeDataSource;)V

    iget-object p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->textColorAttr:Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;

    invoke-virtual {p0, p1}, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger$TextColorAttr;->copyToStyle(Lcom/honeyspace/sdk/source/entity/IconStyle;)V

    return-void
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/common/utils/whitebg/WhiteBgColorChanger;->tag:Ljava/lang/String;

    return-object p0
.end method
