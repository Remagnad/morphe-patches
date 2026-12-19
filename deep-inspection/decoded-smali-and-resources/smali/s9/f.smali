.class public final Ls9/f;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ls9/g;

.field public h:Landroid/content/ComponentName;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Ls9/g;

.field public k:I


# direct methods
.method public constructor <init>(Ls9/g;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/f;->j:Ls9/g;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    iput-object p1, p0, Ls9/f;->i:Ljava/lang/Object;

    iget p1, p0, Ls9/f;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/f;->k:I

    const/4 p1, 0x0

    const/4 v0, 0x0

    iget-object v1, p0, Ls9/f;->j:Ls9/g;

    invoke-virtual {v1, p1, v0, v0, p0}, Ls9/g;->a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
