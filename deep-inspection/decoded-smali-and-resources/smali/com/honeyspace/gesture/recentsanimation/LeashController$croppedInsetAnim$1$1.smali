.class final Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/recentsanimation/LeashController;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;


# direct methods
.method public constructor <init>(Lcom/honeyspace/gesture/recentsanimation/LeashController;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 1
    check-cast p1, Landroid/graphics/RectF;

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;->invoke(Landroid/graphics/RectF;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke(Landroid/graphics/RectF;)V
    .locals 2

    const-string v0, "rect"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 2
    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$croppedInsetAnim$1$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    .line 3
    new-instance v0, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    .line 4
    invoke-virtual {v0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setCroppedInset(Landroid/graphics/RectF;)V

    .line 5
    invoke-virtual {p0, v0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateLeashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method
