.class public final synthetic Lxd/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Z

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lxd/r0;Z)V
    .locals 1

    .line 1
    const/4 v0, 0x1

    iput v0, p0, Lxd/i0;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lxd/i0;->h:Z

    iput-object p1, p0, Lxd/i0;->i:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(ZILjava/lang/Object;)V
    .locals 0

    .line 2
    iput p2, p0, Lxd/i0;->e:I

    iput-object p3, p0, Lxd/i0;->i:Ljava/lang/Object;

    iput-boolean p1, p0, Lxd/i0;->h:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    const/4 v0, 0x0

    iget v1, p0, Lxd/i0;->e:I

    iget-boolean v2, p0, Lxd/i0;->h:Z

    iget-object p0, p0, Lxd/i0;->i:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_0

    goto :goto_2

    :pswitch_0
    check-cast p0, Lxd/r0;

    if-eqz v2, :cond_0

    iget-object p0, p0, Lxd/r0;->L:Lyd/c;

    if-eqz p0, :cond_1

    check-cast p0, Lyd/b;

    iget-object p0, p0, Lyd/c;->j:Lcom/honeyspace/ui/common/util/MultiValueAlpha;

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha;->getProperty(I)Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;

    move-result-object p0

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p0, v0}, Lcom/honeyspace/ui/common/util/MultiValueAlpha$AlphaProperty;->setValue(F)V

    goto :goto_0

    :cond_0
    iget-object p0, p0, Lxd/r0;->L:Lyd/c;

    :cond_1
    :goto_0
    return-void

    :pswitch_1
    check-cast p0, Lxd/r0;

    const-string v1, "this$0"

    invoke-static {p0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, p0, Lxd/r0;->L:Lyd/c;

    if-eqz v1, :cond_2

    check-cast v1, Lyd/b;

    iget-object v1, v1, Lyd/b;->x:Lkotlinx/coroutines/flow/StateFlow;

    if-eqz v1, :cond_2

    invoke-interface {v1}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    const/4 v3, 0x1

    if-ne v1, v3, :cond_2

    move v0, v3

    :cond_2
    if-eqz v0, :cond_3

    if-eqz v2, :cond_3

    goto :goto_1

    :cond_3
    const-string v0, "IsTaskbarStashed"

    iget-object p0, p0, Lxd/r0;->h:Lcom/honeyspace/sdk/HoneySharedData;

    invoke-static {p0, v0}, Lcom/honeyspace/sdk/HoneySharedDataKt;->getState(Lcom/honeyspace/sdk/HoneySharedData;Ljava/lang/String;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object p0

    if-nez p0, :cond_4

    goto :goto_1

    :cond_4
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :goto_1
    return-void

    :goto_2
    check-cast p0, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;

    invoke-static {p0, v2}, Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;->m(Lcom/samsung/app/honeyspace/edge/controller/traystate/TrayStateTrigger;Z)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
