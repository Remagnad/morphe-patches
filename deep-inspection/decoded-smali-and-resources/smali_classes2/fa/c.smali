.class public final Lfa/c;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lfa/q;


# direct methods
.method public synthetic constructor <init>(Lfa/q;I)V
    .locals 0

    iput p2, p0, Lfa/c;->e:I

    iput-object p1, p0, Lfa/c;->h:Lfa/q;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lfa/c;->e:I

    iget-object p0, p0, Lfa/c;->h:Lfa/q;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p1, Lcom/honeyspace/sdk/database/entity/ItemData;

    const-string v0, "it"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/database/entity/ItemData;->getHidden()Lcom/honeyspace/sdk/database/field/HiddenType;

    move-result-object v0

    sget-object v1, Lcom/honeyspace/sdk/database/field/HiddenType;->UNHIDDEN:Lcom/honeyspace/sdk/database/field/HiddenType;

    if-eq v0, v1, :cond_0

    iget-object p0, p0, Lfa/q;->o:Lcom/honeyspace/ui/common/model/HiddenEventOperator;

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lcom/honeyspace/ui/common/model/HiddenEventOperator;->updateHiddenItemContainer(Lcom/honeyspace/sdk/database/entity/ItemData;Z)V

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_1
    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    const-string v0, "appItem"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v0

    iget-object v1, p0, Lfa/q;->e:Landroid/content/Context;

    invoke-virtual {v0, v1}, Lcom/honeyspace/sdk/source/entity/ComponentKey;->updateSuspendState(Landroid/content/Context;)V

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIconState()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    iget-object p0, p0, Lfa/q;->t:Lcom/honeyspace/sdk/source/AppTimerDataSource;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/honeyspace/sdk/source/AppTimerDataSource;->getIconState(Lcom/honeyspace/sdk/source/entity/ComponentKey;)Lcom/honeyspace/sdk/source/entity/IconState;

    move-result-object p0

    invoke-virtual {v0, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    new-instance p0, Lha/c;

    const/4 v0, -0x1

    invoke-direct {p0, p1, v0, v0}, Lha/c;-><init>(Lcom/honeyspace/sdk/source/entity/AppItem;II)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
