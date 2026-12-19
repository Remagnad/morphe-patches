.class public final Lcom/honeyspace/sdk/HoneyPositionData;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/HoneyPositionData$$serializer;,
        Lcom/honeyspace/sdk/HoneyPositionData$Companion;
    }
.end annotation

.annotation runtime Lgn/f;
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/HoneyPositionData$Companion;


# instance fields
.field private height:F

.field private landHeight:F

.field private landMarginBottom:F

.field private landMarginLeft:F

.field private landMarginRight:F

.field private landMarginTop:F

.field private landPositionX:F

.field private landPositionY:F

.field private landWidth:F

.field private marginBottom:F

.field private marginLeft:F

.field private marginRight:F

.field private marginTop:F

.field private positionX:F

.field private positionY:F

.field private width:F


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/honeyspace/sdk/HoneyPositionData$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/honeyspace/sdk/HoneyPositionData$Companion;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/honeyspace/sdk/HoneyPositionData;->Companion:Lcom/honeyspace/sdk/HoneyPositionData$Companion;

    return-void
.end method

.method public constructor <init>()V
    .locals 19

    .line 1
    move-object/from16 v0, p0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const v17, 0xffff

    const/16 v18, 0x0

    invoke-direct/range {v0 .. v18}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(FFFFFFFFFFFFFFFF)V
    .locals 2

    move-object v0, p0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    move v1, p1

    .line 3
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    move v1, p2

    .line 4
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    move v1, p3

    .line 5
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    move v1, p4

    .line 6
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    move v1, p5

    .line 7
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    move v1, p6

    .line 8
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    move v1, p7

    .line 9
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    move v1, p8

    .line 10
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    move v1, p9

    .line 11
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    move v1, p10

    .line 12
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    move v1, p11

    .line 13
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    move v1, p12

    .line 14
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    move v1, p13

    .line 15
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    move/from16 v1, p14

    .line 16
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    move/from16 v1, p15

    .line 17
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    move/from16 v1, p16

    .line 18
    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    return-void
.end method

.method public synthetic constructor <init>(FFFFFFFFFFFFFFFFILkotlin/jvm/internal/f;)V
    .locals 17

    move/from16 v0, p17

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    move/from16 v1, p1

    :goto_0
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1

    const/4 v3, 0x0

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    const/4 v4, 0x0

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    const/4 v5, 0x0

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    const/4 v6, 0x0

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v0, 0x20

    if-eqz v7, :cond_5

    const/4 v7, 0x0

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v0, 0x40

    if-eqz v8, :cond_6

    const/4 v8, 0x0

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v0, 0x80

    if-eqz v9, :cond_7

    const/4 v9, 0x0

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v0, 0x100

    if-eqz v10, :cond_8

    const/4 v10, 0x0

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v0, 0x200

    if-eqz v11, :cond_9

    const/4 v11, 0x0

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v0, 0x400

    if-eqz v12, :cond_a

    const/4 v12, 0x0

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v0, 0x800

    if-eqz v13, :cond_b

    const/4 v13, 0x0

    goto :goto_b

    :cond_b
    move/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v0, 0x1000

    if-eqz v14, :cond_c

    const/4 v14, 0x0

    goto :goto_c

    :cond_c
    move/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v0, 0x2000

    if-eqz v15, :cond_d

    const/4 v15, 0x0

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    and-int/lit16 v2, v0, 0x4000

    if-eqz v2, :cond_e

    const/4 v2, 0x0

    goto :goto_e

    :cond_e
    move/from16 v2, p15

    :goto_e
    const v16, 0x8000

    and-int v0, v0, v16

    if-eqz v0, :cond_f

    const/4 v0, 0x0

    goto :goto_f

    :cond_f
    move/from16 v0, p16

    :goto_f
    move/from16 p1, v1

    move/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move/from16 p13, v14

    move/from16 p14, v15

    move/from16 p15, v2

    move/from16 p16, v0

    .line 25
    invoke-direct/range {p0 .. p16}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFF)V

    return-void
.end method

