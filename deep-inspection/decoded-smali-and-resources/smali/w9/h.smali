.class public final Lw9/h;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lc9/w0;

.field public synthetic h:Ljava/lang/Object;

.field public final synthetic i:Lw9/i;

.field public j:I


# direct methods
.method public constructor <init>(Lw9/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lw9/h;->i:Lw9/i;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lw9/h;->h:Ljava/lang/Object;

    iget p1, p0, Lw9/h;->j:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lw9/h;->j:I

    iget-object p1, p0, Lw9/h;->i:Lw9/i;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Lw9/i;->f(Landroid/content/Context;Lc9/w0;Ls9/g;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
