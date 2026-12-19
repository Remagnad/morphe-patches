.class public final Landroidx/picker/widget/s;
.super Landroidx/recyclerview/widget/c2;
.source "SourceFile"


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroidx/picker/widget/u;


# direct methods
.method public synthetic constructor <init>(Landroidx/picker/widget/u;I)V
    .locals 0

    iput p2, p0, Landroidx/picker/widget/s;->a:I

    iput-object p1, p0, Landroidx/picker/widget/s;->b:Landroidx/picker/widget/u;

    invoke-direct {p0}, Landroidx/recyclerview/widget/c2;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Landroidx/recyclerview/widget/RecyclerView;I)V
    .locals 1

    iget p1, p0, Landroidx/picker/widget/s;->a:I

    iget-object p0, p0, Landroidx/picker/widget/s;->b:Landroidx/picker/widget/u;

    const/4 v0, 0x1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    if-ne p2, v0, :cond_0

    iget-object p1, p0, Landroidx/picker/widget/u;->h:Landroid/content/Context;

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    invoke-virtual {p0}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p0

    const/4 p2, 0x0

    invoke-virtual {p1, p0, p2}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    :cond_0
    return-void

    :goto_0
    if-eqz p2, :cond_2

    if-eq p2, v0, :cond_1

    goto :goto_1

    :cond_1
    iget-object p1, p0, Landroidx/picker/widget/u;->q:Lkotlinx/coroutines/DisposableHandle;

    if-eqz p1, :cond_4

    invoke-interface {p1}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    const/4 p1, 0x0

    iput-object p1, p0, Landroidx/picker/widget/u;->p:Landroidx/picker/widget/r;

    goto :goto_1

    :cond_2
    iget-object p1, p0, Landroidx/picker/widget/u;->p:Landroidx/picker/widget/r;

    if-eqz p1, :cond_4

    iget-object p1, p0, Landroidx/picker/widget/u;->q:Lkotlinx/coroutines/DisposableHandle;

    if-eqz p1, :cond_3

    invoke-interface {p1}, Lkotlinx/coroutines/DisposableHandle;->dispose()V

    :cond_3
    iget-object p1, p0, Landroidx/picker/widget/u;->p:Landroidx/picker/widget/r;

    invoke-virtual {p1}, Landroidx/picker/widget/r;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lkotlinx/coroutines/DisposableHandle;

    iput-object p1, p0, Landroidx/picker/widget/u;->q:Lkotlinx/coroutines/DisposableHandle;

    :cond_4
    :goto_1
    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
