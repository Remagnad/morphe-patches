.class public abstract Lcf/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/16 v0, 0x12

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lcf/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d0012

    const-string v2, "layout/add_btn_container_0"

    const v3, 0x7f0d0014

    const-string v4, "layout/add_widget_header_0"

    const v5, 0x7f0d0015

    const-string v6, "layout/add_widget_scroll_expand_0"

    const v7, 0x7f0d0016

    const-string v8, "layout/add_widget_view_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0099

    const-string v2, "layout/list_expand_0"

    const v3, 0x7f0d009a

    const-string v4, "layout/list_expand_cell_0"

    const v5, 0x7f0d009b

    const-string v6, "layout/list_expand_cell_container_0"

    const v7, 0x7f0d009c

    const-string v8, "layout/list_expand_container_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d009d

    const-string v2, "layout/list_header_container_0"

    const v3, 0x7f0d009e

    const-string v4, "layout/list_header_count_0"

    const v5, 0x7f0d009f

    const-string v6, "layout/list_header_icon_0"

    const v7, 0x7f0d00a0

    const-string v8, "layout/list_header_label_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d00a1

    const-string v2, "layout/list_header_toggle_0"

    const v3, 0x7f0d0160

    const-string v4, "layout/selected_header_view_0"

    const v5, 0x7f0d01cf

    const-string v6, "layout/side_bar_scroll_expand_0"

    const v7, 0x7f0d023d

    const-string v8, "layout/widget_list_view_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d023e

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/widget_list_view_tablet_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7f0d0240

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/widget_search_bar_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
