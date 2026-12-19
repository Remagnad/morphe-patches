.class public final Lg1/b0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Ljava/lang/Object;

.field public i:Ljava/lang/Object;

.field public j:Lkotlin/jvm/internal/z;

.field public k:Lg1/k0;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lg1/c0;

.field public n:I


# direct methods
.method public constructor <init>(Lg1/c0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lg1/b0;->m:Lg1/c0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lg1/b0;->l:Ljava/lang/Object;

    iget p1, p0, Lg1/b0;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lg1/b0;->n:I

    iget-object p1, p0, Lg1/b0;->m:Lg1/c0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lg1/c0;->a(Lg1/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