.method public constructor <init>(IFFFFFFFFFFFFFFFFLjn/z0;)V
    .locals 5

    move-object v0, p0

    move v1, p1

    and-int/lit8 v2, v1, 0x0

    if-eqz v2, :cond_2

    .line 19
    sget-object v0, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->INSTANCE:Lcom/honeyspace/sdk/HoneyPositionData$$serializer;

    invoke-virtual {v0}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->getDescriptor()Lhn/g;

    move-result-object v0

    const-string v2, "descriptor"

    .line 20
    invoke-static {v0, v2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 21
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    not-int v1, v1

    const/4 v3, 0x0

    and-int/2addr v1, v3

    :goto_0
    const/16 v4, 0x20

    if-ge v3, v4, :cond_1

    and-int/lit8 v4, v1, 0x1

    if-eqz v4, :cond_0

    .line 22
    invoke-interface {v0, v3}, Lhn/g;->g(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    ushr-int/lit8 v1, v1, 0x1

    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 23
    :cond_1
    new-instance v1, Lgn/c;

    invoke-interface {v0}, Lhn/g;->a()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0, v2}, Lgn/c;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    throw v1

    .line 24
    :cond_2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    and-int/lit8 v2, v1, 0x1

    const/4 v3, 0x0

    if-nez v2, :cond_3

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    goto :goto_1

    :cond_3
    move v2, p2

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    :goto_1
    and-int/lit8 v2, v1, 0x2

    if-nez v2, :cond_4

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    goto :goto_2

    :cond_4
    move v2, p3

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    :goto_2
    and-int/lit8 v2, v1, 0x4

    if-nez v2, :cond_5

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    goto :goto_3

    :cond_5
    move v2, p4

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    :goto_3
    and-int/lit8 v2, v1, 0x8

    if-nez v2, :cond_6

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    goto :goto_4

    :cond_6
    move v2, p5

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    :goto_4
    and-int/lit8 v2, v1, 0x10

    if-nez v2, :cond_7

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    goto :goto_5

    :cond_7
    move v2, p6

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    :goto_5
    and-int/lit8 v2, v1, 0x20

    if-nez v2, :cond_8

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    goto :goto_6

    :cond_8
    move v2, p7

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    :goto_6
    and-int/lit8 v2, v1, 0x40

    if-nez v2, :cond_9

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    goto :goto_7

    :cond_9
    move v2, p8

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    :goto_7
    and-int/lit16 v2, v1, 0x80

    if-nez v2, :cond_a

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    goto :goto_8

    :cond_a
    move v2, p9

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    :goto_8
    and-int/lit16 v2, v1, 0x100

    if-nez v2, :cond_b

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    goto :goto_9

    :cond_b
    move v2, p10

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    :goto_9
    and-int/lit16 v2, v1, 0x200

    if-nez v2, :cond_c

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    goto :goto_a

    :cond_c
    move/from16 v2, p11

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    :goto_a
    and-int/lit16 v2, v1, 0x400

    if-nez v2, :cond_d

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    goto :goto_b

    :cond_d
    move/from16 v2, p12

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    :goto_b
    and-int/lit16 v2, v1, 0x800

    if-nez v2, :cond_e

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    goto :goto_c

    :cond_e
    move/from16 v2, p13

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    :goto_c
    and-int/lit16 v2, v1, 0x1000

    if-nez v2, :cond_f

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    goto :goto_d

    :cond_f
    move/from16 v2, p14

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    :goto_d
    and-int/lit16 v2, v1, 0x2000

    if-nez v2, :cond_10

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    goto :goto_e

    :cond_10
    move/from16 v2, p15

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    :goto_e
    and-int/lit16 v2, v1, 0x4000

    if-nez v2, :cond_11

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    goto :goto_f

    :cond_11
    move/from16 v2, p16

    iput v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    :goto_f
    const v2, 0x8000

    and-int/2addr v1, v2

    if-nez v1, :cond_12

    iput v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    goto :goto_10

    :cond_12
    move/from16 v1, p17

    iput v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    :goto_10
    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/HoneyPositionData;FFFFFFFFFFFFFFFFILjava/lang/Object;)Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 17

    move-object/from16 v0, p0

    move/from16 v1, p17

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    goto :goto_0

    :cond_0
    move/from16 v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    goto :goto_1

    :cond_1
    move/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget v4, v0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    goto :goto_2

    :cond_2
    move/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget v5, v0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    goto :goto_3

    :cond_3
    move/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget v6, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget v8, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget v9, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget v11, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    goto :goto_9

    :cond_9
    move/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget v12, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v13, v1, 0x800

    if-eqz v13, :cond_b

    iget v13, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    goto :goto_b

    :cond_b
    move/from16 v13, p12

    :goto_b
    and-int/lit16 v14, v1, 0x1000

    if-eqz v14, :cond_c

    iget v14, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    goto :goto_c

    :cond_c
    move/from16 v14, p13

    :goto_c
    and-int/lit16 v15, v1, 0x2000

    if-eqz v15, :cond_d

    iget v15, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    goto :goto_d

    :cond_d
    move/from16 v15, p14

    :goto_d
    move/from16 p14, v15

    and-int/lit16 v15, v1, 0x4000

    if-eqz v15, :cond_e

    iget v15, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    goto :goto_e

    :cond_e
    move/from16 v15, p15

    :goto_e
    const v16, 0x8000

    and-int v1, v1, v16

    if-eqz v1, :cond_f

    iget v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    goto :goto_f

    :cond_f
    move/from16 v1, p16

    :goto_f
    move/from16 p1, v2

    move/from16 p2, v3

    move/from16 p3, v4

    move/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move/from16 p10, v11

    move/from16 p11, v12

    move/from16 p12, v13

    move/from16 p13, v14

    move/from16 p15, v15

    move/from16 p16, v1

    invoke-virtual/range {p0 .. p16}, Lcom/honeyspace/sdk/HoneyPositionData;->copy(FFFFFFFFFFFFFFFF)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object v0

    return-object v0
