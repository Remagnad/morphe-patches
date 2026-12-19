.class final Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;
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

    iput-object p1, p0, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 1

    .line 2
    iget-object p0, p0, Lcom/honeyspace/transition/ShellTransitionManager$getActivityLaunchOptions$1$1;->this$0:Lcom/honeyspace/transition/ShellTransitionManager;

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/honeyspace/transition/ShellTransitionManager;->setOpenTransitionInfo(Lcom/honeyspace/transition/ShellTransitionManager$OpeningTransitionInfo;)V

    return-void
.end method
