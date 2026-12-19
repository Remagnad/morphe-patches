.class public final Ll2/b;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lkotlinx/coroutines/flow/Flow;


# static fields
.field public static final synthetic i:[Lbn/o;


# instance fields
.field public final e:Landroidx/picker/features/observable/e;

.field public final h:Lkotlinx/coroutines/flow/Flow;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x1

    new-array v0, v0, [Lbn/o;

    new-instance v1, Lkotlin/jvm/internal/l;

    const-class v2, Ll2/b;

    const-string v3, "icon"

    invoke-direct {v1, v2, v3}, Lkotlin/jvm/internal/l;-><init>(Ljava/lang/Class;Ljava/lang/String;)V

    sget-object v2, Lkotlin/jvm/internal/a0;->a:Lkotlin/jvm/internal/b0;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sput-object v0, Ll2/b;->i:[Lbn/o;

    return-void
.end method

.method public constructor <init>(Landroidx/picker/features/observable/e;Lkotlinx/coroutines/flow/Flow;)V
    .locals 1

    const-string v0, "defaultIconFlow"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2/b;->e:Landroidx/picker/features/observable/e;

    iput-object p2, p0, Ll2/b;->h:Lkotlinx/coroutines/flow/Flow;

    return-void
.end method


# virtual methods
.method public final collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 8

    instance-of v0, p2, Ll2/a;

    if-eqz v0, :cond_0

    move-object v0, p2

    check-cast v0, Ll2/a;

    iget v1, v0, Ll2/a;->l:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Ll2/a;->l:I

    goto :goto_0

    :cond_0
    new-instance v0, Ll2/a;

    invoke-direct {v0, p0, p2}, Ll2/a;-><init>(Ll2/b;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p2, v0, Ll2/a;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Ll2/a;->l:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-eqz v2, :cond_3

    if-eq v2, v5, :cond_2

    if-ne v2, v4, :cond_1

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_3

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    iget-object p0, v0, Ll2/a;->i:Landroidx/picker/features/observable/e;

    iget-object p1, v0, Ll2/a;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iget-object v2, v0, Ll2/a;->e:Ll2/b;

    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v7, v2

    move-object v2, p0

    move-object p0, v7

    goto :goto_1

    :cond_3
    invoke-static {p2}, Luh/a;->l0(Ljava/lang/Object;)V

    sget-object p2, Ll2/b;->i:[Lbn/o;

    const/4 v2, 0x0

    aget-object p2, p2, v2

    iget-object v2, p0, Ll2/b;->e:Landroidx/picker/features/observable/e;

    invoke-interface {v2, p2}, Landroidx/picker/features/observable/b;->a(Lbn/o;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/graphics/drawable/Drawable;

    if-eqz p2, :cond_5

    iput-object p0, v0, Ll2/a;->e:Ll2/b;

    iput-object p1, v0, Ll2/a;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v2, v0, Ll2/a;->i:Landroidx/picker/features/observable/e;

    iput v5, v0, Ll2/a;->l:I

    invoke-interface {p1, p2, v0}, Lkotlinx/coroutines/flow/FlowCollector;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p2

    if-ne p2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_1
    move-object p2, v3

    goto :goto_2

    :cond_5
    move-object p2, v6

    :goto_2
    if-nez p2, :cond_6

    iget-object p0, p0, Ll2/b;->h:Lkotlinx/coroutines/flow/Flow;

    new-instance p2, Lk2/d;

    invoke-direct {p2, v5, p1, v2}, Lk2/d;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v6, v0, Ll2/a;->e:Ll2/b;

    iput-object v6, v0, Ll2/a;->h:Lkotlinx/coroutines/flow/FlowCollector;

    iput-object v6, v0, Ll2/a;->i:Landroidx/picker/features/observable/e;

    iput v4, v0, Ll2/a;->l:I

    invoke-interface {p0, p2, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_6

    return-object v1

    :cond_6
    :goto_3
    return-object v3
.end method
