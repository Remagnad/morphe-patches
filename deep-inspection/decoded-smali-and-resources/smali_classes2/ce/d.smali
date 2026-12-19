.class public final Lce/d;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lce/j;

.field public j:I


# direct methods
.method public constructor <init>(Lce/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lce/d;->i:Lce/j;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lce/d;->h:Ljava/lang/Object;

    iget p1, p0, Lce/d;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lce/d;->j:I

    iget-object p1, p0, Lce/d;->i:Lce/j;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lce/j;->a(Lce/j;Lcom/android/systemui/shared/recents/model/Task$TaskKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
