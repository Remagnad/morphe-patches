.class public final Lo9/h0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lo9/k0;

.field public h:Ll9/a;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lo9/k0;

.field public k:I


# direct methods
.method public constructor <init>(Lo9/k0;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lo9/h0;->j:Lo9/k0;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lo9/h0;->i:Ljava/lang/Object;

    iget p1, p0, Lo9/h0;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lo9/h0;->k:I

    iget-object p1, p0, Lo9/h0;->j:Lo9/k0;

    const/4 v0, 0x0

    invoke-static {p1, v0, v0, p0}, Lo9/k0;->d(Lo9/k0;Ll9/a;Lg9/v;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
