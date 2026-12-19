.class final Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;->getActivityLaunchOptions(Lcom/honeyspace/sdk/transition/ShellTransition$Info;)Lcom/honeyspace/transition/utils/ActivityOptionsWrapper;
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
.field final synthetic this$0:Lcom/honeyspace/transition/ShellTransitionManager;


# direct methods
.method public constructor <init>(Lcom/honeyspace/transition/ShellTransitionManager;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$3;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->getOpenTransitionInfo()Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;->getAnimationOngoing()Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-void
.end method
