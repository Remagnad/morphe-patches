.class final Lcom/honeyspace/transition/ShellTransitionManager$factory$2;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/transition/ShellTransitionManager;-><init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lkotlinx/coroutines/CoroutineDispatcher;Lcom/android/wm/shell/startingsurface/d;Lcom/android/wm/shell/splitscreen/d;Lcom/honeyspace/common/di/HoneySpaceInfo;Lcom/honeyspace/common/utils/DisplayHelper;Lg5/d;Lcom/honeyspace/sdk/HoneySharedData;Lcom/honeyspace/transition/anim/ContentsAnimator;Lcom/honeyspace/transition/anim/WallpaperAnimator;)V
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

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;
    .locals 4

    .line 2
    new-instance v0, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    iget-object v1, p0, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {v1}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getContext$p(Lcom/honeyspace/transition/ShellTransitionManager;)Landroid/content/Context;

    move-result-object v1

    iget-object v2, p0, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {v2}, Lcom/honeyspace/transition/ShellTransitionManager;->getScreenMgr()Lcom/honeyspace/sdk/HoneyScreenManager;

    move-result-object v2

    iget-object v3, p0, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-virtual {v3}, Lcom/honeyspace/transition/ShellTransitionManager;->getTransitionParams()Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;

    move-result-object v3

    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    invoke-static {p0}, Lcom/honeyspace/transition/ShellTransitionManager;->access$getWidgetConfigInfoHolder$p(Lcom/honeyspace/transition/ShellTransitionManager;)Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;

    move-result-object p0

    invoke-direct {v0, v1, v2, v3, p0}, Lcom/honeyspace/transition/ShellAnimationDelegateFactory;-><init>(Landroid/content/Context;Lcom/honeyspace/sdk/HoneyScreenManager;Lcom/honeyspace/transition/data/AppTransitionParams$TransitionParams;Lcom/honeyspace/transition/data/WidgetConfigInfoHolder;)V

    return-object v0
.end method

.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$factory$2;->invoke()Lcom/honeyspace/transition/ShellAnimationDelegateFactory;

    move-result-object p0

    return-object p0
.end method
