.class public final synthetic Landroidx/picker/features/composable/widget/c;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Landroidx/picker/features/composable/widget/c;->e:I

    iput-object p2, p0, Landroidx/picker/features/composable/widget/c;->h:Ljava/lang/Object;

    iput-object p3, p0, Landroidx/picker/features/composable/widget/c;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    iget v0, p0, Landroidx/picker/features/composable/widget/c;->e:I

    iget-object v1, p0, Landroidx/picker/features/composable/widget/c;->i:Ljava/lang/Object;

    iget-object p0, p0, Landroidx/picker/features/composable/widget/c;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;

    check-cast v1, Landroidx/picker/loader/select/SelectableItem;

    invoke-static {p0, v1, p1, p2}, Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;->b(Landroidx/picker/features/composable/widget/ComposableAllAppSwitchViewHolder;Landroidx/picker/loader/select/SelectableItem;Landroid/widget/CompoundButton;Z)V

    return-void

    :goto_0
    check-cast p0, Ln0/f;

    check-cast v1, Lrh/a;

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "switchChecked: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "ToggleCommandViewHolder"

    invoke-static {v0, p1}, Ltm/a;->R(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, v1, Lrh/a;->a:Ljava/lang/String;

    new-instance v0, Lsh/a;

    invoke-direct {v0, p2}, Lsh/a;-><init>(Z)V

    invoke-virtual {p0, p1, v0}, Ln0/f;->d(Ljava/lang/String;Lsh/c;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
