.class public final Leb/z;
.super Lkotlin/jvm/internal/k;
.source "SourceFile"

# interfaces
.implements Lum/a;


# instance fields
.field public final synthetic e:Lhb/i0;

.field public final synthetic h:Leb/o0;

.field public final synthetic i:Lcom/honeyspace/sdk/source/entity/FolderItem;


# direct methods
.method public constructor <init>(Lhb/i0;Leb/o0;Lcom/honeyspace/sdk/source/entity/FolderItem;)V
    .locals 0

    iput-object p1, p0, Leb/z;->e:Lhb/i0;

    iput-object p2, p0, Leb/z;->h:Leb/o0;

    iput-object p3, p0, Leb/z;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/k;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .locals 13

    iget-object v0, p0, Leb/z;->e:Lhb/i0;

    iget-boolean v1, v0, Lhb/i0;->j0:Z

    const/4 v2, 0x0

    iget-object v3, p0, Leb/z;->i:Lcom/honeyspace/sdk/source/entity/FolderItem;

    iget-object p0, p0, Leb/z;->h:Leb/o0;

    if-eqz v1, :cond_2

    iget-boolean v1, v0, Lhb/i0;->k0:Z

    if-eqz v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    iput-boolean v1, v0, Lhb/i0;->i0:Z

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    iget v0, v0, Lhb/i0;->i:I

    iput v0, v1, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->u:I

    invoke-virtual {p0}, Leb/o0;->m()Lj8/m0;

    move-result-object p0

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/FolderItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/lifecycle/LiveData;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_1

    const/4 v1, 0x7

    const/4 v2, 0x0

    invoke-static {v0, v2, v2, v1}, Lk9/a;->v0(Landroid/graphics/drawable/Drawable;III)Landroid/graphics/Bitmap;

    move-result-object v2

    :cond_1
    const/16 v0, 0x7e

    const-string v1, "request_unlock"

    invoke-static {p0, v0, v1, v2}, Lj8/m0;->g(Lj8/m0;ILjava/lang/String;Landroid/graphics/Bitmap;)V

    goto :goto_1

    :cond_2
    :goto_0
    iget-boolean v1, v0, Lhb/i0;->k0:Z

    if-eqz v1, :cond_3

    invoke-virtual {p0}, Leb/o0;->q()Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;

    move-result-object v1

    invoke-virtual {p0}, Leb/o0;->getContext()Landroid/content/Context;

    move-result-object v4

    iget v5, v0, Lhb/i0;->i:I

    invoke-virtual {v0}, Lhb/i0;->P0()Z

    move-result v6

    invoke-virtual {v1, v4, v5, v6}, Lcom/honeyspace/ui/honeypots/folder/viewmodel/FolderSharedViewModel;->d(Landroid/content/Context;IZ)V

    :cond_3
    invoke-virtual {p0}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getHoneyPotScope()Lkotlinx/coroutines/CoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Leb/y;

    invoke-direct {v10, v0, v3, v2}, Leb/y;-><init>(Lhb/i0;Lcom/honeyspace/sdk/source/entity/FolderItem;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :goto_1
    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method
