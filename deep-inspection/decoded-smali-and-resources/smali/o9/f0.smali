.class public final Lo9/f0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/g0;

.field public h:Lc9/w0;

.field public i:Lkotlinx/coroutines/sync/Mutex;

.field public j:Lo9/k0;

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lo9/g0;

.field public n:I


# direct methods
.method public constructor <init>(Lo9/g0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/f0;->m:Lo9/g0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lo9/f0;->l:Ljava/lang/Object;

    iget p1, p0, Lo9/f0;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/f0;->n:I

    iget-object p1, p0, Lo9/f0;->m:Lo9/g0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lo9/g0;->a(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
