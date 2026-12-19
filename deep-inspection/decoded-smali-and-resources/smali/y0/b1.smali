.class public final Ly0/b1;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcn/j;


# instance fields
.field public final synthetic a:I

.field public final b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;)V
    .locals 0

    .line 1
    iput p1, p0, Ly0/b1;->a:I

    iput-object p2, p0, Ly0/b1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(Ly0/b1;)V
    .locals 1

    const/4 v0, 0x3

    iput v0, p0, Ly0/b1;->a:I

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Ly0/b1;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final iterator()Ljava/util/Iterator;
    .locals 2

    iget v0, p0, Ly0/b1;->a:I

    iget-object v1, p0, Ly0/b1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_0

    goto :goto_0

    :pswitch_0
    check-cast v1, Lum/e;

    const-string p0, "block"

    invoke-static {v1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcn/k;

    invoke-direct {p0}, Lcn/k;-><init>()V

    invoke-static {v1, p0, p0}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->createCoroutineUnintercepted(Lum/e;Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object v0

    iput-object v0, p0, Lcn/k;->j:Lkotlin/coroutines/Continuation;

    return-object p0

    :pswitch_1
    new-instance v0, Lnm/s;

    invoke-direct {v0, p0}, Lnm/s;-><init>(Ly0/b1;)V

    return-object v0

    :pswitch_2
    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    return-object p0

    :pswitch_3
    check-cast v1, [I

    const-string p0, "array"

    invoke-static {v1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lx0/g;

    invoke-direct {p0, v1}, Lx0/g;-><init>([I)V

    return-object p0

    :pswitch_4
    check-cast v1, Landroid/view/ViewGroup;

    const-string p0, "<this>"

    invoke-static {v1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lx0/f;

    const/4 v0, 0x1

    invoke-direct {p0, v0, v1}, Lx0/f;-><init>(ILjava/lang/Object;)V

    return-object p0

    :goto_0
    check-cast v1, Ljava/util/Iterator;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
