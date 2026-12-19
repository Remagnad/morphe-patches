.class public final Lca/e;
.super Lkotlin/coroutines/jvm/internal/SuspendLambda;
.source "SourceFile"

# interfaces
.implements Lum/e;


# instance fields
.field public e:Lmm/n;

.field public h:Ljava/lang/Object;

.field public i:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

.field public j:Landroid/view/ContextThemeWrapper;

.field public k:Ljava/util/Iterator;

.field public l:Landroidx/preference/PreferenceCategory;

.field public m:J

.field public n:I

.field public final synthetic o:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

.field public final synthetic p:Lkotlin/jvm/internal/z;

.field public final synthetic q:Ljava/util/List;

.field public final synthetic r:Landroid/view/ContextThemeWrapper;


# direct methods
.method public constructor <init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/jvm/internal/z;Ljava/util/List;Landroid/view/ContextThemeWrapper;Lkotlin/coroutines/Continuation;)V
    .locals 0

    iput-object p1, p0, Lca/e;->o:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object p2, p0, Lca/e;->p:Lkotlin/jvm/internal/z;

    iput-object p3, p0, Lca/e;->q:Ljava/util/List;

    iput-object p4, p0, Lca/e;->r:Landroid/view/ContextThemeWrapper;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p5}, Lkotlin/coroutines/jvm/internal/SuspendLambda;-><init>(ILkotlin/coroutines/Continuation;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;
    .locals 6

    new-instance p1, Lca/e;

    iget-object v1, p0, Lca/e;->o:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iget-object v2, p0, Lca/e;->p:Lkotlin/jvm/internal/z;

    iget-object v3, p0, Lca/e;->q:Ljava/util/List;

    iget-object v4, p0, Lca/e;->r:Landroid/view/ContextThemeWrapper;

    move-object v0, p1

    move-object v5, p2

    invoke-direct/range {v0 .. v5}, Lca/e;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/jvm/internal/z;Ljava/util/List;Landroid/view/ContextThemeWrapper;Lkotlin/coroutines/Continuation;)V

    return-object p1
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    check-cast p1, Lkotlinx/coroutines/CoroutineScope;

    check-cast p2, Lkotlin/coroutines/Continuation;

    invoke-virtual {p0, p1, p2}, Lca/e;->create(Ljava/lang/Object;Lkotlin/coroutines/Continuation;)Lkotlin/coroutines/Continuation;

    move-result-object p0

    check-cast p0, Lca/e;

    sget-object p1, Lmm/n;->a:Lmm/n;

    invoke-virtual {p0, p1}, Lca/e;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    return-object p0
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lca/e;->n:I

    sget-object v3, Lmm/n;->a:Lmm/n;

    iget-object v4, v0, Lca/e;->q:Ljava/util/List;

    iget-object v5, v0, Lca/e;->p:Lkotlin/jvm/internal/z;

    const/4 v6, 0x3

    const/4 v7, 0x2

    iget-object v8, v0, Lca/e;->o:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    const/4 v9, 0x1

    if-eqz v2, :cond_3

    if-eq v2, v9, :cond_2

    if-eq v2, v7, :cond_1

    if-ne v2, v6, :cond_0

    iget-wide v1, v0, Lca/e;->m:J

    iget-object v0, v0, Lca/e;->h:Ljava/lang/Object;

    check-cast v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto/16 :goto_3

    :cond_0
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_1
    iget-wide v4, v0, Lca/e;->m:J

    iget-object v2, v0, Lca/e;->l:Landroidx/preference/PreferenceCategory;

    iget-object v8, v0, Lca/e;->k:Ljava/util/Iterator;

    iget-object v9, v0, Lca/e;->j:Landroid/view/ContextThemeWrapper;

    iget-object v10, v0, Lca/e;->i:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iget-object v11, v0, Lca/e;->h:Ljava/lang/Object;

    check-cast v11, Lkotlin/jvm/internal/z;

    iget-object v12, v0, Lca/e;->e:Lmm/n;

    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v13, v2

    move-object v14, v12

    move-object/from16 v12, p1

    move-object v15, v3

    move-object v3, v1

    move-wide v1, v4

    move-object v4, v14

    move-object v5, v15

    move-object/from16 v16, v9

    move-object v9, v8

    move-object v8, v11

    move-object/from16 v11, v16

    goto :goto_2

    :cond_2
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_0

    :cond_3
    invoke-static/range {p1 .. p1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual {v8}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->u()Lf9/p1;

    move-result-object v2

    invoke-virtual {v2}, Lf9/p1;->getActiveSearchableList()Lkotlinx/coroutines/flow/Flow;

    move-result-object v2

    new-instance v10, Lcom/honeyspace/core/repository/e0;

    invoke-direct {v10, v8, v5, v9, v4}, Lcom/honeyspace/core/repository/e0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    iput v9, v0, Lca/e;->n:I

    invoke-interface {v2, v10, v0}, Lkotlinx/coroutines/flow/Flow;->collect(Lkotlinx/coroutines/flow/FlowCollector;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v1, :cond_4

    return-object v1

    :cond_4
    :goto_0
    invoke-static {}, Len/d;->a()J

    move-result-wide v9

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    iget-object v4, v0, Lca/e;->r:Landroid/view/ContextThemeWrapper;

    move-object v11, v4

    move-object v4, v3

    move-object v3, v1

    move-wide v14, v9

    move-object v9, v2

    move-object v10, v8

    move-wide v1, v14

    move-object v8, v5

    move-object v5, v4

    :goto_1
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_6

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Lf9/c1;

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v13

    iput-object v4, v0, Lca/e;->e:Lmm/n;

    iput-object v8, v0, Lca/e;->h:Ljava/lang/Object;

    iput-object v10, v0, Lca/e;->i:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object v11, v0, Lca/e;->j:Landroid/view/ContextThemeWrapper;

    iput-object v9, v0, Lca/e;->k:Ljava/util/Iterator;

    iput-object v13, v0, Lca/e;->l:Landroidx/preference/PreferenceCategory;

    iput-wide v1, v0, Lca/e;->m:J

    iput v7, v0, Lca/e;->n:I

    invoke-static {v10, v11, v12, v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->q(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Landroid/view/ContextThemeWrapper;Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v12

    if-ne v12, v3, :cond_5

    return-object v3

    :cond_5
    :goto_2
    check-cast v12, Landroidx/preference/Preference;

    invoke-virtual {v13, v12}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    goto :goto_1

    :cond_6
    iget-object v7, v8, Lkotlin/jvm/internal/z;->e:Ljava/lang/Object;

    check-cast v7, Lf9/c1;

    const/4 v8, 0x0

    if-eqz v7, :cond_7

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->v()Lf9/k2;

    move-result-object v9

    invoke-virtual {v9}, Lf9/k2;->a()Z

    move-result v9

    if-eqz v9, :cond_7

    iget-object v9, v10, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v9, v9, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    new-instance v12, Landroidx/preference/PreferenceCategory;

    invoke-direct {v12, v11}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v9, v12}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    new-instance v9, Landroidx/preference/SwitchPreference;

    invoke-direct {v9, v11, v8}, Landroidx/preference/SwitchPreference;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    iput-object v9, v10, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->D:Landroidx/preference/SwitchPreference;

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    const/16 v12, 0xf

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->F(I)V

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    iget-object v12, v7, Lf9/c1;->a:Ljava/lang/String;

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->K(Ljava/lang/String;)V

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    const v12, 0x7f13038f

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->R(I)V

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    const v12, 0x7f130390

    invoke-virtual {v9, v12}, Landroidx/preference/Preference;->P(I)V

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    iget-boolean v7, v7, Lf9/c1;->j:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    iput-object v7, v9, Landroidx/preference/Preference;->B:Ljava/lang/Object;

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v7

    new-instance v9, Ln0/f;

    const/4 v12, 0x4

    invoke-direct {v9, v12, v10}, Ln0/f;-><init>(ILjava/lang/Object;)V

    iput-object v9, v7, Landroidx/preference/Preference;->k:Ls2/i;

    iget-object v7, v10, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v7, v7, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {v10}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->s()Landroidx/preference/SwitchPreference;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    :cond_7
    iget-object v7, v10, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object v7, v7, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    new-instance v9, Landroidx/preference/PreferenceCategory;

    invoke-direct {v9, v11}, Landroidx/preference/PreferenceCategory;-><init>(Landroid/content/Context;)V

    invoke-virtual {v7, v9}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getMain()Lkotlinx/coroutines/MainCoroutineDispatcher;

    move-result-object v7

    new-instance v9, Lca/d;

    invoke-direct {v9, v10, v8}, Lca/d;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V

    iput-object v4, v0, Lca/e;->e:Lmm/n;

    iput-object v10, v0, Lca/e;->h:Ljava/lang/Object;

    iput-object v8, v0, Lca/e;->i:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object v8, v0, Lca/e;->j:Landroid/view/ContextThemeWrapper;

    iput-object v8, v0, Lca/e;->k:Ljava/util/Iterator;

    iput-object v8, v0, Lca/e;->l:Landroidx/preference/PreferenceCategory;

    iput-wide v1, v0, Lca/e;->m:J

    iput v6, v0, Lca/e;->n:I

    invoke-static {v7, v9, v0}, Lkotlinx/coroutines/BuildersKt;->withContext(Lkotlin/coroutines/CoroutineContext;Lum/e;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v0

    if-ne v0, v3, :cond_8

    return-object v3

    :cond_8
    move-object v3, v5

    move-object v0, v10

    :goto_3
    invoke-static {v1, v2}, Len/e;->a(J)J

    move-result-wide v1

    iget-object v0, v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->C:Ljava/lang/String;

    invoke-static {v1, v2}, Len/a;->f(J)Ljava/lang/String;

    move-result-object v1

    const-string v2, "onCreatePreferences: addPreference takes "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-object v3
.end method
