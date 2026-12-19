.class public final Lcom/android/homescreen/settings/SettingsFragment;
.super Lcom/android/homescreen/settings/Hilt_SettingsFragment;
.source "SourceFile"


# annotations
.annotation runtime Ldagger/hilt/android/AndroidEntryPoint;
.end annotation


# static fields
.field public static final synthetic T:I


# instance fields
.field public final C:Ljava/lang/String;

.field public final D:Ljava/lang/String;

.field public E:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public F:Z

.field public G:Z

.field public final H:Z

.field public I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public J:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public final K:Lmm/j;

.field public final L:Lmm/j;

.field public final M:Ljava/util/LinkedHashMap;

.field public final N:[Ljava/lang/String;

.field public final O:[Ljava/lang/String;

.field public final P:Ljava/util/ArrayList;

.field public Q:Landroid/widget/ImageView;

.field public R:Landroid/widget/TextView;

.field public S:Ljava/util/Locale;

.field public commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/honeyspace/common/di/HoneyGeneratedComponentManager<",
            "Lcom/honeyspace/common/di/HoneySpaceComponent;",
            ">;"
        }
    .end annotation

    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public saLogging:Lcom/honeyspace/common/log/SALogging;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 22

    move-object/from16 v0, p0

    invoke-direct/range {p0 .. p0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;-><init>()V

    const-string v1, "SettingsFragment"

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    const-string v1, "extra_enter_hide_apps"

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->D:Ljava/lang/String;

    sget-object v1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v1}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_FOLDABLE_COVER_HOME()Z

    move-result v1

    iput-boolean v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->H:Z

    new-instance v1, Lq4/r0;

    invoke-direct {v1, v0}, Lq4/r0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->K:Lmm/j;

    new-instance v1, Lq4/s0;

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lq4/s0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    new-instance v1, Lq4/s0;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lq4/s0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-static {v1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object v1

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->L:Lmm/j;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->M:Ljava/util/LinkedHashMap;

    const-string v2, "pref_category_basic_settings"

    const-string v3, "pref_category_additional_settings"

    const-string v4, "pref_category_about_home"

    const-string v5, "pref_home_screen_mode"

    const-string v6, "pref_home_screen_grid"

    const-string v7, "pref_apps_screen_grid"

    const-string v8, "Folder.Grid"

    const-string v9, "pref_media_page_enabled"

    const-string v10, "pref_discover_enabled"

    const-string v11, "pref_apps_button_setting"

    const-string v12, "pref_app_icon_badges"

    const-string v13, "pref_add_icon_to_home"

    const-string v14, "pref_notification_panel_setting"

    const-string v15, "pref_quick_access_finder_setting"

    const-string v16, "pref_support_landscape_mode"

    const-string v17, "pref_lock_screen_layout"

    const-string v18, "pref_hide_apps"

    const-string v19, "pref_contact_us"

    const-string v20, "pref_about_page"

    const-string v21, "pref_cover_main_sync"

    filled-new-array/range {v2 .. v21}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->N:[Ljava/lang/String;

    const-string v1, "3X4"

    const-string v2, "4X4"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->O:[Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, v0, Lcom/android/homescreen/settings/SettingsFragment;->P:Ljava/util/ArrayList;

    return-void
.end method

.method public static final q(Lcom/android/homescreen/settings/SettingsFragment;Landroidx/preference/Preference;)Ljava/lang/Boolean;
    .locals 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->M:Ljava/util/LinkedHashMap;

    invoke-virtual/range {p1 .. p1}, Landroidx/preference/Preference;->i()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x0

    if-nez v3, :cond_0

    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroidx/preference/Preference;->i()Ljava/lang/String;

    move-result-object v3

    const/4 v4, 0x1

    const-string v5, "Folder.Grid"

    const-string v6, "pref_media_page_enabled"

    const-string v7, "pref_app_icon_badges"

    const-string v8, "pref_cover_main_sync"

    const-string v9, "pref_home_screen_mode"

    const-string v10, "pref_home_screen_grid"

    const-string v11, "pref_apps_screen_grid"

    if-eqz v3, :cond_2

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v12

    sparse-switch v12, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :sswitch_1
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :sswitch_2
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :sswitch_3
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :sswitch_4
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto :goto_0

    :sswitch_5
    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :sswitch_6
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v12

    const-string v13, "null cannot be cast to non-null type android.app.Activity"

    invoke-static {v12, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v14, Landroid/util/TypedValue;

    invoke-direct {v14}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v12}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v12

    const v15, 0x1010434

    invoke-virtual {v12, v15, v14, v4}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    iget v4, v14, Landroid/util/TypedValue;->resourceId:I

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v12

    invoke-static {v12, v13}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v12}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object v12

    invoke-virtual {v3, v4, v12}, Landroid/content/res/Resources;->getColor(ILandroid/content/res/Resources$Theme;)I

    move-result v3

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->G(I)V

    :cond_2
    :goto_1
    invoke-virtual/range {p1 .. p1}, Landroidx/preference/Preference;->i()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_76

    invoke-virtual {v3}, Ljava/lang/String;->hashCode()I

    move-result v4

    const-string v12, "deviceStatusSource"

    const-string v13, "requireContext()"

    const-string v14, "pref_notification_panel_setting"

    const-string v15, "coverSyncHelper"

    move-object/from16 v16, v2

    const-string v2, "pref_quick_access_finder_setting"

    move-object/from16 v17, v14

    const-string v14, "pref_lock_screen_layout"

    move-object/from16 v18, v11

    const-string v11, "pref_add_icon_to_home"

    move-object/from16 v19, v14

    const-string v14, "X"

    const-string v20, "dataSource"

    sparse-switch v4, :sswitch_data_1

    goto/16 :goto_34

    :sswitch_7
    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_34

    :cond_3
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-eqz v2, :cond_4

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_4
    const/4 v2, 0x0

    move-object v4, v1

    check-cast v4, Landroidx/preference/DropDownPreference;

    iget-object v5, v0, Lcom/android/homescreen/settings/SettingsFragment;->J:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz v5, :cond_11

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-static {v5, v2, v6, v7}, Lcom/honeyspace/common/utils/CoverSyncHelper;->useCoverData$default(Lcom/honeyspace/common/utils/CoverSyncHelper;ZILjava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_7

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGridForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_5

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    if-nez v2, :cond_9

    :cond_5
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_6

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    goto :goto_2

    :cond_6
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_7
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_8
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_10

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getFolderGrid()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Point;

    :cond_9
    :goto_2
    iget v5, v2, Landroid/graphics/Point;->x:I

    iget v6, v2, Landroid/graphics/Point;->y:I

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v0, Lcom/android/homescreen/settings/SettingsFragment;->P:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->clear()V

    iget-object v7, v0, Lcom/android/homescreen/settings/SettingsFragment;->O:[Ljava/lang/String;

    invoke-static {v6, v7}, Lnm/l;->z0(Ljava/util/List;[Ljava/lang/Object;)V

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_a

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_a
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v5

    if-eqz v5, :cond_b

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    :goto_3
    if-ge v8, v5, :cond_c

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x1

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v0, v10}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x0

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_3

    :cond_b
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v8, 0x0

    :goto_4
    if-ge v8, v5, :cond_c

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/CharSequence;

    filled-new-array {v14}, [Ljava/lang/String;

    move-result-object v10

    invoke-static {v9, v10}, Ldn/n;->D0(Ljava/lang/CharSequence;[Ljava/lang/String;)Ljava/util/List;

    move-result-object v9

    const/4 v10, 0x0

    invoke-interface {v9, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-static {v10}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v10

    invoke-virtual {v0, v10}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    invoke-interface {v9, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v9

    invoke-virtual {v0, v9}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v8, v9}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v8, v8, 0x1

    goto :goto_4

    :cond_c
    const/4 v5, 0x0

    new-array v8, v5, [Ljava/lang/String;

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/CharSequence;

    invoke-virtual {v4, v8}, Landroidx/preference/ListPreference;->Z([Ljava/lang/CharSequence;)V

    new-array v5, v5, [Ljava/lang/String;

    invoke-virtual {v6, v5}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v5

    check-cast v5, [Ljava/lang/CharSequence;

    invoke-virtual {v4, v5}, Landroidx/preference/DropDownPreference;->b0([Ljava/lang/CharSequence;)V

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v5

    if-eqz v5, :cond_d

    iget v5, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v5}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v5

    iget v2, v2, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v14, v2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_5

    :cond_d
    iget v5, v2, Landroid/graphics/Point;->x:I

    invoke-virtual {v0, v5}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v5

    iget v2, v2, Landroid/graphics/Point;->y:I

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v14, v2}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_5
    invoke-virtual {v4, v2}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    invoke-virtual {v4}, Landroidx/preference/ListPreference;->m()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v6, v2}, Lnm/m;->K0(Ljava/util/ArrayList;Ljava/lang/Object;)I

    move-result v2

    const/4 v5, -0x1

    if-le v2, v5, :cond_e

    invoke-virtual {v4}, Landroidx/preference/ListPreference;->m()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-static {v6, v2}, Lnm/m;->K0(Ljava/util/ArrayList;Ljava/lang/Object;)I

    move-result v2

    invoke-virtual {v4, v2}, Landroidx/preference/DropDownPreference;->c0(I)V

    :cond_e
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    array-length v5, v7

    if-eq v2, v5, :cond_f

    invoke-virtual {v4}, Landroidx/preference/ListPreference;->m()Ljava/lang/CharSequence;

    move-result-object v2

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " ( by Home Up )"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Landroidx/preference/ListPreference;->Q(Ljava/lang/CharSequence;)V

    :cond_f
    new-instance v2, Lq4/n0;

    const/16 v5, 0x8

    invoke-direct {v2, v0, v5}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v4, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    new-instance v2, Lq4/p0;

    invoke-direct {v2, v1, v0, v3}, Lq4/p0;-><init>(Landroidx/preference/Preference;Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :cond_10
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_11
    const/4 v0, 0x0

    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :sswitch_8
    const-string v2, "pref_contact_us"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_12

    goto/16 :goto_34

    :cond_12
    sget-object v2, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/honeyspace/ui/common/util/PackageUtils;->isSamsungMembersEnabled(Landroid/content/Context;)Z

    move-result v2

    if-nez v2, :cond_13

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_13
    new-instance v2, Lq4/n0;

    const/4 v3, 0x3

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :sswitch_9
    const-string v2, "pref_apps_button_setting"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    goto/16 :goto_34

    :cond_14
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-nez v2, :cond_17

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->w()Z

    move-result v2

    if-eqz v2, :cond_15

    goto :goto_6

    :cond_15
    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreferenceCompat;

    iget-object v4, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v4, :cond_16

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getAppsButton()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v2, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v2, Lq4/o0;

    const/4 v4, 0x2

    invoke-direct {v2, v0, v3, v4}, Lq4/o0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :cond_16
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_17
    :goto_6
    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :sswitch_a
    const-string v2, "pref_discover_enabled"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_18

    goto/16 :goto_34

    :cond_18
    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getAPPS_SUPPORT_DISCOVER_TAB()Z

    move-result v2

    if-eqz v2, :cond_1c

    sget-object v2, Lcom/honeyspace/ui/common/util/PackageUtils;->INSTANCE:Lcom/honeyspace/ui/common/util/PackageUtils;

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v4, "com.android.systemui.action.MONETIZE"

    invoke-virtual {v2, v3, v4}, Lcom/honeyspace/ui/common/util/PackageUtils;->isPluginPackageExist(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1c

    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-nez v2, :cond_1c

    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-eqz v2, :cond_19

    goto :goto_9

    :cond_19
    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_DISCOVER_STATUS_SETTING()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_1a

    goto :goto_7

    :cond_1a
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-eqz v3, :cond_1b

    :goto_7
    const/4 v3, 0x1

    goto :goto_8

    :cond_1b
    const/4 v3, 0x0

    :goto_8
    invoke-virtual {v2, v3}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v2, Lq4/n0;

    const/16 v3, 0x9

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    new-instance v2, Lq4/n0;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :cond_1c
    :goto_9
    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :sswitch_b
    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1d

    goto/16 :goto_34

    :cond_1d
    sget-object v2, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v2

    if-nez v2, :cond_1e

    sget-object v2, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v2}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->isGuest()Z

    move-result v2

    if-nez v2, :cond_1e

    const/4 v2, 0x1

    goto :goto_a

    :cond_1e
    const/4 v2, 0x0

    :goto_a
    if-nez v2, :cond_1f

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_1f
    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPage()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    invoke-virtual {v2, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v4, v13}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {v4}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getMediaPageContents()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    sget-object v7, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils;->Companion:Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;

    invoke-virtual {v7}, Lcom/honeyspace/ui/common/minusonepage/MinusOnePageUtils$Companion;->getMINUS_ONE_PAGE_APP_LIST()Ljava/util/List;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_20
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_21

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/content/ComponentName;

    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v9

    invoke-static {v9, v6}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_20

    goto :goto_b

    :cond_21
    const/4 v8, 0x0

    :goto_b
    if-eqz v8, :cond_23

    :try_start_0
    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v6

    const-string v7, "com.google.android.googlequicksearchbox"

    invoke-static {v6, v7}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_22

    const v6, 0x7f130100

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string v6, "context.getString(R.string.google_discover)"

    invoke-static {v4, v6}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    goto :goto_d

    :cond_22
    invoke-virtual {v8}, Landroid/content/ComponentName;->getPackageName()Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    invoke-virtual {v5, v4, v6}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object v4
    :try_end_0
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_c

    :catch_0
    :cond_23
    const/4 v4, 0x0

    :goto_c
    if-eqz v4, :cond_24

    invoke-virtual {v5, v4}, Landroid/content/pm/PackageManager;->getApplicationLabel(Landroid/content/pm/ApplicationInfo;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_25

    :cond_24
    const-string v4, ""

    :cond_25
    :goto_d
    invoke-virtual {v2, v4}, Landroidx/preference/Preference;->Q(Ljava/lang/CharSequence;)V

    new-instance v2, Lq4/n0;

    const/16 v4, 0xa

    invoke-direct {v2, v0, v4}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    new-instance v2, Lq4/o0;

    const/4 v4, 0x1

    invoke-direct {v2, v0, v3, v4}, Lq4/o0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :sswitch_c
    const-string v2, "pref_hide_apps"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_26

    goto/16 :goto_34

    :cond_26
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_27

    goto :goto_e

    :cond_27
    const/4 v2, 0x0

    :goto_e
    if-eqz v2, :cond_28

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    const v2, 0x7f130119

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->R(I)V

    sget-object v2, Lmm/n;->a:Lmm/n;

    goto :goto_f

    :cond_28
    const/4 v2, 0x0

    :goto_f
    if-nez v2, :cond_29

    const v2, 0x7f130118

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->R(I)V

    :cond_29
    new-instance v2, Lq4/n0;

    const/4 v3, 0x2

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :sswitch_d
    invoke-virtual {v3, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2a

    goto/16 :goto_34

    :cond_2a
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lcom/samsung/android/knox/SemEnterpriseDeviceManager;->getInstance(Landroid/content/Context;)Lcom/samsung/android/knox/SemEnterpriseDeviceManager;

    move-result-object v2

    if-eqz v2, :cond_2b

    const-string v4, "com.android.settings"

    invoke-virtual {v2, v4}, Lcom/samsung/android/knox/SemEnterpriseDeviceManager;->getApplicationRestrictions(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    goto :goto_10

    :cond_2b
    const/4 v2, 0x0

    :goto_10
    if-eqz v2, :cond_2d

    invoke-virtual {v2}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_2d

    const-string v4, "notification_badging"

    invoke-virtual {v2, v4}, Landroid/os/BaseBundle;->containsKey(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2d

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_2d

    const-string v4, "hide"

    const/4 v5, 0x0

    invoke-virtual {v2, v4, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    if-eqz v4, :cond_2c

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_2c
    const-string v4, "grayout"

    invoke-virtual {v2, v4, v5}, Landroid/os/BaseBundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_2d

    invoke-virtual {v1, v5}, Landroidx/preference/Preference;->H(Z)V

    :cond_2d
    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v4

    sget-object v5, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_ENABLE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v6

    invoke-interface {v4, v6}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_2e

    goto :goto_11

    :cond_2e
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eqz v4, :cond_2f

    :goto_11
    const/4 v4, 0x1

    goto :goto_12

    :cond_2f
    const/4 v4, 0x0

    :goto_12
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v6

    invoke-interface {v6}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getBadgeType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v6

    invoke-interface {v6}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v6

    sget-object v7, Lcom/honeyspace/sdk/source/BadgeType;->NONE:Lcom/honeyspace/sdk/source/BadgeType;

    if-eq v6, v7, :cond_30

    const/4 v6, 0x1

    goto :goto_13

    :cond_30
    const/4 v6, 0x0

    :goto_13
    if-eq v4, v6, :cond_31

    invoke-static/range {p0 .. p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v8

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->t()Lkotlinx/coroutines/CoroutineDispatcher;

    move-result-object v9

    const/4 v10, 0x0

    new-instance v11, Lq4/w0;

    const/4 v6, 0x0

    invoke-direct {v11, v0, v3, v4, v6}, Lq4/w0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;ZLkotlin/coroutines/Continuation;)V

    const/4 v12, 0x2

    const/4 v13, 0x0

    invoke-static/range {v8 .. v13}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    goto :goto_14

    :cond_31
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v4

    invoke-interface {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getBadgeType()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v4

    invoke-interface {v4}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v7, :cond_32

    const/4 v4, 0x1

    goto :goto_14

    :cond_32
    const/4 v4, 0x0

    :goto_14
    invoke-virtual {v2, v4}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v2

    invoke-virtual {v5}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getBADGE_TYPE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v2, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    if-nez v2, :cond_33

    goto :goto_15

    :cond_33
    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v2, :cond_34

    const/4 v2, 0x1

    goto :goto_16

    :cond_34
    :goto_15
    const/4 v2, 0x0

    :goto_16
    if-eqz v2, :cond_35

    const v2, 0x7f130052

    goto :goto_17

    :cond_35
    const v2, 0x7f130051

    :goto_17
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->P(I)V

    new-instance v2, Lq4/n0;

    const/4 v4, 0x1

    invoke-direct {v2, v0, v4}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    new-instance v2, Lq4/o0;

    const/4 v4, 0x0

    invoke-direct {v2, v0, v3, v4}, Lq4/o0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Ljava/lang/String;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :sswitch_e
    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3a

    goto/16 :goto_34

    :sswitch_f
    invoke-virtual {v3, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_36

    goto/16 :goto_34

    :cond_36
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->H:Z

    if-nez v2, :cond_37

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_37
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getCoverMainSync()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_38

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_38

    const/4 v2, 0x1

    goto :goto_18

    :cond_38
    const/4 v2, 0x0

    :goto_18
    if-eqz v2, :cond_39

    const v2, 0x7f13039d

    goto :goto_19

    :cond_39
    const v2, 0x7f13039c

    :goto_19
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->P(I)V

    new-instance v2, Lq4/n0;

    const/4 v3, 0x5

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :sswitch_10
    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3a

    goto/16 :goto_34

    :cond_3a
    move-object/from16 v4, v19

    goto/16 :goto_23

    :sswitch_11
    invoke-virtual {v3, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3b

    goto/16 :goto_34

    :cond_3b
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-eqz v2, :cond_3c

    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_3c
    const/4 v2, 0x0

    iget-boolean v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-eqz v3, :cond_3d

    const v3, 0x7f130114

    goto :goto_1a

    :cond_3d
    const v3, 0x7f130111

    :goto_1a
    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->P(I)V

    new-instance v3, Lq4/n0;

    invoke-direct {v3, v0, v2}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v3}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :sswitch_12
    const/4 v2, 0x0

    invoke-virtual {v3, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3e

    goto/16 :goto_35

    :cond_3e
    iget-boolean v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-eqz v3, :cond_3f

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_3f
    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v3, :cond_51

    const/4 v4, 0x1

    const/4 v5, 0x0

    invoke-static {v3, v2, v4, v5}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_47

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->J:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz v2, :cond_46

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v2

    if-eqz v2, :cond_40

    goto/16 :goto_1c

    :cond_40
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v2

    if-eqz v2, :cond_43

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_42

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_41

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_1b

    :cond_41
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_42
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_43
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_45

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_44

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_1b
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->Q(Ljava/lang/CharSequence;)V

    goto/16 :goto_22

    :cond_44
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_45
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_46
    const/4 v0, 0x0

    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_47
    :goto_1c
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v2

    if-eqz v2, :cond_4c

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_4b

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_48

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1d

    :cond_48
    const/4 v2, 0x0

    :goto_1d
    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_4a

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    if-eqz v3, :cond_49

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_1e

    :cond_49
    const/4 v3, 0x0

    :goto_1e
    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_21

    :cond_4a
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_4b
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_4c
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_50

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_4d

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_1f

    :cond_4d
    const/4 v2, 0x0

    :goto_1f
    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_4f

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getWorkspaceCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    if-eqz v3, :cond_4e

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_20

    :cond_4e
    const/4 v3, 0x0

    :goto_20
    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_21
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->Q(Ljava/lang/CharSequence;)V

    :goto_22
    new-instance v2, Lq4/n0;

    const/4 v3, 0x6

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :cond_4f
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_50
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_51
    const/4 v0, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :sswitch_13
    move-object/from16 v4, v19

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_52

    goto/16 :goto_34

    :cond_52
    :goto_23
    const/4 v5, 0x0

    move-object/from16 v6, v17

    goto/16 :goto_2f

    :sswitch_14
    const-string v2, "pref_about_page"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_53

    goto/16 :goto_34

    :cond_53
    new-instance v2, Lq4/n0;

    const/4 v3, 0x4

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :sswitch_15
    move-object/from16 v2, v18

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_54

    goto/16 :goto_34

    :cond_54
    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-nez v2, :cond_68

    iget-boolean v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-nez v2, :cond_68

    invoke-virtual/range {p0 .. p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "com.honeyspace.data.prefs"

    const/4 v4, 0x0

    invoke-virtual {v2, v3, v4}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    const-string v3, "support_appscreen_grid"

    const/4 v5, 0x1

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    if-nez v2, :cond_55

    goto/16 :goto_2c

    :cond_55
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz v2, :cond_67

    const/4 v3, 0x0

    invoke-static {v2, v4, v5, v3}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5d

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->J:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz v2, :cond_5c

    invoke-virtual {v2}, Lcom/honeyspace/common/utils/CoverSyncHelper;->isCoverSyncedDisplay()Z

    move-result v2

    if-eqz v2, :cond_56

    goto/16 :goto_25

    :cond_56
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v2

    if-eqz v2, :cond_59

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_58

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_57

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_24

    :cond_57
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_58
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_59
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_5b

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellX()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_5a

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellY()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_24
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->Q(Ljava/lang/CharSequence;)V

    goto/16 :goto_2b

    :cond_5a
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_5b
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5c
    const/4 v0, 0x0

    invoke-static {v15}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_5d
    :goto_25
    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->v()Z

    move-result v2

    if-eqz v2, :cond_62

    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_61

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_5e

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_26

    :cond_5e
    const/4 v2, 0x0

    :goto_26
    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_60

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    if-eqz v3, :cond_5f

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_27

    :cond_5f
    const/4 v3, 0x0

    :goto_27
    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_2a

    :cond_60
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_61
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_62
    iget-object v2, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v2, :cond_66

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellXForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    if-eqz v2, :cond_63

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v2

    goto :goto_28

    :cond_63
    const/4 v2, 0x0

    :goto_28
    iget-object v3, v0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz v3, :cond_65

    invoke-interface {v3}, Lcom/honeyspace/sdk/source/PreferenceDataSource;->getApplistCellYForCover()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    if-eqz v3, :cond_64

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Number;

    invoke-virtual {v3}, Ljava/lang/Number;->intValue()I

    move-result v3

    invoke-virtual {v0, v3}, Lcom/android/homescreen/settings/SettingsFragment;->A(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_29

    :cond_64
    const/4 v3, 0x0

    :goto_29
    invoke-static {v2, v14, v3}, Lcom/honeyspace/ui/common/parser/a;->k(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :goto_2a
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->Q(Ljava/lang/CharSequence;)V

    :goto_2b
    new-instance v2, Lq4/n0;

    const/4 v3, 0x7

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->N(Lq4/n0;)V

    goto/16 :goto_33

    :cond_65
    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0

    :cond_66
    const/4 v0, 0x0

    invoke-static/range {v20 .. v20}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_67
    const/4 v0, 0x0

    invoke-static {v12}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v0

    :cond_68
    const/4 v4, 0x0

    :goto_2c
    invoke-static {v4}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :sswitch_16
    const/4 v2, 0x0

    const-string v4, "pref_support_landscape_mode"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_69

    goto/16 :goto_35

    :cond_69
    sget-object v3, Lcom/honeyspace/ui/common/ModelFeature;->Companion:Lcom/honeyspace/ui/common/ModelFeature$Companion;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/ModelFeature$Companion;->isTabletModel()Z

    move-result v3

    if-eqz v3, :cond_6a

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_6a
    move-object v2, v1

    check-cast v2, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v3

    sget-object v4, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->INSTANCE:Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;

    invoke-virtual {v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource$Constants;->getKEY_GLOBAL_SETTING_PORTRAIT_MODE()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v4

    invoke-interface {v3, v4}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v3

    invoke-interface {v3}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-nez v3, :cond_6b

    goto :goto_2d

    :cond_6b
    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    if-nez v3, :cond_6c

    const/4 v3, 0x1

    goto :goto_2e

    :cond_6c
    :goto_2d
    const/4 v3, 0x0

    :goto_2e
    invoke-virtual {v2, v3}, Landroidx/preference/TwoStatePreference;->X(Z)V

    new-instance v2, Lq4/n0;

    const/4 v3, 0x0

    invoke-direct {v2, v0, v3}, Lq4/n0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;I)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    goto/16 :goto_33

    :sswitch_17
    move-object/from16 v4, v19

    const/4 v5, 0x0

    move-object/from16 v6, v17

    invoke-virtual {v3, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_6d

    move v2, v5

    goto/16 :goto_35

    :cond_6d
    :goto_2f
    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6e

    iget-boolean v7, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-nez v7, :cond_6e

    invoke-static {v5}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_6e
    invoke-static {v3, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_70

    iget-boolean v5, v0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    if-nez v5, :cond_6f

    sget-object v5, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {v5}, Lcom/honeyspace/common/Rune$Companion;->getSUPPORT_CHINA_MODEL()Z

    move-result v5

    if-nez v5, :cond_6f

    invoke-static {}, Landroid/os/UserHandle;->semGetMyUserId()I

    move-result v5

    invoke-static {v5}, Lcom/samsung/android/knox/SemPersonaManager;->isKnoxId(I)Z

    move-result v5

    if-eqz v5, :cond_70

    :cond_6f
    const/4 v0, 0x0

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto/16 :goto_36

    :cond_70
    invoke-static {v3, v11}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_71

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v5

    invoke-interface {v5, v4}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v5

    xor-int/lit8 v5, v5, 0x1

    invoke-virtual {v1, v5}, Landroidx/preference/Preference;->H(Z)V

    :cond_71
    move-object v5, v1

    check-cast v5, Landroidx/preference/SwitchPreferenceCompat;

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v7

    invoke-interface {v7, v3}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v7

    invoke-virtual {v5, v7}, Landroidx/preference/TwoStatePreference;->X(Z)V

    invoke-static {v3, v2}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_73

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2, v6}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->get(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_72

    const v2, 0x7f130205

    goto :goto_30

    :cond_72
    const v2, 0x7f130204

    :goto_30
    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->P(I)V

    goto :goto_31

    :cond_73
    invoke-static {v3, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_75

    invoke-virtual/range {p0 .. p0}, Lcom/android/homescreen/settings/SettingsFragment;->r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    move-result-object v2

    invoke-interface {v2}, Lcom/honeyspace/sdk/source/CommonSettingsDataSource;->getWorkspaceLock()Lkotlinx/coroutines/flow/StateFlow;

    move-result-object v2

    invoke-interface {v2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    if-eqz v2, :cond_75

    move-object/from16 v2, v16

    invoke-virtual {v2, v11}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/preference/Preference;

    if-nez v2, :cond_74

    goto :goto_31

    :cond_74
    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroidx/preference/Preference;->H(Z)V

    goto :goto_32

    :cond_75
    :goto_31
    const/4 v4, 0x0

    :goto_32
    new-instance v2, Lq4/p0;

    invoke-direct {v2, v3, v0, v4, v1}, Lq4/p0;-><init>(Ljava/lang/Object;Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v1, v2}, Landroidx/preference/Preference;->M(Ls2/i;)V

    :goto_33
    const/4 v0, 0x1

    invoke-static {v0}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    goto :goto_36

    :cond_76
    :goto_34
    const/4 v2, 0x0

    :goto_35
    iget-object v0, v0, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    const-string v1, "Invalid preference key!"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    invoke-static {v2}, Lkotlin/coroutines/jvm/internal/Boxing;->boxBoolean(Z)Ljava/lang/Boolean;

    move-result-object v0

    :goto_36
    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x5b242078 -> :sswitch_6
        -0x3ac6318b -> :sswitch_5
        -0x3ac3832e -> :sswitch_4
        -0x1e52df43 -> :sswitch_3
        0x2948507c -> :sswitch_2
        0x449e35a8 -> :sswitch_1
        0x673d58c6 -> :sswitch_0
    .end sparse-switch

    :sswitch_data_1
    .sparse-switch
        -0x758d49a3 -> :sswitch_17
        -0x63c4874d -> :sswitch_16
        -0x5b242078 -> :sswitch_15
        -0x5aa2c863 -> :sswitch_14
        -0x3ca6761b -> :sswitch_13
        -0x3ac6318b -> :sswitch_12
        -0x3ac3832e -> :sswitch_11
        -0x366c717c -> :sswitch_10
        -0x1e52df43 -> :sswitch_f
        0x2e177d7 -> :sswitch_e
        0x2948507c -> :sswitch_d
        0x3db12c33 -> :sswitch_c
        0x449e35a8 -> :sswitch_b
        0x45289b87 -> :sswitch_a
        0x4d457b94 -> :sswitch_9
        0x58706ab9 -> :sswitch_8
        0x673d58c6 -> :sswitch_7
    .end sparse-switch
.end method

.method public static u(Lcom/android/homescreen/settings/SettingsFragment;Landroid/content/ContextWrapper;Ljava/lang/String;Ljava/lang/String;JLjava/util/LinkedHashMap;I)V
    .locals 8

    and-int/lit8 v0, p7, 0x8

    if-eqz v0, :cond_0

    const-wide/16 p4, -0x1

    :cond_0
    move-wide v4, p4

    and-int/lit8 p4, p7, 0x10

    const/4 p5, 0x0

    if-eqz p4, :cond_1

    const-string p4, ""

    move-object v6, p4

    goto :goto_0

    :cond_1
    move-object v6, p5

    :goto_0
    and-int/lit8 p4, p7, 0x20

    if-eqz p4, :cond_2

    new-instance p6, Ljava/util/LinkedHashMap;

    invoke-direct {p6}, Ljava/util/LinkedHashMap;-><init>()V

    :cond_2
    move-object v7, p6

    if-eqz p1, :cond_4

    iget-object v0, p0, Lcom/android/homescreen/settings/SettingsFragment;->saLogging:Lcom/honeyspace/common/log/SALogging;

    if-eqz v0, :cond_3

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-virtual/range {v0 .. v7}, Lcom/honeyspace/common/log/SALogging;->insertEventLog(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;JLjava/lang/String;Ljava/util/Map;)V

    goto :goto_1

    :cond_3
    const-string p0, "saLogging"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw p5

    :cond_4
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_1
    return-void
.end method


# virtual methods
.method public final A(I)Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->S:Ljava/util/Locale;

    if-eqz p0, :cond_0

    invoke-static {p0}, Landroid/icu/number/NumberFormatter;->withLocale(Ljava/util/Locale;)Landroid/icu/number/LocalizedNumberFormatter;

    move-result-object p0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/icu/number/LocalizedNumberFormatter;->format(Ljava/lang/Number;)Landroid/icu/number/FormattedNumber;

    move-result-object p0

    invoke-virtual {p0}, Landroid/icu/number/FormattedNumber;->toString()Ljava/lang/String;

    move-result-object p0

    const-string p1, "withLocale(locale).format(number).toString()"

    invoke-static {p0, p1}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    return-object p0

    :cond_0
    const-string p0, "locale"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final l(Ljava/lang/String;)V
    .locals 0

    return-void
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .locals 8

    invoke-super {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->onCreate(Landroid/os/Bundle;)V

    iget-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    const-string v0, "generatedComponentManager"

    const/4 v1, 0x0

    if-eqz p1, :cond_4

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {p1, v2, v3, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-class v4, Lq4/a0;

    invoke-static {p1, v4}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/a0;

    check-cast p1, Lgl/q;

    iget-object p1, p1, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->E:Lcom/honeyspace/common/di/HoneySpaceInfo;

    const-string v4, "spaceInfo"

    if-eqz p1, :cond_3

    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isHomeOnlySpace()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->F:Z

    iget-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->E:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lcom/honeyspace/common/di/HoneySpaceInfo;->isEasySpace()Z

    move-result p1

    iput-boolean p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    iget-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p1, :cond_1

    invoke-static {p1, v2, v3, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    const-class v4, Lq4/l0;

    invoke-static {p1, v4}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/l0;

    check-cast p1, Lgl/q;

    iget-object p1, p1, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->I:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iget-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p1, :cond_0

    invoke-static {p1, v2, v3, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p1, v4}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lq4/l0;

    check-cast p1, Lgl/q;

    invoke-virtual {p1}, Lgl/q;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p1

    iput-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->J:Lcom/honeyspace/common/utils/CoverSyncHelper;

    const p1, 0x7f160029

    invoke-virtual {p0, p1}, Landroidx/preference/PreferenceFragmentCompat;->k(I)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Configuration;->getLocales()Landroid/os/LocaleList;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/os/LocaleList;->get(I)Ljava/util/Locale;

    move-result-object p1

    const-string v0, "requireContext().resourc\u2026figuration.locales.get(0)"

    invoke-static {p1, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/android/homescreen/settings/SettingsFragment;->S:Ljava/util/Locale;

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    new-instance v5, Lq4/a1;

    invoke-direct {v5, p0, v1}, Lq4/a1;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    const/4 v6, 0x3

    const/4 v7, 0x0

    invoke-static/range {v2 .. v7}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    return-void

    :cond_0
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_1
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_3
    invoke-static {v4}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_4
    invoke-static {v0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 7

    const-string v0, "inflater"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-super {p0, p1, p2, p3}, Landroidx/preference/PreferenceFragmentCompat;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    move-result-object p3

    iget-boolean v0, p0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eqz v0, :cond_5

    iget-object v0, p0, Lcom/android/homescreen/settings/SettingsFragment;->L:Lmm/j;

    invoke-virtual {v0}, Lmm/j;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v3, "<get-sharedPrefs>(...)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v0, Landroid/content/SharedPreferences;

    const-string v3, "home_setting_show_easy_mode_tips"

    invoke-interface {v0, v3}, Landroid/content/SharedPreferences;->contains(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_5

    const-string v0, "ro.build.flavor"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "get(\"ro.build.flavor\")"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v3, "a10eu"

    invoke-static {v0, v3}, Ldn/n;->i0(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "KDI"

    invoke-static {}, Landroid/os/SemSystemProperties;->getSalesCode()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "ro.omc.multi_csc"

    invoke-static {v0}, Landroid/os/SemSystemProperties;->get(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v3, "QDS"

    invoke-static {v3, v0}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    move v0, v2

    :goto_0
    if-nez v0, :cond_5

    move-object v0, p3

    check-cast v0, Landroid/view/ViewGroup;

    const v3, 0x7f0d0087

    invoke-virtual {p1, v3, p2, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const-string p2, "null cannot be cast to non-null type android.widget.LinearLayout"

    invoke-static {p1, p2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;I)V

    const p2, 0x7f0a0287

    invoke-virtual {v0, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    const-string v3, "root.findViewById(R.id.h\u2026etting_easy_mode_summary)"

    invoke-static {p2, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p2, Landroid/widget/TextView;

    const v3, 0x7f0a01d7

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ImageView;

    iput-object v3, p0, Lcom/android/homescreen/settings/SettingsFragment;->Q:Landroid/widget/ImageView;

    const v3, 0x7f0a01d8

    invoke-virtual {v0, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lcom/android/homescreen/settings/SettingsFragment;->R:Landroid/widget/TextView;

    const v3, 0x7f070298

    invoke-virtual {p0, p2, v3}, Lcom/android/homescreen/settings/SettingsFragment;->x(Landroid/widget/TextView;I)V

    iget-object p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->R:Landroid/widget/TextView;

    invoke-virtual {p0, p2, v3}, Lcom/android/homescreen/settings/SettingsFragment;->x(Landroid/widget/TextView;I)V

    new-instance p2, Lcom/honeyspace/sdk/source/entity/SettingsKey;

    sget-object v3, Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;->SYSTEM:Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;

    sget-object v4, Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;->INT:Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const-string v6, "show_button_background"

    invoke-direct {p2, v3, v6, v4, v5}, Lcom/honeyspace/sdk/source/entity/SettingsKey;-><init>(Lcom/honeyspace/sdk/source/entity/SettingsKey$Type;Ljava/lang/String;Lcom/honeyspace/sdk/source/entity/SettingsKey$Data;Ljava/lang/Object;)V

    invoke-virtual {p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object v3

    invoke-interface {v3, p2}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p2

    invoke-interface {p2}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Integer;

    if-nez p2, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result p2

    if-eqz p2, :cond_2

    :goto_1
    iget-object p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->R:Landroid/widget/TextView;

    if-eqz p2, :cond_2

    const v3, 0x7f08043f

    invoke-virtual {p2, v3}, Landroid/view/View;->setBackgroundResource(I)V

    :cond_2
    iget-object p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->Q:Landroid/widget/ImageView;

    if-eqz p2, :cond_3

    new-instance v3, Lq4/m0;

    invoke-direct {v3, v0, p1, p0}, Lq4/m0;-><init>(Landroid/view/ViewGroup;Landroid/widget/LinearLayout;Lcom/android/homescreen/settings/SettingsFragment;)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_3
    iget-object p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->R:Landroid/widget/TextView;

    if-eqz p2, :cond_5

    iget-object v3, p0, Lcom/android/homescreen/settings/SettingsFragment;->Q:Landroid/widget/ImageView;

    if-eqz v3, :cond_4

    invoke-virtual {p2}, Landroid/widget/TextView;->getCurrentTextColor()I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/widget/ImageView;->setColorFilter(I)V

    :cond_4
    new-instance v3, Lq4/m0;

    invoke-direct {v3, p0, v0, p1}, Lq4/m0;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Landroid/view/ViewGroup;Landroid/widget/LinearLayout;)V

    invoke-virtual {p2, v3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_5
    iget-object p1, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    if-eqz p1, :cond_6

    invoke-virtual {p1, v2}, Landroidx/recyclerview/widget/RecyclerView;->seslSetLastRoundedCorner(Z)V

    new-instance p2, Landroidx/recyclerview/widget/r;

    invoke-direct {p2}, Landroidx/recyclerview/widget/r;-><init>()V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setItemAnimator(Landroidx/recyclerview/widget/t1;)V

    :cond_6
    sget-object p1, Lcom/honeyspace/common/Rune;->Companion:Lcom/honeyspace/common/Rune$Companion;

    invoke-virtual {p1}, Lcom/honeyspace/common/Rune$Companion;->getHOME_SUPPORT_TASKBAR()Z

    move-result p1

    if-eqz p1, :cond_d

    new-instance p1, Lcom/android/homescreen/settings/RelativeViewPreference;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireContext()Landroid/content/Context;

    move-result-object p2

    const-string v0, "requireContext()"

    invoke-static {p2, v0}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v3, 0x7f0d014c

    const/4 v4, 0x0

    invoke-virtual {v0, v3, v4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    const-string v3, "layoutInflater.inflate(R\u2026relative_link_view, null)"

    invoke-static {v0, v3}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    const-string v5, "com.android.settings"

    const-string v6, "com.android.settings.Settings$TaskBarSettingsActivity"

    invoke-virtual {v3, v5, v6}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-direct {p1, p2, v0, v3}, Lcom/android/homescreen/settings/RelativeViewPreference;-><init>(Landroid/content/Context;Landroid/view/View;Landroid/content/Intent;)V

    const p2, 0x7fffffff

    invoke-virtual {p1, p2}, Landroidx/preference/Preference;->O(I)V

    iget-object p2, p0, Landroidx/preference/PreferenceFragmentCompat;->h:Ls2/z;

    iget-object p2, p2, Ls2/z;->g:Landroidx/preference/PreferenceScreen;

    invoke-virtual {p2, p1}, Landroidx/preference/PreferenceGroup;->X(Landroidx/preference/Preference;)V

    iget-boolean p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->G:Z

    if-nez p2, :cond_b

    iget-object p2, p0, Lcom/android/homescreen/settings/SettingsFragment;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    if-eqz p2, :cond_a

    invoke-static {p2, v2, v1, v4}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_b

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->requireActivity()Landroidx/fragment/app/d0;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    new-instance v0, Landroid/content/Intent;

    const-string v3, "android.intent.action.MAIN"

    invoke-direct {v0, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "android.intent.category.HOME"

    invoke-virtual {v0, v3}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v3, 0x10000

    invoke-virtual {p2, v0, v3}, Landroid/content/pm/PackageManager;->resolveActivity(Landroid/content/Intent;I)Landroid/content/pm/ResolveInfo;

    move-result-object p2

    if-eqz p2, :cond_7

    iget-object v0, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-nez v0, :cond_7

    goto :goto_2

    :cond_7
    if-eqz p2, :cond_8

    iget-object p2, p2, Landroid/content/pm/ResolveInfo;->activityInfo:Landroid/content/pm/ActivityInfo;

    if-eqz p2, :cond_8

    iget-object v4, p2, Landroid/content/pm/ActivityInfo;->packageName:Ljava/lang/String;

    :cond_8
    invoke-virtual {p0}, Lcom/android/homescreen/settings/Hilt_SettingsFragment;->getContext()Landroid/content/Context;

    move-result-object p2

    if-eqz p2, :cond_9

    invoke-virtual {p2}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2, v4}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    goto :goto_3

    :cond_9
    :goto_2
    move p2, v2

    :goto_3
    if-eqz p2, :cond_b

    invoke-virtual {p0}, Lcom/android/homescreen/settings/SettingsFragment;->w()Z

    move-result p2

    if-eqz p2, :cond_c

    goto :goto_4

    :cond_a
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v4

    :cond_b
    :goto_4
    move v1, v2

    :cond_c
    invoke-virtual {p1, v1}, Landroidx/preference/Preference;->T(Z)V

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->M:Ljava/util/LinkedHashMap;

    const-string p2, "Taskbar_relative_link"

    invoke-interface {p0, p2, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroidx/preference/Preference;

    :cond_d
    return-object p3
.end method

.method public final onResume()V
    .locals 13

    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    new-instance v3, Lq4/b1;

    const/4 v6, 0x0

    invoke-direct {v3, p0, v6}, Lq4/b1;-><init>(Lcom/android/homescreen/settings/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    const/4 v4, 0x3

    const/4 v5, 0x0

    invoke-static/range {v0 .. v5}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getActivity()Landroidx/fragment/app/d0;

    move-result-object v0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    if-eqz v0, :cond_0

    const-string v1, ":settings:fragment_args_key"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v1, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroidx/recyclerview/widget/RecyclerView;->getAdapter()Landroidx/recyclerview/widget/k1;

    move-result-object v1

    const-string v2, "null cannot be cast to non-null type androidx.preference.PreferenceGroup.PreferencePositionCallback"

    invoke-static {v1, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Landroidx/preference/b;

    invoke-virtual {v1, v0}, Landroidx/preference/b;->d(Ljava/lang/String;)I

    move-result v0

    iget-object v1, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1, v0}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    iget-object v1, p0, Landroidx/preference/PreferenceFragmentCompat;->i:Landroidx/recyclerview/widget/RecyclerView;

    const-string v2, "listView"

    invoke-static {v1, v2}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {p0}, Landroidx/lifecycle/LifecycleOwnerKt;->getLifecycleScope(Landroidx/lifecycle/LifecycleOwner;)Landroidx/lifecycle/LifecycleCoroutineScope;

    move-result-object v7

    const/4 v8, 0x0

    const/4 v9, 0x0

    new-instance v10, Lq4/q0;

    invoke-direct {v10, v1, v0, p0, v6}, Lq4/q0;-><init>(Landroidx/recyclerview/widget/RecyclerView;ILcom/android/homescreen/settings/SettingsFragment;Lkotlin/coroutines/Continuation;)V

    const/4 v11, 0x3

    const/4 v12, 0x0

    invoke-static/range {v7 .. v12}, Lkotlinx/coroutines/BuildersKt;->launch$default(Lkotlinx/coroutines/CoroutineScope;Lkotlin/coroutines/CoroutineContext;Lkotlinx/coroutines/CoroutineStart;Lum/e;ILjava/lang/Object;)Lkotlinx/coroutines/Job;

    :cond_0
    return-void
.end method

.method public final r()Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->commonSettingsDataSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "commonSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->globalSettingsDataSource:Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "globalSettingsDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final t()Lkotlinx/coroutines/CoroutineDispatcher;
    .locals 0

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->ioDispatcher:Lkotlinx/coroutines/CoroutineDispatcher;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "ioDispatcher"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final v()Z
    .locals 1

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->S:Ljava/util/Locale;

    if-eqz p0, :cond_2

    invoke-virtual {p0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object p0

    const-string v0, "ar"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "fa"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0

    :cond_2
    const-string p0, "locale"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final w()Z
    .locals 1

    invoke-virtual {p0}, Lcom/android/homescreen/settings/SettingsFragment;->s()Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;

    move-result-object p0

    sget-object v0, Lcom/honeyspace/sdk/GlobalSettingKeys;->INSTANCE:Lcom/honeyspace/sdk/GlobalSettingKeys;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/GlobalSettingKeys;->getSYSTEM_SETTINGS_NEW_DEX()Lcom/honeyspace/sdk/source/entity/SettingsKey;

    move-result-object v0

    invoke-interface {p0, v0}, Lcom/honeyspace/sdk/source/GlobalSettingsDataSource;->get(Lcom/honeyspace/sdk/source/entity/SettingsKey;)Lkotlinx/coroutines/flow/StateFlow;

    move-result-object p0

    invoke-interface {p0}, Lkotlinx/coroutines/flow/StateFlow;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/Integer;

    if-nez p0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-ne p0, v0, :cond_1

    goto :goto_1

    :cond_1
    :goto_0
    const/4 v0, 0x0

    :goto_1
    return v0
.end method

.method public final x(Landroid/widget/TextView;I)V
    .locals 1

    if-eqz p1, :cond_0

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const v0, 0x7f070298

    invoke-virtual {p2, v0}, Landroid/content/res/Resources;->getDimension(I)F

    move-result p2

    invoke-virtual {p0}, Landroidx/fragment/app/Fragment;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->fontScale:F

    div-float/2addr p2, p0

    const v0, 0x3fa66666    # 1.3f

    cmpl-float p0, p0, v0

    if-lez p0, :cond_0

    const/4 p0, 0x0

    mul-float/2addr p2, v0

    invoke-virtual {p1, p0, p2}, Landroid/widget/TextView;->setTextSize(IF)V

    :cond_0
    return-void
.end method

.method public final y()Landroid/content/Intent;
    .locals 4

    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;

    const/4 v1, 0x0

    if-eqz p0, :cond_1

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-static {p0, v3, v2, v1}, Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;->isCoverState$default(Lcom/honeyspace/sdk/source/DeviceStatusSource;ZILjava/lang/Object;)Z

    move-result p0

    const-string v1, "com.android.settings"

    if-eqz p0, :cond_0

    new-instance p0, Landroid/os/Bundle;

    invoke-direct {p0}, Landroid/os/Bundle;-><init>()V

    const-string v2, ":settings:fragment_args_key"

    const-string v3, "easy_mode"

    invoke-virtual {p0, v2, v3}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, ":settings:show_fragment_args"

    invoke-virtual {v0, v2, p0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    const-string p0, "com.android.settings.Settings$DisplaySettingsActivity"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    goto :goto_0

    :cond_0
    const-string p0, "com.android.settings.Settings$EasyModeAppActivity"

    invoke-virtual {v0, v1, p0}, Landroid/content/Intent;->setClassName(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :goto_0
    return-object v0

    :cond_1
    const-string p0, "deviceStatusSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1
.end method

.method public final z(Landroid/app/Activity;Landroid/content/Intent;I)V
    .locals 2

    const/4 v0, 0x0

    const v1, 0x7f13004a

    :try_start_0
    invoke-virtual {p1, p2, p3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p3

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Launcher does not have the permission to launch "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p2, ". Make sure to create a MAIN intent-filter for the corresponding activity or use the exported attribute for this activity."

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iget-object p0, p0, Lcom/android/homescreen/settings/SettingsFragment;->C:Ljava/lang/String;

    invoke-static {p0, p1, p3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_0

    :catch_1
    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method
