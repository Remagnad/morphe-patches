.class public final Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory$Companion;

.field private static final DEFAULT_DPI:I = 0x1e0


# instance fields
.field private adjustedDpi:I

.field private defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->Companion:Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "FlipIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDensityDpi()I

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->adjustedDpi:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "init densityDpi="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", adjustedDpi="

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->info(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public getDefaultDisplayOption()Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultOption"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public getTextOrientation(Landroid/content/Context;)I
    .locals 0

    const-string p0, "context"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    const/4 p1, 0x2

    if-ne p0, p1, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method public setDisplayOptionList(Ljava/util/HashMap;I)V
    .locals 36
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/HashMap<",
            "Landroid/graphics/Point;",
            "Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;",
            ">;I)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v2, p2

    const-string v3, "map"

    invoke-static {v1, v3}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput v2, v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->adjustedDpi:I

    const/4 v3, 0x5

    const/4 v4, 0x4

    sparse-switch v2, :sswitch_data_0

    const/16 v2, 0x1e0

    iput v2, v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->adjustedDpi:I

    invoke-virtual {v0, v1, v2}, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->setDisplayOptionList(Ljava/util/HashMap;I)V

    goto/16 :goto_0

    :sswitch_0
    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x3

    invoke-direct {v2, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v15, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v7, 0x3dc08312    # 0.094f

    const v8, 0x3d6147ae    # 0.055f

    const v9, 0x3b449ba6    # 0.003f

    const/4 v10, 0x0

    const/high16 v11, 0x41400000    # 12.0f

    const/high16 v12, 0x41480000    # 12.5f

    const/16 v13, 0x8

    const/4 v14, 0x0

    move-object v6, v15

    invoke-direct/range {v6 .. v14}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v15, v5, v4}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-static {v6}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v3}, Landroid/graphics/Point;-><init>(II)V

    new-instance v6, Landroid/graphics/Point;

    invoke-direct {v6, v5, v5}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v14, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d9db22d    # 0.077f

    const v7, 0x3d6147ae    # 0.055f

    const v18, 0x3ac49ba6    # 0.0015f

    const/16 v19, 0x0

    const v20, 0x41333333    # 11.2f

    const/16 v21, 0x0

    const/16 v22, 0x28

    const/16 v23, 0x0

    const v15, 0x3ac49ba6    # 0.0015f

    const/16 v16, 0x0

    const v17, 0x41333333    # 11.2f

    const/16 v33, 0x0

    const/16 v34, 0x28

    const/16 v35, 0x0

    move-object v5, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v17

    move/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v13, v35

    invoke-direct/range {v5 .. v13}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v14, v4, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x6

    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v25, 0x3d9a9fbe    # 0.0755f

    const v26, 0x3d3851ec    # 0.045f

    move-object/from16 v24, v5

    move/from16 v27, v15

    move/from16 v28, v16

    move/from16 v29, v17

    move/from16 v30, v33

    move/from16 v31, v34

    move-object/from16 v32, v35

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v5, v3, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d8d4fdf    # 0.069f

    const v26, 0x3d6147ae    # 0.055f

    const v25, 0x3d8d4fdf    # 0.069f

    move-object/from16 v24, v5

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    const/4 v7, 0x6

    invoke-static {v1, v2, v5, v3, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v17, 0x3d3851ec    # 0.045f

    move-object v15, v3

    move/from16 v16, v6

    invoke-direct/range {v15 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :sswitch_1
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v14, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d9db22d    # 0.077f

    const v7, 0x3d54fdf4    # 0.052f

    const v18, 0x3ac49ba6    # 0.0015f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x38

    const/16 v23, 0x0

    const v15, 0x3ac49ba6    # 0.0015f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x38

    const/16 v35, 0x0

    move-object v5, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v17

    move/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v13, v35

    invoke-direct/range {v5 .. v13}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v14, v4, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x6

    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v25, 0x3d9a9fbe    # 0.0755f

    const v26, 0x3d2c0831    # 0.042f

    move-object/from16 v24, v5

    move/from16 v27, v15

    move/from16 v28, v16

    move/from16 v29, v17

    move/from16 v30, v33

    move/from16 v31, v34

    move-object/from16 v32, v35

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v5, v3, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d8d4fdf    # 0.069f

    const v26, 0x3d54fdf4    # 0.052f

    const v25, 0x3d8d4fdf    # 0.069f

    move-object/from16 v24, v5

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    const/4 v7, 0x6

    invoke-static {v1, v2, v5, v3, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v17, 0x3d2c0831    # 0.042f

    move-object v15, v3

    move/from16 v16, v6

    invoke-direct/range {v15 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :sswitch_2
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v14, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d97f62b    # 0.0742f

    const v7, 0x3d54fdf4    # 0.052f

    const v18, 0x3ac49ba6    # 0.0015f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x38

    const/16 v23, 0x0

    const v15, 0x3ac49ba6    # 0.0015f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v33, 0x0

    const/16 v34, 0x38

    const/16 v35, 0x0

    move-object v5, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v17

    move/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v13, v35

    invoke-direct/range {v5 .. v13}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v14, v4, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x6

    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v25, 0x3d954c98    # 0.0729f

    const v26, 0x3d2c0831    # 0.042f

    move-object/from16 v24, v5

    move/from16 v27, v15

    move/from16 v28, v16

    move/from16 v29, v17

    move/from16 v30, v33

    move/from16 v31, v34

    move-object/from16 v32, v35

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v5, v3, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d883127    # 0.0665f

    const v26, 0x3d54fdf4    # 0.052f

    const v25, 0x3d883127    # 0.0665f

    move-object/from16 v24, v5

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    const/4 v7, 0x6

    invoke-static {v1, v2, v5, v3, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v17, 0x3d2c0831    # 0.042f

    move-object v15, v3

    move/from16 v16, v6

    invoke-direct/range {v15 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :sswitch_3
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v14, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d96872b    # 0.0735f

    const v7, 0x3d4ccccd    # 0.05f

    const v18, 0x3ac49ba6    # 0.0015f

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/high16 v21, 0x41480000    # 12.5f

    const/16 v22, 0x18

    const/16 v23, 0x0

    const v15, 0x3ac49ba6    # 0.0015f

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/high16 v33, 0x41480000    # 12.5f

    const/16 v34, 0x18

    const/16 v35, 0x0

    move-object v5, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v17

    move/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v13, v35

    invoke-direct/range {v5 .. v13}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v14, v4, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x6

    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v25, 0x3d93dd98    # 0.0722f

    const v26, 0x3d23d70a    # 0.04f

    move-object/from16 v24, v5

    move/from16 v27, v15

    move/from16 v28, v16

    move/from16 v29, v17

    move/from16 v30, v33

    move/from16 v31, v34

    move-object/from16 v32, v35

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v5, v3, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d86c227    # 0.0658f

    const v26, 0x3d4ccccd    # 0.05f

    const v25, 0x3d86c227    # 0.0658f

    move-object/from16 v24, v5

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    const/4 v7, 0x6

    invoke-static {v1, v2, v5, v3, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v17, 0x3d23d70a    # 0.04f

    move-object v15, v3

    move/from16 v16, v6

    invoke-direct/range {v15 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :sswitch_4
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    new-instance v14, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d958106    # 0.073f

    const v7, 0x3d4ccccd    # 0.05f

    const v18, 0x3ac49ba6    # 0.0015f

    const/16 v19, 0x0

    const v20, 0x4144cccd    # 12.3f

    const/high16 v21, 0x41480000    # 12.5f

    const/16 v22, 0x8

    const/16 v23, 0x0

    const v15, 0x3ac49ba6    # 0.0015f

    const/16 v16, 0x0

    const v17, 0x4144cccd    # 12.3f

    const/high16 v33, 0x41480000    # 12.5f

    const/16 v34, 0x8

    const/16 v35, 0x0

    move-object v5, v14

    move v8, v15

    move/from16 v9, v16

    move/from16 v10, v17

    move/from16 v11, v33

    move/from16 v12, v34

    move-object/from16 v13, v35

    invoke-direct/range {v5 .. v13}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v14, v4, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v4, v4}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v5}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v5}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    const/4 v5, 0x6

    invoke-direct {v2, v4, v5}, Landroid/graphics/Point;-><init>(II)V

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v25, 0x3d92d773    # 0.0717f

    const v26, 0x3d23d70a    # 0.04f

    move-object/from16 v24, v5

    move/from16 v27, v15

    move/from16 v28, v16

    move/from16 v29, v17

    move/from16 v30, v33

    move/from16 v31, v34

    move-object/from16 v32, v35

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v5, v3, v3}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v5, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v6, 0x3d85bc02    # 0.0653f

    const v26, 0x3d4ccccd    # 0.05f

    const v25, 0x3d85bc02    # 0.0653f

    move-object/from16 v24, v5

    invoke-direct/range {v24 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    const/4 v7, 0x6

    invoke-static {v1, v2, v5, v3, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v17, 0x3d23d70a    # 0.04f

    move-object v15, v3

    move/from16 v16, v6

    invoke-direct/range {v15 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    new-instance v2, Landroid/graphics/Point;

    const/4 v3, 0x6

    invoke-direct {v2, v4, v3}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iput-object v1, v0, Lcom/honeyspace/ui/common/iconview/style/FlipIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-void

    :sswitch_data_0
    .sparse-switch
        0x118 -> :sswitch_4
        0x12c -> :sswitch_3
        0x140 -> :sswitch_2
        0x154 -> :sswitch_1
        0x168 -> :sswitch_0
        0x1a4 -> :sswitch_4
        0x1c2 -> :sswitch_3
        0x1e0 -> :sswitch_2
        0x1fe -> :sswitch_1
        0x21c -> :sswitch_0
        0x230 -> :sswitch_4
        0x258 -> :sswitch_3
        0x280 -> :sswitch_2
        0x2a8 -> :sswitch_1
        0x2d0 -> :sswitch_0
    .end sparse-switch
.end method
