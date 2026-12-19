.class public final Lcom/honeyspace/ui/common/taskScene/BottomType;
.super Lcom/honeyspace/ui/common/taskScene/SceneType;
.source "SourceFile"


# static fields
.field public static final INSTANCE:Lcom/honeyspace/ui/common/taskScene/BottomType;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/taskScene/BottomType;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/taskScene/BottomType;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/taskScene/BottomType;->INSTANCE:Lcom/honeyspace/ui/common/taskScene/BottomType;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Lcom/honeyspace/ui/common/taskScene/SceneType;-><init>()V

    return-void
.end method


# virtual methods
.method public getFullCornerRadii(FF)Ljava/util/List;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(FF)",
            "Ljava/util/List<",
            "[F>;"
        }
    .end annotation

    const/4 p0, 0x3

    new-array v0, p0, [[F

    const/16 v1, 0x8

    new-array v2, v1, [F

    const/4 v3, 0x0

    aput p1, v2, v3

    const/4 v4, 0x1

    aput p1, v2, v4

    const/4 v5, 0x2

    aput p2, v2, v5

    aput p2, v2, p0

    const/4 v6, 0x4

    aput p2, v2, v6

    const/4 v7, 0x5

    aput p2, v2, v7

    const/4 v8, 0x6

    aput p2, v2, v8

    const/4 v9, 0x7

    aput p2, v2, v9

    aput-object v2, v0, v3

    new-array v2, v1, [F

    aput p2, v2, v3

    aput p2, v2, v4

    aput p1, v2, v5

    aput p1, v2, p0

    aput p2, v2, v6

    aput p2, v2, v7

    aput p2, v2, v8

    aput p2, v2, v9

    aput-object v2, v0, v4

    new-array v1, v1, [F

    aput p2, v1, v3

    aput p2, v1, v4

    aput p2, v1, v5

    aput p2, v1, p0

    aput p1, v1, v6

    aput p1, v1, v7

    aput p1, v1, v8

    aput p1, v1, v9

    aput-object v1, v0, v5

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method

.method public getSplitRegion(Ljava/util/List;)Ljava/util/List;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/graphics/RectF;",
            ">;)",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation

    const-string p0, "splitBounds"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 p0, 0x3

    new-array v0, p0, [Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    aput-object v2, v0, v1

    const/4 v1, 0x1

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    aput-object v2, v0, v1

    const/4 v1, 0x2

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/RectF;

    invoke-interface {p1, p0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/graphics/RectF;

    invoke-static {v2, p0}, Lcom/honeyspace/ui/common/taskScene/TaskSceneExtensionKt;->unionRect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Landroid/graphics/RectF;

    move-result-object p0

    aput-object p0, v0, v1

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0
.end method
