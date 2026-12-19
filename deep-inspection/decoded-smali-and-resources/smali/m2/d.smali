.class public final Lm2/d;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/c;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/loader/select/CategorySelectableItem;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/loader/select/CategorySelectableItem;I)V
    .locals 0

    iput p2, p0, Lm2/d;->e:I

    iput-object p1, p0, Lm2/d;->h:Landroidx/picker/loader/select/CategorySelectableItem;

    const/4 p1, 0x1

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    sget-object v0, Lmm/n;->a:Lmm/n;

    iget v1, p0, Lm2/d;->e:I

    packed-switch v1, :pswitch_data_0

    goto :goto_0

    .line 1
    :pswitch_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lm2/d;->invoke(Z)V

    return-object v0

    .line 2
    :goto_0
    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    invoke-virtual {p0, p1}, Lm2/d;->invoke(Z)V

    return-object v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke(Z)V
    .locals 2

    iget v0, p0, Lm2/d;->e:I

    iget-object p0, p0, Lm2/d;->h:Landroidx/picker/loader/select/CategorySelectableItem;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    .line 3
    :pswitch_0
    invoke-static {p0}, Landroidx/picker/loader/select/CategorySelectableItem;->access$getSelectableItemList$p(Landroidx/picker/loader/select/CategorySelectableItem;)Ljava/util/List;

    move-result-object p0

    .line 4
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/picker/loader/select/SelectableItem;

    .line 5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/picker/features/observable/ObservableProperty;->setValueSilence(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    return-void

    .line 6
    :goto_1
    invoke-static {p0}, Landroidx/picker/loader/select/CategorySelectableItem;->access$updateAllAppsStatus(Landroidx/picker/loader/select/CategorySelectableItem;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
