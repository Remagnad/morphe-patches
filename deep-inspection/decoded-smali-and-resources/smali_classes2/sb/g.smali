.class public final Lsb/g;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lmm/j;

.field public final c:Lsb/f;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/honeyspace/common/di/HoneySpaceType;Lcom/honeyspace/common/utils/CoverSyncHelper;ZLcom/honeyspace/ui/common/util/TaskbarUtil;)V
    .locals 2

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "spaceType"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "coverSyncHelper"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "taskbarUtil"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsb/g;->a:Landroid/content/Context;

    new-instance v0, Lr9/b;

    const/16 v1, 0x13

    invoke-direct {v0, v1, p0}, Lr9/b;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    iput-object v0, p0, Lsb/g;->b:Lmm/j;

    sget-object v0, Lcom/honeyspace/common/di/HoneySpaceType;->DEX_SPACE:Lcom/honeyspace/common/di/HoneySpaceType;

    if-ne p2, v0, :cond_0

    new-instance p2, Lsb/a;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/a;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isFoldModel()Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-virtual {p3}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverMainSyncEnabled()Z

    move-result p2

    if-eqz p2, :cond_1

    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_1

    new-instance p2, Lsb/d;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/d;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Lcom/honeyspace/common/utils/ContextExtensionKt;->isMainDisplay(Landroid/content/Context;)Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lsb/c;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/c;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_2
    new-instance p2, Lsb/b;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_3
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p2

    if-eqz p2, :cond_5

    if-eqz p4, :cond_4

    new-instance p2, Lsb/h;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3, p5}, Lsb/h;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/util/TaskbarUtil;)V

    goto :goto_0

    :cond_4
    new-instance p2, Lsb/j;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/j;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    goto :goto_0

    :cond_5
    new-instance p2, Lsb/f;

    invoke-virtual {p0}, Lsb/g;->a()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Lsb/f;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;)V

    :goto_0
    iput-object p2, p0, Lsb/g;->c:Lsb/f;

    return-void
.end method


# virtual methods
.method public final a()Lcom/honeyspace/common/ui/window/WindowBounds;
    .locals 0

    iget-object p0, p0, Lsb/g;->b:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/honeyspace/common/ui/window/WindowBounds;

    return-object p0
.end method
