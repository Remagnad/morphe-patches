.class public final Lhb/l0;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public synthetic e:I

.field public final synthetic h:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/l0;->h:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p2}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 1

    new-instance v0, Lhb/l0;

    iget-object p0, p0, Lhb/l0;->h:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    invoke-direct {v0, p0, p2}, Lhb/l0;-><init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;Lkotlin/coroutines/Continuation;)V

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p0

    iput p0, v0, Lhb/l0;->e:I

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1, p2}, Lhb/l0;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lhb/l0;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lhb/l0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget p1, p0, Lhb/l0;->e:I

    iget-object p0, p0, Lhb/l0;->h:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    iput p1, p0, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->A:I

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "set homeOpenFolderIconSize: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
