.class public final Lnb/d;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:I

.field public final synthetic h:Lnb/f;

.field public final synthetic i:Lnb/b;

.field public final synthetic j:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

.field public final synthetic k:I


# direct methods
.method public constructor <init>(Lnb/f;Lnb/b;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;ILkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lnb/d;->h:Lnb/f;

    iput-object p2, p0, Lnb/d;->i:Lnb/b;

    iput-object p3, p0, Lnb/d;->j:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    iput p4, p0, Lnb/d;->k:I

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lnb/d;

    iget-object v1, p0, Lnb/d;->h:Lnb/f;

    iget-object v2, p0, Lnb/d;->i:Lnb/b;

    iget-object v3, p0, Lnb/d;->j:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    iget v4, p0, Lnb/d;->k:I

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lnb/d;-><init>(Lnb/f;Lnb/b;Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;ILkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lnb/d;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lnb/d;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lnb/d;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 6

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v0

    iget v1, p0, Lnb/d;->e:I

    const-string v2, "null cannot be cast to non-null type com.honeyspace.sdk.source.entity.AppItem"

    iget-object v3, p0, Lnb/d;->i:Lnb/b;

    iget-object v4, p0, Lnb/d;->h:Lnb/f;

    const/4 v5, 0x1

    if-eqz v1, :cond_1

    if-ne v1, v5, :cond_0

    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_0
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_1
    invoke-static {p1}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p1, v4, Lnb/f;->m:Lcom/honeyspace/sdk/HoneySystemSource;

    invoke-interface {p1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object p1

    iget-object v1, v3, Lnb/b;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getComponent()Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v1

    iput v5, p0, Lnb/d;->e:I

    invoke-interface {p1, v1, p0}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p1

    if-ne p1, v0, :cond_2

    return-object v0

    :cond_2
    :goto_0
    check-cast p1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    sget-object v0, Lmm/n;->a:Lmm/n;

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object p1

    if-eqz p1, :cond_3

    new-instance v1, Landroid/graphics/drawable/BitmapDrawable;

    iget-object v4, v4, Lnb/f;->h:Lcom/honeyspace/ui/common/entity/HoneyPot;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/entity/HoneyPot;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    invoke-direct {v1, v4, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget-object p1, v3, Lnb/b;->e:Lcom/honeyspace/sdk/source/entity/IconItem;

    invoke-static {p1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lcom/honeyspace/sdk/source/entity/AppItem;

    invoke-virtual {p1}, Lcom/honeyspace/sdk/source/entity/AppItem;->getIcon()Landroidx/lifecycle/MutableLiveData;

    move-result-object p1

    iget-object v2, p0, Lnb/d;->j:Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;

    iget p0, p0, Lnb/d;->k:I

    invoke-virtual {v2, v1, p0}, Lcom/honeyspace/ui/common/iconview/AppShortcutBadge;->get(Landroid/graphics/drawable/Drawable;I)Landroid/graphics/drawable/Drawable;

    move-result-object p0

    invoke-virtual {p1, p0}, Landroidx/lifecycle/MutableLiveData;->postValue(Ljava/lang/Object;)V

    :cond_3
    return-object v0
.end method
