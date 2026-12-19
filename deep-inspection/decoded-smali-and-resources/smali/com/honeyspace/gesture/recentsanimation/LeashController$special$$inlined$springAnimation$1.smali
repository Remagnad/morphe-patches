.class public final Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;
.super Landroidx/dynamicanimation/animation/o;
.source "SourceFile"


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
        "Landroidx/dynamicanimation/animation/o;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lcom/honeyspace/gesture/recentsanimation/LeashController;Lcom/honeyspace/gesture/recentsanimation/LeashController;Lcom/honeyspace/gesture/recentsanimation/LeashController;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-direct {p0, p1}, Landroidx/dynamicanimation/animation/o;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getValue(Ljava/lang/Object;)F
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Float;",
            ")F"
        }
    .end annotation

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->getCornerRadius()F

    move-result p0

    return p0
.end method

.method public setValue(Ljava/lang/Object;F)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Float;",
            "F)V"
        }
    .end annotation

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    iget-object v0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-static {v0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object v0

    invoke-virtual {v0, p2}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;->setCornerRadius(F)V

    invoke-virtual {p1}, Ljava/lang/Number;->floatValue()F

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$springAnimation$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    new-instance p1, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$get_leashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;-><init>(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->updateLeashInfo(Lcom/honeyspace/gesture/recentsanimation/LeashInfo;)V

    return-void
.end method
