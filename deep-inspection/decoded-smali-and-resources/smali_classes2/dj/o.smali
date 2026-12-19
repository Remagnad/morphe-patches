.class public final Ldj/o;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ldj/y;

.field public h:Ljava/util/List;

.field public i:Ljava/lang/Object;

.field public j:Ljava/util/List;

.field public k:Ljava/util/List;

.field public l:Ljava/lang/Object;

.field public m:Ljava/lang/Object;

.field public n:Ljava/lang/Object;

.field public o:Lcom/honeyspace/ui/common/util/GroupTask;

.field public p:I

.field public q:I

.field public synthetic r:Ljava/lang/Object;

.field public final synthetic s:Ldj/y;

.field public t:I


# direct methods
.method public constructor <init>(Ldj/y;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/o;->s:Ldj/y;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldj/o;->r:Ljava/lang/Object;

    iget p1, p0, Ldj/o;->t:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldj/o;->t:I

    iget-object p1, p0, Ldj/o;->s:Ldj/y;

    invoke-static {p1, p0}, Ldj/y;->a(Ldj/y;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
