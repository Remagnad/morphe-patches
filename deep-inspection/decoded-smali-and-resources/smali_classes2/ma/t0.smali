.class public final Lma/t0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public h:Lha/r;

.field public i:Ljava/util/Iterator;

.field public j:Lha/e;

.field public synthetic k:Ljava/lang/Object;

.field public final synthetic l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

.field public m:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lma/t0;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lma/t0;->k:Ljava/lang/Object;

    iget p1, p0, Lma/t0;->m:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lma/t0;->m:I

    iget-object p1, p0, Lma/t0;->l:Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, v0, p0}, Lcom/honeyspace/ui/honeypots/applist/viewmodel/ApplistViewModel;->e0(Lha/r;Lcom/honeyspace/ui/common/Outcome$Success;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
