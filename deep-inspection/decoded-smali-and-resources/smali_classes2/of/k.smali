.class public final Lof/k;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;I)V
    .locals 0

    iput p2, p0, Lof/k;->e:I

    iput-object p1, p0, Lof/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Landroid/widget/TextView;
    .locals 1

    iget v0, p0, Lof/k;->e:I

    iget-object p0, p0, Lof/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    .line 21
    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 22
    iget-object p0, p0, Lkf/e;->h:Landroid/widget/TextView;

    return-object p0

    .line 23
    :goto_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 24
    iget-object p0, p0, Lkf/e;->e:Landroid/widget/TextView;

    return-object p0

    :pswitch_data_0
    .packed-switch 0x2
        :pswitch_0
    .end packed-switch
.end method

.method public final invoke()Ljava/lang/Object;
    .locals 3

    iget v0, p0, Lof/k;->e:I

    const/4 v1, 0x0

    iget-object v2, p0, Lof/k;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;

    packed-switch v0, :pswitch_data_0

    goto/16 :goto_0

    .line 1
    :pswitch_0
    invoke-virtual {p0}, Lof/k;->invoke()Landroid/widget/TextView;

    move-result-object p0

    return-object p0

    .line 2
    :pswitch_1
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 3
    iget-object p0, p0, Lkf/e;->k:Landroid/widget/Button;

    return-object p0

    .line 4
    :pswitch_2
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->e0()Lpf/k;

    move-result-object v1

    :cond_0
    return-object v1

    .line 5
    :pswitch_3
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 6
    iget-object p0, p0, Lkf/e;->l:Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    return-object p0

    .line 7
    :pswitch_4
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 8
    iget-object p0, p0, Lkf/e;->j:Landroidx/appcompat/widget/AppCompatRadioButton;

    return-object p0

    .line 9
    :pswitch_5
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    invoke-static {p0}, Lgi/k;->j(Ljava/lang/Object;)V

    .line 10
    iget-object p0, p0, Lkf/e;->i:Landroid/view/View;

    return-object p0

    .line 11
    :pswitch_6
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->e(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;->W()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    if-eqz p0, :cond_1

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    move-object v1, p0

    check-cast v1, Llf/r;

    :cond_1
    return-object v1

    .line 12
    :pswitch_7
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    if-eqz p0, :cond_2

    .line 13
    iget-object v1, p0, Lkf/e;->n:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    :cond_2
    return-object v1

    .line 14
    :pswitch_8
    invoke-virtual {p0}, Lof/k;->invoke()Landroid/widget/TextView;

    move-result-object p0

    return-object p0

    .line 15
    :pswitch_9
    invoke-static {v2}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lkf/e;

    return-object p0

    .line 16
    :pswitch_a
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->c(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Llf/r;

    move-result-object p0

    if-eqz p0, :cond_3

    .line 17
    iget-object p0, p0, Llf/r;->U:Lmm/j;

    invoke-virtual {p0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Number;

    invoke-virtual {p0}, Ljava/lang/Number;->intValue()I

    move-result p0

    int-to-float p0, p0

    .line 18
    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v1

    :cond_3
    return-object v1

    .line 19
    :goto_0
    invoke-static {v2}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditContent;)Lkf/e;

    move-result-object p0

    if-eqz p0, :cond_4

    .line 20
    iget-object v1, p0, Lkf/e;->m:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    :cond_4
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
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
