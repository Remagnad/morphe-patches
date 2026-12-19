.class final Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPot;->observeUiLifecycle(Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/a;"
    }
.end annotation


# instance fields
.field final synthetic $lifecycle:Landroidx/lifecycle/Lifecycle;

.field final synthetic $observer:Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;


# direct methods
.method public constructor <init>(Landroidx/lifecycle/Lifecycle;Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;->$lifecycle:Landroidx/lifecycle/Lifecycle;

    iput-object p2, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;->$observer:Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;->$lifecycle:Landroidx/lifecycle/Lifecycle;

    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$observeUiLifecycle$1$1;->$observer:Lcom/honeyspace/ui/common/entity/UiLifecycleObserver;

    invoke-virtual {v0, p0}, Landroidx/lifecycle/Lifecycle;->removeObserver(Landroidx/lifecycle/LifecycleObserver;)V

    return-void
.end method
