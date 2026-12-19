.class public final Lnl/n;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lnl/p;

.field public h:Ljava/lang/String;

.field public i:Landroid/graphics/Picture;

.field public j:Z

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lnl/p;

.field public m:I


# direct methods
.method public constructor <init>(Lnl/p;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnl/n;->l:Lnl/p;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 7

    iput-object p1, p0, Lnl/n;->k:Ljava/lang/Object;

    iget p1, p0, Lnl/n;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lnl/n;->m:I

    iget-object v0, p0, Lnl/n;->l:Lnl/p;

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v6, p0

    invoke-virtual/range {v0 .. v6}, Lnl/p;->d(Landroid/view/View;Ljava/lang/String;IIZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
