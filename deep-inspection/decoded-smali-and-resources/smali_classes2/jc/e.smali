.class public final Ljc/e;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public h:Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;

.field public i:Lkotlin/jvm/internal/v;

.field public j:Ljava/util/Iterator;

.field public k:Lfc/i;

.field public l:Ljava/util/Iterator;

.field public m:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public synthetic n:Ljava/lang/Object;

.field public final synthetic o:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

.field public p:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Ljc/e;->o:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Ljc/e;->n:Ljava/lang/Object;

    iget p1, p0, Ljc/e;->p:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Ljc/e;->p:I

    iget-object p1, p0, Ljc/e;->o:Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;

    const/4 v0, 0x0

    invoke-virtual {p1, v0, p0}, Lcom/honeyspace/ui/honeypots/hotseat/viewmodel/HotseatViewModel;->s(Lcom/honeyspace/sdk/source/entity/AddFolderItemEventData;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
