.class public final Lcc/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcc/f;

.field public h:Ljava/util/ArrayList;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcc/f;

.field public k:I


# direct methods
.method public constructor <init>(Lcc/f;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lcc/e;->j:Lcc/f;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lcc/e;->i:Ljava/lang/Object;

    iget p1, p0, Lcc/e;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lcc/e;->k:I

    iget-object p1, p0, Lcc/e;->j:Lcc/f;

    invoke-virtual {p1, p0}, Lcc/f;->f(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