.end method

.method public static final write$Self(Lcom/honeyspace/sdk/HoneyPositionData;Lin/b;Lhn/g;)V
    .locals 6

    const-string v0, "self"

    invoke-static {p0, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "output"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "serialDesc"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast p1, Lln/m;

    iget-object v0, p1, Lln/m;->b:Lln/c;

    iget-boolean v1, v0, Lln/c;->a:Z

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v1, :cond_0

    :goto_0
    move v1, v4

    goto :goto_1

    :cond_0
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    move v1, v3

    :goto_1
    if-eqz v1, :cond_2

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    invoke-virtual {p1, p2, v3, v1}, Lln/m;->g(Lhn/g;IF)V

    :cond_2
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_3

    :goto_2
    move v1, v4

    goto :goto_3

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_2

    :cond_4
    move v1, v3

    :goto_3
    if-eqz v1, :cond_5

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    invoke-virtual {p1, p2, v4, v1}, Lln/m;->g(Lhn/g;IF)V

    :cond_5
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_6

    :goto_4
    move v1, v4

    goto :goto_5

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_7

    goto :goto_4

    :cond_7
    move v1, v3

    :goto_5
    if-eqz v1, :cond_8

    const/4 v1, 0x2

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_8
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_9

    :goto_6
    move v1, v4

    goto :goto_7

    :cond_9
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_6

    :cond_a
    move v1, v3

    :goto_7
    if-eqz v1, :cond_b

    const/4 v1, 0x3

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_b
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_c

    :goto_8
    move v1, v4

    goto :goto_9

    :cond_c
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_8

    :cond_d
    move v1, v3

    :goto_9
    if-eqz v1, :cond_e

    const/4 v1, 0x4

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_e
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_f

    :goto_a
    move v1, v4

    goto :goto_b

    :cond_f
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_10

    goto :goto_a

    :cond_10
    move v1, v3

    :goto_b
    if-eqz v1, :cond_11

    const/4 v1, 0x5

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_11
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_12

    :goto_c
    move v1, v4

    goto :goto_d

    :cond_12
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_13

    goto :goto_c

    :cond_13
    move v1, v3

    :goto_d
    if-eqz v1, :cond_14

    const/4 v1, 0x6

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_14
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_15

    :goto_e
    move v1, v4

    goto :goto_f

    :cond_15
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_e

    :cond_16
    move v1, v3

    :goto_f
    if-eqz v1, :cond_17

    const/4 v1, 0x7

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_17
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_18

    :goto_10
    move v1, v4

    goto :goto_11

    :cond_18
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_19

    goto :goto_10

    :cond_19
    move v1, v3

    :goto_11
    if-eqz v1, :cond_1a

    const/16 v1, 0x8

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_1a
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_1b

    :goto_12
    move v1, v4

    goto :goto_13

    :cond_1b
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1c

    goto :goto_12

    :cond_1c
    move v1, v3

    :goto_13
    if-eqz v1, :cond_1d

    const/16 v1, 0x9

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_1d
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_1e

    :goto_14
    move v1, v4

    goto :goto_15

    :cond_1e
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_1f

    goto :goto_14

    :cond_1f
    move v1, v3

    :goto_15
    if-eqz v1, :cond_20

    const/16 v1, 0xa

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_20
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_21

    :goto_16
    move v1, v4

    goto :goto_17

    :cond_21
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_22

    goto :goto_16

    :cond_22
    move v1, v3

    :goto_17
    if-eqz v1, :cond_23

    const/16 v1, 0xb

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_23
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_24

    :goto_18
    move v1, v4

    goto :goto_19

    :cond_24
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_25

    goto :goto_18

    :cond_25
    move v1, v3

    :goto_19
    if-eqz v1, :cond_26

    const/16 v1, 0xc

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_26
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_27

    :goto_1a
    move v1, v4

    goto :goto_1b

    :cond_27
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_28

    goto :goto_1a

    :cond_28
    move v1, v3

    :goto_1b
    if-eqz v1, :cond_29

    const/16 v1, 0xd

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_29
    iget-boolean v1, v0, Lln/c;->a:Z

    if-eqz v1, :cond_2a

    :goto_1c
    move v1, v4

    goto :goto_1d

    :cond_2a
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    invoke-static {v1, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2b

    goto :goto_1c

    :cond_2b
    move v1, v3

    :goto_1d
    if-eqz v1, :cond_2c

    const/16 v1, 0xe

    iget v5, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    invoke-virtual {p1, p2, v1, v5}, Lln/m;->g(Lhn/g;IF)V

    :cond_2c
    iget-boolean v0, v0, Lln/c;->a:Z

    if-eqz v0, :cond_2d

    :goto_1e
    move v3, v4

    goto :goto_1f

    :cond_2d
    iget v0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    invoke-static {v0, v2}, Ljava/lang/Float;->compare(FF)I

    move-result v0

    if-eqz v0, :cond_2e

    goto :goto_1e

    :cond_2e
    :goto_1f
    if-eqz v3, :cond_2f

    const/16 v0, 0xf

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    invoke-virtual {p1, p2, v0, p0}, Lln/m;->g(Lhn/g;IF)V

    :cond_2f
    return-void
.end method


# virtual methods
.method public final component1()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    return p0
.end method

.method public final component10()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    return p0
.end method

.method public final component11()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    return p0
.end method

.method public final component12()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    return p0
.end method

.method public final component13()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    return p0
.end method

.method public final component14()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    return p0
.end method

.method public final component15()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    return p0
.end method

.method public final component16()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    return p0
.end method

.method public final component2()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    return p0
.end method

.method public final component3()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    return p0
.end method

.method public final component4()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    return p0
.end method

.method public final component5()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    return p0
.end method

.method public final component6()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    return p0
.end method

.method public final component7()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    return p0
.end method

.method public final component8()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    return p0
.end method

.method public final component9()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    return p0
.end method

.method public final copy(FFFFFFFFFFFFFFFF)Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 18

    move/from16 v1, p1

    move/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move/from16 v10, p10

    move/from16 v11, p11

    move/from16 v12, p12

    move/from16 v13, p13

    move/from16 v14, p14

    move/from16 v15, p15

    move/from16 v16, p16

    new-instance v17, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object/from16 v0, v17

    invoke-direct/range {v0 .. v16}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(FFFFFFFFFFFFFFFF)V

    return-object v17
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/HoneyPositionData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/HoneyPositionData;

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_3

    return v2

    :cond_3
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_7

    return v2

    :cond_7
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_8

    return v2

    :cond_8
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_a

    return v2

    :cond_a
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_b

    return v2

    :cond_b
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_c

    return v2

    :cond_c
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_d

    return v2

    :cond_d
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_e

    return v2

    :cond_e
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_f

    return v2

    :cond_f
    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    iget v3, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    invoke-static {v1, v3}, Ljava/lang/Float;->compare(FF)I

    move-result v1

    if-eqz v1, :cond_10

    return v2

    :cond_10
    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    iget p1, p1, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    invoke-static {p0, p1}, Ljava/lang/Float;->compare(FF)I

    move-result p0

    if-eqz p0, :cond_11

    return v2

    :cond_11
    return v0
.end method

.method public final getHeight()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    return p0
.end method

.method public final getLandHeight()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    return p0
.end method

.method public final getLandMarginBottom()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    return p0
.end method

.method public final getLandMarginLeft()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    return p0
.end method

.method public final getLandMarginRight()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    return p0
.end method

.method public final getLandMarginTop()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    return p0
.end method

.method public final getLandPositionX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    return p0
.end method

.method public final getLandPositionY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    return p0
.end method

.method public final getLandWidth()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    return p0
.end method

.method public final getMarginBottom()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    return p0
.end method

.method public final getMarginLeft()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    return p0
.end method

.method public final getMarginRight()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    return p0
.end method

.method public final getMarginTop()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    return p0
.end method

.method public final getPositionX()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    return p0
.end method

.method public final getPositionY()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    return p0
.end method

.method public final getWidth()F
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget v0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    invoke-static {v0}, Ljava/lang/Float;->hashCode(F)I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    invoke-static {v1, v0, v2}, Landroid/support/v4/media/e;->g(FII)I

    move-result v0

    iget p0, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    invoke-static {p0}, Ljava/lang/Float;->hashCode(F)I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setHeight(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    return-void
.end method

.method public final setLandHeight(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    return-void
.end method

.method public final setLandMarginBottom(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    return-void
.end method

.method public final setLandMarginLeft(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    return-void
.end method

.method public final setLandMarginRight(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    return-void
.end method

.method public final setLandMarginTop(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    return-void
.end method

.method public final setLandPositionX(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    return-void
.end method

.method public final setLandPositionY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    return-void
.end method

.method public final setLandWidth(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    return-void
.end method

.method public final setMarginBottom(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    return-void
.end method

.method public final setMarginLeft(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    return-void
.end method

.method public final setMarginRight(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    return-void
.end method

.method public final setMarginTop(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    return-void
.end method

.method public final setPositionX(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    return-void
.end method

.method public final setPositionY(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    return-void
.end method

.method public final setWidth(F)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionX:F

    iget v2, v0, Lcom/honeyspace/sdk/HoneyPositionData;->positionY:F

    iget v3, v0, Lcom/honeyspace/sdk/HoneyPositionData;->width:F

    iget v4, v0, Lcom/honeyspace/sdk/HoneyPositionData;->height:F

    iget v5, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginLeft:F

    iget v6, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginTop:F

    iget v7, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginRight:F

    iget v8, v0, Lcom/honeyspace/sdk/HoneyPositionData;->marginBottom:F

    iget v9, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionX:F

    iget v10, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landPositionY:F

    iget v11, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landWidth:F

    iget v12, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landHeight:F

    iget v13, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginLeft:F

    iget v14, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginTop:F

    iget v15, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginRight:F

    iget v0, v0, Lcom/honeyspace/sdk/HoneyPositionData;->landMarginBottom:F

    move/from16 p0, v0

    new-instance v0, Ljava/lang/StringBuilder;

    move/from16 v16, v15

    const-string v15, "HoneyPositionData(positionX="

    invoke-direct {v0, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", positionY="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", width="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", height="

    const-string v2, ", marginLeft="

    invoke-static {v0, v3, v1, v4, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", marginTop="

    const-string v2, ", marginRight="

    invoke-static {v0, v5, v1, v6, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", marginBottom="

    const-string v2, ", landPositionX="

    invoke-static {v0, v7, v1, v8, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", landPositionY="

    const-string v2, ", landWidth="

    invoke-static {v0, v9, v1, v10, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", landHeight="

    const-string v2, ", landMarginLeft="

    invoke-static {v0, v11, v1, v12, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    const-string v1, ", landMarginTop="

    const-string v2, ", landMarginRight="

    invoke-static {v0, v13, v1, v14, v2}, Landroid/support/v4/media/e;->z(Ljava/lang/StringBuilder;FLjava/lang/String;FLjava/lang/String;)V

    move/from16 v1, v16

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ", landMarginBottom="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v1, p0

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v1, ")"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
