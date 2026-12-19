.class public final Lmd/y;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lmd/a0;

.field public h:Ljava/util/Set;

.field public i:Ljava/util/Set;

.field public j:Ljava/util/Set;

.field public k:Ljava/util/Iterator;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Lmd/a0;

.field public n:I


# direct methods
.method public constructor <init>(Lmd/a0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lmd/y;->m:Lmd/a0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lmd/y;->l:Ljava/lang/Object;

    iget p1, p0, Lmd/y;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lmd/y;->n:I

    iget-object p1, p0, Lmd/y;->m:Lmd/a0;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lmd/a0;->e(Ljava/util/Set;Ljava/util/Set;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
