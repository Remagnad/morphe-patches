.class public final Lw8/i;
.super Lf3/i0;
.source "SourceFile"


# instance fields
.field public final synthetic b:I

.field public final synthetic c:Lf3/d0;


# direct methods
.method public synthetic constructor <init>(Lf3/d0;II)V
    .locals 0

    iput p3, p0, Lw8/i;->b:I

    iput-object p1, p0, Lw8/i;->c:Lf3/d0;

    invoke-direct {p0, p2}, Lf3/i0;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(Ll3/c;)V
    .locals 1

    iget p0, p0, Lw8/i;->b:I

    const-string v0, "CREATE TABLE IF NOT EXISTS room_master_table (id INTEGER PRIMARY KEY,identity_hash TEXT)"

    packed-switch p0, :pswitch_data_0

    goto/16 :goto_0

    :pswitch_0
    const-string p0, "CREATE TABLE IF NOT EXISTS `item` (`id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `container_id` INTEGER NOT NULL, `type` INTEGER NOT NULL, `position` INTEGER NOT NULL, `component_name` TEXT NOT NULL, `user_id` INTEGER NOT NULL, `label` TEXT NOT NULL, `color_index` INTEGER NOT NULL, `options` INTEGER NOT NULL, `intent` TEXT)"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'b38b67d1dc49b08eacc8a35dc75ecc73\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_1
    const-string p0, "CREATE TABLE IF NOT EXISTS `tasklock` (`lock_id` TEXT NOT NULL, `affinity_name` TEXT, PRIMARY KEY(`lock_id`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'0ad6a9f669371fe9c0d70172c892e6a0\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_2
    const-string p0, "CREATE TABLE IF NOT EXISTS `suggestion` (`_id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL, `type` TEXT NOT NULL, `title` TEXT NOT NULL, `data1` TEXT NOT NULL, `timestamp` INTEGER NOT NULL)"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `request_time` (`type` TEXT NOT NULL, `timestamp` INTEGER NOT NULL, PRIMARY KEY(`type`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'660e6e1aa177ebe5e5550ea67595febb\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_3
    const-string p0, "CREATE TABLE IF NOT EXISTS `space` (`db_name` TEXT NOT NULL, `title` TEXT NOT NULL, `unique_key` TEXT NOT NULL, `package_name` TEXT NOT NULL, PRIMARY KEY(`db_name`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'5755316b02ed9e93787822423d03314f\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_4
    const-string p0, "CREATE TABLE IF NOT EXISTS `item` (`id` INTEGER NOT NULL, `type` TEXT NOT NULL, `title` TEXT, `intent` TEXT, `component` TEXT, `app_widget_id` INTEGER NOT NULL, `icon` BLOB, `icon_package` TEXT, `icon_resource` TEXT, `options` INTEGER NOT NULL, `color` INTEGER NOT NULL, `profile_id` INTEGER NOT NULL, `restored` INTEGER NOT NULL, `hidden` INTEGER NOT NULL, `spanX` INTEGER NOT NULL, `spanY` INTEGER NOT NULL, `rank` INTEGER NOT NULL, `item_position` TEXT NOT NULL, `position_x` INTEGER NOT NULL, `position_y` INTEGER NOT NULL, `container_type` INTEGER NOT NULL, `container_id` INTEGER NOT NULL, `alpha` REAL NOT NULL, `scale` REAL NOT NULL, `angle` REAL NOT NULL, `reference_package_name` TEXT, `extend_style` INTEGER NOT NULL, PRIMARY KEY(`id`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `item_group` (`id` INTEGER NOT NULL, `type` TEXT NOT NULL, `container_id` INTEGER NOT NULL, `item_group_position` TEXT NOT NULL, `grid_x` INTEGER NOT NULL, `grid_y` INTEGER NOT NULL, `rank` INTEGER NOT NULL, `display_type` INTEGER NOT NULL, `background` BLOB, `arrangement` INTEGER NOT NULL, `alpha` REAL NOT NULL, `scale` REAL NOT NULL, `angle` REAL NOT NULL, `reference_package_name` TEXT, `extend_style` INTEGER NOT NULL, PRIMARY KEY(`id`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `item_style` (`id` INTEGER NOT NULL, `item_id` INTEGER NOT NULL, `style_name` TEXT NOT NULL, `text_data` TEXT, `int_data` INTEGER, `real_data` REAL, `blob_data` BLOB, PRIMARY KEY(`id`), FOREIGN KEY(`item_id`) REFERENCES `item`(`id`) ON UPDATE NO ACTION ON DELETE CASCADE )"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `item_group_style` (`id` INTEGER NOT NULL, `item_group_id` INTEGER NOT NULL, `style_name` TEXT NOT NULL, `text_data` TEXT, `int_data` INTEGER, `real_data` REAL, `blob_data` BLOB, PRIMARY KEY(`id`), FOREIGN KEY(`item_group_id`) REFERENCES `item_group`(`id`) ON UPDATE NO ACTION ON DELETE CASCADE )"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `multi_display_position` (`id` INTEGER NOT NULL, `item_id` INTEGER NOT NULL, `display_type` INTEGER NOT NULL, `container_type` INTEGER NOT NULL, `container_id` INTEGER NOT NULL, `position_x` INTEGER NOT NULL, `position_y` INTEGER NOT NULL, `rank` INTEGER NOT NULL, PRIMARY KEY(`id`), FOREIGN KEY(`item_id`) REFERENCES `item`(`id`) ON UPDATE NO ACTION ON DELETE CASCADE )"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'56a2d28aafec158d2701338f7d7b5934\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_5
    const-string p0, "CREATE TABLE IF NOT EXISTS `home` (`component_name` TEXT NOT NULL, `item_type` INTEGER NOT NULL, `is_preloaded_folder` INTEGER NOT NULL, `folder_name` TEXT, `is_new_page_needed` INTEGER NOT NULL, `is_replaceable` INTEGER NOT NULL, `page_index` INTEGER NOT NULL, `cell_x` INTEGER NOT NULL, `cell_y` INTEGER NOT NULL, `span_x` INTEGER NOT NULL DEFAULT -1, `span_y` INTEGER NOT NULL DEFAULT -1, `shortcut_title` TEXT, `shortcut_icon` BLOB, `result_state` INTEGER NOT NULL, PRIMARY KEY(`component_name`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `apps` (`component_name` TEXT NOT NULL, `is_preloaded_folder` INTEGER NOT NULL, `folder_name` TEXT NOT NULL, `page_index` INTEGER NOT NULL, `result_state` INTEGER NOT NULL, PRIMARY KEY(`component_name`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `frontHome` (`component_name` TEXT NOT NULL, `item_type` INTEGER NOT NULL, `is_preloaded_folder` INTEGER NOT NULL, `folder_name` TEXT, `is_new_page_needed` INTEGER NOT NULL, `is_replaceable` INTEGER NOT NULL, `page_index` INTEGER NOT NULL, `cell_x` INTEGER NOT NULL, `cell_y` INTEGER NOT NULL, `span_x` INTEGER NOT NULL DEFAULT -1, `span_y` INTEGER NOT NULL DEFAULT -1, `shortcut_title` TEXT, `shortcut_icon` BLOB, `result_state` INTEGER NOT NULL, PRIMARY KEY(`component_name`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'44fd013ecef5e3a0eecef4cd15f69741\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :pswitch_6
    const-string p0, "CREATE TABLE IF NOT EXISTS `icon` (`component_name` TEXT NOT NULL, `profile_id` INTEGER NOT NULL, `last_updated` INTEGER NOT NULL, `version` INTEGER NOT NULL, `icon` BLOB, `icon_color` INTEGER NOT NULL, `label` TEXT NOT NULL, `system_state` TEXT NOT NULL, `theme` TEXT NOT NULL, PRIMARY KEY(`component_name`, `profile_id`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "CREATE TABLE IF NOT EXISTS `denylist` (`component_name` TEXT NOT NULL, `icon` BLOB, `label` TEXT NOT NULL, PRIMARY KEY(`component_name`))"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'9ad56cf2fe72471bb779cf583bd05b72\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    :goto_0
    const-string p0, "CREATE TABLE IF NOT EXISTS `apps` (`packageName` TEXT NOT NULL, `userId` INTEGER NOT NULL, `count` INTEGER NOT NULL, `lastUpdate` INTEGER NOT NULL, `id` INTEGER PRIMARY KEY AUTOINCREMENT NOT NULL)"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ll3/c;->h(Ljava/lang/String;)V

    const-string p0, "INSERT OR REPLACE INTO room_master_table (id,identity_hash) VALUES(42, \'137d8d169a591e01e0c1dbcec416e2b5\')"

    invoke-virtual {p1, p0}, Ll3/c;->h(Ljava/lang/String;)V

    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final h(Ll3/c;)Lf3/j0;
    .locals 62

    move-object/from16 v0, p1

    move-object/from16 v5, p0

    iget v5, v5, Lw8/i;->b:I

    const-string v6, "item"

    const-string v7, "container_id"

    const-string v8, "options"

    const-string v9, "intent"

    const-string v10, "apps"

    const-string v11, "label"

    const-string v12, "icon"

    const-string v13, "profile_id"

    const-string v14, "title"

    const-string v15, "type"

    const-string v2, "id"

    const-string v1, "component_name"

    const-string v3, "\n Found:\n"

    const/4 v4, 0x0

    packed-switch v5, :pswitch_data_0

    goto/16 :goto_7

    :pswitch_0
    new-instance v5, Ljava/util/HashMap;

    const/16 v10, 0xa

    invoke-direct {v5, v10}, Ljava/util/HashMap;-><init>(I)V

    new-instance v10, Lg3/a;

    const-string v19, "id"

    const-string v20, "INTEGER"

    const/4 v12, 0x1

    const/4 v13, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    const/16 v22, 0x1

    const/16 v21, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v10

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v2, v10}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v29, "container_id"

    const-string v30, "INTEGER"

    const/4 v10, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x1

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x1

    const/16 v31, 0x1

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    move-object/from16 v28, v2

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v19, "type"

    const-string v20, "INTEGER"

    const/16 v25, 0x0

    const/16 v22, 0x0

    move-object/from16 v18, v2

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v15, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v29, "position"

    const-string v30, "INTEGER"

    move-object/from16 v28, v2

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v7, "position"

    invoke-virtual {v5, v7, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v19, "component_name"

    const-string v20, "TEXT"

    move-object/from16 v18, v2

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v1, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v29, "user_id"

    const-string v30, "INTEGER"

    move-object/from16 v28, v1

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v2, "user_id"

    invoke-virtual {v5, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v22, "label"

    const-string v23, "TEXT"

    move-object/from16 v21, v1

    move/from16 v24, v12

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v11, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v19, "color_index"

    const-string v20, "INTEGER"

    move-object/from16 v18, v1

    move/from16 v21, v17

    move/from16 v22, v35

    move-object/from16 v23, v36

    move/from16 v24, v37

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v2, "color_index"

    invoke-virtual {v5, v2, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v22, "options"

    const-string v23, "INTEGER"

    move-object/from16 v21, v1

    move/from16 v24, v13

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v19, "intent"

    const-string v20, "TEXT"

    const/16 v21, 0x0

    move-object/from16 v18, v1

    move/from16 v22, v10

    move-object/from16 v23, v14

    move/from16 v24, v16

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v5, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/util/HashSet;

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v7, Lg3/e;

    invoke-direct {v7, v6, v5, v1, v2}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v6}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v7, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_0

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "item(com.samsung.app.honeyspace.edge.appsedge.data.db.item.ItemData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto :goto_0

    :cond_0
    new-instance v1, Lf3/j0;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_0
    return-object v1

    :pswitch_1
    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Lg3/a;

    const-string v6, "lock_id"

    const-string v7, "TEXT"

    const/4 v8, 0x1

    const/4 v9, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "lock_id"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v7, "affinity_name"

    const-string v8, "TEXT"

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v6, v2

    invoke-direct/range {v6 .. v12}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "affinity_name"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Lg3/e;

    const-string v7, "tasklock"

    invoke-direct {v6, v7, v1, v2, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v7}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v6, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "tasklock(com.honeyspace.ui.honeypots.tasklist.domain.model.TaskLockData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto :goto_1

    :cond_1
    new-instance v1, Lf3/j0;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_1
    return-object v1

    :pswitch_2
    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x5

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Lg3/a;

    const-string v6, "_id"

    const-string v7, "INTEGER"

    const/16 v21, 0x1

    const/16 v25, 0x1

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v9, 0x1

    const/4 v8, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "_id"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v27, "type"

    const-string v28, "TEXT"

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x1

    const/16 v29, 0x1

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    move-object/from16 v26, v2

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v15, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v23, "title"

    const-string v24, "TEXT"

    move-object/from16 v22, v2

    move/from16 v26, v5

    move-object/from16 v27, v6

    move/from16 v28, v7

    invoke-direct/range {v22 .. v28}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v14, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v30, "data1"

    const-string v31, "TEXT"

    const/16 v22, 0x0

    move-object/from16 v29, v2

    move/from16 v32, v8

    invoke-direct/range {v29 .. v35}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "data1"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v19, "timestamp"

    const-string v20, "INTEGER"

    move-object/from16 v18, v2

    move-object/from16 v23, v12

    move/from16 v24, v13

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "timestamp"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v7, Lg3/e;

    const-string v8, "suggestion"

    invoke-direct {v7, v8, v1, v2, v6}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v8}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v1

    invoke-virtual {v7, v1}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    new-instance v0, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "suggestion(com.honeyspace.search.datamodel.repository.Suggestion).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v4, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto :goto_2

    :cond_2
    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Lg3/a;

    const-string v7, "type"

    const-string v8, "TEXT"

    const/4 v9, 0x1

    const/4 v10, 0x1

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v6, v2

    invoke-direct/range {v6 .. v12}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v15, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v19, "timestamp"

    const-string v20, "INTEGER"

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v2

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Lg3/e;

    const-string v7, "request_time"

    invoke-direct {v6, v7, v1, v2, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v7}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v6, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "request_time(com.honeyspace.search.datamodel.repository.RequestTime).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_2

    :cond_3
    new-instance v0, Lf3/j0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_2
    return-object v0

    :pswitch_3
    new-instance v1, Ljava/util/HashMap;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Ljava/util/HashMap;-><init>(I)V

    new-instance v2, Lg3/a;

    const-string v6, "db_name"

    const-string v7, "TEXT"

    const/4 v8, 0x1

    const/16 v21, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v9, 0x1

    move-object v5, v2

    invoke-direct/range {v5 .. v11}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "db_name"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v7, "title"

    const-string v8, "TEXT"

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x1

    move-object v6, v2

    invoke-direct/range {v6 .. v12}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v14, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v26, "unique_key"

    const-string v27, "TEXT"

    const/16 v28, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x0

    const/16 v31, 0x1

    move-object/from16 v25, v2

    invoke-direct/range {v25 .. v31}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "unique_key"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lg3/a;

    const-string v19, "package_name"

    const-string v20, "TEXT"

    move-object/from16 v18, v2

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "package_name"

    invoke-virtual {v1, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Lg3/e;

    const-string v7, "space"

    invoke-direct {v6, v7, v1, v2, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v7}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v6, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "space(com.honeyspace.sdk.database.entity.SpaceData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v4, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto :goto_3

    :cond_4
    new-instance v1, Lf3/j0;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_3
    return-object v1

    :pswitch_4
    new-instance v1, Ljava/util/HashMap;

    const/16 v5, 0x1b

    invoke-direct {v1, v5}, Ljava/util/HashMap;-><init>(I)V

    new-instance v5, Lg3/a;

    const-string v19, "id"

    const-string v20, "INTEGER"

    const/16 v21, 0x1

    const/16 v25, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v22, 0x1

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "type"

    const-string v28, "TEXT"

    const/16 v21, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v30, 0x0

    const/16 v29, 0x1

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "title"

    const-string v20, "TEXT"

    const/16 v29, 0x0

    const/16 v22, 0x0

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v14, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v31, "intent"

    const-string v32, "TEXT"

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v14, 0x1

    const/16 v33, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x0

    const/16 v36, 0x1

    move-object/from16 v30, v5

    invoke-direct/range {v30 .. v36}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "component"

    const-string v28, "TEXT"

    const/16 v30, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x1

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "component"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "app_widget_id"

    const-string v28, "INTEGER"

    const/16 v29, 0x1

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "app_widget_id"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "icon"

    const-string v28, "BLOB"

    const/16 v40, 0x0

    const/16 v29, 0x0

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v12, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "icon_package"

    const-string v20, "TEXT"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "icon_package"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v38, "icon_resource"

    const-string v39, "TEXT"

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x1

    move-object/from16 v37, v5

    invoke-direct/range {v37 .. v43}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "icon_resource"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "options"

    const-string v28, "INTEGER"

    const/16 v40, 0x1

    const/16 v29, 0x1

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v42, "color"

    const-string v43, "INTEGER"

    const/16 v21, 0x1

    const/16 v44, 0x1

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x1

    move-object/from16 v41, v5

    invoke-direct/range {v41 .. v47}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "color"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v27, "profile_id"

    const-string v28, "INTEGER"

    move-object/from16 v26, v5

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v13, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "restored"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "restored"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "hidden"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "hidden"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "spanX"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "spanX"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "spanY"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "spanY"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v31, "rank"

    const-string v32, "INTEGER"

    const/16 v33, 0x1

    move-object/from16 v30, v5

    invoke-direct/range {v30 .. v36}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "rank"

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v23, "item_position"

    const-string v24, "TEXT"

    const/16 v28, 0x1

    move-object/from16 v22, v5

    move/from16 v26, v10

    move-object/from16 v27, v11

    invoke-direct/range {v22 .. v28}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "item_position"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v38, "position_x"

    const-string v39, "INTEGER"

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v41, 0x0

    const/16 v42, 0x0

    const/16 v43, 0x1

    move-object/from16 v37, v5

    invoke-direct/range {v37 .. v43}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "position_x"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "position_y"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v10, "position_y"

    invoke-virtual {v1, v10, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "container_type"

    const-string v20, "INTEGER"

    const/4 v11, 0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v12, "container_type"

    invoke-virtual {v1, v12, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "container_id"

    const-string v20, "INTEGER"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v29, "alpha"

    const-string v30, "REAL"

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    const/16 v31, 0x1

    move-object/from16 v28, v5

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v13, "alpha"

    invoke-virtual {v1, v13, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "scale"

    const-string v20, "REAL"

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v4, "scale"

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v22, "angle"

    const-string v23, "REAL"

    const/16 v16, 0x0

    move-object/from16 v21, v5

    move/from16 v24, v11

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v11, "angle"

    invoke-virtual {v1, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "reference_package_name"

    const-string v20, "TEXT"

    const/16 v22, 0x0

    const/16 v23, 0x0

    move-object/from16 v18, v5

    move/from16 v21, v16

    move/from16 v24, v14

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v14, "reference_package_name"

    invoke-virtual {v1, v14, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "extend_style"

    const-string v20, "INTEGER"

    const/16 v21, 0x1

    const/16 v24, 0x1

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v16, v10

    const-string v10, "extend_style"

    invoke-virtual {v1, v10, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/util/HashSet;

    move-object/from16 v17, v9

    const/4 v9, 0x0

    invoke-direct {v5, v9}, Ljava/util/HashSet;-><init>(I)V

    move-object/from16 v18, v12

    new-instance v12, Ljava/util/HashSet;

    invoke-direct {v12, v9}, Ljava/util/HashSet;-><init>(I)V

    new-instance v9, Lg3/e;

    invoke-direct {v9, v6, v1, v5, v12}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v6}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v1

    invoke-virtual {v9, v1}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_5

    new-instance v0, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "item(com.honeyspace.sdk.database.entity.ItemData).\n Expected:\n"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_4

    :cond_5
    new-instance v1, Ljava/util/HashMap;

    const/16 v5, 0xf

    invoke-direct {v1, v5}, Ljava/util/HashMap;-><init>(I)V

    new-instance v5, Lg3/a;

    const-string v20, "id"

    const-string v21, "INTEGER"

    const/4 v6, 0x1

    const/16 v23, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v34, 0x1

    const/16 v36, 0x0

    const/16 v37, 0x1

    const/16 v22, 0x1

    const/16 v24, 0x0

    const/16 v25, 0x1

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v39, "type"

    const-string v40, "TEXT"

    const/4 v9, 0x1

    const/16 v45, 0x0

    const/16 v46, 0x1

    const/16 v23, 0x0

    const/16 v41, 0x1

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x1

    move-object/from16 v38, v5

    invoke-direct/range {v38 .. v44}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v48, "container_id"

    const-string v49, "INTEGER"

    const/16 v35, 0x0

    const/16 v50, 0x1

    const/16 v51, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x1

    move-object/from16 v47, v5

    invoke-direct/range {v47 .. v53}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "item_group_position"

    const-string v21, "TEXT"

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "item_group_position"

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "grid_x"

    const-string v21, "INTEGER"

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "grid_x"

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v32, "grid_y"

    const-string v33, "INTEGER"

    move-object/from16 v31, v5

    invoke-direct/range {v31 .. v37}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "grid_y"

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v23, "rank"

    const-string v24, "INTEGER"

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    move-object/from16 v22, v5

    move/from16 v25, v6

    invoke-direct/range {v22 .. v28}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v32, "display_type"

    const-string v33, "INTEGER"

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v31, v5

    invoke-direct/range {v31 .. v37}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v12, "display_type"

    invoke-virtual {v1, v12, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "background"

    const-string v21, "BLOB"

    const/16 v22, 0x0

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x1

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "background"

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "arrangement"

    const-string v21, "INTEGER"

    const/16 v38, 0x1

    const/16 v22, 0x1

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "arrangement"

    invoke-virtual {v1, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v36, "alpha"

    const-string v37, "REAL"

    const/16 v39, 0x0

    const/16 v40, 0x0

    move-object/from16 v35, v5

    invoke-direct/range {v35 .. v41}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v13, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "scale"

    const-string v21, "REAL"

    move-object/from16 v19, v5

    move/from16 v22, v9

    move/from16 v23, v31

    move-object/from16 v24, v32

    move/from16 v25, v33

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v20, "angle"

    const-string v21, "REAL"

    move-object/from16 v19, v4

    move/from16 v22, v6

    const/4 v5, 0x0

    move/from16 v23, v5

    move-object/from16 v24, v26

    move/from16 v25, v27

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v20, "reference_package_name"

    const-string v21, "TEXT"

    const/16 v22, 0x0

    move-object/from16 v19, v4

    const/4 v5, 0x0

    move/from16 v23, v5

    move-object/from16 v24, v45

    move/from16 v25, v46

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v14, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "extend_style"

    const-string v26, "INTEGER"

    const/16 v28, 0x0

    move-object/from16 v24, v4

    const/4 v5, 0x1

    move/from16 v27, v5

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v10, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/util/HashSet;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/e;

    const-string v9, "item_group"

    invoke-direct {v5, v9, v1, v4, v6}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v9}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v1

    invoke-virtual {v5, v1}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    new-instance v0, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "item_group(com.honeyspace.sdk.database.entity.ItemGroupData).\n Expected:\n"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_4

    :cond_6
    new-instance v1, Ljava/util/HashMap;

    const/4 v4, 0x7

    invoke-direct {v1, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v5, Lg3/a;

    const-string v20, "id"

    const-string v21, "INTEGER"

    const/4 v6, 0x1

    const/16 v23, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v22, 0x1

    const/16 v24, 0x0

    const/16 v25, 0x1

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v32, "item_id"

    const-string v33, "INTEGER"

    const/16 v34, 0x1

    const/16 v35, 0x0

    const/16 v36, 0x0

    const/16 v37, 0x1

    move-object/from16 v31, v5

    invoke-direct/range {v31 .. v37}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "item_id"

    invoke-virtual {v1, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v23, "style_name"

    const-string v24, "TEXT"

    const/4 v10, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v28, 0x1

    move-object/from16 v22, v5

    move/from16 v25, v6

    invoke-direct/range {v22 .. v28}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v6, "style_name"

    invoke-virtual {v1, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "text_data"

    const-string v21, "TEXT"

    const/16 v27, 0x0

    const/16 v34, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x1

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v11, "text_data"

    invoke-virtual {v1, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "int_data"

    const-string v21, "INTEGER"

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v13, "int_data"

    invoke-virtual {v1, v13, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v32, "real_data"

    const-string v33, "REAL"

    move-object/from16 v31, v5

    invoke-direct/range {v31 .. v37}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v14, "real_data"

    invoke-virtual {v1, v14, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v25, "blob_data"

    const-string v26, "BLOB"

    move-object/from16 v24, v5

    move/from16 v28, v10

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v10, "blob_data"

    invoke-virtual {v1, v10, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/util/HashSet;

    const/4 v15, 0x1

    invoke-direct {v5, v15}, Ljava/util/HashSet;-><init>(I)V

    new-instance v15, Lg3/b;

    const-string v20, "item"

    const-string v21, "CASCADE"

    const-string v22, "NO ACTION"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v19

    invoke-static/range {v19 .. v19}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v24

    move-object/from16 v19, v15

    invoke-direct/range {v19 .. v24}, Lg3/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v5, v15}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v15, Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-direct {v15, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v4, Lg3/e;

    move-object/from16 v20, v8

    const-string v8, "item_style"

    invoke-direct {v4, v8, v1, v5, v15}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v8}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v1

    invoke-virtual {v4, v1}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_7

    new-instance v0, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "item_style(com.honeyspace.sdk.database.entity.ItemStyleData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_4

    :cond_7
    new-instance v1, Ljava/util/HashMap;

    const/4 v4, 0x7

    invoke-direct {v1, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v22, "id"

    const-string v23, "INTEGER"

    const/4 v5, 0x1

    const/16 v25, 0x1

    const/16 v31, 0x0

    const/16 v32, 0x1

    const/16 v24, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v21, v4

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v34, "item_group_id"

    const-string v35, "INTEGER"

    const/16 v36, 0x1

    const/4 v8, 0x0

    const/16 v19, 0x0

    const/16 v40, 0x0

    const/16 v41, 0x1

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x1

    move-object/from16 v33, v4

    invoke-direct/range {v33 .. v39}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "item_group_id"

    invoke-virtual {v1, v15, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "style_name"

    const-string v26, "TEXT"

    const/16 v34, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x1

    move-object/from16 v24, v4

    move/from16 v27, v5

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "text_data"

    const-string v23, "TEXT"

    const/4 v5, 0x0

    const/16 v26, 0x0

    const/16 v24, 0x0

    move-object/from16 v21, v4

    move/from16 v25, v8

    const/4 v6, 0x1

    move/from16 v27, v6

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "int_data"

    const-string v23, "INTEGER"

    const/4 v6, 0x0

    move-object/from16 v21, v4

    move/from16 v25, v19

    move-object/from16 v26, v40

    move/from16 v27, v41

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v13, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "real_data"

    const-string v26, "REAL"

    move-object/from16 v24, v4

    move/from16 v27, v5

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v14, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v27, "blob_data"

    const-string v28, "BLOB"

    move-object/from16 v26, v4

    move/from16 v29, v6

    move/from16 v30, v34

    invoke-direct/range {v26 .. v32}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v10, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/util/HashSet;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/b;

    const-string v22, "item_group"

    const-string v23, "CASCADE"

    const-string v24, "NO ACTION"

    filled-new-array {v15}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v25

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v26

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v26}, Lg3/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v5, Ljava/util/HashSet;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Lg3/e;

    const-string v8, "item_group_style"

    invoke-direct {v6, v8, v1, v4, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v8}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v1

    invoke-virtual {v6, v1}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_8

    new-instance v0, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "item_group_style(com.honeyspace.sdk.database.entity.ItemGroupStyleData).\n Expected:\n"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_4

    :cond_8
    new-instance v1, Ljava/util/HashMap;

    const/16 v4, 0x8

    invoke-direct {v1, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v22, "id"

    const-string v23, "INTEGER"

    const/4 v5, 0x1

    const/16 v25, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v34, 0x1

    const/16 v36, 0x0

    const/16 v37, 0x1

    const/16 v24, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v21, v4

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v39, "item_id"

    const-string v40, "INTEGER"

    const/16 v35, 0x0

    const/16 v25, 0x0

    const/16 v41, 0x1

    const/16 v42, 0x0

    const/16 v43, 0x0

    const/16 v44, 0x1

    move-object/from16 v38, v4

    invoke-direct/range {v38 .. v44}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v9, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v46, "display_type"

    const-string v47, "INTEGER"

    const/16 v28, 0x0

    const/16 v48, 0x1

    const/16 v49, 0x0

    const/16 v50, 0x0

    const/16 v51, 0x1

    move-object/from16 v45, v4

    invoke-direct/range {v45 .. v51}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v12, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v39, "container_type"

    const-string v40, "INTEGER"

    move-object/from16 v38, v4

    invoke-direct/range {v38 .. v44}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v6, v18

    invoke-virtual {v1, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "container_id"

    const-string v23, "INTEGER"

    move-object/from16 v21, v4

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v39, "position_x"

    const-string v40, "INTEGER"

    move-object/from16 v38, v4

    invoke-direct/range {v38 .. v44}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v6, v17

    invoke-virtual {v1, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v32, "position_y"

    const-string v33, "INTEGER"

    move-object/from16 v31, v4

    invoke-direct/range {v31 .. v37}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v6, v16

    invoke-virtual {v1, v6, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "rank"

    const-string v26, "INTEGER"

    move-object/from16 v24, v4

    move/from16 v27, v5

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v5, v20

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/util/HashSet;

    const/4 v5, 0x1

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/b;

    const-string v11, "item"

    const-string v12, "CASCADE"

    const-string v13, "NO ACTION"

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v14

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v15

    move-object v10, v5

    invoke-direct/range {v10 .. v15}, Lg3/b;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/util/List;Ljava/util/List;)V

    invoke-virtual {v4, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v2, Ljava/util/HashSet;

    const/4 v5, 0x0

    invoke-direct {v2, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/e;

    const-string v6, "multi_display_position"

    invoke-direct {v5, v6, v1, v4, v2}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v6}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v5, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "multi_display_position(com.honeyspace.sdk.database.entity.MultiDisplayPosition).\n Expected:\n"

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_4

    :cond_9
    new-instance v0, Lf3/j0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_4
    return-object v0

    :pswitch_5
    new-instance v2, Ljava/util/HashMap;

    const/16 v4, 0xe

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v5, Lg3/a;

    const-string v19, "component_name"

    const-string v20, "TEXT"

    const/16 v21, 0x1

    const/16 v22, 0x1

    const/16 v28, 0x0

    const/16 v32, 0x1

    const/16 v24, 0x1

    const/16 v23, 0x0

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v1, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v34, "item_type"

    const-string v35, "INTEGER"

    const/16 v37, 0x0

    const/16 v38, 0x0

    const/16 v45, 0x1

    const/16 v36, 0x1

    const/16 v39, 0x1

    move-object/from16 v33, v5

    invoke-direct/range {v33 .. v39}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v6, "item_type"

    invoke-virtual {v2, v6, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v30, "is_preloaded_folder"

    const-string v31, "INTEGER"

    const/16 v36, 0x0

    const/16 v34, 0x0

    const/16 v35, 0x1

    const/16 v33, 0x0

    move-object/from16 v29, v5

    invoke-direct/range {v29 .. v35}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v7, "is_preloaded_folder"

    invoke-virtual {v2, v7, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v34, "folder_name"

    const-string v35, "TEXT"

    move-object/from16 v33, v5

    invoke-direct/range {v33 .. v39}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v9, "folder_name"

    invoke-virtual {v2, v9, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "is_new_page_needed"

    const-string v20, "INTEGER"

    const/4 v11, 0x1

    const/16 v22, 0x0

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v12, "is_new_page_needed"

    invoke-virtual {v2, v12, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "is_replaceable"

    const-string v20, "INTEGER"

    const/16 v27, 0x1

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v13, "is_replaceable"

    invoke-virtual {v2, v13, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v22, "page_index"

    const-string v23, "INTEGER"

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v21, v5

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v14, "page_index"

    invoke-virtual {v2, v14, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v40, "cell_x"

    const-string v41, "INTEGER"

    const/16 v42, 0x1

    const/16 v43, 0x0

    const/16 v44, 0x0

    move-object/from16 v39, v5

    invoke-direct/range {v39 .. v45}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v15, "cell_x"

    invoke-virtual {v2, v15, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v24, "cell_y"

    const-string v25, "INTEGER"

    const/16 v43, 0x1

    const/16 v26, 0x1

    const/16 v27, 0x0

    const/16 v29, 0x1

    move-object/from16 v23, v5

    invoke-direct/range {v23 .. v29}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v4, "cell_y"

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v19, "span_x"

    const-string v20, "INTEGER"

    const-string v23, "-1"

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v5

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v8, "span_x"

    invoke-virtual {v2, v8, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v38, "span_y"

    const-string v39, "INTEGER"

    const-string v42, "-1"

    move-object/from16 v37, v5

    move/from16 v40, v11

    const/4 v11, 0x0

    move/from16 v41, v11

    invoke-direct/range {v37 .. v43}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v11, "span_y"

    invoke-virtual {v2, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v20, "shortcut_title"

    const-string v21, "TEXT"

    const/16 v26, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x1

    const/16 v23, 0x0

    move-object/from16 v19, v5

    invoke-direct/range {v19 .. v25}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v18, v11

    const-string v11, "shortcut_title"

    invoke-virtual {v2, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v24, "shortcut_icon"

    const-string v25, "BLOB"

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x1

    move-object/from16 v23, v5

    invoke-direct/range {v23 .. v29}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v19, v11

    const-string v11, "shortcut_icon"

    invoke-virtual {v2, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Lg3/a;

    const-string v28, "result_state"

    const-string v29, "INTEGER"

    const/16 v30, 0x1

    move-object/from16 v27, v5

    invoke-direct/range {v27 .. v33}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v20, v11

    const-string v11, "result_state"

    invoke-virtual {v2, v11, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v5, Ljava/util/HashSet;

    move-object/from16 v21, v8

    const/4 v8, 0x0

    invoke-direct {v5, v8}, Ljava/util/HashSet;-><init>(I)V

    move-object/from16 v22, v4

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4, v8}, Ljava/util/HashSet;-><init>(I)V

    new-instance v8, Lg3/e;

    move-object/from16 v23, v15

    const-string v15, "home"

    invoke-direct {v8, v15, v2, v5, v4}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v15}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v2

    invoke-virtual {v8, v2}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_a

    new-instance v0, Lf3/j0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "home(com.honeyspace.sdk.database.entity.PostPositionHomeData).\n Expected:\n"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5

    :cond_a
    new-instance v2, Ljava/util/HashMap;

    const/4 v4, 0x5

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v25, "component_name"

    const-string v26, "TEXT"

    const/4 v5, 0x1

    const/16 v28, 0x1

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v37, 0x1

    const/16 v39, 0x0

    const/16 v40, 0x1

    const/16 v27, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    move-object/from16 v24, v4

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v42, "is_preloaded_folder"

    const-string v43, "INTEGER"

    const/16 v38, 0x0

    const/16 v44, 0x1

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x1

    move-object/from16 v41, v4

    invoke-direct/range {v41 .. v47}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v7, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "folder_name"

    const-string v26, "TEXT"

    const/16 v31, 0x0

    const/16 v28, 0x0

    move-object/from16 v24, v4

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v9, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v35, "page_index"

    const-string v36, "INTEGER"

    move-object/from16 v34, v4

    invoke-direct/range {v34 .. v40}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v14, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v28, "result_state"

    const-string v29, "INTEGER"

    move-object/from16 v27, v4

    move/from16 v30, v5

    invoke-direct/range {v27 .. v33}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/util/HashSet;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v8, Ljava/util/HashSet;

    invoke-direct {v8, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/e;

    invoke-direct {v5, v10, v2, v4, v8}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v10}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v2

    invoke-virtual {v5, v2}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    new-instance v0, Lf3/j0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "apps(com.honeyspace.sdk.database.entity.PostPositionAppsData).\n Expected:\n"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_5

    :cond_b
    new-instance v2, Ljava/util/HashMap;

    const/16 v4, 0xe

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v25, "component_name"

    const-string v26, "TEXT"

    const/4 v5, 0x1

    const/16 v28, 0x1

    const/16 v32, 0x0

    const/16 v33, 0x1

    const/16 v37, 0x1

    const/16 v39, 0x0

    const/16 v40, 0x1

    const/16 v27, 0x1

    const/16 v29, 0x0

    const/16 v30, 0x1

    move-object/from16 v24, v4

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v42, "item_type"

    const-string v43, "INTEGER"

    const/16 v44, 0x1

    const/16 v38, 0x0

    const/16 v28, 0x0

    const/16 v45, 0x0

    const/16 v46, 0x0

    const/16 v47, 0x1

    move-object/from16 v41, v1

    invoke-direct/range {v41 .. v47}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v6, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v49, "is_preloaded_folder"

    const-string v50, "INTEGER"

    const/16 v31, 0x0

    const/16 v51, 0x1

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x1

    move-object/from16 v48, v1

    invoke-direct/range {v48 .. v54}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v7, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v56, "folder_name"

    const-string v57, "TEXT"

    const/16 v58, 0x0

    const/16 v59, 0x0

    const/16 v60, 0x0

    const/16 v61, 0x1

    move-object/from16 v55, v1

    invoke-direct/range {v55 .. v61}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v9, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v42, "is_new_page_needed"

    const-string v43, "INTEGER"

    move-object/from16 v41, v1

    invoke-direct/range {v41 .. v47}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v12, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v49, "is_replaceable"

    const-string v50, "INTEGER"

    move-object/from16 v48, v1

    invoke-direct/range {v48 .. v54}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v13, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v25, "page_index"

    const-string v26, "INTEGER"

    move-object/from16 v24, v1

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v14, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v35, "cell_x"

    const-string v36, "INTEGER"

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object/from16 v34, v1

    invoke-direct/range {v34 .. v40}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v8, v23

    invoke-virtual {v2, v8, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v28, "cell_y"

    const-string v29, "INTEGER"

    move-object/from16 v27, v1

    move/from16 v30, v5

    invoke-direct/range {v27 .. v33}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v5, v22

    invoke-virtual {v2, v5, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v25, "span_x"

    const-string v26, "INTEGER"

    const-string v29, "-1"

    move-object/from16 v24, v1

    move/from16 v27, v4

    move/from16 v28, v6

    move/from16 v30, v7

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v4, v21

    invoke-virtual {v2, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v22, "span_y"

    const-string v23, "INTEGER"

    const/16 v24, 0x1

    const/4 v8, 0x0

    const-string v26, "-1"

    const/4 v10, 0x1

    const/16 v25, 0x0

    const/16 v27, 0x1

    move-object/from16 v21, v1

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v4, v18

    invoke-virtual {v2, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v28, "shortcut_title"

    const-string v29, "TEXT"

    const/16 v44, 0x0

    const/4 v9, 0x0

    const/16 v30, 0x0

    move-object/from16 v27, v1

    invoke-direct/range {v27 .. v33}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v4, v19

    invoke-virtual {v2, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v42, "shortcut_icon"

    const-string v43, "BLOB"

    move-object/from16 v41, v1

    invoke-direct/range {v41 .. v47}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    move-object/from16 v4, v20

    invoke-virtual {v2, v4, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v5, "result_state"

    const-string v6, "INTEGER"

    move-object v4, v1

    invoke-direct/range {v4 .. v10}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v11, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v4, Lg3/e;

    const-string v6, "frontHome"

    invoke-direct {v4, v6, v2, v1, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v6}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v4, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_c

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "frontHome(com.honeyspace.sdk.database.entity.PostPositionFrontHomeData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_5

    :cond_c
    new-instance v0, Lf3/j0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_5
    return-object v0

    :pswitch_6
    new-instance v2, Ljava/util/HashMap;

    const/16 v4, 0x9

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v19, "component_name"

    const-string v20, "TEXT"

    const/4 v5, 0x1

    const/4 v6, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x1

    const/16 v22, 0x1

    const/16 v21, 0x1

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v26, "profile_id"

    const-string v27, "INTEGER"

    const/16 v29, 0x2

    const/4 v7, 0x0

    const/4 v8, 0x1

    const/16 v28, 0x1

    const/16 v30, 0x0

    const/16 v31, 0x1

    move-object/from16 v25, v4

    invoke-direct/range {v25 .. v31}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v13, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v19, "last_updated"

    const-string v20, "INTEGER"

    const/4 v9, 0x0

    const/16 v22, 0x0

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v10, "last_updated"

    invoke-virtual {v2, v10, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "version"

    const-string v23, "INTEGER"

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v30, 0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x1

    move-object/from16 v21, v4

    move/from16 v24, v5

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "version"

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "icon"

    const-string v26, "BLOB"

    const/16 v27, 0x0

    move-object/from16 v24, v4

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v12, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "icon_color"

    const-string v23, "INTEGER"

    move-object/from16 v21, v4

    move/from16 v24, v6

    move/from16 v25, v9

    move-object/from16 v26, v7

    move/from16 v27, v8

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "icon_color"

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v19, "label"

    const-string v20, "TEXT"

    const/4 v5, 0x1

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x1

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v11, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v22, "system_state"

    const-string v23, "TEXT"

    move-object/from16 v21, v4

    move/from16 v24, v5

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "system_state"

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v19, "theme"

    const-string v20, "TEXT"

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "theme"

    invoke-virtual {v2, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Ljava/util/HashSet;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6, v5}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Lg3/e;

    invoke-direct {v5, v12, v2, v4, v6}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v12}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v2

    invoke-virtual {v5, v2}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_d

    new-instance v0, Lf3/j0;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "icon(com.honeyspace.sdk.database.entity.IconData).\n Expected:\n"

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto/16 :goto_6

    :cond_d
    new-instance v2, Ljava/util/HashMap;

    const/4 v4, 0x3

    invoke-direct {v2, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v19, "component_name"

    const-string v20, "TEXT"

    const/4 v5, 0x1

    const/16 v22, 0x1

    const/16 v26, 0x0

    const/16 v27, 0x1

    const/16 v21, 0x1

    const/16 v23, 0x0

    const/16 v24, 0x1

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v29, "icon"

    const-string v30, "BLOB"

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    move-object/from16 v28, v1

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v12, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Lg3/a;

    const-string v22, "label"

    const-string v23, "TEXT"

    const/16 v25, 0x0

    move-object/from16 v21, v1

    move/from16 v24, v5

    invoke-direct/range {v21 .. v27}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v2, v11, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v1, Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-direct {v1, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v4, Lg3/e;

    const-string v6, "denylist"

    invoke-direct {v4, v6, v2, v1, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v6}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v4, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_e

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "denylist(com.honeyspace.sdk.database.entity.DenyIconData).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    move-object v0, v1

    goto :goto_6

    :cond_e
    new-instance v0, Lf3/j0;

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-direct {v0, v2, v1}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_6
    return-object v0

    :goto_7
    new-instance v1, Ljava/util/HashMap;

    const/4 v4, 0x5

    invoke-direct {v1, v4}, Ljava/util/HashMap;-><init>(I)V

    new-instance v4, Lg3/a;

    const-string v12, "packageName"

    const-string v13, "TEXT"

    const/16 v21, 0x1

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v27, 0x1

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x1

    move-object v11, v4

    invoke-direct/range {v11 .. v17}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "packageName"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v12, "userId"

    const-string v13, "INTEGER"

    const/16 v31, 0x1

    const/16 v28, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x1

    move-object v11, v4

    invoke-direct/range {v11 .. v17}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "userId"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v19, "count"

    const-string v20, "INTEGER"

    const/16 v24, 0x1

    move-object/from16 v18, v4

    invoke-direct/range {v18 .. v24}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "count"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v25, "lastUpdate"

    const-string v26, "INTEGER"

    const/16 v29, 0x0

    const/16 v30, 0x1

    move-object/from16 v24, v4

    invoke-direct/range {v24 .. v30}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    const-string v5, "lastUpdate"

    invoke-virtual {v1, v5, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lg3/a;

    const-string v29, "id"

    const-string v30, "INTEGER"

    const/16 v32, 0x1

    move-object/from16 v28, v4

    invoke-direct/range {v28 .. v34}, Lg3/a;-><init>(Ljava/lang/String;Ljava/lang/String;ZILjava/lang/String;I)V

    invoke-virtual {v1, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Ljava/util/HashSet;

    const/4 v4, 0x0

    invoke-direct {v2, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5, v4}, Ljava/util/HashSet;-><init>(I)V

    new-instance v4, Lg3/e;

    invoke-direct {v4, v10, v1, v2, v5}, Lg3/e;-><init>(Ljava/lang/String;Ljava/util/Map;Ljava/util/AbstractSet;Ljava/util/AbstractSet;)V

    invoke-static {v0, v10}, Lg3/e;->a(Ll3/c;Ljava/lang/String;)Lg3/e;

    move-result-object v0

    invoke-virtual {v4, v0}, Lg3/e;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_f

    new-instance v1, Lf3/j0;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "apps(com.samsung.app.honeyspace.edge.fromrecent.database.AppsEntity).\n Expected:\n"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    goto :goto_8

    :cond_f
    new-instance v1, Lf3/j0;

    const/4 v0, 0x0

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Lf3/j0;-><init>(ZLjava/lang/String;)V

    :goto_8
    return-object v1

    nop

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
