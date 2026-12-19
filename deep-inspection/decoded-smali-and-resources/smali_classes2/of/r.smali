.class public final Lof/r;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;I)V
    .locals 0

    iput p2, p0, Lof/r;->e:I

    iput-object p1, p0, Lof/r;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 1

    iget v0, p0, Lof/r;->e:I

    iget-object p0, p0, Lof/r;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Lkf/g;

    move-result-object p0

    iget-object p0, p0, Lkf/g;->e:Landroidx/appcompat/widget/SwitchCompat;

    const-string v0, "binding.minusOneSwitch"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :pswitch_1
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p0, Lkf/g;

    return-object p0

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneSwitch;)Lkf/g;

    move-result-object p0

    iget-object p0, p0, Lkf/g;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.ui.honeypots.workspace.viewmodel.WorkspaceViewModel"

    invoke-static {p0, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
