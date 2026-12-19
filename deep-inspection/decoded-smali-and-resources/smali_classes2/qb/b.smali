.class public abstract Lqb/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/4 v0, 0x5

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lqb/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d005b

    const-string v2, "layout/drop_target_bar_0"

    const v3, 0x7f0d0086

    const-string v4, "layout/homescreen_0"

    const v5, 0x7f0d0100

    const-string v6, "layout/page_edit_panel_0"

    const v7, 0x7f0d0152

    const-string v8, "layout/screen_grid_button_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0153

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/screen_grid_panel_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
