.class public final Lpf/e0;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lpf/e0;->e:I

    iput-object p2, p0, Lpf/e0;->h:Ljava/lang/Object;

    iput-object p3, p0, Lpf/e0;->i:Ljava/lang/Object;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lpf/e0;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    iget-object v0, p0, Lpf/e0;->h:Ljava/lang/Object;

    check-cast v0, Lum/a;

    if-eqz v0, :cond_0

    invoke-interface {v0}, Lum/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/viewmodel/CreationExtras;

    if-nez v0, :cond_1

    :cond_0
    iget-object p0, p0, Lpf/e0;->i:Ljava/lang/Object;

    check-cast p0, Landroidx/activity/i;

    invoke-virtual {p0}, Landroidx/activity/i;->getDefaultViewModelCreationExtras()Landroidx/lifecycle/viewmodel/CreationExtras;

    move-result-object v0

    const-string p0, "this.defaultViewModelCreationExtras"

    invoke-static {v0, p0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :cond_1
    return-object v0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lpf/e0;->invoke()V

    return-object v0

    .line 3
    :goto_0
    invoke-virtual {p0}, Lpf/e0;->invoke()V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()V
    .locals 6

    iget v0, p0, Lpf/e0;->e:I

    iget-object v1, p0, Lpf/e0;->i:Ljava/lang/Object;

    iget-object p0, p0, Lpf/e0;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 4
    :pswitch_0
    check-cast p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-string v0, "start grid change"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    .line 5
    iget-object v0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0:Landroidx/databinding/ObservableArrayList;

    .line 6
    invoke-virtual {v0}, Landroidx/databinding/ObservableArrayList;->clear()V

    .line 7
    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->C1:Landroidx/lifecycle/MutableLiveData;

    .line 8
    check-cast v1, Landroid/graphics/Point;

    invoke-virtual {p0, v1}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    return-void

    .line 9
    :goto_0
    check-cast p0, Lhj/m0;

    .line 10
    iget-object v0, p0, Lhj/m0;->q:Lcom/honeyspace/sdk/Honey;

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    const/4 v3, 0x0

    const/4 v4, 0x2

    .line 11
    iget-object v5, p0, Lhj/m0;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-static {v5, v0, v3, v4, v2}, Lcom/honeyspace/ui/common/entity/HoneyPot;->removeHoney$default(Lcom/honeyspace/ui/common/entity/HoneyPot;Lcom/honeyspace/sdk/Honey;ZILjava/lang/Object;)Z

    .line 12
    :cond_0
    iput-object v2, p0, Lhj/m0;->q:Lcom/honeyspace/sdk/Honey;

    .line 13
    check-cast v1, Lcom/honeyspace/sdk/Honey;

    check-cast v1, Lyi/i;

    .line 14
    iput-object v2, v1, Lyi/i;->A:Lum/a;

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
