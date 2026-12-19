.class public final Leb/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public final synthetic e:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

.field public final synthetic h:Z

.field public final synthetic i:Leb/o0;

.field public final synthetic j:Lbb/g;

.field public final synthetic k:Landroid/graphics/drawable/Drawable;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;ZLeb/o0;Lbb/g;Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Leb/d;->e:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    iput-boolean p2, p0, Leb/d;->h:Z

    iput-object p3, p0, Leb/d;->i:Leb/o0;

    iput-object p4, p0, Leb/d;->j:Lbb/g;

    iput-object p5, p0, Leb/d;->k:Landroid/graphics/drawable/Drawable;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p6}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 7

    new-instance p1, Leb/d;

    iget-object v1, p0, Leb/d;->e:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    iget-boolean v2, p0, Leb/d;->h:Z

    iget-object v3, p0, Leb/d;->i:Leb/o0;

    iget-object v4, p0, Leb/d;->j:Lbb/g;

    iget-object v5, p0, Leb/d;->k:Landroid/graphics/drawable/Drawable;

    move-object v0, p1

    move-object v6, p2

    invoke-direct/range {v0 .. v6}, Leb/d;-><init>(Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;ZLeb/o0;Lbb/g;Landroid/graphics/drawable/Drawable;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Leb/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Leb/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Leb/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 3

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, p0, Leb/d;->e:Lcom/honeyspace/ui/common/iconview/FolderIconSupplier;

    const-string v0, "createIconWithBg set final icon in main dispatcher"

    invoke-static {p1, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    iget-boolean p1, p0, Leb/d;->h:Z

    iget-object v0, p0, Leb/d;->i:Leb/o0;

    if-eqz p1, :cond_1

    invoke-virtual {v0}, Leb/o0;->n()Lhb/i0;

    move-result-object p1

    iget-object p1, p1, Lhb/i0;->t0:Lkotlinx/coroutines/Job;

    const/4 v1, 0x0

    if-eqz p1, :cond_0

    invoke-interface {p1}, Lkotlinx/coroutines/Job;->isActive()Z

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_0

    move v1, v2

    :cond_0
    if-eqz v1, :cond_4

    :cond_1
    iget-object p1, p0, Leb/d;->j:Lbb/g;

    iget-object v1, p1, Lbb/g;->e:Lcom/honeyspace/ui/common/iconview/FolderIconView;

    iget-object p0, p0, Leb/d;->k:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p0}, Lcom/honeyspace/ui/common/iconview/IconView;->setIcon(Landroid/graphics/drawable/Drawable;)V

    iget-object p1, p1, Lbb/g;->h:Lcom/honeyspace/sdk/source/entity/FolderItem;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    :goto_0
    if-nez p1, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->setValue(Ljava/lang/Object;)V

    :goto_1
    invoke-static {v0, p0}, Leb/o0;->c(Leb/o0;Landroid/graphics/drawable/Drawable;)V

    :cond_4
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
