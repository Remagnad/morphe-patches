.class public final Ls9/a1;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ls9/y0;

.field public h:Ljava/util/List;

.field public i:Ljava/util/ArrayList;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ls9/b1;

.field public l:I


# direct methods
.method public constructor <init>(Ls9/b1;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/a1;->k:Ls9/b1;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls9/a1;->j:Ljava/lang/Object;

    iget p1, p0, Ls9/a1;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/a1;->l:I

    iget-object p1, p0, Ls9/a1;->k:Ls9/b1;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ls9/b1;->a(Ls9/y0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
