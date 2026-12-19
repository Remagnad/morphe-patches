.class public final Lie/y;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/sdk/source/entity/OverviewEvent;

.field public h:Lcom/honeyspace/ui/honeypots/tasklist/viewmodel/TaskListViewModel;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lie/z;

.field public k:I


# direct methods
.method public constructor <init>(Lie/z;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lie/y;->j:Lie/z;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lie/y;->i:Ljava/lang/Object;

    iget p1, p0, Lie/y;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lie/y;->k:I

    iget-object p1, p0, Lie/y;->j:Lie/z;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lie/z;->a(Lcom/honeyspace/sdk/source/entity/OverviewEvent;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
