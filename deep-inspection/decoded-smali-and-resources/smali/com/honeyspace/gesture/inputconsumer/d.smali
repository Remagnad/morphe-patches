.class public final synthetic Lcom/honeyspace/gesture/inputconsumer/d;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/android/systemui/shared/system/InputConsumerController$InputListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;I)V
    .locals 0

    iput p2, p0, Lcom/honeyspace/gesture/inputconsumer/d;->a:I

    iput-object p1, p0, Lcom/honeyspace/gesture/inputconsumer/d;->b:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onInputEvent(Landroid/view/InputEvent;)Z
    .locals 1

    iget v0, p0, Lcom/honeyspace/gesture/inputconsumer/d;->a:I

    iget-object p0, p0, Lcom/honeyspace/gesture/inputconsumer/d;->b:Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->a(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;)Z

    move-result p0

    return p0

    :goto_0
    invoke-static {p0, p1}, Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;->c(Lcom/honeyspace/gesture/inputconsumer/InputConsumerProxy;Landroid/view/InputEvent;)Z

    move-result p0

    return p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
