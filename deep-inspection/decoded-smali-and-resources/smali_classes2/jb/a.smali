.class public final Ljb/a;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public synthetic e:Ljava/lang/Object;

.field public final synthetic h:Ljb/d;

.field public i:I


# direct methods
.method public constructor <init>(Ljb/d;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljb/a;->h:Ljb/d;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ljb/a;->e:Ljava/lang/Object;

    iget p1, p0, Ljb/a;->i:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljb/a;->i:I

    iget-object p1, p0, Ljb/a;->h:Ljb/d;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Ljb/d;->d(Lcom/honeyspace/sdk/source/entity/ComponentKey;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
