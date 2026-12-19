.class public final Lhb/w0;
.super Lkotlin/coroutines/jvm/internal/ContinuationImpl;
.source "SourceFile"


# instance fields
.field public e:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

.field public h:Lcom/honeyspace/sdk/source/entity/AppItem;

.field public synthetic i:Ljava/lang/Object;

.field public final synthetic j:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

.field public k:I


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lhb/w0;->j:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    invoke-direct {p0, p2}, Lkotlin/coroutines/jvm/internal/ContinuationImpl;-><init>(Lkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 1

    iput-object p1, p0, Lhb/w0;->i:Ljava/lang/Object;

    iget p1, p0, Lhb/w0;->k:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lhb/w0;->k:I

    iget-object p1, p0, Lhb/w0;->j:Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;

    const/4 v0, 0x0

    invoke-static {p1, v0, p0}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;->y1(Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderViewModel;Lcom/honeyspace/sdk/source/entity/AppItem;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method
