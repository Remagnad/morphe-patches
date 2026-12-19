.class public final Luf/d;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Luf/e;

.field public h:Landroid/view/ViewGroup;

.field public i:Landroid/os/Bundle;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Luf/e;

.field public l:I


# direct methods
.method public constructor <init>(Luf/e;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Luf/d;->k:Luf/e;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Luf/d;->j:Ljava/lang/Object;

    iget p1, p0, Luf/d;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Luf/d;->l:I

    iget-object p1, p0, Luf/d;->k:Luf/e;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, v0, p0}, Luf/e;->compose(Landroid/view/ViewGroup;[BLandroid/os/Bundle;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
