.class public final Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;
.super Lxm/b;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/honeyspace/gesture/inputconsumer/InputConsumer;-><init>()V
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
.field final synthetic this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;


# direct methods
.method public constructor <init>(Ljava/lang/Object;Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)V
    .locals 0

    iput-object p2, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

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
            "Ljava/lang/Boolean;",
            "Ljava/lang/Boolean;",
            ")V"
        }
    .end annotation

    const-string v0, "property"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p3, Ljava/lang/Boolean;

    invoke-virtual {p3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    if-eqz p1, :cond_1

    if-eq p2, p1, :cond_1

    iget-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-static {p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->access$getActivatedCallbacks$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lum/c;

    iget-object p3, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-interface {p2, p3}, Lum/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/InputConsumer$special$$inlined$observable$1;->this$0:Lcom/honeyspace/gesture/inputconsumer/InputConsumer;

    invoke-static {p0}, Lcom/honeyspace/gesture/inputconsumer/InputConsumer;->access$getActivatedCallbacks$p(Lcom/honeyspace/gesture/inputconsumer/InputConsumer;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/List;->clear()V

    :cond_1
    return-void
.end method
