.class public final synthetic Lcom/honeyspace/gesture/presentation/g;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/gesture/presentation/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    iget p0, p0, Lcom/honeyspace/gesture/presentation/g;->a:I

    packed-switch p0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p1, Landroidx/lifecycle/LiveData;

    instance-of p0, p1, Lvh/g;

    if-eqz p0, :cond_0

    check-cast p1, Lvh/g;

    check-cast p1, Lvh/b;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p0, Lvh/a;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lvh/a;-><init>(Lvh/b;I)V

    iget-object p1, p1, Lvh/b;->d:Ljava/util/concurrent/Executor;

    invoke-interface {p1, p0}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    :cond_0
    return-void

    :pswitch_1
    check-cast p1, Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->cancelLongPress()V

    return-void

    :goto_0
    check-cast p1, Lvh/c;

    if-eqz p1, :cond_1

    const/4 p0, 0x0

    iput-object p0, p1, Lvh/c;->a:Lwh/b;

    :cond_1
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
