.class public final Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;
.super Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic G:I


# instance fields
.field public final C:Ljava/lang/String;

.field public D:Landroidx/preference/SwitchPreference;

.field public E:Landroidx/preference/PreferenceCategory;

.field public final F:Lv0/a;

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public searchBranchManager:Lca/m;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public searchableManager:Lf9/p1;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public sharedPreferenceManager:Lf9/k2;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 2

    invoke-direct {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;-><init>()V

    const-string v0, "CategoryPreferenceFragment"

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->C:Ljava/lang/String;

    new-instance v0, Lv0/a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lv0/a;-><init>(I)V

    iput-object v0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->F:Lv0/a;

    return-void
.end method

.method public static final q(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Landroid/view/ContextThemeWrapper;Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 4

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v0, p3, Lca/b;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lca/b;

    iget v1, v0, Lca/b;->j:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lca/b;->j:I

    goto :goto_0

    :cond_0
    new-instance v0, Lca/b;

    invoke-direct {v0, p0, p3}, Lca/b;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lca/b;->h:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lca/b;->j:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object v1, v0, Lca/b;->e:Landroidx/preference/SwitchPreferenceCompat;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    new-instance p3, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {p3, p1}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    iput-object p3, v0, Lca/b;->e:Landroidx/preference/SwitchPreferenceCompat;

    iput v3, v0, Lca/b;->j:I

    invoke-virtual {p0, p3, p2, v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->w(Landroidx/preference/SwitchPreferenceCompat;Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p0

    if-ne p0, v1, :cond_3

    goto :goto_1

    :cond_3
    move-object v1, p3

    :goto_1
    return-object v1
.end method


# virtual methods
.method public final l(Ljava/lang/String;)V
    .locals 11

    const v0, 0x7f16002a

    invoke-virtual {p0, v0, p1}, Landroidx/preference/PreferenceFragmentCompat;->n(ILjava/lang/String;)V

    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    const-string v0, "pref_search_locations"

    iput-object v0, p1, Ls2/z;->f:Ljava/lang/String;

    const/4 v0, 0x0

    iput-object v0, p1, Ls2/z;->c:Landroid/content/SharedPreferences;

    iget-object p1, p1, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    const-string v0, "pref_category_apps"

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceGroup;->Y(Ljava/lang/CharSequence;)Landroidx/preference/Preference;

    move-result-object p1

    invoke-static {p1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast p1, Landroidx/preference/PreferenceCategory;

    iput-object p1, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->E:Landroidx/preference/PreferenceCategory;

    new-instance v4, Landroid/view/ContextThemeWrapper;

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1401f0

    invoke-direct {v4, p1, v0}, Landroid/view/ContextThemeWrapper;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object p1

    new-instance v0, Landroidx/preference/SwitchPreferenceCompat;

    invoke-direct {v0, v4}, Landroidx/preference/SwitchPreferenceCompat;-><init>(Landroid/content/Context;)V

    const v1, 0x7f13026c

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->R(I)V

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->F(I)V

    const-string v1, "all_apps"

    invoke-virtual {v0, v1}, Landroidx/preference/Preference;->K(Ljava/lang/String;)V

    new-instance v1, Landroidx/picker/widget/g;

    const/4 v2, 0x4

    invoke-direct {v1, v2, p0, v0}, Landroidx/picker/widget/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    iput-object v1, v0, Landroidx/preference/Preference;->k:Ls2/i;

    invoke-virtual {p1, v0}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    invoke-static {}, Lkotlinx/coroutines/Dispatchers;->getDefault()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object p1

    invoke-static {p1}, Lkotlinx/coroutines/CoroutineScopeKt;->CoroutineScope(Lkotlin/coroutines/CoroutineContext;)Lkotlinx/coroutines/CoroutineScope;

    move-result-object p1

    const/4 v6, 0x0

    const/4 v7, 0x0

    new-instance v8, Lca/e;

    const/4 v5, 0x0

    move-object v0, v8

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lca/e;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/jvm/internal/z;Ljava/util/List;Landroid/view/ContextThemeWrapper;Lkotlin/coroutines/Continuation;)V

    const/4 v9, 0x3

    const/4 v10, 0x0

    move-object v5, p1

    invoke-static/range {v5 .. v10}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void
.end method

.method public final r(Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const-string v2, "pm activity : "

    const-string v3, "pm application : "

    const-string v4, "second honey cn: "

    const-string v5, "first honey cn: "

    instance-of v6, v1, Lca/c;

    if-eqz v6, :cond_0

    move-object v6, v1

    check-cast v6, Lca/c;

    iget v7, v6, Lca/c;->m:I

    const/high16 v8, -0x80000000

    and-int v9, v7, v8

    if-eqz v9, :cond_0

    sub-int/2addr v7, v8

    iput v7, v6, Lca/c;->m:I

    goto :goto_0

    :cond_0
    new-instance v6, Lca/c;

    invoke-direct {v6, v0, v1}, Lca/c;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object v1, v6, Lca/c;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v7

    iget v8, v6, Lca/c;->m:I

    const/4 v10, 0x2

    const-string v11, "honeySystemSource"

    const-string v13, "componentName.packageName"

    const-string v15, "getAppIcon"

    const/4 v9, 0x1

    if-eqz v8, :cond_3

    if-eq v8, v9, :cond_2

    if-ne v8, v10, :cond_1

    iget-object v0, v6, Lca/c;->j:Landroid/content/ComponentName;

    iget-object v2, v6, Lca/c;->i:Landroid/content/pm/PackageManager;

    iget-object v5, v6, Lca/c;->h:Lf9/c1;

    iget-object v6, v6, Lca/c;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    :try_start_0
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    move-object v14, v5

    goto/16 :goto_5

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    iget-object v0, v6, Lca/c;->j:Landroid/content/ComponentName;

    iget-object v2, v6, Lca/c;->i:Landroid/content/pm/PackageManager;

    iget-object v8, v6, Lca/c;->h:Lf9/c1;

    iget-object v12, v6, Lca/c;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    :try_start_1
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    move-object v14, v8

    move-object/from16 v16, v12

    move-object v12, v0

    move-object/from16 v0, v16

    goto :goto_3

    :cond_3
    invoke-static {v1}, Luh/a;->l0(Ljava/lang/Object;)V

    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    if-eqz v1, :cond_4

    invoke-virtual {v1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    goto :goto_1

    :cond_4
    const/4 v1, 0x0

    :goto_1
    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v8

    invoke-virtual/range {p1 .. p1}, Lf9/c1;->d()Landroid/content/ComponentName;

    move-result-object v12

    if-eqz v12, :cond_f

    :try_start_2
    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v10

    invoke-static {v10, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_5

    move v10, v9

    goto :goto_2

    :cond_5
    const/4 v10, 0x0

    :goto_2
    if-eqz v10, :cond_f

    iget-object v2, v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v2, :cond_e

    invoke-interface {v2}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v2

    new-instance v10, Lcom/honeyspace/sdk/source/entity/ComponentKey;

    invoke-static {v8}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v8

    const-string v14, "getUserHandleForUid(userId)"

    invoke-static {v8, v14}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {v10, v12, v8}, Lcom/honeyspace/sdk/source/entity/ComponentKey;-><init>(Landroid/content/ComponentName;Landroid/os/UserHandle;)V

    iput-object v0, v6, Lca/c;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    move-object/from16 v14, p1

    iput-object v14, v6, Lca/c;->h:Lf9/c1;

    iput-object v1, v6, Lca/c;->i:Landroid/content/pm/PackageManager;

    iput-object v12, v6, Lca/c;->j:Landroid/content/ComponentName;

    iput v9, v6, Lca/c;->m:I

    invoke-interface {v2, v10, v6}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v2

    if-ne v2, v7, :cond_6

    return-object v7

    :cond_6
    move-object/from16 v16, v2

    move-object v2, v1

    move-object/from16 v1, v16

    :goto_3
    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v1, :cond_8

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v2, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v0}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    :goto_4
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v2, v0, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v2

    :cond_8
    iget-object v1, v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v1, :cond_d

    invoke-interface {v1}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v1

    iget-object v5, v0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;

    if-eqz v5, :cond_c

    invoke-interface {v5}, Lcom/honeyspace/sdk/HoneySystemSource;->getIconSource()Lcom/honeyspace/sdk/source/IconSource;

    move-result-object v5

    invoke-virtual {v12}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v8

    invoke-static {v8, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v10, 0x0

    invoke-static {v10}, Landroid/os/UserHandle;->getUserHandleForUid(I)Landroid/os/UserHandle;

    move-result-object v10

    const-string v11, "getUserHandleForUid(0)"

    invoke-static {v10, v11}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-interface {v5, v8, v10}, Lcom/honeyspace/sdk/source/IconSource;->getPackageKey(Ljava/lang/String;Landroid/os/UserHandle;)Lcom/honeyspace/sdk/source/entity/ComponentKey;

    move-result-object v5

    iput-object v0, v6, Lca/c;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object v14, v6, Lca/c;->h:Lf9/c1;

    iput-object v2, v6, Lca/c;->i:Landroid/content/pm/PackageManager;

    iput-object v12, v6, Lca/c;->j:Landroid/content/ComponentName;

    const/4 v8, 0x2

    iput v8, v6, Lca/c;->m:I

    invoke-interface {v1, v5, v9, v6}, Lcom/honeyspace/sdk/source/IconSource;->getAppIconAndLabel(Lcom/honeyspace/sdk/source/entity/ComponentKey;ZLkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v7, :cond_9

    return-object v7

    :cond_9
    move-object v6, v0

    move-object v0, v12

    :goto_5
    check-cast v1, Lcom/honeyspace/sdk/source/entity/IconAndLabel;

    if-eqz v1, :cond_b

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {v6}, Lcom/honeyspace/search/ui/setting/Hilt_CategoryPreferenceFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_a

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    goto :goto_6

    :cond_a
    const/4 v2, 0x0

    :goto_6
    invoke-virtual {v1}, Lcom/honeyspace/sdk/source/entity/IconAndLabel;->getIcon()Landroid/graphics/Bitmap;

    move-result-object v1

    invoke-direct {v0, v2, v1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0

    :cond_b
    move-object v1, v2

    goto :goto_a

    :catch_0
    move-exception v0

    goto/16 :goto_c

    :cond_c
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_d
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_e
    invoke-static {v11}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v1, 0x0

    throw v1

    :cond_f
    move-object/from16 v14, p1

    const/4 v10, 0x0

    invoke-virtual/range {p1 .. p1}, Lf9/c1;->a()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_10

    goto :goto_7

    :cond_10
    move v9, v10

    :goto_7
    if-eqz v9, :cond_13

    if-eqz v1, :cond_11

    new-instance v0, Landroid/content/ComponentName;

    invoke-virtual/range {p1 .. p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v3

    invoke-virtual/range {p1 .. p1}, Lf9/c1;->a()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v3, v4}, Landroid/content/ComponentName;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v3, 0x30

    invoke-virtual {v1, v0, v3}, Landroid/content/pm/PackageManager;->semGetActivityIconForIconTray(Landroid/content/ComponentName;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    goto :goto_8

    :cond_11
    const/4 v0, 0x0

    :goto_8
    invoke-virtual/range {p1 .. p1}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v15, v2}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz v0, :cond_12

    if-eqz v1, :cond_12

    invoke-static {v8}, Landroid/os/UserHandle;->semOf(I)Landroid/os/UserHandle;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->getUserBadgedIcon(Landroid/graphics/drawable/Drawable;Landroid/os/UserHandle;)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    goto :goto_9

    :cond_12
    const/4 v12, 0x0

    :goto_9
    return-object v12

    :cond_13
    :goto_a
    if-eqz v1, :cond_14

    invoke-virtual {v14}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x30

    invoke-virtual {v1, v0, v2}, Landroid/content/pm/PackageManager;->semGetApplicationIconForIconTray(Ljava/lang/String;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    goto :goto_b

    :cond_14
    const/4 v1, 0x0

    :goto_b
    invoke-virtual {v14}, Lf9/c1;->g()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v15, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    return-object v1

    :goto_c
    const-string v1, "pm exception"

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v1, 0x0

    return-object v1
.end method

.method public final s()Landroidx/preference/SwitchPreference;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->D:Landroidx/preference/SwitchPreference;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "placesPreference"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final t()Landroidx/preference/PreferenceCategory;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->E:Landroidx/preference/PreferenceCategory;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "prefsCategoryApps"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final u()Lf9/p1;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->searchableManager:Lf9/p1;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "searchableManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final v()Lf9/k2;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->sharedPreferenceManager:Lf9/k2;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "sharedPreferenceManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final w(Landroidx/preference/SwitchPreferenceCompat;Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;
    .locals 5

    instance-of v0, p3, Lca/f;

    if-eqz v0, :cond_0

    move-object v0, p3

    check-cast v0, Lca/f;

    iget v1, v0, Lca/f;->m:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_0

    sub-int/2addr v1, v2

    iput v1, v0, Lca/f;->m:I

    goto :goto_0

    :cond_0
    new-instance v0, Lca/f;

    invoke-direct {v0, p0, p3}, Lca/f;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lkotlin/coroutines/Continuation;)V

    :goto_0
    iget-object p3, v0, Lca/f;->k:Ljava/lang/Object;

    invoke-static {}, Lkotlin/coroutines/intrinsics/IntrinsicsKt;->getCOROUTINE_SUSPENDED()Ljava/lang/Object;

    move-result-object v1

    iget v2, v0, Lca/f;->m:I

    const/4 v3, 0x1

    if-eqz v2, :cond_2

    if-ne v2, v3, :cond_1

    iget-object p0, v0, Lca/f;->j:Landroidx/preference/SwitchPreferenceCompat;

    iget-object p1, v0, Lca/f;->i:Lf9/c1;

    iget-object p2, v0, Lca/f;->h:Landroidx/preference/SwitchPreferenceCompat;

    iget-object v0, v0, Lca/f;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    move-object v4, p1

    move-object p1, p0

    move-object p0, v0

    move-object v0, p3

    move-object p3, v4

    goto :goto_1

    :cond_1
    new-instance p0, Ljava/lang/IllegalStateException;

    const-string p1, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_2
    invoke-static {p3}, Luh/a;->l0(Ljava/lang/Object;)V

    iget-object p3, p2, Lf9/c1;->a:Ljava/lang/String;

    invoke-static {p3}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p3

    iget-object v2, p2, Lf9/c1;->a:Ljava/lang/String;

    if-nez p3, :cond_3

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result p3

    iput p3, p1, Landroidx/preference/Preference;->n:I

    :cond_3
    invoke-virtual {p1, v2}, Landroidx/preference/Preference;->K(Ljava/lang/String;)V

    iget-object p3, p2, Lf9/c1;->g:Ljava/lang/String;

    invoke-virtual {p1, p3}, Landroidx/preference/Preference;->S(Ljava/lang/CharSequence;)V

    iget-object p3, p2, Lf9/c1;->h:Landroid/graphics/drawable/Drawable;

    if-nez p3, :cond_5

    iput-object p0, v0, Lca/f;->e:Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;

    iput-object p1, v0, Lca/f;->h:Landroidx/preference/SwitchPreferenceCompat;

    iput-object p2, v0, Lca/f;->i:Lf9/c1;

    iput-object p1, v0, Lca/f;->j:Landroidx/preference/SwitchPreferenceCompat;

    iput v3, v0, Lca/f;->m:I

    invoke-virtual {p0, p2, v0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->r(Lf9/c1;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;

    move-result-object p3

    if-ne p3, v1, :cond_4

    return-object v1

    :cond_4
    move-object v0, p3

    move-object p3, p2

    move-object p2, p1

    :goto_1
    check-cast v0, Landroid/graphics/drawable/Drawable;

    goto :goto_2

    :cond_5
    move-object v0, p3

    move-object p3, p2

    move-object p2, p1

    :goto_2
    invoke-virtual {p1, v0}, Landroidx/preference/Preference;->J(Landroid/graphics/drawable/Drawable;)V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, p3, Lf9/c1;->a:Ljava/lang/String;

    const-string v0, "WEB_SEARCH"

    invoke-static {p1, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_6

    new-instance p1, Lx4/i;

    invoke-direct {p1, p0, v3}, Lx4/i;-><init>(Landroidx/preference/PreferenceFragmentCompat;I)V

    goto :goto_3

    :cond_6
    new-instance p1, Lca/a;

    invoke-direct {p1, p0, p3}, Lca/a;-><init>(Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;Lf9/c1;)V

    :goto_3
    iput-object p1, p2, Landroidx/preference/Preference;->l:Ls2/j;

    iget-boolean p0, p3, Lf9/c1;->j:Z

    invoke-static {p0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object p0

    iput-object p0, p2, Landroidx/preference/Preference;->B:Ljava/lang/Object;

    sget-object p0, Lmm/n;->a:Lmm/n;

    return-object p0
.end method

.method public final x(Landroidx/preference/SwitchPreferenceCompat;)V
    .locals 6

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/preference/PreferenceGroup;->a0()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_2

    invoke-virtual {p0}, Lcom/honeyspace/search/ui/setting/CategoryPreferenceFragment;->t()Landroidx/preference/PreferenceCategory;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroidx/preference/PreferenceGroup;->Z(I)Landroidx/preference/Preference;

    move-result-object v3

    const-string v4, "prefsCategoryApps.getPreference(i)"

    invoke-static {v3, v4}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    instance-of v4, v3, Landroidx/preference/SwitchPreferenceCompat;

    if-eqz v4, :cond_1

    invoke-virtual {v3}, Landroidx/preference/Preference;->n()Z

    move-result v4

    if-eqz v4, :cond_1

    check-cast v3, Landroidx/preference/SwitchPreferenceCompat;

    iget-object v4, v3, Landroidx/preference/Preference;->s:Ljava/lang/String;

    const-string v5, "all_apps"

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_1

    iget-boolean v3, v3, Landroidx/preference/TwoStatePreference;->d0:Z

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_2
    const/4 v1, 0x1

    :goto_1
    invoke-virtual {p1, v1}, Landroidx/preference/TwoStatePreference;->X(Z)V

    :goto_2
    return-void
.end method
