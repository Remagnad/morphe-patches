.class public final Lcom/honeyspace/ui/common/util/FocusLogic;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Lcom/honeyspace/common/log/LogTag;


# static fields
.field private static final ALL_APPS_COLUMN:I = -0xb

.field public static final CURRENT_PAGE_FIRST_ITEM:I = -0x6

.field public static final CURRENT_PAGE_LAST_ITEM:I = -0x7

.field private static final DEBUG:Z = false

.field private static final EMPTY:I = -0x1

.field public static final INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

.field public static final NEXT_PAGE_FIRST_ITEM:I = -0x8

.field public static final NEXT_PAGE_LEFT_COLUMN:I = -0x9

.field public static final NEXT_PAGE_RIGHT_COLUMN:I = -0xa

.field public static final NOOP:I = -0x1

.field public static final PIVOT:I = 0x64

.field public static final PREVIOUS_PAGE_FIRST_ITEM:I = -0x3

.field public static final PREVIOUS_PAGE_LAST_ITEM:I = -0x4

.field public static final PREVIOUS_PAGE_LEFT_COLUMN:I = -0x5

.field public static final PREVIOUS_PAGE_RIGHT_COLUMN:I = -0x2

.field private static final tag:Ljava/lang/String;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    new-instance v0, Lcom/honeyspace/ui/common/util/FocusLogic;

    invoke-direct {v0}, Lcom/honeyspace/ui/common/util/FocusLogic;-><init>()V

    sput-object v0, Lcom/honeyspace/ui/common/util/FocusLogic;->INSTANCE:Lcom/honeyspace/ui/common/util/FocusLogic;

    const-string v0, "FocusLogic"

    sput-object v0, Lcom/honeyspace/ui/common/util/FocusLogic;->tag:Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static synthetic a([[IIII)Z
    .locals 0

    invoke-static {p0, p1, p2, p3}, Lcom/honeyspace/ui/common/util/FocusLogic;->findIconIndex$lambda$3([[IIII)Z

    move-result p0

    return p0
.end method

.method private final createFullMatrix(II)[[I
    .locals 3

    new-array p0, p1, [[I

    const/4 v0, 0x0

    move v1, v0

    :goto_0
    if-ge v1, p1, :cond_0

    new-array v2, p2, [I

    aput-object v2, p0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    :goto_1
    if-ge v0, p1, :cond_1

    aget-object p2, p0, v0

    const/4 v1, -0x1

    invoke-static {p2, v1}, Ljava/util/Arrays;->fill([II)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1
    return-object p0
.end method

.method private final findIconIndex(III[[I)[I
    .locals 2

    const/4 p0, 0x2

    new-array p0, p0, [I

    fill-array-data p0, :array_0

    mul-int/2addr p2, p3

    const/4 v0, 0x0

    invoke-static {v0, p2}, Ljava/util/stream/IntStream;->range(II)Ljava/util/stream/IntStream;

    move-result-object p2

    new-instance v1, Lcom/honeyspace/ui/common/util/d;

    invoke-direct {v1, p4, p3, p1}, Lcom/honeyspace/ui/common/util/d;-><init>([[III)V

    invoke-interface {p2, v1}, Ljava/util/stream/IntStream;->filter(Ljava/util/function/IntPredicate;)Ljava/util/stream/IntStream;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/stream/IntStream;->findFirst()Ljava/util/OptionalInt;

    move-result-object p1

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Ljava/util/OptionalInt;->orElse(I)I

    move-result p1

    if-le p1, p2, :cond_0

    div-int p2, p1, p3

    aput p2, p0, v0

    const/4 p2, 0x1

    rem-int/2addr p1, p3

    aput p1, p0, p2

    :cond_0
    return-object p0

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
    .end array-data
.end method

.method private static final findIconIndex$lambda$3([[IIII)Z
    .locals 1

    const-string v0, "$matrix"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    div-int v0, p3, p1

    aget-object p0, p0, v0

    rem-int/2addr p3, p1

    aget p0, p0, p3

    if-ne p0, p2, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private final findIconIndexHorizontal(II[[IIII)I
    .locals 19

    move/from16 v6, p1

    move/from16 v7, p4

    const/4 v8, -0x1

    const/4 v10, 0x1

    move/from16 v11, p2

    move v13, v8

    move v12, v10

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v12, v11, :cond_8

    mul-int v0, v12, v7

    add-int v16, p6, v0

    sub-int v17, p6, v0

    add-int v18, p5, v0

    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v16

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    const/16 v5, -0xb

    if-ne v0, v5, :cond_0

    move v14, v10

    :cond_0
    move-object/from16 v0, p0

    move/from16 v1, v18

    move/from16 v2, v17

    move/from16 v3, p1

    move/from16 v4, p2

    move v9, v5

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    if-ne v0, v9, :cond_1

    move v15, v10

    :cond_1
    move/from16 v9, v18

    :goto_1
    if-ltz v9, :cond_2

    if-ge v9, v6, :cond_2

    move v0, v10

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_7

    if-eqz v14, :cond_3

    add-int/lit8 v0, v6, -0x1

    if-ge v9, v0, :cond_3

    move v0, v7

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    add-int v2, v16, v0

    move-object/from16 v0, p0

    move v1, v9

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    if-eq v0, v8, :cond_4

    return v0

    :cond_4
    if-eqz v15, :cond_5

    add-int/lit8 v0, v6, -0x1

    if-ge v9, v0, :cond_5

    neg-int v0, v7

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_4
    add-int v2, v17, v0

    move-object/from16 v0, p0

    move v1, v9

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v13

    if-eq v13, v8, :cond_6

    return v13

    :cond_6
    add-int/2addr v9, v7

    goto :goto_1

    :cond_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_8
    return v13
.end method

.method private final findIconIndexVertical(II[[IIII)I
    .locals 19

    move/from16 v6, p2

    move/from16 v7, p4

    const/4 v8, -0x1

    const/4 v10, 0x1

    move/from16 v11, p1

    move v13, v8

    move v12, v10

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_0
    if-ge v12, v11, :cond_8

    mul-int v0, v12, v7

    add-int v16, p5, v0

    sub-int v17, p5, v0

    add-int v18, p6, v0

    move-object/from16 v0, p0

    move/from16 v1, v16

    move/from16 v2, v18

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    const/16 v5, -0xb

    if-ne v0, v5, :cond_0

    move v14, v10

    :cond_0
    move-object/from16 v0, p0

    move/from16 v1, v17

    move/from16 v2, v18

    move/from16 v3, p1

    move/from16 v4, p2

    move v9, v5

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    if-ne v0, v9, :cond_1

    move v15, v10

    :cond_1
    move/from16 v9, v18

    :goto_1
    if-ltz v9, :cond_2

    if-ge v9, v6, :cond_2

    move v0, v10

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    :goto_2
    if-eqz v0, :cond_7

    if-eqz v14, :cond_3

    add-int/lit8 v0, v6, -0x1

    if-ge v9, v0, :cond_3

    move v0, v7

    goto :goto_3

    :cond_3
    const/4 v0, 0x0

    :goto_3
    add-int v1, v16, v0

    move-object/from16 v0, p0

    move v2, v9

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    if-eq v0, v8, :cond_4

    return v0

    :cond_4
    if-eqz v15, :cond_5

    add-int/lit8 v0, v6, -0x1

    if-ge v9, v0, :cond_5

    neg-int v0, v7

    goto :goto_4

    :cond_5
    const/4 v0, 0x0

    :goto_4
    add-int v1, v17, v0

    move-object/from16 v0, p0

    move v2, v9

    move/from16 v3, p1

    move/from16 v4, p2

    move-object/from16 v5, p3

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v13

    if-eq v13, v8, :cond_6

    return v13

    :cond_6
    add-int/2addr v9, v7

    goto :goto_1

    :cond_7
    add-int/lit8 v12, v12, 0x1

    goto :goto_0

    :cond_8
    return v13
.end method

.method private final getDpadLeftIndex(IIZI)I
    .locals 0

    const/4 p0, -0x1

    if-nez p3, :cond_0

    if-ne p4, p0, :cond_0

    if-lez p1, :cond_0

    const/4 p4, -0x2

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    if-ne p4, p0, :cond_1

    add-int/lit8 p2, p2, -0x1

    if-ge p1, p2, :cond_1

    const/16 p4, -0xa

    :cond_1
    :goto_0
    return p4
.end method

.method private final getDpadRightIndex(IIZI)I
    .locals 0

    const/4 p0, -0x1

    if-nez p3, :cond_0

    if-ne p4, p0, :cond_0

    add-int/lit8 p2, p2, -0x1

    if-ge p1, p2, :cond_0

    const/16 p4, -0x9

    goto :goto_0

    :cond_0
    if-eqz p3, :cond_1

    if-ne p4, p0, :cond_1

    if-lez p1, :cond_1

    const/4 p4, -0x5

    :cond_1
    :goto_0
    return p4
.end method

.method private final getStringIndex(I)Ljava/lang/String;
    .locals 0

    packed-switch p1, :pswitch_data_0

    :pswitch_0
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    :pswitch_1
    const-string p0, "NOOP"

    goto :goto_0

    :pswitch_2
    const-string p0, "PREVIOUS_PAGE_RIGHT_COLUMN"

    goto :goto_0

    :pswitch_3
    const-string p0, "PREVIOUS_PAGE_FIRST"

    goto :goto_0

    :pswitch_4
    const-string p0, "PREVIOUS_PAGE_LAST"

    goto :goto_0

    :pswitch_5
    const-string p0, "CURRENT_PAGE_FIRST"

    goto :goto_0

    :pswitch_6
    const-string p0, "CURRENT_PAGE_LAST"

    goto :goto_0

    :pswitch_7
    const-string p0, "NEXT_PAGE_FIRST"

    goto :goto_0

    :pswitch_8
    const-string p0, "NEXT_PAGE_LEFT_COLUMN"

    goto :goto_0

    :pswitch_9
    const-string p0, "ALL_APPS_COLUMN"

    :goto_0
    return-object p0

    nop

    :pswitch_data_0
    .packed-switch -0xb
        :pswitch_9
        :pswitch_0
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
    .end packed-switch
.end method

.method private final handleDpadHorizontal(III[[IIZ)I
    .locals 14

    const/4 v7, -0x1

    if-nez p4, :cond_0

    const-string v0, "Dpad navigation requires a matrix"

    move-object v6, p0

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v7

    :cond_0
    move-object v6, p0

    invoke-direct/range {p0 .. p4}, Lcom/honeyspace/ui/common/util/FocusLogic;->findIconIndex(III[[I)[I

    move-result-object v0

    const/4 v8, 0x0

    aget v9, v0, v8

    const/4 v10, 0x1

    aget v11, v0, v10

    add-int v0, v9, p5

    move v12, v0

    :goto_0
    move/from16 v13, p2

    if-ltz v12, :cond_1

    if-ge v12, v13, :cond_1

    move v0, v10

    goto :goto_1

    :cond_1
    move v0, v8

    :goto_1
    if-eqz v0, :cond_3

    move-object v0, p0

    move v1, v12

    move v2, v11

    move/from16 v3, p2

    move/from16 v4, p3

    move-object/from16 v5, p4

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v0

    if-eq v0, v7, :cond_2

    const/16 v1, -0xb

    if-eq v0, v1, :cond_2

    return v0

    :cond_2
    add-int v12, v12, p5

    goto :goto_0

    :cond_3
    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move v5, v9

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/FocusLogic;->findIconIndexHorizontal(II[[IIII)I

    move-result v0

    if-eq v0, v7, :cond_4

    return v0

    :cond_4
    const/16 v1, 0x64

    move v2, p1

    if-ne v2, v1, :cond_8

    const/4 v0, -0x4

    const/4 v1, -0x8

    if-eqz p6, :cond_6

    if-gez p5, :cond_5

    move v0, v1

    :cond_5
    return v0

    :cond_6
    if-gez p5, :cond_7

    goto :goto_2

    :cond_7
    move v0, v1

    :cond_8
    :goto_2
    return v0
.end method

.method private final handleDpadVertical(III[[II)I
    .locals 14

    const/4 v0, -0x1

    if-nez p4, :cond_0

    const-string v1, "Dpad navigation requires a matrix"

    move-object v7, p0

    invoke-static {p0, v1}, Lcom/honeyspace/common/log/LogTagBuildersKt;->errorInfo(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    return v0

    :cond_0
    move-object v7, p0

    invoke-direct/range {p0 .. p4}, Lcom/honeyspace/ui/common/util/FocusLogic;->findIconIndex(III[[I)[I

    move-result-object v1

    const/4 v8, 0x0

    aget v9, v1, v8

    const/4 v10, 0x1

    aget v11, v1, v10

    add-int v1, v11, p5

    move v12, v1

    :goto_0
    move/from16 v13, p3

    if-ltz v12, :cond_1

    if-ge v12, v13, :cond_1

    move v1, v10

    goto :goto_1

    :cond_1
    move v1, v8

    :goto_1
    if-eqz v1, :cond_3

    move-object v1, p0

    move v2, v9

    move v3, v12

    move/from16 v4, p2

    move/from16 v5, p3

    move-object/from16 v6, p4

    invoke-direct/range {v1 .. v6}, Lcom/honeyspace/ui/common/util/FocusLogic;->inspectMatrix(IIII[[I)I

    move-result v1

    if-eq v1, v0, :cond_2

    const/16 v2, -0xb

    if-eq v1, v2, :cond_2

    return v1

    :cond_2
    add-int v12, v12, p5

    goto :goto_0

    :cond_3
    move-object v0, p0

    move/from16 v1, p2

    move/from16 v2, p3

    move-object/from16 v3, p4

    move/from16 v4, p5

    move v5, v9

    move v6, v11

    invoke-direct/range {v0 .. v6}, Lcom/honeyspace/ui/common/util/FocusLogic;->findIconIndexVertical(II[[IIII)I

    move-result v0

    return v0
.end method

.method private final handleMoveEnd()I
    .locals 0

    const/4 p0, -0x7

    return p0
.end method

.method private final handleMoveHome()I
    .locals 0

    const/4 p0, -0x6

    return p0
.end method

.method private final handlePageDown(II)I
    .locals 0

    add-int/lit8 p2, p2, -0x1

    if-ge p1, p2, :cond_0

    const/4 p0, -0x8

    goto :goto_0

    :cond_0
    const/4 p0, -0x7

    :goto_0
    return p0
.end method

.method private final handlePageUp(I)I
    .locals 0

    if-lez p1, :cond_0

    const/4 p0, -0x3

    goto :goto_0

    :cond_0
    const/4 p0, -0x6

    :goto_0
    return p0
.end method

.method private final inspectMatrix(IIII[[I)I
    .locals 0

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/ui/common/util/FocusLogic;->isValid(IIII)Z

    move-result p0

    const/4 p3, -0x1

    if-eqz p0, :cond_0

    aget-object p0, p5, p1

    aget p0, p0, p2

    if-eq p0, p3, :cond_0

    return p0

    :cond_0
    return p3
.end method

.method private final isValid(IIII)Z
    .locals 1

    const/4 p0, 0x1

    const/4 v0, 0x0

    if-ltz p1, :cond_0

    if-ge p1, p3, :cond_0

    move p1, p0

    goto :goto_0

    :cond_0
    move p1, v0

    :goto_0
    if-eqz p1, :cond_1

    if-ltz p2, :cond_1

    if-ge p2, p4, :cond_1

    goto :goto_1

    :cond_1
    move p0, v0

    :goto_1
    return p0
.end method

.method private final printMatrix([[I)V
    .locals 9

    const-string v0, "\tprintMap:"

    invoke-static {p0, v0}, Lcom/honeyspace/common/log/LogTagBuildersKt;->verbose(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    array-length v0, p1

    const/4 v1, 0x0

    aget-object v2, p1, v1

    array-length v2, v2

    move v3, v1

    :goto_0
    if-ge v3, v2, :cond_1

    const-string v4, "\t\t"

    move v5, v1

    :goto_1
    if-ge v5, v0, :cond_0

    const/4 v6, 0x1

    new-array v7, v6, [Ljava/lang/Object;

    aget-object v8, p1, v5

    aget v8, v8, v3

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    aput-object v8, v7, v1

    invoke-static {v7, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v6

    const-string v7, "%3d"

    invoke-static {v7, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "format(format, *args)"

    invoke-static {v6, v7}, Lgi/k;->l(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-static {v4, v6}, Lcom/honeyspace/ui/common/parser/a;->j(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    :cond_0
    invoke-static {p0, v4}, Lcom/honeyspace/common/log/LogTagBuildersKt;->verbose(Lcom/honeyspace/common/log/LogTag;Ljava/lang/String;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method


# virtual methods
.method public final createSparseMatrix(Lcom/honeyspace/ui/common/CellLayout;)[[I
    .locals 7

    const-string v0, "layout"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/util/FocusLogic;->createFullMatrix(II)[[I

    move-result-object p0

    invoke-static {p1}, Lk9/a;->B(Landroid/view/ViewGroup;)Ly0/b1;

    move-result-object p1

    invoke-virtual {p1}, Ly0/b1;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v2, 0x1

    if-ltz v2, :cond_2

    check-cast v3, Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->isFocusable()Z

    move-result v5

    if-nez v5, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v5

    const-string v6, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v5, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v5, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v5}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v5

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {v3, v6}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    if-ge v5, v0, :cond_1

    if-ge v3, v1, :cond_1

    aget-object v5, p0, v5

    aput v2, v5, v3

    :cond_1
    :goto_1
    move v2, v4

    goto :goto_0

    :cond_2
    invoke-static {}, Luh/a;->k0()V

    const/4 p0, 0x0

    throw p0

    :cond_3
    return-object p0
.end method

.method public final createSparseMatrixWithHotseat(Lcom/honeyspace/ui/common/CellLayout;Lcom/honeyspace/ui/common/CellLayout;)[[I
    .locals 6

    const-string v0, "iconLayout"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "hotseatLayout"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v1

    invoke-virtual {p2}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v2

    add-int/2addr v2, v1

    invoke-direct {p0, v0, v2}, Lcom/honeyspace/ui/common/util/FocusLogic;->createFullMatrix(II)[[I

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    const-string v2, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    if-ge v1, v0, :cond_1

    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->isFocusable()Z

    move-result v4

    if-nez v4, :cond_0

    goto :goto_1

    :cond_0
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    invoke-static {v4, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v2

    aget-object v3, p0, v4

    aput v1, v3, v2

    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, -0x1

    add-int/2addr v0, v1

    :goto_2
    if-ge v1, v0, :cond_2

    invoke-virtual {p2, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {v3, v2}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v3

    aget-object v3, p0, v3

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v4

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v5

    add-int/2addr v5, v0

    aput v5, v3, v4

    add-int/lit8 v0, v0, -0x1

    goto :goto_2

    :cond_2
    return-object p0
.end method

.method public final createSparseMatrixWithPivotColumn(Lcom/honeyspace/ui/common/CellLayout;II)[[I
    .locals 6

    const-string v0, "iconLayout"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    if-ge p2, v0, :cond_5

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v0

    if-lt p3, v0, :cond_0

    goto :goto_3

    :cond_0
    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellX()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Lcom/honeyspace/ui/common/CellLayout;->getCellY()I

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/honeyspace/ui/common/util/FocusLogic;->createFullMatrix(II)[[I

    move-result-object p0

    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    if-ge v2, v0, :cond_3

    invoke-virtual {p1, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->isFocusable()Z

    move-result v4

    if-nez v4, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v4

    const-string v5, "null cannot be cast to non-null type com.honeyspace.ui.common.CellLayout.LayoutParams"

    invoke-static {v4, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v4, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v4}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellX()I

    move-result v4

    invoke-virtual {v3}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v3

    invoke-static {v3, v5}, Lgi/k;->k(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v3, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;

    invoke-virtual {v3}, Lcom/honeyspace/ui/common/CellLayout$LayoutParams;->getCellY()I

    move-result v3

    if-gez p2, :cond_2

    sub-int/2addr v4, p2

    aget-object v4, p0, v4

    aput v2, v4, v3

    goto :goto_1

    :cond_2
    aget-object v4, p0, v4

    aput v2, v4, v3

    :goto_1
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    const/16 p1, 0x64

    if-gez p2, :cond_4

    aget-object p2, p0, v1

    aput p1, p2, p3

    goto :goto_2

    :cond_4
    aget-object p2, p0, p2

    aput p1, p2, p3

    :goto_2
    return-object p0

    :cond_5
    :goto_3
    const/4 p0, 0x0

    return-object p0
.end method

.method public getTag()Ljava/lang/String;
    .locals 0

    sget-object p0, Lcom/honeyspace/ui/common/util/FocusLogic;->tag:Ljava/lang/String;

    return-object p0
.end method

.method public final handleKeyEvent(I[[IIIIZ)I
    .locals 9

    const/4 v0, -0x1

    if-eqz p2, :cond_0

    array-length v1, p2

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v0

    :goto_0
    if-eqz p2, :cond_1

    const/4 v1, 0x0

    aget-object v1, p2, v1

    if-eqz v1, :cond_1

    array-length v1, v1

    move v5, v1

    goto :goto_1

    :cond_1
    move v5, v0

    :goto_1
    const/16 v1, 0x5c

    if-eq p1, v1, :cond_7

    const/16 v1, 0x5d

    if-eq p1, v1, :cond_6

    const/16 v1, 0x7a

    if-eq p1, v1, :cond_5

    const/16 v1, 0x7b

    if-eq p1, v1, :cond_4

    const/4 v1, 0x1

    packed-switch p1, :pswitch_data_0

    goto/16 :goto_4

    :pswitch_0
    if-eqz p6, :cond_2

    move v7, v0

    goto :goto_2

    :cond_2
    move v7, v1

    :goto_2
    move-object v2, p0

    move v3, p3

    move-object v6, p2

    move v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleDpadHorizontal(III[[IIZ)I

    move-result p1

    invoke-direct {p0, p4, p5, p6, p1}, Lcom/honeyspace/ui/common/util/FocusLogic;->getDpadRightIndex(IIZI)I

    move-result v0

    goto :goto_4

    :pswitch_1
    if-eqz p6, :cond_3

    move v7, v1

    goto :goto_3

    :cond_3
    move v7, v0

    :goto_3
    move-object v2, p0

    move v3, p3

    move-object v6, p2

    move v8, p6

    invoke-direct/range {v2 .. v8}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleDpadHorizontal(III[[IIZ)I

    move-result p1

    invoke-direct {p0, p4, p5, p6, p1}, Lcom/honeyspace/ui/common/util/FocusLogic;->getDpadLeftIndex(IIZI)I

    move-result v0

    goto :goto_4

    :pswitch_2
    const/4 v7, 0x1

    move-object v2, p0

    move v3, p3

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleDpadVertical(III[[II)I

    move-result v0

    goto :goto_4

    :pswitch_3
    const/4 v7, -0x1

    move-object v2, p0

    move v3, p3

    move-object v6, p2

    invoke-direct/range {v2 .. v7}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleDpadVertical(III[[II)I

    move-result v0

    goto :goto_4

    :cond_4
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleMoveEnd()I

    move-result v0

    goto :goto_4

    :cond_5
    invoke-direct {p0}, Lcom/honeyspace/ui/common/util/FocusLogic;->handleMoveHome()I

    move-result v0

    goto :goto_4

    :cond_6
    invoke-direct {p0, p4, p5}, Lcom/honeyspace/ui/common/util/FocusLogic;->handlePageDown(II)I

    move-result v0

    goto :goto_4

    :cond_7
    invoke-direct {p0, p4}, Lcom/honeyspace/ui/common/util/FocusLogic;->handlePageUp(I)I

    move-result v0

    :goto_4
    return v0

    :pswitch_data_0
    .packed-switch 0x13
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final shouldConsume(I)Z
    .locals 0

    const/16 p0, 0x15

    if-eq p1, p0, :cond_1

    const/16 p0, 0x16

    if-eq p1, p0, :cond_1

    const/16 p0, 0x13

    if-eq p1, p0, :cond_1

    const/16 p0, 0x14

    if-eq p1, p0, :cond_1

    const/16 p0, 0x7a

    if-eq p1, p0, :cond_1

    const/16 p0, 0x7b

    if-eq p1, p0, :cond_1

    const/16 p0, 0x5c

    if-eq p1, p0, :cond_1

    const/16 p0, 0x5d

    if-ne p1, p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    goto :goto_1

    :cond_1
    :goto_0
    const/4 p0, 0x1

    :goto_1
    return p0
.end method
