.class public final synthetic Lra/m0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic e:I

.field public final synthetic h:Lra/p0;

.field public final synthetic i:Loa/y;


# direct methods
.method public synthetic constructor <init>(Lra/p0;Loa/y;I)V
    .locals 0

    iput p3, p0, Lra/m0;->e:I

    iput-object p1, p0, Lra/m0;->h:Lra/p0;

    iput-object p2, p0, Lra/m0;->i:Loa/y;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 11

    iget v0, p0, Lra/m0;->e:I

    const-string v1, "206"

    const-string v2, "2014"

    const/4 v3, 0x0

    iget-object v4, p0, Lra/m0;->i:Loa/y;

    const-string v5, "$binding"

    iget-object p0, p0, Lra/m0;->h:Lra/p0;

    const-string v6, "this$0"

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    invoke-static {p0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lra/p0;->a:Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lra/n0;

    invoke-direct {v8, p0, v4, p1, v3}, Lra/n0;-><init>(Lra/p0;Loa/y;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const-string p1, "2"

    iget-object p0, p0, Lra/p0;->d:Lta/d;

    invoke-virtual {p0, v1, v2, p1}, Lta/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :goto_0
    invoke-static {p0, v6}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lra/p0;->a:Landroid/view/View;

    invoke-static {v0}, Lcom/honeyspace/common/utils/ViewExtensionKt;->getViewScope(Landroid/view/View;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lra/o0;

    invoke-direct {v8, p0, v4, p1, v3}, Lra/o0;-><init>(Lra/p0;Loa/y;Landroid/view/View;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    const-string p1, "1"

    iget-object p0, p0, Lra/p0;->d:Lta/d;

    invoke-virtual {p0, v1, v2, p1}, Lta/d;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_0
    .end packed-switch
.end method
