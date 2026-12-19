.class final Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/ui/common/entity/HoneyPot;->clearHoneys()V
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
.field final synthetic this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public bridge synthetic invoke()Ljava/lang/Object;
    .locals 0

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;->invoke()V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final invoke()V
    .locals 3

    .line 2
    iget-object v0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$get_honeys$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/util/List;

    move-result-object v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    .line 3
    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/honeyspace/sdk/Honey;

    .line 4
    invoke-static {v1, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$recycleHoney(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;)V

    .line 5
    invoke-interface {v2}, Lcom/honeyspace/sdk/Honey;->onDestroy()V

    goto :goto_0

    .line 6
    :cond_0
    iget-object p0, p0, Lcom/honeyspace/ui/common/entity/HoneyPot$clearHoneys$1;->this$0:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->access$get_honeys$p(Lcom/honeyspace/ui/common/entity/HoneyPot;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    return-void
.end method
