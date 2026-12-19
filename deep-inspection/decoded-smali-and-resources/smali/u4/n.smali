.class public final Lu4/n;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lu4/q;
.implements Lcom/honeyspace/common/log/LogTag;


# instance fields
.field public commonSettingsSource:Lcom/honeyspace/sdk/source/CommonSettingsDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public deviceStatusSource:Lcom/honeyspace/sdk/source/DeviceStatusSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final e:Landroid/content/Context;

.field public eventSource:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;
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

.field public final h:Lkotlinx/coroutines/CoroutineScope;

.field public honeySystemSource:Lcom/honeyspace/sdk/HoneySystemSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field

.field public final i:Lq8/g;

.field public final j:Ljava/lang/String;

.field public final k:Lmm/j;

.field public l:Lcom/honeyspace/sdk/database/HoneyDataSource;

.field public m:Lcom/honeyspace/common/di/HoneySpaceInfo;

.field public n:Lcom/honeyspace/sdk/source/PreferenceDataSource;

.field public o:Lcom/honeyspace/common/utils/CoverSyncHelper;

.field public postPositionDataSource:Lcom/honeyspace/sdk/database/PostPositionDataSource;
    .annotation runtime Ljavax/inject/Inject;
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Lkotlinx/coroutines/CoroutineScope;Lq8/g;)V
    .locals 1
    .param p1    # Landroid/content/Context;
        .annotation runtime Ldagger/hilt/android/qualifiers/ApplicationContext;
        .end annotation
    .end param
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "applicationScope"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "honeySpaceComponentManager"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu4/n;->e:Landroid/content/Context;

    iput-object p2, p0, Lu4/n;->h:Lkotlinx/coroutines/CoroutineScope;

    iput-object p3, p0, Lu4/n;->i:Lq8/g;

    const-string p1, "ExternalMethodItem"

    iput-object p1, p0, Lu4/n;->j:Ljava/lang/String;

    new-instance p1, Lu4/m;

    invoke-direct {p1, p0}, Lu4/m;-><init>(Lu4/n;)V

    invoke-static {p1}, Lgi/k;->G(Lum/a;)Lmm/j;

    move-result-object p1

    iput-object p1, p0, Lu4/n;->k:Lmm/j;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Ljava/lang/String;Landroid/os/Bundle;)Lu4/p;
    .locals 3

    const-string v0, "methodName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object v0, p0, Lu4/n;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-nez v0, :cond_0

    const-string p1, "Refs item is not isInitialized."

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    new-instance p1, Lu4/i1;

    invoke-direct {p1, p0, p3}, Lu4/i1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    return-object p1

    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "appWidgetReset"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1

    goto/16 :goto_0

    :cond_1
    new-instance p1, Lu4/k;

    invoke-direct {p1, p0, p2, p3}, Lu4/k;-><init>(Lu4/n;Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1
    const-string p2, "get_backup_file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2

    goto/16 :goto_0

    :cond_2
    new-instance p1, Lu4/v;

    invoke-direct {p1, p0, p3}, Lu4/v;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_2
    const-string p2, "add_shortcut"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3

    goto/16 :goto_0

    :cond_3
    new-instance p1, Lu4/i;

    invoke-direct {p1, p0, p3}, Lu4/i;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_3
    const-string p2, "get_apps_button_state"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_4

    goto/16 :goto_0

    :cond_4
    new-instance p1, Lu4/s;

    invoke-direct {p1, p0, p3}, Lu4/s;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_4
    const-string p2, "switch_home_mode"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    goto/16 :goto_0

    :cond_5
    new-instance p1, Lu4/h1;

    invoke-direct {p1, p0, p3}, Lu4/h1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_5
    const-string p2, "add_folder"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6

    goto/16 :goto_0

    :cond_6
    new-instance p1, Lu4/b;

    invoke-direct {p1, p0, p3}, Lu4/b;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_6
    const-string p2, "get_apps_cell_dimension"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7

    goto/16 :goto_0

    :cond_7
    new-instance p1, Lu4/t;

    invoke-direct {p1, p0, p3}, Lu4/t;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_7
    const-string p2, "remove_widget"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_8

    goto/16 :goto_0

    :cond_8
    new-instance p1, Lu4/e1;

    invoke-direct {p1, p0, p3}, Lu4/e1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_8
    const-string p2, "get_rotation_state"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    goto/16 :goto_0

    :cond_9
    new-instance p1, Lu4/k0;

    invoke-direct {p1, p0, p3}, Lu4/k0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_9
    const-string p2, "get_apps_sort_type"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a

    goto/16 :goto_0

    :cond_a
    new-instance p1, Lu4/u;

    invoke-direct {p1, p0, p3}, Lu4/u;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_a
    const-string p2, "get_full_sync_state"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b

    goto/16 :goto_0

    :cond_b
    new-instance p1, Lu4/z;

    invoke-direct {p1, p0, p3}, Lu4/z;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_b
    const-string p2, "make_empty_position"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c

    goto/16 :goto_0

    :cond_c
    new-instance p1, Lu4/x0;

    invoke-direct {p1, p0, p3}, Lu4/x0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_c
    const-string p2, "get_home_only_item_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d

    goto/16 :goto_0

    :cond_d
    new-instance p1, Lu4/c0;

    invoke-direct {p1, p0, p3}, Lu4/c0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_d
    const-string p2, "set_supplement_service_page_visibility"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e

    goto/16 :goto_0

    :cond_e
    new-instance p1, Lu4/g1;

    invoke-direct {p1, p0, p3}, Lu4/g1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_e
    const-string p2, "home_layout_lock"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f

    goto/16 :goto_0

    :cond_f
    new-instance p1, Lu4/u0;

    invoke-direct {p1, p0, p3}, Lu4/u0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_f
    const-string p2, "remove_hotseat_item"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10

    goto/16 :goto_0

    :cond_10
    new-instance p1, Lu4/a1;

    invoke-direct {p1, p0, p3}, Lu4/a1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_10
    const-string p2, "add_hotseat_item"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11

    goto/16 :goto_0

    :cond_11
    new-instance p1, Lu4/d;

    invoke-direct {p1, p0, p3}, Lu4/d;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_11
    const-string p2, "get_SRM_restore_file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12

    goto/16 :goto_0

    :cond_12
    new-instance p1, Lu4/l0;

    invoke-direct {p1, p0, p3}, Lu4/l0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_12
    const-string p2, "put_SRM_restore_file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13

    goto/16 :goto_0

    :cond_13
    new-instance p1, Lu4/z0;

    invoke-direct {p1, p0, p3}, Lu4/z0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_13
    const-string p2, "get_supplement_service_page_contents"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_14

    goto/16 :goto_0

    :cond_14
    new-instance p1, Lu4/m0;

    invoke-direct {p1, p0, p3}, Lu4/m0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_14
    const-string p2, "get_home_occupancy"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    goto/16 :goto_0

    :cond_15
    new-instance p1, Lu4/e0;

    invoke-direct {p1, p0, p3}, Lu4/e0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_15
    const-string p2, "remove_page_from_home"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16

    goto/16 :goto_0

    :cond_16
    new-instance p1, Lu4/c1;

    invoke-direct {p1, p0, p3}, Lu4/c1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_16
    const-string p2, "put_restore_file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17

    goto/16 :goto_0

    :cond_17
    new-instance p1, Lu4/y0;

    invoke-direct {p1, p0, p3}, Lu4/y0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_17
    const-string p2, "get_widget_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18

    goto/16 :goto_0

    :cond_18
    new-instance p1, Lu4/s0;

    invoke-direct {p1, p0, p3}, Lu4/s0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_18
    const-string v0, "write_default_layout_xml"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_19

    goto/16 :goto_0

    :cond_19
    new-instance p1, Lu4/k1;

    invoke-direct {p1, p0, p2, p3}, Lu4/k1;-><init>(Lu4/n;Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_19
    const-string p2, "remove_shortcut"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1a

    goto/16 :goto_0

    :cond_1a
    new-instance p1, Lu4/d1;

    invoke-direct {p1, p0, p3}, Lu4/d1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1a
    const-string p2, "get_home_cell_dimension"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto/16 :goto_0

    :cond_1b
    new-instance p1, Lu4/a0;

    invoke-direct {p1, p0, p3}, Lu4/a0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1b
    const-string p2, "add_icon_to_home"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c

    goto/16 :goto_0

    :cond_1c
    new-instance p1, Lu4/f;

    invoke-direct {p1, p0, p3}, Lu4/f;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1c
    const-string p2, "delete_post_position_item"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto/16 :goto_0

    :cond_1d
    new-instance p1, Lu4/l;

    invoke-direct {p1, p0, p3}, Lu4/l;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1d
    const-string p2, "get_hotseat_item"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1e

    goto/16 :goto_0

    :cond_1e
    new-instance p1, Lu4/h0;

    invoke-direct {p1, p0, p3}, Lu4/h0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1e
    const-string v0, "get_plugin_version"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f

    goto/16 :goto_0

    :cond_1f
    new-instance p1, Lu4/j0;

    invoke-direct {p1, p0, p2, p3}, Lu4/j0;-><init>(Lu4/n;Ljava/lang/String;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_1f
    const-string p2, "get_hotseat_maxitem_count"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_20

    goto/16 :goto_0

    :cond_20
    new-instance p1, Lu4/i0;

    invoke-direct {p1, p0, p3}, Lu4/i0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_20
    const-string p2, "get_home_item_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_21

    goto/16 :goto_0

    :cond_21
    new-instance p1, Lu4/b0;

    invoke-direct {p1, p0, p3}, Lu4/b0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_21
    const-string p2, "get_apps_item_info"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    goto/16 :goto_0

    :cond_22
    new-instance p1, Lu4/r;

    invoke-direct {p1, p0, p3}, Lu4/r;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_22
    const-string p2, "get_database_status"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_23

    goto/16 :goto_0

    :cond_23
    new-instance p1, Lu4/w;

    invoke-direct {p1, p0, p3}, Lu4/w;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_23
    const-string p2, "add_post_position_item"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_24

    goto/16 :goto_0

    :cond_24
    new-instance p1, Lu4/g;

    invoke-direct {p1, p0, p3}, Lu4/g;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto/16 :goto_1

    :sswitch_24
    const-string p2, "get_supplement_service_page_visibility"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25

    goto :goto_0

    :cond_25
    new-instance p1, Lu4/n0;

    invoke-direct {p1, p0, p3}, Lu4/n0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto :goto_1

    :sswitch_25
    const-string p2, "get_folder_cell_dimension"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_26

    goto :goto_0

    :cond_26
    new-instance p1, Lu4/y;

    invoke-direct {p1, p0, p3}, Lu4/y;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto :goto_1

    :sswitch_26
    const-string v0, "get_home_mode"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_27

    goto :goto_0

    :cond_27
    new-instance p1, Lu4/d0;

    invoke-direct {p1, p0, p2, p3}, Lu4/d0;-><init>(Lu4/n;Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_1

    :sswitch_27
    const-string p2, "get_vcf_file"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_28

    goto :goto_0

    :cond_28
    new-instance p1, Lu4/q0;

    invoke-direct {p1, p0, p3}, Lu4/q0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto :goto_1

    :sswitch_28
    const-string p2, "get_hotseat_item_count"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    goto :goto_0

    :cond_29
    new-instance p1, Lu4/f0;

    invoke-direct {p1, p0, p3}, Lu4/f0;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto :goto_1

    :sswitch_29
    const-string p2, "add_widget"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a

    goto :goto_0

    :cond_2a
    new-instance p1, Lu4/j;

    invoke-direct {p1, p0, p3}, Lu4/j;-><init>(Lu4/n;Landroid/os/Bundle;)V

    goto :goto_1

    :goto_0
    new-instance p1, Lu4/i1;

    invoke-direct {p1, p0, p3}, Lu4/i1;-><init>(Lu4/n;Landroid/os/Bundle;)V

    :goto_1
    instance-of p2, p1, Lu4/i1;

    if-nez p2, :cond_2d

    iget-object p2, p0, Lu4/n;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-nez p2, :cond_2b

    goto :goto_2

    :cond_2b
    invoke-virtual {p0}, Lu4/n;->e()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    const/4 p3, 0x0

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-static {p2, p3, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-class v2, Lq4/a0;

    invoke-static {p2, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lq4/a0;

    check-cast p2, Lgl/q;

    iget-object p2, p2, Lgl/q;->a:Lcom/honeyspace/common/di/HoneySpaceInfo;

    iput-object p2, p0, Lu4/n;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    invoke-virtual {p0}, Lu4/n;->e()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    invoke-static {p2, p3, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-class v2, Lq4/l0;

    invoke-static {p2, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lq4/l0;

    check-cast p2, Lgl/q;

    iget-object p2, p2, Lgl/q;->d:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    iput-object p2, p0, Lu4/n;->n:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    invoke-virtual {p0}, Lu4/n;->e()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    invoke-static {p2, p3, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-class v2, Lu4/w0;

    invoke-static {p2, v2}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lu4/w0;

    check-cast p2, Lgl/q;

    invoke-virtual {p2}, Lgl/q;->getHoneyDataSource()Lcom/honeyspace/sdk/database/HoneyDataSource;

    move-result-object p2

    iput-object p2, p0, Lu4/n;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    invoke-virtual {p0}, Lu4/n;->e()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    move-result-object p2

    invoke-static {p2, p3, v0, v1}, Lcom/honeyspace/common/di/HoneyGeneratedComponentManager$DefaultImpls;->generatedComponent$default(Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;IILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    const-class p3, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-static {p2, p3}, Ldagger/hilt/EntryPoints;->get(Ljava/lang/Object;Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;

    invoke-interface {p2}, Lcom/honeyspace/common/di/HoneySpaceComponentEntryPoint;->getCoverSyncHelper()Lcom/honeyspace/common/utils/CoverSyncHelper;

    move-result-object p2

    iput-object p2, p0, Lu4/n;->o:Lcom/honeyspace/common/utils/CoverSyncHelper;

    iget-object p2, p0, Lu4/n;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz p2, :cond_2c

    new-instance p3, Ljava/lang/StringBuilder;

    const-string v0, "updateRefsItemsByEntryPoints. "

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p0, p2}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    goto :goto_2

    :cond_2c
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    throw v1

    :cond_2d
    :goto_2
    return-object p1

    nop

    :sswitch_data_0
    .sparse-switch
        -0x7f03e85e -> :sswitch_29
        -0x736ea507 -> :sswitch_28
        -0x6852e695 -> :sswitch_27
        -0x6311f8a6 -> :sswitch_26
        -0x5298ad6f -> :sswitch_25
        -0x51d6cac5 -> :sswitch_24
        -0x37dfa098 -> :sswitch_23
        -0x322a5bb3 -> :sswitch_22
        -0x3157032a -> :sswitch_21
        -0x2e603cfd -> :sswitch_20
        -0x2bb9388f -> :sswitch_1f
        -0x2235282b -> :sswitch_1e
        -0x21d4b657 -> :sswitch_1d
        -0x102f6de2 -> :sswitch_1c
        -0xb7d72c5 -> :sswitch_1b
        -0x9458c40 -> :sswitch_1a
        -0x89a965f -> :sswitch_19
        -0x64da160 -> :sswitch_18
        -0x4f5d5a0 -> :sswitch_17
        -0x1855443 -> :sswitch_16
        0x47563bf -> :sswitch_15
        0xa0c9cf6 -> :sswitch_14
        0x1452a383 -> :sswitch_13
        0x15fb9a8e -> :sswitch_12
        0x16a4f527 -> :sswitch_11
        0x1d08123e -> :sswitch_10
        0x220ebb3b -> :sswitch_f
        0x3154e9c0 -> :sswitch_e
        0x3e088caf -> :sswitch_d
        0x40f85e7e -> :sswitch_c
        0x431cfa4c -> :sswitch_b
        0x47dd6eb4 -> :sswitch_a
        0x4d978bb7 -> :sswitch_9
        0x4e85a899 -> :sswitch_8
        0x5680825f -> :sswitch_7
        0x639b65cd -> :sswitch_6
        0x6451d9cc -> :sswitch_5
        0x6cf671b8 -> :sswitch_4
        0x6e30d948 -> :sswitch_3
        0x7150ba24 -> :sswitch_2
        0x74cb1e70 -> :sswitch_1
        0x77bbdc8a -> :sswitch_0
    .end sparse-switch
.end method

.method public final b()Landroid/content/Context;
    .locals 0

    iget-object p0, p0, Lu4/n;->e:Landroid/content/Context;

    return-object p0
.end method

.method public final c()Lcom/honeyspace/common/utils/CoverSyncHelper;
    .locals 0

    iget-object p0, p0, Lu4/n;->o:Lcom/honeyspace/common/utils/CoverSyncHelper;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "coverSyncHelper"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final d()Lcom/honeyspace/sdk/source/ExternalMethodEventSource;
    .locals 0

    iget-object p0, p0, Lu4/n;->eventSource:Lcom/honeyspace/sdk/source/ExternalMethodEventSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "eventSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final e()Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;
    .locals 0

    iget-object p0, p0, Lu4/n;->generatedComponentManager:Lcom/honeyspace/common/di/HoneyGeneratedComponentManager;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "generatedComponentManager"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final f()Lcom/honeyspace/sdk/database/HoneyDataSource;
    .locals 0

    iget-object p0, p0, Lu4/n;->l:Lcom/honeyspace/sdk/database/HoneyDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "honeyDataSource"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final g()Lcom/honeyspace/common/di/HoneySpaceInfo;
    .locals 0

    iget-object p0, p0, Lu4/n;->m:Lcom/honeyspace/common/di/HoneySpaceInfo;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "spaceInfo"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public final getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lu4/n;->j:Ljava/lang/String;

    return-object p0
.end method

.method public final h()Lcom/honeyspace/sdk/source/PreferenceDataSource;
    .locals 0

    iget-object p0, p0, Lu4/n;->n:Lcom/honeyspace/sdk/source/PreferenceDataSource;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "settingsData"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method
