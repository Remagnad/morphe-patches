.class public final Ldc/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Landroid/content/ComponentName;

.field public h:Landroid/os/UserHandle;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ldc/m;

.field public k:I


# direct methods
.method public constructor <init>(Ldc/m;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ldc/e;->j:Ldc/m;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ldc/e;->i:Ljava/lang/Object;

    iget p1, p0, Ldc/e;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ldc/e;->k:I

    iget-object p1, p0, Ldc/e;->j:Ldc/m;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Ldc/m;->e(Landroid/content/ComponentName;Landroid/os/UserHandle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
