.class public abstract Lza/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/16 v0, 0xb

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lza/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d0053

    const-string v2, "layout/dialog_folder_container_0"

    const v3, 0x7f0d0059

    const-string v4, "layout/drag_out_guide_0"

    const v5, 0x7f0d005a

    const-string v6, "layout/drag_out_guide_bottom_0"

    const v7, 0x7f0d0068

    const-string v8, "layout/folder_icon_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d00f2

    const-string v2, "layout/open_folder_cell_layout_0"

    const v3, 0x7f0d00f3

    const-string v4, "layout/open_folder_color_palette_0"

    const v5, 0x7f0d00f4

    const-string v6, "layout/open_folder_preview_0"

    const v7, 0x7f0d00f5

    const-string v8, "layout/open_folder_title_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d00f6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/open_full_folder_container_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7f0d00f7

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/open_popup_folder_container_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7f0d00f8

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/open_popup_folder_title_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
