.class public abstract Lna/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/16 v0, 0xd

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lna/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d0018

    const-string v2, "layout/app_search_wrapper_0"

    const v3, 0x7f0d0019

    const-string v4, "layout/app_search_wrapper_land_0"

    const v5, 0x7f0d0027

    const-string v6, "layout/appscreen_0"

    const v7, 0x7f0d0028

    const-string v8, "layout/appscreen_grid_panel_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d003a

    const-string v2, "layout/clean_up_button_0"

    const v3, 0x7f0d0057

    const-string v4, "layout/drag_guide_bottom_panel_0"

    const v5, 0x7f0d0058

    const-string v6, "layout/drag_guide_top_panel_0"

    const v7, 0x7f0d0076

    const-string v8, "layout/grid_button_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d00bd

    const-string v2, "layout/more_icon_button_0"

    const v3, 0x7f0d00be

    const-string v4, "layout/more_icon_button_land_0"

    const v5, 0x7f0d0155

    const-string v6, "layout/search_bar_0"

    const v7, 0x7f0d0157

    const-string v8, "layout/search_icon_button_land_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d01d1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/sort_popup_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
