.class public abstract Lea/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 9

    new-instance v1, Ljava/util/HashMap;

    const/4 v0, 0x4

    invoke-direct {v1, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v1, Lea/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d001a

    const-string v2, "layout/applist_cell_layout_0"

    const v3, 0x7f0d001b

    const-string v4, "layout/applist_container_0"

    const v5, 0x7f0d001e

    const-string v6, "layout/apps_change_page_mode_button_0"

    const v7, 0x7f0d0021

    const-string v8, "layout/apps_monetize_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    return-void
.end method
