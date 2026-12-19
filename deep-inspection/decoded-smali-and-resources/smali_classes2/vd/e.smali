.class public final Lvd/e;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lvd/d;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/honeyspace/ui/common/dex/CombinedDexInfo;Ltd/a;)V
    .locals 8

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "marqueeLogic"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvd/e;->a:Landroid/content/Context;

    new-instance v0, Lhc/c;

    const/16 v1, 0xe

    invoke-direct {v0, v1, p0}, Lhc/c;-><init>(ILjava/lang/Object;)V

    invoke-static {v0}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v0

    if-eqz p2, :cond_0

    new-instance p2, Lvd/a;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-direct {p2, p1, p3, p4}, Lvd/a;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Ltd/a;)V

    goto :goto_0

    :cond_0
    sget-object p2, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {p3}, Lcom/honeyspace/ui/common/dex/CombinedDexInfo;->isDockedTaskbar()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v1

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    new-instance p2, Lvd/b;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v7, 0x0

    move-object v2, p2

    move-object v3, p1

    move-object v5, p3

    move-object v6, p4

    invoke-direct/range {v2 .. v7}, Lvd/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Ltd/a;I)V

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result p2

    if-eqz p2, :cond_2

    new-instance p2, Lvd/b;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/honeyspace/common/ui/window/WindowBounds;

    const/4 v6, 0x1

    move-object v1, p2

    move-object v2, p1

    move-object v4, p3

    move-object v5, p4

    invoke-direct/range {v1 .. v6}, Lvd/b;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Lcom/honeyspace/ui/common/dex/CombinedDexInfo;Ltd/a;I)V

    goto :goto_0

    :cond_2
    new-instance p2, Lvd/c;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/honeyspace/common/ui/window/WindowBounds;

    invoke-direct {p2, p1, p3, p4}, Lvd/c;-><init>(Landroid/content/Context;Lcom/honeyspace/common/ui/window/WindowBounds;Ltd/a;)V

    :goto_0
    iput-object p2, p0, Lvd/e;->b:Lvd/d;

    return-void
.end method
