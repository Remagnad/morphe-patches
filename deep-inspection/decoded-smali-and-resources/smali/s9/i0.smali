.class public final Ls9/i0;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public final e:Landroid/content/Context;

.field public final h:Ls9/g;

.field public final i:Ls9/e;

.field public final j:Lf9/p1;

.field public final k:Lw9/d;

.field public final l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

.field public m:Ljava/util/List;

.field public n:Ls9/t0;

.field public o:Lo9/f;

.field public final p:I

.field public final q:I

.field public final r:Z

.field public final s:Ls9/i;

.field public final t:Ls9/i;

.field public final u:Ls9/h0;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ls9/g;Ls9/e;Lf9/p1;Lw9/d;Lcom/honeyspace/sdk/source/ShortcutDataSource;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cardBuildContext"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "cardActionContext"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "searchableManager"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "iconMaker"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "shortcutDataSource"

    invoke-static {p6, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls9/i0;->e:Landroid/content/Context;

    iput-object p2, p0, Ls9/i0;->h:Ls9/g;

    iput-object p3, p0, Ls9/i0;->i:Ls9/e;

    iput-object p4, p0, Ls9/i0;->j:Lf9/p1;

    iput-object p5, p0, Ls9/i0;->k:Lw9/d;

    iput-object p6, p0, Ls9/i0;->l:Lcom/honeyspace/sdk/source/ShortcutDataSource;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ls9/i0;->m:Ljava/util/List;

    const/4 p1, 0x3

    iput p1, p0, Ls9/i0;->p:I

    const/4 p1, -0x1

    iput p1, p0, Ls9/i0;->q:I

    sget-boolean p1, Le9/c;->a:Z

    sget-boolean p1, Le9/c;->b:Z

    iput-boolean p1, p0, Ls9/i0;->r:Z

    new-instance p1, Ls9/i;

    const/4 p2, 0x1

    invoke-direct {p1, p0, p2}, Ls9/i;-><init>(Ls9/i0;I)V

    iput-object p1, p0, Ls9/i0;->s:Ls9/i;

    new-instance p1, Ls9/i;

    const/4 p2, 0x0

    invoke-direct {p1, p0, p2}, Ls9/i;-><init>(Ls9/i0;I)V

    iput-object p1, p0, Ls9/i0;->t:Ls9/i;

    new-instance p1, Ls9/h0;

    invoke-direct {p1, p0}, Ls9/h0;-><init>(Ls9/i0;)V

    iput-object p1, p0, Ls9/i0;->u:Ls9/h0;

    return-void
.end method

.method public static final a(Ls9/i0;Landroid/content/pm/ShortcutInfo;)Landroid/content/Intent;
    .locals 3

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getId()Ljava/lang/String;

    move-result-object p0

    const-string v0, "shortcutInfo.id"

    invoke-static {p0, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getPackage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "shortcutInfo.getPackage()"

    invoke-static {v0, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "com.android.launcher3.DEEP_SHORTCUT"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x10200000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shortcut_id"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p0

    invoke-virtual {p1}, Landroid/content/pm/ShortcutInfo;->getActivity()Landroid/content/ComponentName;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/content/Intent;->setComponent(Landroid/content/ComponentName;)Landroid/content/Intent;

    move-result-object p0

    return-object p0
.end method

.method public static final b(Ls9/i0;Lc9/w0;I)V
    .locals 5

    iget-object v0, p0, Ls9/i0;->m:Ljava/util/List;

    iget-object v1, p0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v2, "result"

    invoke-static {p1, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v2, "logCardList"

    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v1, v1, Ls9/e;->q:Lf9/u0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Lf9/u0;->b()V

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iget-object v3, p1, Lc9/w0;->b:Ljava/lang/String;

    iget-object v4, v1, Lf9/u0;->p:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, v1, Lf9/u0;->B:Ljava/lang/String;

    if-eqz v3, :cond_0

    iget-object v4, v1, Lf9/u0;->m:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_0
    iget-object v3, v1, Lf9/u0;->C:Ljava/lang/String;

    if-eqz v3, :cond_1

    iget-object v4, v1, Lf9/u0;->n:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_1
    iget-object v3, v1, Lf9/u0;->D:Ljava/lang/String;

    if-eqz v3, :cond_2

    iget-object v4, v1, Lf9/u0;->o:Ljava/lang/String;

    invoke-virtual {v2, v4, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    :cond_2
    iget-object v3, v1, Lf9/u0;->u:Ljava/lang/String;

    iget-object v4, v1, Lf9/u0;->w:Ljava/lang/String;

    invoke-virtual {v2, v3, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v3, p1, Lc9/w0;->a:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result v0

    iget v4, v1, Lf9/u0;->x:I

    if-eq v0, v4, :cond_3

    iget-object v4, v1, Lf9/u0;->r:Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v4, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    const-string v0, "AppTask"

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    iget-object p1, p1, Lc9/w0;->e:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge p2, v4, :cond_4

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    const-string v4, "null cannot be cast to non-null type com.honeyspace.search.data.Content.AppContent"

    invoke-static {p1, v4}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lc9/b;

    iget-object p1, p1, Lc9/b;->m:Ljava/lang/String;

    iget-object v4, v1, Lf9/u0;->s:Ljava/lang/String;

    invoke-virtual {v2, v4, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    iget-object p1, v1, Lf9/u0;->t:Ljava/lang/String;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5
    const-string p1, "com.samsung.android.app.galaxyfinder/moreoptions"

    invoke-static {v3, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    if-lez p2, :cond_6

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_6
    move-object p1, v3

    :goto_0
    iget-object p2, v1, Lf9/u0;->q:Ljava/lang/String;

    invoke-virtual {v2, p2, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, v1, Lf9/u0;->E:Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;

    iget-object p2, v1, Lf9/u0;->l:Ljava/lang/String;

    invoke-virtual {p1, p2, v2}, Lcom/samsung/android/rubin/sdk/module/generalcollection/RunestoneCollectionApi;->sendLog(Ljava/lang/String;Ljava/util/Map;)Lcom/samsung/android/rubin/sdk/common/result/ApiResult;

    iget-object p1, p0, Ls9/i0;->m:Ljava/util/List;

    const-string p2, "com.android.settings.intelligence"

    invoke-interface {p1, p2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    iget-object v1, p0, Ls9/i0;->m:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7

    add-int/lit8 p1, p1, 0x1

    :cond_7
    const/4 v1, 0x1

    invoke-static {p2, v3, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-nez p2, :cond_9

    invoke-static {v0, v3, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_8

    goto :goto_1

    :cond_8
    const/4 p0, 0x0

    goto :goto_2

    :cond_9
    :goto_1
    iget-object p0, p0, Ls9/i0;->m:Ljava/util/List;

    invoke-interface {p0, v3}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p0

    add-int/2addr p0, v1

    :goto_2
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " - "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "card"

    invoke-virtual {p2, p1, p0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p0, Li9/c;->e:Li9/c;

    const-string p1, "115"

    invoke-virtual {p0, p1, p2}, Li9/c;->b(Ljava/lang/String;Ljava/util/HashMap;)V

    return-void
.end method

.method public static final c(Ls9/i0;Landroid/view/View;Ljava/lang/String;)V
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Landroidx/picker/widget/g;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p0, p2}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    new-instance p2, Landroid/view/ContextThemeWrapper;

    const v1, 0x7f140389

    invoke-direct {p2, p0, v1}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    new-instance v1, Landroidx/appcompat/widget/f2;

    const v2, 0x800003

    invoke-direct {v1, p2, p1, v2}, Landroidx/appcompat/widget/f2;-><init>(Landroid/view/ContextThemeWrapper;Landroid/view/View;I)V

    new-instance v2, Lj/k;

    invoke-direct {v2, p2}, Lj/k;-><init>(Landroid/content/Context;)V

    iget-object p2, v1, Landroidx/appcompat/widget/f2;->a:Lk/l;

    const v3, 0x7f0f000a

    invoke-virtual {v2, v3, p2}, Lj/k;->inflate(ILandroid/view/Menu;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v2, 0x7f0705c1

    invoke-virtual {p2, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p2

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const v2, 0x7f0705c2

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    invoke-virtual {v1, p2, p0}, Landroidx/appcompat/widget/f2;->c(II)V

    iput-object v0, v1, Landroidx/appcompat/widget/f2;->d:Landroidx/appcompat/widget/e2;

    invoke-virtual {v1}, Landroidx/appcompat/widget/f2;->d()V

    sget-object p0, Ly0/y0;->a:Ljava/util/WeakHashMap;

    invoke-static {p1}, Ly0/n0;->b(Landroid/view/View;)Z

    move-result p0

    if-nez p0, :cond_0

    invoke-virtual {v1}, Landroidx/appcompat/widget/f2;->a()V

    goto :goto_0

    :cond_0
    new-instance p0, Ls9/g0;

    const/4 p2, 0x0

    invoke-direct {p0, p1, v1, p2}, Ls9/g0;-><init>(Landroid/view/View;Ljava/lang/Object;I)V

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    :goto_0
    return-void
.end method


# virtual methods
.method public final d(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Ls9/p;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ls9/p;

    iget v4, v3, Ls9/p;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ls9/p;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Ls9/p;

    invoke-direct {v3, v0, v2}, Ls9/p;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ls9/p;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ls9/p;->k:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, Ls9/p;->h:Lc9/w0;

    iget-object v1, v3, Ls9/p;->e:Ls9/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v28, v1

    move-object v1, v0

    move-object/from16 v0, v28

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v2}, Ls9/e;->d()Z

    move-result v2

    iput-object v0, v3, Ls9/p;->e:Ls9/i0;

    iput-object v1, v3, Ls9/p;->h:Lc9/w0;

    iput v6, v3, Ls9/p;->k:I

    iget-object v5, v0, Ls9/i0;->h:Ls9/g;

    iget-object v7, v0, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v5, v7, v1, v2, v3}, Ls9/g;->c(Landroid/content/Context;Lc9/w0;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_3

    return-object v4

    :cond_3
    :goto_1
    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    iget-object v3, v1, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v4, Ls9/o;

    const/4 v5, 0x0

    invoke-direct {v4, v1, v0, v5, v6}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v3, v4}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v3

    iget-object v4, v1, Lc9/w0;->h:Ljava/lang/String;

    if-nez v4, :cond_5

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v5

    :goto_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :cond_5
    move-object v10, v4

    new-instance v4, Lkotlin/jvm/internal/z;

    invoke-direct {v4}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v7, Lf9/y1;->p:Lf9/y1;

    iput-object v7, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v7, v1, Lc9/w0;->k:Landroid/content/Intent;

    const/4 v8, 0x0

    if-eqz v7, :cond_6

    iget-object v9, v0, Ls9/i0;->e:Landroid/content/Context;

    const v11, 0x7f130245

    invoke-virtual {v9, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v11, "context.getString(R.stri\u2026der_action_search_in_app)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, Ls9/s;

    invoke-direct {v11, v1, v8}, Ls9/s;-><init>(Lc9/w0;I)V

    iput-object v11, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v10, v6, v8

    iget-object v11, v0, Ls9/i0;->e:Landroid/content/Context;

    const v12, 0x7f1302a3

    invoke-virtual {v11, v12, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "context.getString(R.stri\u2026btn_search_in_app, title)"

    invoke-static {v6, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    iget-object v7, v1, Lc9/w0;->l:Landroid/content/Intent;

    if-eqz v7, :cond_7

    iget-object v9, v0, Ls9/i0;->e:Landroid/content/Context;

    const v11, 0x7f130244

    invoke-virtual {v9, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    const-string v11, "context.getString(R.stri\u2026_header_action_go_to_app)"

    invoke-static {v9, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v11, Ls9/s;

    invoke-direct {v11, v1, v6}, Ls9/s;-><init>(Lc9/w0;I)V

    iput-object v11, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v10, v6, v8

    iget-object v11, v0, Ls9/i0;->e:Landroid/content/Context;

    const v12, 0x7f1302a2

    invoke-virtual {v11, v12, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v11, "context.getString(R.stri\u2026ter_btn_go_to_app, title)"

    invoke-static {v6, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_3
    move-object/from16 v18, v6

    move-object/from16 v16, v9

    goto :goto_4

    :cond_7
    const-string v6, ""

    move-object v7, v5

    move-object/from16 v16, v6

    move-object/from16 v18, v16

    :goto_4
    new-instance v6, Lt9/a;

    iget-object v9, v1, Lc9/w0;->a:Ljava/lang/String;

    iget-object v11, v1, Lc9/w0;->b:Ljava/lang/String;

    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v2, :cond_8

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v5

    :cond_8
    move-object v12, v5

    const v2, 0x7f0b00e1

    invoke-virtual {v0, v2}, Ls9/i0;->k(I)I

    move-result v13

    iget-object v5, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v5}, Ls9/e;->d()Z

    move-result v14

    iget v15, v0, Ls9/i0;->q:I

    if-eqz v14, :cond_9

    move v14, v15

    goto :goto_5

    :cond_9
    move v14, v2

    :goto_5
    new-instance v2, Ls9/q;

    invoke-direct {v2, v4, v7, v0, v8}, Ls9/q;-><init>(Lkotlin/jvm/internal/z;Landroid/content/Intent;Ls9/i0;I)V

    new-instance v4, Ls9/r;

    invoke-direct {v4, v0, v1, v8}, Ls9/r;-><init>(Ls9/i0;Lc9/w0;I)V

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v7, 0x7f0b003c

    invoke-virtual {v0, v7}, Ls9/i0;->k(I)I

    move-result v22

    invoke-virtual {v5}, Ls9/e;->d()Z

    move-result v0

    if-eqz v0, :cond_a

    move/from16 v23, v15

    goto :goto_6

    :cond_a
    move/from16 v23, v7

    :goto_6
    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-virtual {v1}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v26

    const v27, 0x33000

    move-object v7, v6

    move-object v8, v9

    move-object v9, v11

    move-object v11, v3

    const/4 v0, 0x3

    move v15, v0

    move-object/from16 v17, v2

    move-object/from16 v19, v4

    invoke-direct/range {v7 .. v27}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v6
.end method

.method public final e(Landroid/content/Context;Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    instance-of v3, v2, Ls9/t;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ls9/t;

    iget v4, v3, Ls9/t;->l:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ls9/t;->l:I

    goto :goto_0

    :cond_0
    new-instance v3, Ls9/t;

    invoke-direct {v3, v0, v2}, Ls9/t;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ls9/t;->j:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ls9/t;->l:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, Ls9/t;->i:Lc9/w0;

    iget-object v1, v3, Ls9/t;->h:Landroid/content/Context;

    iget-object v3, v3, Ls9/t;->e:Ls9/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v29, v2

    move-object v2, v0

    move-object v0, v3

    move-object/from16 v3, v29

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v2}, Ls9/e;->d()Z

    move-result v2

    iput-object v0, v3, Ls9/t;->e:Ls9/i0;

    move-object/from16 v5, p1

    iput-object v5, v3, Ls9/t;->h:Landroid/content/Context;

    iput-object v1, v3, Ls9/t;->i:Lc9/w0;

    iput v6, v3, Ls9/t;->l:I

    iget-object v7, v0, Ls9/i0;->h:Ls9/g;

    iget-object v8, v0, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v7, v8, v1, v2, v3}, Ls9/g;->c(Landroid/content/Context;Lc9/w0;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_3

    return-object v4

    :cond_3
    move-object v3, v2

    move-object v2, v1

    move-object v1, v5

    :goto_1
    check-cast v3, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    iget-object v4, v2, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v5, Ls9/v;

    const/4 v7, 0x0

    invoke-direct {v5, v1, v2, v0, v7}, Ls9/v;-><init>(Landroid/content/Context;Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;)V

    invoke-static {v4, v5}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v1

    iget-object v4, v2, Lc9/w0;->h:Ljava/lang/String;

    if-nez v4, :cond_5

    if-eqz v3, :cond_4

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v4

    goto :goto_2

    :cond_4
    move-object v4, v7

    :goto_2
    invoke-static {v4}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    :cond_5
    move-object v11, v4

    new-instance v4, Lkotlin/jvm/internal/z;

    invoke-direct {v4}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v5, Lf9/y1;->q:Lf9/y1;

    iput-object v5, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    iget-object v5, v2, Lc9/w0;->k:Landroid/content/Intent;

    const/4 v8, 0x3

    const/4 v9, 0x0

    if-eqz v5, :cond_6

    iget-object v10, v0, Ls9/i0;->e:Landroid/content/Context;

    const v12, 0x7f130245

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-string v12, "context.getString(R.stri\u2026der_action_search_in_app)"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Ls9/s;

    const/4 v13, 0x2

    invoke-direct {v12, v2, v13}, Ls9/s;-><init>(Lc9/w0;I)V

    iput-object v12, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-array v12, v6, [Ljava/lang/Object;

    aput-object v11, v12, v9

    iget-object v13, v0, Ls9/i0;->e:Landroid/content/Context;

    const v14, 0x7f1302a3

    invoke-virtual {v13, v14, v12}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "context.getString(R.stri\u2026btn_search_in_app, title)"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_3

    :cond_6
    iget-object v5, v2, Lc9/w0;->l:Landroid/content/Intent;

    if-eqz v5, :cond_7

    iget-object v10, v0, Ls9/i0;->e:Landroid/content/Context;

    const v12, 0x7f130244

    invoke-virtual {v10, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const-string v12, "context.getString(R.stri\u2026_header_action_go_to_app)"

    invoke-static {v10, v12}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v12, Ls9/s;

    invoke-direct {v12, v2, v8}, Ls9/s;-><init>(Lc9/w0;I)V

    iput-object v12, v4, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    new-array v12, v6, [Ljava/lang/Object;

    aput-object v11, v12, v9

    iget-object v13, v0, Ls9/i0;->e:Landroid/content/Context;

    const v14, 0x7f1302a2

    invoke-virtual {v13, v14, v12}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const-string v13, "context.getString(R.stri\u2026ter_btn_go_to_app, title)"

    invoke-static {v12, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_3
    move-object/from16 v17, v10

    move-object/from16 v19, v12

    goto :goto_4

    :cond_7
    const-string v5, ""

    move-object/from16 v17, v5

    move-object/from16 v19, v17

    move-object v5, v7

    :goto_4
    iget-object v10, v2, Lc9/w0;->i:Landroid/graphics/drawable/Drawable;

    if-eqz v10, :cond_9

    iget-object v12, v0, Ls9/i0;->h:Ls9/g;

    iget-object v12, v12, Ls9/g;->d:Lw9/i;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10}, Lw9/i;->c(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v10

    if-nez v10, :cond_8

    goto :goto_5

    :cond_8
    move-object v13, v10

    goto :goto_6

    :cond_9
    :goto_5
    if-eqz v3, :cond_a

    invoke-virtual {v3}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v7

    :cond_a
    move-object v13, v7

    :goto_6
    iget-object v3, v2, Lc9/w0;->a:Ljava/lang/String;

    iget-object v10, v2, Lc9/w0;->b:Ljava/lang/String;

    invoke-static {v1}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v12

    iget-object v1, v0, Ls9/i0;->h:Ls9/g;

    invoke-virtual {v1}, Ls9/g;->b()I

    move-result v14

    iget-object v1, v0, Ls9/i0;->h:Ls9/g;

    iget v1, v1, Ls9/g;->g:I

    if-ne v1, v8, :cond_b

    move v9, v6

    :cond_b
    if-eqz v9, :cond_c

    const/4 v1, -0x1

    goto :goto_7

    :cond_c
    const v1, 0x7f0b0022

    :goto_7
    move v15, v1

    const v1, 0x7f0b0039

    invoke-virtual {v0, v1}, Ls9/i0;->k(I)I

    move-result v23

    iget-object v7, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v7}, Ls9/e;->d()Z

    move-result v7

    if-eqz v7, :cond_d

    iget v1, v0, Ls9/i0;->q:I

    :cond_d
    move/from16 v24, v1

    invoke-virtual {v2}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v27

    new-instance v1, Lt9/a;

    move-object v8, v1

    const/16 v16, 0x0

    new-instance v7, Ls9/q;

    move-object/from16 v18, v7

    invoke-direct {v7, v4, v5, v0, v6}, Ls9/q;-><init>(Lkotlin/jvm/internal/z;Landroid/content/Intent;Ls9/i0;I)V

    new-instance v4, Ls9/r;

    move-object/from16 v20, v4

    invoke-direct {v4, v0, v2, v6}, Ls9/r;-><init>(Ls9/i0;Lc9/w0;I)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const v28, 0x33080

    move-object v9, v3

    invoke-direct/range {v8 .. v28}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v1
.end method

.method public final f(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Ls9/w;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ls9/w;

    iget v4, v3, Ls9/w;->k:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ls9/w;->k:I

    goto :goto_0

    :cond_0
    new-instance v3, Ls9/w;

    invoke-direct {v3, v0, v2}, Ls9/w;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ls9/w;->i:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ls9/w;->k:I

    const/4 v6, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v6, :cond_1

    iget-object v0, v3, Ls9/w;->h:Lc9/w0;

    iget-object v1, v3, Ls9/w;->e:Ls9/i0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v29, v1

    move-object v1, v0

    move-object/from16 v0, v29

    goto :goto_1

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v2}, Ls9/e;->d()Z

    move-result v2

    iput-object v0, v3, Ls9/w;->e:Ls9/i0;

    iput-object v1, v3, Ls9/w;->h:Lc9/w0;

    iput v6, v3, Ls9/w;->k:I

    iget-object v5, v0, Ls9/i0;->h:Ls9/g;

    iget-object v7, v0, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v5, v7, v1, v2, v3}, Ls9/g;->c(Landroid/content/Context;Lc9/w0;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v4, :cond_3

    return-object v4

    :cond_3
    :goto_1
    check-cast v2, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    iget-object v3, v1, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v4, Ls9/o;

    const/4 v5, 0x0

    const/4 v7, 0x2

    invoke-direct {v4, v1, v0, v5, v7}, Ls9/o;-><init>(Lc9/w0;Ls9/i0;Lkotlin/coroutines/Continuation;I)V

    invoke-static {v3, v4}, Luh/a;->a(Ljava/util/ArrayList;Lum/f;)Ljava/util/List;

    move-result-object v3

    new-instance v4, Lt9/a;

    iget-object v9, v1, Lc9/w0;->a:Ljava/lang/String;

    iget-object v10, v1, Lc9/w0;->b:Ljava/lang/String;

    if-eqz v2, :cond_4

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v8

    goto :goto_2

    :cond_4
    move-object v8, v5

    :goto_2
    invoke-static {v8}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v3}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v12

    if-eqz v2, :cond_5

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v3

    move-object v13, v3

    goto :goto_3

    :cond_5
    move-object v13, v5

    :goto_3
    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    iget-object v3, v0, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v8, 0x7f130244

    invoke-virtual {v3, v8}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-string v8, "context.resources.getStr\u2026n_go_to_app\n            )"

    invoke-static {v3, v8}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v8, Lg9/w2;

    invoke-direct {v8, v1, v6}, Lg9/w2;-><init>(Lc9/w0;I)V

    new-array v6, v6, [Ljava/lang/Object;

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getLabel()Ljava/lang/CharSequence;

    move-result-object v5

    :cond_6
    invoke-static {v5}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    const/4 v5, 0x0

    aput-object v2, v6, v5

    iget-object v2, v0, Ls9/i0;->e:Landroid/content/Context;

    const v5, 0x7f1302a2

    invoke-virtual {v2, v5, v6}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v19

    new-instance v2, Ls9/r;

    move-object/from16 v20, v2

    invoke-direct {v2, v0, v1, v7}, Ls9/r;-><init>(Ls9/i0;Lc9/w0;I)V

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-virtual {v1}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v27

    const v28, 0x3f0e0

    move-object v0, v8

    move-object v8, v4

    move-object/from16 v17, v3

    move-object/from16 v18, v0

    invoke-direct/range {v8 .. v28}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v4
.end method

.method public final g(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 37

    move-object/from16 v0, p2

    instance-of v1, v0, Ls9/x;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ls9/x;

    iget v2, v1, Ls9/x;->q:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Ls9/x;->q:I

    move-object/from16 v2, p0

    goto :goto_0

    :cond_0
    new-instance v1, Ls9/x;

    move-object/from16 v2, p0

    invoke-direct {v1, v2, v0}, Ls9/x;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v0, v1, Ls9/x;->o:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v3

    iget v4, v1, Ls9/x;->q:I

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-eqz v4, :cond_2

    if-ne v4, v7, :cond_1

    iget v2, v1, Ls9/x;->n:I

    iget v4, v1, Ls9/x;->m:I

    iget-object v8, v1, Ls9/x;->l:Ljava/util/Collection;

    iget-object v9, v1, Ls9/x;->k:Lc9/i0;

    iget-object v10, v1, Ls9/x;->j:Ljava/util/Iterator;

    iget-object v11, v1, Ls9/x;->i:Ljava/util/Collection;

    iget-object v12, v1, Ls9/x;->h:Lc9/w0;

    iget-object v13, v1, Ls9/x;->e:Ls9/i0;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v36, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v3

    move v3, v2

    move-object v2, v13

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v0, p1

    iget-object v4, v0, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v8, Ljava/util/ArrayList;

    const/16 v9, 0xa

    invoke-static {v4, v9}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v9

    invoke-direct {v8, v9}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v10, v4

    move-object v4, v3

    move v3, v6

    :goto_1
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    iget-object v11, v2, Ls9/i0;->h:Ls9/g;

    if-eqz v9, :cond_6

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v12, v3, 0x1

    if-ltz v3, :cond_5

    check-cast v9, Lc9/i0;

    const-string v13, "null cannot be cast to non-null type com.honeyspace.search.data.Content.DirectoryContent"

    invoke-static {v9, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v13, v9

    check-cast v13, Lc9/i;

    new-instance v14, Landroid/content/ComponentName;

    iget-object v15, v13, Lc9/i;->m:Ljava/lang/String;

    iget-object v13, v13, Lc9/i;->n:Ljava/lang/String;

    invoke-direct {v14, v15, v13}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v13, v2, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v13}, Ls9/e;->d()Z

    move-result v13

    iput-object v2, v1, Ls9/x;->e:Ls9/i0;

    iput-object v0, v1, Ls9/x;->h:Lc9/w0;

    iput-object v8, v1, Ls9/x;->i:Ljava/util/Collection;

    iput-object v10, v1, Ls9/x;->j:Ljava/util/Iterator;

    iput-object v9, v1, Ls9/x;->k:Lc9/i0;

    iput-object v8, v1, Ls9/x;->l:Ljava/util/Collection;

    iput v12, v1, Ls9/x;->m:I

    iput v3, v1, Ls9/x;->n:I

    iput v7, v1, Ls9/x;->q:I

    invoke-virtual {v11, v14, v6, v13, v1}, Ls9/g;->a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v11

    if-ne v11, v4, :cond_3

    return-object v4

    :cond_3
    move-object/from16 v36, v10

    move-object v10, v9

    move-object v9, v8

    move-object v8, v4

    move v4, v12

    move-object v12, v0

    move-object v0, v11

    move-object v11, v9

    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    new-instance v15, Lu9/c;

    const/4 v14, 0x6

    iget-object v13, v12, Lc9/w0;->a:Ljava/lang/String;

    invoke-virtual {v10}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v17

    iget-object v6, v10, Lc9/i0;->b:Ljava/lang/String;

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    iget-object v7, v2, Ls9/i0;->k:Lw9/d;

    if-eqz v0, :cond_4

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_3

    :cond_4
    move-object v0, v5

    :goto_3
    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v2, Ls9/i0;->e:Landroid/content/Context;

    invoke-static {v7, v0}, Lw9/d;->a(Landroid/content/Context;Landroid/graphics/Bitmap;)Lkotlinx/coroutines/flow/MutableStateFlow;

    move-result-object v24

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    iget-object v0, v2, Ls9/i0;->s:Ls9/i;

    move-object/from16 v31, v0

    const/16 v32, 0x0

    const/16 v33, 0x0

    new-instance v0, Ls9/n;

    move-object/from16 v34, v0

    invoke-direct {v0, v12, v3, v2, v10}, Ls9/n;-><init>(Lc9/w0;ILs9/i0;Lc9/i0;)V

    const v35, 0x6ffbe0

    move-object v0, v13

    move-object v13, v15

    move-object v7, v15

    move-object v15, v0

    move/from16 v16, v3

    move-object/from16 v18, v6

    invoke-direct/range {v13 .. v35}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-interface {v9, v7}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move v3, v4

    move-object v4, v8

    move-object v8, v11

    move-object v0, v12

    move-object/from16 v10, v36

    const/4 v6, 0x0

    const/4 v7, 0x1

    goto/16 :goto_1

    :cond_5
    invoke-static {}, Luh/a;->k0()V

    throw v5

    :cond_6
    check-cast v8, Ljava/util/List;

    new-instance v1, Lt9/a;

    iget-object v13, v0, Lc9/w0;->a:Ljava/lang/String;

    iget-object v14, v0, Lc9/w0;->b:Ljava/lang/String;

    const/4 v15, 0x0

    invoke-static {v8}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v16

    const/16 v17, 0x0

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v3, "informantKey"

    iget-object v4, v0, Lc9/w0;->a:Ljava/lang/String;

    invoke-static {v4, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget v3, v11, Ls9/g;->g:I

    const/4 v5, 0x3

    if-ne v3, v5, :cond_7

    const/4 v3, 0x1

    goto :goto_4

    :cond_7
    const/4 v3, 0x0

    :goto_4
    const v6, 0x7f0b0021

    const-string v7, "com.samsung.android.app.galaxyfinder/moreoptions"

    if-nez v3, :cond_9

    invoke-static {v4, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8

    sget-boolean v3, Le9/c;->a:Z

    if-eqz v3, :cond_8

    goto :goto_5

    :cond_8
    iget-object v3, v11, Ls9/g;->a:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/res/Resources;->getInteger(I)I

    move-result v3

    move/from16 v18, v3

    goto :goto_6

    :cond_9
    :goto_5
    const/16 v18, 0x1

    :goto_6
    iget-object v2, v2, Ls9/i0;->h:Ls9/g;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v2, v2, Ls9/g;->g:I

    if-ne v2, v5, :cond_a

    const/4 v2, 0x1

    goto :goto_7

    :cond_a
    const/4 v2, 0x0

    :goto_7
    if-nez v2, :cond_c

    invoke-static {v4, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    sget-boolean v2, Le9/c;->a:Z

    if-eqz v2, :cond_b

    goto :goto_8

    :cond_b
    move/from16 v19, v6

    goto :goto_9

    :cond_c
    :goto_8
    const/16 v19, 0x1

    :goto_9
    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    invoke-virtual {v0}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v31

    const v32, 0x3ff94

    move-object v12, v1

    invoke-direct/range {v12 .. v32}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v1
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    const-string p0, "CardFactory"

    return-object p0
.end method

.method public final h(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 35

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    instance-of v3, v2, Ls9/c0;

    if-eqz v3, :cond_0

    move-object v3, v2

    check-cast v3, Ls9/c0;

    iget v4, v3, Ls9/c0;->o:I

    const/high16 v5, -0x80000000

    and-int v6, v4, v5

    if-eqz v6, :cond_0

    sub-int/2addr v4, v5

    iput v4, v3, Ls9/c0;->o:I

    goto :goto_0

    :cond_0
    new-instance v3, Ls9/c0;

    invoke-direct {v3, v0, v2}, Ls9/c0;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v2, v3, Ls9/c0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v4

    iget v5, v3, Ls9/c0;->o:I

    const/4 v7, 0x1

    if-eqz v5, :cond_2

    if-ne v5, v7, :cond_1

    iget-object v0, v3, Ls9/c0;->l:Ljava/util/ArrayList;

    iget-object v1, v3, Ls9/c0;->k:Ljava/lang/String;

    iget-object v4, v3, Ls9/c0;->j:Ljava/lang/String;

    iget-object v5, v3, Ls9/c0;->i:Ljava/lang/String;

    iget-object v7, v3, Ls9/c0;->h:Ljava/util/ArrayList;

    iget-object v3, v3, Ls9/c0;->e:Lc9/w0;

    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v6, v1

    move-object v1, v3

    move-object v3, v7

    move-object v7, v0

    move-object v0, v2

    const/4 v2, 0x0

    move-object/from16 v34, v5

    move-object v5, v4

    move-object/from16 v4, v34

    goto/16 :goto_4

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v2}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v2, v1, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v5, Ljava/util/ArrayList;

    const/16 v8, 0xa

    invoke-static {v2, v8}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v8

    invoke-direct {v5, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v8, 0x0

    move v11, v8

    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_6

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v31, v11, 0x1

    if-ltz v11, :cond_5

    check-cast v9, Lc9/i0;

    const-string v10, "null cannot be cast to non-null type com.honeyspace.search.data.Content.SettingSuggestionContent"

    invoke-static {v9, v10}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v10, v9

    check-cast v10, Lc9/a0;

    new-instance v12, Lu9/c;

    const/16 v32, 0x3

    iget-object v15, v1, Lc9/w0;->a:Ljava/lang/String;

    iget v10, v10, Lc9/a0;->m:I

    if-eq v10, v7, :cond_4

    const/4 v7, 0x2

    if-ne v10, v7, :cond_3

    goto :goto_2

    :cond_3
    invoke-virtual {v9}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v7

    goto :goto_3

    :cond_4
    :goto_2
    invoke-virtual {v9}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v7

    const-string v10, "#"

    invoke-static {v10, v7}, Landroid/support/v4/media/e;->q(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_3
    iget-object v13, v9, Lc9/i0;->b:Ljava/lang/String;

    const/4 v14, 0x0

    const/4 v10, 0x0

    move-object/from16 v33, v15

    move-object v15, v10

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    new-instance v10, Ls9/d0;

    move-object/from16 v29, v10

    invoke-direct {v10, v9, v0, v8, v1}, Ls9/d0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    const v30, 0x7fffe0

    move-object v8, v12

    move/from16 v9, v32

    move-object/from16 v10, v33

    move-object v6, v12

    move-object v12, v7

    invoke-direct/range {v8 .. v30}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v7, 0x1

    const/4 v8, 0x0

    move/from16 v11, v31

    goto :goto_1

    :cond_5
    invoke-static {}, Luh/a;->k0()V

    const/4 v2, 0x0

    throw v2

    :cond_6
    const/4 v2, 0x0

    iget-object v6, v1, Lc9/w0;->b:Ljava/lang/String;

    iget-object v7, v0, Ls9/i0;->e:Landroid/content/Context;

    const v8, 0x7f13024c

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-static {v5}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v8

    new-instance v9, Landroid/content/ComponentName;

    const-string v10, "com.android.settings"

    const-string v11, "com.android.settings.Settings"

    invoke-direct {v9, v10, v11}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v10, v0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v10}, Ls9/e;->d()Z

    move-result v10

    iput-object v1, v3, Ls9/c0;->e:Lc9/w0;

    iput-object v5, v3, Ls9/c0;->h:Ljava/util/ArrayList;

    iget-object v11, v1, Lc9/w0;->a:Ljava/lang/String;

    iput-object v11, v3, Ls9/c0;->i:Ljava/lang/String;

    iput-object v6, v3, Ls9/c0;->j:Ljava/lang/String;

    iput-object v7, v3, Ls9/c0;->k:Ljava/lang/String;

    iput-object v8, v3, Ls9/c0;->l:Ljava/util/ArrayList;

    const/4 v12, 0x1

    iput v12, v3, Ls9/c0;->o:I

    iget-object v0, v0, Ls9/i0;->h:Ls9/g;

    const/4 v12, 0x0

    invoke-virtual {v0, v9, v12, v10, v3}, Ls9/g;->a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v4, :cond_7

    return-object v4

    :cond_7
    move-object v3, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object v4, v11

    :goto_4
    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v0, :cond_8

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v0

    move-object v8, v0

    goto :goto_5

    :cond_8
    move-object v8, v2

    :goto_5
    const/4 v11, 0x2

    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v18

    invoke-virtual {v1}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v22

    const/16 v17, 0x5

    new-instance v0, Lt9/a;

    move-object v3, v0

    const-string v1, "getString(R.string.searc\u2026ttings_suggestions_title)"

    invoke-static {v6, v1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const v23, 0x39f60

    invoke-direct/range {v3 .. v23}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v0
.end method

.method public final i(Lc9/w0;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 39

    move-object/from16 v6, p0

    move-object/from16 v7, p1

    move-object/from16 v0, p2

    instance-of v1, v0, Ls9/e0;

    if-eqz v1, :cond_0

    move-object v1, v0

    check-cast v1, Ls9/e0;

    iget v2, v1, Ls9/e0;->o:I

    const/high16 v3, -0x80000000

    and-int v4, v2, v3

    if-eqz v4, :cond_0

    sub-int/2addr v2, v3

    iput v2, v1, Ls9/e0;->o:I

    goto :goto_0

    :cond_0
    new-instance v1, Ls9/e0;

    invoke-direct {v1, v6, v0}, Ls9/e0;-><init>(Ls9/i0;Lkotlin/coroutines/Continuation;)V

    :goto_0
    move-object v8, v1

    iget-object v0, v8, Ls9/e0;->m:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v9

    iget v1, v8, Ls9/e0;->o:I

    const/4 v11, 0x0

    const/4 v12, 0x1

    if-eqz v1, :cond_2

    if-ne v1, v12, :cond_1

    iget-object v1, v8, Ls9/e0;->l:Ljava/util/ArrayList;

    iget-object v2, v8, Ls9/e0;->k:Ljava/lang/String;

    iget-object v3, v8, Ls9/e0;->j:Ljava/lang/String;

    iget-object v4, v8, Ls9/e0;->i:Ljava/lang/String;

    iget-object v5, v8, Ls9/e0;->h:Lc9/w0;

    iget-object v6, v8, Ls9/e0;->e:Ls9/i0;

    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object/from16 v18, v1

    move-object/from16 v17, v2

    move-object/from16 v16, v3

    move-object v15, v4

    const/4 v13, 0x0

    goto/16 :goto_2

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    invoke-static {v0}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object v0, v7, Lc9/w0;->e:Ljava/util/ArrayList;

    new-instance v13, Ljava/util/ArrayList;

    const/16 v1, 0xa

    invoke-static {v0, v1}, Lcn/n;->u0(Ljava/lang/Iterable;I)I

    move-result v1

    invoke-direct {v13, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v14

    const/16 v18, 0x0

    :goto_1
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    add-int/lit8 v38, v18, 0x1

    if-ltz v18, :cond_3

    move-object v1, v0

    check-cast v1, Lc9/i0;

    const-string v0, "null cannot be cast to non-null type com.honeyspace.search.data.Content.PredictionKeywordContent"

    invoke-static {v1, v0}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    move-object v0, v1

    check-cast v0, Lc9/w;

    new-instance v5, Lu9/c;

    move-object v15, v5

    const/16 v16, 0x9

    iget-object v0, v7, Lc9/w0;->a:Ljava/lang/String;

    move-object/from16 v17, v0

    invoke-virtual {v1}, Lc9/i0;->d()Ljava/lang/String;

    move-result-object v19

    iget-object v0, v1, Lc9/i0;->b:Ljava/lang/String;

    move-object/from16 v20, v0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    iget-object v0, v7, Lc9/w0;->b:Ljava/lang/String;

    move-object/from16 v25, v0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    new-instance v0, Ls9/n;

    move-object/from16 v36, v0

    const/16 v37, 0x5

    move-object/from16 v2, p0

    move-object/from16 v3, p1

    move/from16 v4, v18

    move-object v10, v5

    move/from16 v5, v37

    invoke-direct/range {v0 .. v5}, Ls9/n;-><init>(Lc9/i0;Ls9/i0;Lc9/w0;II)V

    const v37, 0x7ffde0

    invoke-direct/range {v15 .. v37}, Lu9/c;-><init>(ILjava/lang/String;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lkotlinx/coroutines/flow/MutableStateFlow;Landroid/net/Uri;Landroid/net/Uri;IILandroid/net/Uri;ZLs9/i;Ls9/h0;ILum/e;I)V

    invoke-virtual {v13, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move/from16 v18, v38

    goto :goto_1

    :cond_3
    invoke-static {}, Luh/a;->k0()V

    throw v11

    :cond_4
    iget-object v3, v7, Lc9/w0;->b:Ljava/lang/String;

    iget-object v0, v6, Ls9/i0;->e:Landroid/content/Context;

    const v1, 0x7f13024d

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-string v0, "context.getString(R.stri\u2026search_suggestions_title)"

    invoke-static {v2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v13}, Lnm/m;->X0(Ljava/util/Collection;)Ljava/util/ArrayList;

    move-result-object v1

    new-instance v0, Landroid/content/ComponentName;

    const-string v4, "com.google.android.googlequicksearchbox"

    const-string v5, "com.google.android.googlequicksearchbox.SearchActivity"

    invoke-direct {v0, v4, v5}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v4, v6, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v4}, Ls9/e;->d()Z

    move-result v4

    iput-object v6, v8, Ls9/e0;->e:Ls9/i0;

    iput-object v7, v8, Ls9/e0;->h:Lc9/w0;

    iget-object v5, v7, Lc9/w0;->a:Ljava/lang/String;

    iput-object v5, v8, Ls9/e0;->i:Ljava/lang/String;

    iput-object v3, v8, Ls9/e0;->j:Ljava/lang/String;

    iput-object v2, v8, Ls9/e0;->k:Ljava/lang/String;

    iput-object v1, v8, Ls9/e0;->l:Ljava/util/ArrayList;

    iput v12, v8, Ls9/e0;->o:I

    iget-object v10, v6, Ls9/i0;->h:Ls9/g;

    const/4 v13, 0x0

    invoke-virtual {v10, v0, v13, v4, v8}, Ls9/g;->a(Landroid/content/ComponentName;IZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v9, :cond_5

    return-object v9

    :cond_5
    move-object/from16 v18, v1

    move-object/from16 v17, v2

    move-object/from16 v16, v3

    move-object v15, v5

    move-object v5, v7

    :goto_2
    check-cast v0, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v0, :cond_6

    invoke-virtual {v0}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v11

    :cond_6
    move-object/from16 v19, v11

    iget-object v0, v6, Ls9/i0;->h:Ls9/g;

    invoke-virtual {v0}, Ls9/g;->b()I

    move-result v20

    iget-object v0, v6, Ls9/i0;->h:Ls9/g;

    iget v0, v0, Ls9/g;->g:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    move v10, v12

    goto :goto_3

    :cond_7
    move v10, v13

    :goto_3
    if-eqz v10, :cond_8

    const/4 v0, -0x1

    goto :goto_4

    :cond_8
    const v0, 0x7f0b0022

    :goto_4
    move/from16 v21, v0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x5

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    invoke-virtual {v5}, Lc9/w0;->f()Ljava/lang/String;

    move-result-object v33

    const v34, 0x3bf80

    new-instance v0, Lt9/a;

    move-object v14, v0

    invoke-direct/range {v14 .. v34}, Lt9/a;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Landroid/graphics/Bitmap;IIILjava/lang/String;Lum/c;Ljava/lang/String;Ls9/r;IIIILs9/k;Ls9/k;Ljava/lang/String;I)V

    return-object v0
.end method

.method public final j(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .locals 4

    const-string v0, "date"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ls9/i0;->l(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long p0, v0, v2

    if-lez p0, :cond_2

    new-instance p0, Ljava/util/Date;

    invoke-direct {p0, v0, v1}, Ljava/util/Date;-><init>(J)V

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, v0, v1}, Ljava/util/Calendar;->setTimeInMillis(J)V

    invoke-virtual {p2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {p2, v1, v2}, Ljava/util/Calendar;->setTimeInMillis(J)V

    const/16 v1, 0xb

    const/4 v2, 0x0

    invoke-virtual {p2, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xc

    invoke-virtual {p2, v1, v2}, Ljava/util/Calendar;->set(II)V

    const/16 v1, 0xd

    invoke-virtual {p2, v1, v2}, Ljava/util/Calendar;->set(II)V

    invoke-virtual {p2}, Ljava/util/Calendar;->getTime()Ljava/util/Date;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/util/Date;->compareTo(Ljava/util/Date;)I

    move-result p2

    if-lez p2, :cond_0

    const/4 v2, 0x1

    :cond_0
    const-string p2, "{\n                DateFo\u2026resultTime)\n            }"

    if-eqz v2, :cond_1

    invoke-static {p1}, Landroid/text/format/DateFormat;->getTimeFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_0

    :cond_1
    invoke-static {p1}, Landroid/text/format/DateFormat;->getDateFormat(Landroid/content/Context;)Ljava/text/DateFormat;

    move-result-object p1

    invoke-virtual {p1, p0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0, p2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    :goto_0
    move-object p2, p0

    :cond_2
    return-object p2
.end method

.method public final k(I)I
    .locals 1

    iget-object v0, p0, Ls9/i0;->i:Ls9/e;

    invoke-virtual {v0}, Ls9/e;->d()Z

    move-result v0

    if-eqz v0, :cond_0

    iget p0, p0, Ls9/i0;->p:I

    goto :goto_0

    :cond_0
    iget-object p0, p0, Ls9/i0;->e:Landroid/content/Context;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, p1}, Landroid/content/res/Resources;->getInteger(I)I

    move-result p0

    :goto_0
    return p0
.end method

.method public final l(Ljava/lang/String;)J
    .locals 2

    if-eqz p1, :cond_0

    :try_start_0
    const-string v0, "0"

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, Ldn/n;->k0(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v0

    if-nez v0, :cond_0

    invoke-static {p1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "getTimeMillisec : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p0

    goto :goto_0

    :cond_0
    const-wide/16 p0, 0x0

    :goto_0
    return-wide p0
.end method
