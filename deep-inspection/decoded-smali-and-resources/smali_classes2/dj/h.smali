.class public final Ldj/h;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public h:I

.field public i:Ldj/i;

.field public final synthetic j:Ldj/i;

.field public k:Lkotlinx/coroutines/flow/FlowCollector;

.field public l:Ljava/util/Collection;

.field public m:Ljava/util/Iterator;

.field public n:Ljava/util/Collection;

.field public o:Lcom/samsung/app/honeyspace/edge/appsedge/data/entity/item/Item;


# direct methods
.method public constructor <init>(Ldj/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldj/h;->j:Ldj/i;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldj/h;->e:Ljava/lang/Object;

    iget p1, p0, Ldj/h;->h:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldj/h;->h:I

    iget-object p1, p0, Ldj/h;->j:Ldj/i;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Ldj/i;->emit(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
