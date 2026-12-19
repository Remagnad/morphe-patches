.class public final synthetic Lv1/h;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/DisposableHandle;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Ljava/lang/Object;

.field public final synthetic i:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .locals 0

    iput p1, p0, Lv1/h;->e:I

    iput-object p2, p0, Lv1/h;->h:Ljava/lang/Object;

    iput-object p3, p0, Lv1/h;->i:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final dispose()V
    .locals 2

    iget v0, p0, Lv1/h;->e:I

    iget-object v1, p0, Lv1/h;->i:Ljava/lang/Object;

    iget-object p0, p0, Lv1/h;->h:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast p0, Lcom/facebook/shimmer/ShimmerFrameLayout;

    check-cast v1, Lkotlinx/coroutines/Job;

    const-string v0, "$shimmerLayout"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "$job"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p0}, Lcom/facebook/shimmer/ShimmerFrameLayout;->b()V

    const/4 p0, 0x0

    const/4 v0, 0x1

    invoke-static {v1, p0, v0, p0}, Lkotlinx/coroutines/Job$DefaultImpls;->cancel$default(Lkotlinx/coroutines/Job;Ljava/util/concurrent/CancellationException;ILjava/lang/Object;)V

    return-void

    :pswitch_1
    check-cast p0, Landroidx/picker/features/observable/ObservableProperty;

    check-cast v1, Lum/c;

    invoke-static {p0, v1}, Landroidx/picker/features/observable/ObservableProperty;->a(Landroidx/picker/features/observable/ObservableProperty;Lum/c;)V

    return-void

    :pswitch_2
    check-cast p0, Landroid/view/animation/Animation;

    check-cast v1, Lv1/j;

    const-string v0, "this$0"

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/view/animation/Animation;->cancel()V

    iget-object p0, v1, Landroidx/recyclerview/widget/t2;->itemView:Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->clearAnimation()V

    return-void

    :goto_0
    check-cast p0, Lkotlinx/coroutines/android/HandlerContext;

    check-cast v1, Ljava/lang/Runnable;

    invoke-static {p0, v1}, Lkotlinx/coroutines/android/HandlerContext;->N(Lkotlinx/coroutines/android/HandlerContext;Ljava/lang/Runnable;)V

    return-void

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
