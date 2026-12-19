.class public final Lce/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lce/j;

.field public h:Lcom/android/systemui/shared/recents/model/Task;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lce/j;

.field public k:I


# direct methods
.method public constructor <init>(Lce/j;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lce/f;->j:Lce/j;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Lce/f;->i:Ljava/lang/Object;

    iget p1, p0, Lce/f;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lce/f;->k:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Lce/f;->j:Lce/j;

    invoke-static {v1, p1, v0, p0}, Lce/j;->b(Lce/j;Lcom/android/systemui/shared/recents/model/Task;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
