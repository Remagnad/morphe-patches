.class public final Lof/n;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;


# direct methods
.method public synthetic constructor <init>(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;I)V
    .locals 0

    iput p2, p0, Lof/n;->e:I

    iput-object p1, p0, Lof/n;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 2

    iget v0, p0, Lof/n;->e:I

    const/4 v1, 0x0

    iget-object p0, p0, Lof/n;->h:Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;)Lkf/c;

    move-result-object p0

    if-eqz p0, :cond_0

    iget-object v1, p0, Lkf/c;->j:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceFastRecyclerViewModel;

    :cond_0
    return-object v1

    :pswitch_1
    invoke-static {p0}, Landroidx/databinding/DataBindingUtil;->findBinding(Landroid/view/View;)Landroidx/databinding/ViewDataBinding;

    move-result-object p0

    check-cast p0, Lkf/c;

    return-object p0

    :goto_0
    invoke-static {p0}, Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;->a(Lcom/honeyspace/ui/honeypots/workspace/presentation/MinusOneEditPage;)Lkf/c;

    move-result-object p0

    if-eqz p0, :cond_1

    iget-object v1, p0, Lkf/c;->i:Lcom/honeyspace/ui/honeypots/workspace/viewmodel/WorkspaceViewModel;

    :cond_1
    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
