.class public final Ld9/j0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroidx/databinding/InverseBindingListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/databinding/ViewDataBinding;


# direct methods
.method public synthetic constructor <init>(Landroidx/databinding/ViewDataBinding;I)V
    .locals 0

    iput p2, p0, Ld9/j0;->a:I

    iput-object p1, p0, Ld9/j0;->b:Landroidx/databinding/ViewDataBinding;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onChange()V
    .locals 4

    iget v0, p0, Ld9/j0;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    iget-object p0, p0, Ld9/j0;->b:Landroidx/databinding/ViewDataBinding;

    packed-switch v0, :pswitch_data_0

    goto :goto_1

    :pswitch_0
    check-cast p0, Ld9/k0;

    iget-object v0, p0, Ld9/i0;->h:Landroid/widget/EditText;

    invoke-static {v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->getTextString(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Ld9/i0;->l:Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;

    if-eqz p0, :cond_0

    move v3, v2

    goto :goto_0

    :cond_0
    move v3, v1

    :goto_0
    if-eqz v3, :cond_2

    iget-object p0, p0, Lcom/honeyspace/search/ui/honeypot/presentation/input/InputViewModel;->o:Lkotlinx/coroutines/flow/MutableStateFlow;

    if-eqz p0, :cond_1

    move v1, v2

    :cond_1
    if-eqz v1, :cond_2

    invoke-interface {p0, v0}, Lkotlinx/coroutines/flow/MutableStateFlow;->setValue(Ljava/lang/Object;)V

    :cond_2
    return-void

    :goto_1
    check-cast p0, Lef/j0;

    iget-object v0, p0, Lef/i0;->i:Landroid/widget/EditText;

    invoke-static {v0}, Landroidx/databinding/adapters/TextViewBindingAdapter;->getTextString(Landroid/widget/TextView;)Ljava/lang/String;

    move-result-object v0

    iget-object p0, p0, Lef/i0;->k:Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;

    if-eqz p0, :cond_3

    move v3, v2

    goto :goto_2

    :cond_3
    move v3, v1

    :goto_2
    if-eqz v3, :cond_5

    iget-object p0, p0, Lcom/honeyspace/ui/honeypots/widgetlist/viewmodel/WidgetListViewModel;->y:Landroidx/lifecycle/MutableLiveData;

    if-eqz p0, :cond_4

    move v1, v2

    :cond_4
    if-eqz v1, :cond_5

    invoke-virtual {p0, v0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :cond_5
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
