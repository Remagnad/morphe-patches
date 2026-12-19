.class public final Ls9/u0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public h:Ljava/util/List;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

.field public k:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ls9/u0;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ls9/u0;->i:Ljava/lang/Object;

    iget p1, p0, Ls9/u0;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ls9/u0;->k:I

    iget-object p1, p0, Ls9/u0;->j:Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;

    const/4 v0, 0x0

    invoke-static {v0, p1, v0, p0}, Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;->a(Landroid/content/Context;Lcom/honeyspace/search/ui/honeypot/presentation/content/ContentsViewModel;Ljava/util/List;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
