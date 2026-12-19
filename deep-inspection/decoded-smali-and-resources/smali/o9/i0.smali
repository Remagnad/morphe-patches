.class public final Lo9/i0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljava/lang/Object;

.field public h:Lkotlinx/coroutines/sync/Mutex;

.field public i:Lo9/k0;

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lo9/j0;

.field public m:I


# direct methods
.method public constructor <init>(Lo9/j0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/i0;->l:Lo9/j0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lo9/i0;->k:Ljava/lang/Object;

    iget p1, p0, Lo9/i0;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/i0;->m:I

    iget-object p1, p0, Lo9/i0;->l:Lo9/j0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lo9/j0;->a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
