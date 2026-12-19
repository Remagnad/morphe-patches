.class public final Lg9/k1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lg9/l1;

.field public h:Lg9/v;

.field public i:Lc9/w0;

.field public j:Lc9/w0;

.field public k:Lkotlin/jvm/internal/z;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lg9/l1;

.field public n:I


# direct methods
.method public constructor <init>(Lg9/l1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg9/k1;->m:Lg9/l1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg9/k1;->l:Ljava/lang/Object;

    iget p1, p0, Lg9/k1;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg9/k1;->n:I

    iget-object p1, p0, Lg9/k1;->m:Lg9/l1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg9/l1;->g(Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
