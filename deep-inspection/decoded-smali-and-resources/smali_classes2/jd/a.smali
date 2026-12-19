.class public final Ljd/a;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Ljd/i;

.field public h:Z

.field public i:Z

.field public j:I

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Ljd/i;

.field public m:I


# direct methods
.method public constructor <init>(Ljd/i;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljd/a;->l:Ljd/i;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ljd/a;->k:Ljava/lang/Object;

    iget p1, p0, Ljd/a;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljd/a;->m:I

    iget-object p1, p0, Ljd/a;->l:Ljd/i;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Ljd/i;->a(Ljd/i;ZILkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
