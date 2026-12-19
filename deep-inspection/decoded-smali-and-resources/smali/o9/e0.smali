.class public final Lo9/e0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/k0;

.field public h:Ll9/a;

.field public i:Lkotlin/jvm/internal/y;

.field public synthetic j:Ljava/lang/Object;

.field public final synthetic k:Lo9/k0;

.field public l:I


# direct methods
.method public constructor <init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/e0;->k:Lo9/k0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lo9/e0;->j:Ljava/lang/Object;

    iget p1, p0, Lo9/e0;->l:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/e0;->l:I

    iget-object p1, p0, Lo9/e0;->k:Lo9/k0;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lo9/k0;->c(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
