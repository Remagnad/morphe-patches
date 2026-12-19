.class public final Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/f;)V
    .locals 0

    .line 1
    invoke-direct {p0}, Lcom/honeyspace/ui/common/suggestedapps/LayoutStyle$Companion;-><init>()V

    return-void
.end method


# virtual methods
.method public final getLayoutInfo(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;ZZ)Lcom/honeyspace/ui/common/suggestedapps/LayoutInfo;
    .locals 1

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "windowBounds"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    sget-object p0, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance p0, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;

    invoke-direct {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/suggestedapps/TabletLayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isUnFolded(Landroid/content/Context;)Z

    move-result p3

    if-eqz p3, :cond_1

    new-instance p0, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;

    invoke-direct {p0, p1, p2, p4}, Lcom/honeyspace/ui/common/suggestedapps/FoldMainLayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result p0

    if-eqz p0, :cond_2

    invoke-static {p1}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->isUnFolded(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_2

    new-instance p0, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/suggestedapps/FoldFrontLayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_2
    new-instance p0, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;

    invoke-direct {p0, p1, p2, p4}, Lcom/honeyspace/ui/common/suggestedapps/PhoneLayoutInfo;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Z)V

    :goto_0
    return-object p0
.end method
