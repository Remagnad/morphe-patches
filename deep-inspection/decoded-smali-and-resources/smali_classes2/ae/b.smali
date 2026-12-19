.class public abstract Lae/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/16 v0, 0xa

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lae/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d003b

    const-string v2, "layout/clear_all_layout_0"

    const v3, 0x7f0d0054

    const-string v4, "layout/digital_well_being_layout_0"

    const v5, 0x7f0d0063

    const-string v6, "layout/empty_message_layout_0"

    const v7, 0x7f0d01d0

    const-string v8, "layout/slim_list_task_layout_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0227

    const-string v2, "layout/task_layout_0"

    const v3, 0x7f0d0228

    const-string v4, "layout/task_list_pot_view_0"

    const v5, 0x7f0d0229

    const-string v6, "layout/task_lock_layout_0"

    const v7, 0x7f0d022a

    const-string v8, "layout/task_menu_item_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d022b

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/task_menu_layout_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7f0d0239

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/vertical_list_task_layout_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
