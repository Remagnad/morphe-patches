.class public final Lka/r1;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/common/entity/HoneyPot;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/common/entity/HoneyPot;I)V
    .locals 0

    iput p2, p0, Lka/r1;->e:I

    iput-object p1, p0, Lka/r1;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 3

    iget v0, p0, Lka/r1;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lka/r1;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 9
    :pswitch_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v2, :cond_0

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    :cond_0
    if-eqz v1, :cond_1

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_2

    .line 10
    :cond_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_2
    return-object v0

    .line 11
    :pswitch_1
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_2
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v2, :cond_3

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    :cond_3
    if-eqz v1, :cond_4

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_5

    .line 13
    :cond_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_5
    return-object v0

    .line 14
    :pswitch_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v2, :cond_6

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    :cond_6
    if-eqz v1, :cond_7

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_8

    .line 15
    :cond_7
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_8
    return-object v0

    .line 16
    :pswitch_4
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_5
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v2, :cond_9

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    :cond_9
    if-eqz v1, :cond_a

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_b

    .line 18
    :cond_a
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_b
    return-object v0

    .line 19
    :pswitch_6
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getRoot()Lcom/honeyspace/sdk/Honey;

    move-result-object v0

    instance-of v2, v0, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    if-eqz v2, :cond_c

    move-object v1, v0

    check-cast v1, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;

    :cond_c
    if-eqz v1, :cond_d

    invoke-virtual {v1}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    if-nez v0, :cond_e

    .line 20
    :cond_d
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object v0

    :cond_e
    return-object v0

    .line 21
    :goto_0
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyUIComponent;->getSpaceViewModelStoreOwner()Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final bridge synthetic invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lka/r1;->e:I

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_4
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_5
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 7
    :pswitch_6
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 8
    :goto_0
    invoke-virtual {p0}, Lka/r1;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
