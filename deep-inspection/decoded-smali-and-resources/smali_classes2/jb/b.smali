.class public final Ljb/b;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljb/d;

.field public h:Ljava/util/List;

.field public i:Ljava/util/List;

.field public j:Ljava/util/Iterator;

.field public k:Lcom/honeyspace/ui/common/util/GroupTask;

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Ljb/d;

.field public n:I


# direct methods
.method public constructor <init>(Ljb/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljb/b;->m:Ljb/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ljb/b;->l:Ljava/lang/Object;

    iget p1, p0, Ljb/b;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljb/b;->n:I

    iget-object p1, p0, Ljb/b;->m:Ljb/d;

    invoke-virtual {p1, p0}, Ljb/d;->e(Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
