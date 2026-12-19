.class public final Llk/h;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Llk/t;

.field public h:Lcom/android/systemui/shared/recents/model/Task;

.field public i:Landroid/content/ComponentName;

.field public j:Lcom/honeyspace/sdk/source/entity/ComponentKey;

.field public k:I

.field public synthetic l:Ljava/lang/Object;

.field public final synthetic m:Llk/t;

.field public n:I


# direct methods
.method public constructor <init>(Llk/t;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Llk/h;->m:Llk/t;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Llk/h;->l:Ljava/lang/Object;

    iget p1, p0, Llk/h;->n:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Llk/h;->n:I

    iget-object p1, p0, Llk/h;->m:Llk/t;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Llk/t;->e(Llk/t;Lcom/android/systemui/shared/recents/model/Task;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
