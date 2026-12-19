.class public final Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$observable$1;
.super Lxm/b;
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
        "Lxm/b;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/honeyspace/gesture/recentsanimation/LeashController;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-direct {p0, p1}, Lxm/b;-><init>(Ljava/lang/Object;)V

    return-void
.end method


# virtual methods
.method public afterChange(Lbn/o;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lbn/o;",
            "Lcom/honeyspace/gesture/recentsanimation/LeashInfo;",
            "Lcom/honeyspace/gesture/recentsanimation/LeashInfo;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    check-cast p2, Lcom/honeyspace/gesture/recentsanimation/LeashInfo;

    iget-object p0, p0, Lcom/honeyspace/gesture/recentsanimation/LeashController$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/recentsanimation/LeashController;

    invoke-static {p0}, Lcom/honeyspace/gesture/recentsanimation/LeashController;->access$getUpdateListeners$p(Lcom/honeyspace/gesture/recentsanimation/LeashController;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lum/c;

    invoke-interface {p1, p3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    return-void
.end method
