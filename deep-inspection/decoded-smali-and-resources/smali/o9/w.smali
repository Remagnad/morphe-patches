.class public final Lo9/w;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/k0;

.field public h:Lg9/v;

.field public i:Ljava/util/Map;

.field public j:Lkotlinx/coroutines/sync/Mutex;

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lo9/k0;

.field public n:I


# direct methods
.method public constructor <init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/w;->m:Lo9/k0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lo9/w;->l:Ljava/lang/Object;

    iget p1, p0, Lo9/w;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/w;->n:I

    iget-object p1, p0, Lo9/w;->m:Lo9/k0;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lo9/k0;->a(Lo9/k0;Ljava/util/List;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
