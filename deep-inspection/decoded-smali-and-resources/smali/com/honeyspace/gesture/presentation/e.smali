.class public final synthetic Lcom/honeyspace/gesture/presentation/e;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/gesture/presentation/IntSet;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/presentation/IntSet;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/gesture/presentation/e;->a:I

    iput-object p1, p0, Lcom/honeyspace/gesture/presentation/e;->b:Lcom/honeyspace/gesture/presentation/IntSet;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget v0, p0, Lcom/honeyspace/gesture/presentation/e;->a:I

    iget-object p0, p0, Lcom/honeyspace/gesture/presentation/e;->b:Lcom/honeyspace/gesture/presentation/IntSet;

    packed-switch v0, :pswitch_data_0

    :pswitch_0
    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {p0, p1}, Lcom/honeyspace/gesture/presentation/IntSet;->add(I)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
