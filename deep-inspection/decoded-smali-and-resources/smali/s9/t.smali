.class public final Ls9/t;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ls9/i0;

.field public h:Landroid/content/Context;

.field public i:Lc9/w0;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Ls9/i0;

.field public l:I


# direct methods
.method public constructor <init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/t;->k:Ls9/i0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls9/t;->j:Ljava/lang/Object;

    iget p1, p0, Ls9/t;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/t;->l:I

    iget-object p1, p0, Ls9/t;->k:Ls9/i0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Ls9/i0;->e(Landroid/content/Context;Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
