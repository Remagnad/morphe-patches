.class final Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager;->getLeashController(Landroid/view/RemoteAnimationTarget;)Lcom/honeyspace/gesture/recentsanimation/LeashController;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lum/c;"
    }
.end annotation


# instance fields
.field final synthetic $target:Landroid/view/RemoteAnimationTarget;


# direct methods
.method public constructor <init>(Landroid/view/RemoteAnimationTarget;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;->$target:Landroid/view/RemoteAnimationTarget;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;->invoke(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
    .locals 1

    const-string v0, "info"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManager$getLeashController$1$1$1;->$target:Landroid/view/RemoteAnimationTarget;

    invoke-static {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfoManagerKt;->setLeashInfo(Landroid/view/RemoteAnimationTarget;Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method
