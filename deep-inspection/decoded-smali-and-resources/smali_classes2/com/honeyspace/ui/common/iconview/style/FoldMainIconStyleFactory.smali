.class public Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;
.super Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory$Companion;

.field private static final DEFAULT_DPI:I = 0x1a4


# instance fields
.field private adjustedDpi:I

.field private defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

.field private final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->Companion:Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory$Companion;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    const-string v0, "context"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0, p1}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;-><init>(Landroid/content/Context;)V

    const-string p1, "FoldMainIconStyleFactory"

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->tag:Ljava/lang/String;

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getDensityDpi()I

    move-result p1

    iget v0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->adjustedDpi:I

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

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    if-eqz p0, :cond_0

    return-object p0

    :cond_0
    const-string p0, "defaultOption"

    invoke-static {p0}, Lgi/k;->Z(Ljava/lang/String;)V

    const/4 p0, 0x0

    throw p0
.end method

.method public getExcludeNavigationArea()Z
    .locals 0

    invoke-virtual {p0}, Lcom/honeyspace/ui/common/iconview/style/AbsIconStyleFactory;->getWindowBounds()Lcom/honeyspace/common/ui/window/WindowBounds;

    move-result-object p0

    invoke-virtual {p0}, Lcom/honeyspace/common/ui/window/WindowBounds;->isLandscape()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->tag:Ljava/lang/String;

    return-object p0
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

    iput v2, v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->adjustedDpi:I

    const/16 v3, 0x118

    const/16 v4, 0xa

    const/16 v5, 0x8

    const/4 v6, 0x4

    const/4 v7, 0x6

    const/4 v8, 0x5

    if-eq v2, v3, :cond_2

    const/16 v3, 0x140

    if-eq v2, v3, :cond_1

    const/16 v3, 0x168

    if-eq v2, v3, :cond_0

    const/16 v3, 0x1a4

    if-eq v2, v3, :cond_2

    const/16 v9, 0x1e0

    if-eq v2, v9, :cond_1

    const/16 v9, 0x21c

    if-eq v2, v9, :cond_0

    const/16 v9, 0x230

    if-eq v2, v9, :cond_2

    const/16 v9, 0x280

    if-eq v2, v9, :cond_1

    const/16 v9, 0x2d0

    if-eq v2, v9, :cond_0

    iput v3, v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->adjustedDpi:I

    invoke-virtual {v0, v1, v3}, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->setDisplayOptionList(Ljava/util/HashMap;I)V

    goto/16 :goto_0

    :cond_0
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v6}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v10, 0x3dbe76c9    # 0.093f

    const v11, 0x3d8f5c29    # 0.07f

    const v16, 0x3b30f27c    # 0.0027f

    const v13, 0x3b656042    # 0.0035f

    const/high16 v14, 0x41880000    # 17.0f

    const/high16 v15, 0x41400000    # 12.0f

    const v20, 0x3b30f27c    # 0.0027f

    move-object v9, v3

    move/from16 v12, v20

    invoke-direct/range {v9 .. v15}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v6, v8}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v18, 0x3da1cac1    # 0.079f

    const v19, 0x3d889a02    # 0.0667f

    const v9, 0x3b30f27c    # 0.0027f

    const/high16 v26, 0x41680000    # 14.5f

    const v10, 0x4159999a    # 13.6f

    const v21, 0x3b30f27c    # 0.0027f

    const/high16 v22, 0x41680000    # 14.5f

    const v23, 0x4159999a    # 13.6f

    move-object/from16 v17, v3

    invoke-direct/range {v17 .. v23}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v6, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v22, 0x3d978d50    # 0.074f

    const v14, 0x3d6147ae    # 0.055f

    const v29, 0x3d6147ae    # 0.055f

    const v30, 0x3b30f27c    # 0.0027f

    const v31, 0x3b30f27c    # 0.0027f

    const v33, 0x4159999a    # 13.6f

    move-object/from16 v21, v3

    move/from16 v23, v29

    move/from16 v24, v30

    move/from16 v25, v31

    move/from16 v27, v33

    invoke-direct/range {v21 .. v27}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v8, v8}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v8, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v28, 0x3d872b02    # 0.066f

    const/high16 v17, 0x41500000    # 13.0f

    const/high16 v32, 0x41500000    # 13.0f

    move-object/from16 v27, v3

    invoke-direct/range {v27 .. v33}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v5, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v13, 0x3d71a9fc    # 0.059f

    move-object v12, v3

    move/from16 v15, v16

    move/from16 v16, v9

    move/from16 v18, v10

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v4, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_1
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v10, 0x3da1cac1    # 0.079f

    const v11, 0x3d889a02    # 0.0667f

    const v16, 0x3b30f27c    # 0.0027f

    const v17, 0x3b30f27c    # 0.0027f

    const/high16 v23, 0x41400000    # 12.0f

    const v25, 0x41466666    # 12.4f

    const v12, 0x3b30f27c    # 0.0027f

    const v13, 0x3b30f27c    # 0.0027f

    const/high16 v14, 0x41400000    # 12.0f

    const v15, 0x41466666    # 12.4f

    move-object v9, v3

    invoke-direct/range {v9 .. v15}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v6, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v19, 0x3d978d50    # 0.074f

    const v14, 0x3d6147ae    # 0.055f

    const v28, 0x3d6147ae    # 0.055f

    const v29, 0x3b30f27c    # 0.0027f

    const v30, 0x3b30f27c    # 0.0027f

    const v32, 0x41466666    # 12.4f

    move-object/from16 v18, v3

    move/from16 v20, v28

    move/from16 v21, v29

    move/from16 v22, v30

    move/from16 v24, v32

    invoke-direct/range {v18 .. v24}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v8, v8}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v8, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v27, 0x3d872b02    # 0.066f

    const/high16 v6, 0x41380000    # 11.5f

    const/high16 v31, 0x41380000    # 11.5f

    move-object/from16 v26, v3

    invoke-direct/range {v26 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v5, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v13, 0x3d71a9fc    # 0.059f

    move-object v12, v3

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v6

    move/from16 v18, v25

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v4, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_0

    :cond_2
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v10, 0x3da1cac1    # 0.079f

    const v11, 0x3d810625    # 0.063f

    const v16, 0x3b30f27c    # 0.0027f

    const v17, 0x3b30f27c    # 0.0027f

    const v23, 0x4159999a    # 13.6f

    const v25, 0x41333333    # 11.2f

    const v12, 0x3b30f27c    # 0.0027f

    const v13, 0x3b30f27c    # 0.0027f

    const v14, 0x4159999a    # 13.6f

    const v15, 0x41333333    # 11.2f

    move-object v9, v3

    invoke-direct/range {v9 .. v15}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v6, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v19, 0x3d978d50    # 0.074f

    const v14, 0x3d54fdf4    # 0.052f

    const v28, 0x3d54fdf4    # 0.052f

    const v29, 0x3b30f27c    # 0.0027f

    const v30, 0x3b30f27c    # 0.0027f

    const v32, 0x41333333    # 11.2f

    move-object/from16 v18, v3

    move/from16 v20, v28

    move/from16 v21, v29

    move/from16 v22, v30

    move/from16 v24, v32

    invoke-direct/range {v18 .. v24}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v8, v8}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v8, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v7}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v6, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v27, 0x3d872b02    # 0.066f

    const/high16 v6, 0x41400000    # 12.0f

    const/high16 v31, 0x41400000    # 12.0f

    move-object/from16 v26, v3

    invoke-direct/range {v26 .. v32}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v5, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v5, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    new-instance v3, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    const v13, 0x3d71a9fc    # 0.059f

    move-object v12, v3

    move/from16 v15, v16

    move/from16 v16, v17

    move/from16 v17, v6

    move/from16 v18, v25

    invoke-direct/range {v12 .. v18}, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;-><init>(FFFFFF)V

    invoke-static {v1, v2, v3, v4, v7}, Landroid/support/v4/media/e;->j(Ljava/util/HashMap;Landroid/graphics/Point;Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;II)Landroid/graphics/Point;

    move-result-object v2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v4, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3}, Lgi/k;->j(Ljava/lang/Object;)V

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_0
    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    invoke-static {v1}, Lgi/k;->j(Ljava/lang/Object;)V

    check-cast v1, Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    iput-object v1, v0, Lcom/honeyspace/ui/common/iconview/style/FoldMainIconStyleFactory;->defaultOption:Lcom/honeyspace/ui/common/iconview/style/IconDisplayOption;

    return-void
.end method
