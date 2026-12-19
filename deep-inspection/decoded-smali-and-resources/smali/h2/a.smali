.class public final synthetic Lh2/a;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lx0/h;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Landroidx/picker/loader/select/SelectableItem;

.field public final synthetic i:Landroidx/picker/features/composable/ActionableComposableViewHolder;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroidx/picker/loader/select/SelectableItem;)V
    .locals 1

    .line 1
    const/4 v0, 0x2

    iput v0, p0, Lh2/a;->e:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lh2/a;->i:Landroidx/picker/features/composable/ActionableComposableViewHolder;

    iput-object p2, p0, Lh2/a;->h:Landroidx/picker/loader/select/SelectableItem;

    return-void
.end method

.method public synthetic constructor <init>(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/ActionableComposableViewHolder;I)V
    .locals 0

    .line 2
    iput p3, p0, Lh2/a;->e:I

    iput-object p1, p0, Lh2/a;->h:Landroidx/picker/loader/select/SelectableItem;

    iput-object p2, p0, Lh2/a;->i:Landroidx/picker/features/composable/ActionableComposableViewHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lh2/a;->e:I

    iget-object v1, p0, Lh2/a;->h:Landroidx/picker/loader/select/SelectableItem;

    iget-object p0, p0, Lh2/a;->i:Landroidx/picker/features/composable/ActionableComposableViewHolder;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    invoke-static {p0, v1}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->e(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroidx/picker/loader/select/SelectableItem;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_1
    check-cast p0, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;

    invoke-static {v1, p0}, Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;->b(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/left/ComposableRadioButtonViewHolder;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_2
    check-cast p0, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;

    invoke-static {v1, p0}, Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;->c(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/left/ComposableCheckBoxViewHolder;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :goto_0
    check-cast p0, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;

    invoke-static {v1, p0}, Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;->c(Landroidx/picker/loader/select/SelectableItem;Landroidx/picker/features/composable/widget/ComposableSwitchViewHolder;)Ljava/lang/Boolean;

    move-result-object p0

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
