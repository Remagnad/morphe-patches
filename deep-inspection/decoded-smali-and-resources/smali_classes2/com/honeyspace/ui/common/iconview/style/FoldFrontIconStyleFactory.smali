.class public final Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory$Companion;

.field private static final DEFAULT_DPI:I = 0x1a4


# instance fields
.field private adjustedDpi:I

.field private defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->Companion:Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "FoldFrontIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDensityDpi()I

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->adjustedDpi:I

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

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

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

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->tag:Ljava/lang/String;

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
    .locals 34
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

    iput v2, v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->adjustedDpi:I

    const/16 v3, 0x168

    const/4 v4, 0x6

    const/4 v5, 0x3

    const/4 v6, 0x4

    const/4 v7, 0x5

    if-eq v2, v3, :cond_1

    const/16 v3, 0x1a4

    if-eq v2, v3, :cond_0

    iput v3, v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->adjustedDpi:I

    invoke-virtual {v0, v1, v3}, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->setDisplayOptionList(Ljava/util/HashMap;I)V

    goto/16 :goto_0

    :cond_0
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v9, 0x3da9fbe7    # 0.083f

    const v10, 0x3d343958    # 0.044f

    const v17, 0x3ac49ba6    # 0.0015f

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/high16 v14, 0x41400000    # 12.0f

    const/16 v15, 0x18

    const/16 v20, 0x0

    const v30, 0x3ac49ba6    # 0.0015f

    const/16 v31, 0x0

    const/16 v32, 0x0

    const/16 v33, 0x0

    move-object v8, v3

    move/from16 v11, v30

    move/from16 v12, v31

    move/from16 v13, v32

    move-object/from16 v16, v33

    invoke-direct/range {v8 .. v16}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v5, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v5, 0x3d916873    # 0.071f

    const v23, 0x3d3020c5    # 0.043f

    const/4 v8, 0x0

    const/16 v9, 0x38

    const v22, 0x3d916873    # 0.071f

    const/4 v10, 0x0

    const/16 v11, 0x38

    move-object/from16 v21, v3

    move/from16 v24, v30

    move/from16 v25, v31

    move/from16 v26, v32

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v29, v33

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v6, v4}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v23, 0x3d1374bc    # 0.036f

    move-object/from16 v21, v3

    move/from16 v22, v5

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v7, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v12, 0x3d75c28f    # 0.06f

    const v23, 0x3d3020c5    # 0.043f

    const v22, 0x3d75c28f    # 0.06f

    move-object/from16 v21, v3

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v7, v4}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v13, 0x3d1374bc    # 0.036f

    move-object v11, v3

    move/from16 v14, v17

    move/from16 v15, v18

    move/from16 v16, v19

    move/from16 v17, v8

    move/from16 v18, v9

    move-object/from16 v19, v20

    invoke-direct/range {v11 .. v19}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_1
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v9, 0x3da9fbe7    # 0.083f

    const v10, 0x3d3020c5    # 0.043f

    const v17, 0x3ac49ba6    # 0.0015f

    const/16 v18, 0x0

    const v19, 0x4144cccd    # 12.3f

    const/high16 v14, 0x41400000    # 12.0f

    const/16 v15, 0x8

    const/16 v20, 0x0

    const v30, 0x3ac49ba6    # 0.0015f

    const/16 v31, 0x0

    const v32, 0x4144cccd    # 12.3f

    const/16 v33, 0x0

    move-object v8, v3

    move/from16 v11, v30

    move/from16 v12, v31

    move/from16 v13, v32

    move-object/from16 v16, v33

    invoke-direct/range {v8 .. v16}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v5, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v5, v6}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v5, 0x3d916873    # 0.071f

    const v23, 0x3d2c0831    # 0.042f

    const/4 v8, 0x0

    const/16 v9, 0x28

    const v22, 0x3d916873    # 0.071f

    const/4 v10, 0x0

    const/16 v11, 0x28

    move-object/from16 v21, v3

    move/from16 v24, v30

    move/from16 v25, v31

    move/from16 v26, v32

    move/from16 v27, v10

    move/from16 v28, v11

    move-object/from16 v29, v33

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v6, v4}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v23, 0x3d0f5c29    # 0.035f

    move-object/from16 v21, v3

    move/from16 v22, v5

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v7, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v12, 0x3d75c28f    # 0.06f

    const v23, 0x3d2c0831    # 0.042f

    const v22, 0x3d75c28f    # 0.06f

    move-object/from16 v21, v3

    invoke-direct/range {v21 .. v29}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-static {v1, v2, v3, v7, v4}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v13, 0x3d0f5c29    # 0.035f

    move-object v11, v3

    move/from16 v14, v17

    move/from16 v15, v18

    move/from16 v16, v19

    move/from16 v17, v8

    move/from16 v18, v9

    move-object/from16 v19, v20

    invoke-direct/range {v11 .. v19}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFFILkotlin/jvm/internal/f;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iput-object v1, v0, Lcom/honeyspace/ui/common/iconview/style/FoldFrontIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-void
.end method
