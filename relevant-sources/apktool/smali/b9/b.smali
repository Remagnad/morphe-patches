.class public abstract Lb9/b;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:Ljava/util/HashMap;


# direct methods
.method public static constructor <clinit>()V
    .locals 10

    new-instance v9, Ljava/util/HashMap;

    const/16 v0, 0x22

    invoke-direct {v9, v0}, Ljava/util/HashMap;-><init>(I)V

    sput-object v9, Lb9/b;->a:Ljava/util/HashMap;

    const v0, 0x7f0d0010

    const-string v2, "layout/activity_permissions_layout_0"

    const v3, 0x7f0d001c

    const-string v4, "layout/apps_card_item_land_layout_0"

    const v5, 0x7f0d001d

    const-string v6, "layout/apps_card_item_layout_0"

    const v7, 0x7f0d0033

    const-string v8, "layout/card_dummy_0"

    move-object v1, v9

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0034

    const-string v2, "layout/card_footer_layout_0"

    const v3, 0x7f0d0035

    const-string v4, "layout/card_header_layout_0"

    const v5, 0x7f0d0036

    const-string v6, "layout/card_layout_0"

    const v7, 0x7f0d0037

    const-string v8, "layout/card_progress_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0038

    const-string v2, "layout/card_see_more_0"

    const v3, 0x7f0d0039

    const-string v4, "layout/chip_card_item_layout_0"

    const v5, 0x7f0d003e

    const-string v6, "layout/contact_card_item_layout_0"

    const v7, 0x7f0d003f

    const-string v8, "layout/content_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0055

    const-string v2, "layout/directory_card_item_layout_0"

    const v3, 0x7f0d0062

    const-string v4, "layout/email_card_item_layout_0"

    const v5, 0x7f0d0072

    const-string v6, "layout/gallery_card_item_layout_0"

    const v7, 0x7f0d0077

    const-string v8, "layout/grid_movie_card_item_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0089

    const-string v2, "layout/hotwords_card_item_layout_0"

    const v3, 0x7f0d008b

    const-string v4, "layout/input_layout_0"

    const v5, 0x7f0d0098

    const-string v6, "layout/list_card_item_layout_0"

    const v7, 0x7f0d00a2

    const-string v8, "layout/list_large_card_item_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d00a3

    const-string v2, "layout/list_one_line_image_large_card_item_layout_0"

    const v3, 0x7f0d00a4

    const-string v4, "layout/list_small_card_item_layout_0"

    const v5, 0x7f0d0132

    const-string v6, "layout/predict_movie_card_item_layout_0"

    const v7, 0x7f0d0133

    const-string v8, "layout/predict_music_card_item_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0142

    const-string v2, "layout/privacy_layout_0"

    const v3, 0x7f0d015c

    const-string v4, "layout/searchscreen_pot_view_0"

    const v5, 0x7f0d01d9

    const-string v6, "layout/store_card_item_layout_0"

    const v7, 0x7f0d01db

    const-string v8, "layout/subheader_card_item_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d0232

    const-string v2, "layout/terms_and_conditions_alert_layout_0"

    const v3, 0x7f0d0233

    const-string v4, "layout/third_party_access_notice_alert_layout_0"

    const v5, 0x7f0d0234

    const-string v6, "layout/tip_card_layout_0"

    const v7, 0x7f0d0235

    const-string v8, "layout/tip_page_layout_0"

    invoke-static/range {v0 .. v8}, Landroid/support/v4/media/e;->v(ILjava/util/HashMap;Ljava/lang/String;ILjava/lang/String;ILjava/lang/String;ILjava/lang/String;)V

    const v0, 0x7f0d023a

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/web_search_result_card_item_layout_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const v0, 0x7f0d0244

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const-string v1, "layout/youtube_card_item_layout_0"

    invoke-virtual {v9, v1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method
