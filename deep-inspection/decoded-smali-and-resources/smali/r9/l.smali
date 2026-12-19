.class public final Lr9/l;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;


# direct methods
.method public synthetic constructor <init>(Landroidx/lifecycle/HasDefaultViewModelProviderFactory;I)V
    .locals 0

    iput p2, p0, Lr9/l;->e:I

    iput-object p1, p0, Lr9/l;->h:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroidx/lifecycle/ViewModelStore;
    .locals 2

    iget v0, p0, Lr9/l;->e:I

    const-string v1, "viewModelStore"

    iget-object p0, p0, Lr9/l;->h:Landroidx/lifecycle/HasDefaultViewModelProviderFactory;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 31
    :pswitch_0
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 32
    :pswitch_1
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 33
    :pswitch_2
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 34
    :pswitch_3
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 35
    :pswitch_4
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 36
    :pswitch_5
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 37
    :pswitch_6
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 38
    :pswitch_7
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 39
    :pswitch_8
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 40
    :pswitch_9
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 41
    :pswitch_a
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 42
    :pswitch_b
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 43
    :pswitch_c
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 44
    :pswitch_d
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 45
    :pswitch_e
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 46
    :pswitch_f
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 47
    :pswitch_10
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 48
    :pswitch_11
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 49
    :pswitch_12
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 50
    :pswitch_13
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 51
    :pswitch_14
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 52
    :pswitch_15
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 53
    :pswitch_16
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 54
    :pswitch_17
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 55
    :pswitch_18
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 56
    :pswitch_19
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 57
    :pswitch_1a
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 58
    :pswitch_1b
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 59
    :pswitch_1c
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    .line 60
    :goto_0
    check-cast p0, Landroidx/lifecycle/ViewModelStoreOwner;

    invoke-interface {p0}, Landroidx/lifecycle/ViewModelStoreOwner;->getViewModelStore()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    invoke-static {p0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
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

    iget v0, p0, Lr9/l;->e:I

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 3
    :pswitch_2
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 4
    :pswitch_3
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 5
    :pswitch_4
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 6
    :pswitch_5
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 7
    :pswitch_6
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 8
    :pswitch_7
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 9
    :pswitch_8
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 10
    :pswitch_9
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 11
    :pswitch_a
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 12
    :pswitch_b
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 13
    :pswitch_c
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 14
    :pswitch_d
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_e
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 16
    :pswitch_f
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 17
    :pswitch_10
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 18
    :pswitch_11
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 19
    :pswitch_12
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 20
    :pswitch_13
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 21
    :pswitch_14
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 22
    :pswitch_15
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 23
    :pswitch_16
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 24
    :pswitch_17
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 25
    :pswitch_18
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 26
    :pswitch_19
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 27
    :pswitch_1a
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 28
    :pswitch_1b
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 29
    :pswitch_1c
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    .line 30
    :goto_0
    invoke-virtual {p0}, Lr9/l;->invoke()Landroidx/lifecycle/ViewModelStore;

    move-result-object p0

    return-object p0

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1c
        :pswitch_1b
        :pswitch_1a
        :pswitch_19
        :pswitch_18
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
