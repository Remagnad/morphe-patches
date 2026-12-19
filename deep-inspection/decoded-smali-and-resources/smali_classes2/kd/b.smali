.class public final Lkd/b;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lkd/d;

.field public h:Z

.field public i:Z

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lkd/d;

.field public l:I


# direct methods
.method public constructor <init>(Lkd/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lkd/b;->k:Lkd/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lkd/b;->j:Ljava/lang/Object;

    iget p1, p0, Lkd/b;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lkd/b;->l:I

    iget-object p1, p0, Lkd/b;->k:Lkd/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Lkd/d;->b(ZZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
