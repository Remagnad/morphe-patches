.class public final enum Lcb/g;
.super Ljava/lang/Enum;
.source "SourceFile"


# static fields
.field public static final enum j:Lcb/g;

.field public static final enum k:Lcb/g;

.field public static final enum l:Lcb/g;

.field public static final enum m:Lcb/g;

.field public static final enum n:Lcb/g;

.field public static final synthetic o:[Lcb/g;


# instance fields
.field public final e:Landroid/graphics/Point;

.field public final h:Z

.field public final i:Ljava/util/List;


# direct methods
.method public static constructor <clinit>()V
    .locals 24

    new-instance v6, Lcb/g;

    const-string v1, "PHONE"

    const/4 v2, 0x0

    new-instance v3, Landroid/graphics/Point;

    const/4 v7, 0x3

    const/4 v8, 0x4

    invoke-direct {v3, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    const/4 v4, 0x1

    const/4 v9, 0x2

    new-array v0, v9, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    const/4 v10, 0x0

    aput-object v5, v0, v10

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v8, v8}, Landroid/graphics/Point;-><init>(II)V

    const/4 v11, 0x1

    aput-object v5, v0, v11

    invoke-static {v0}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    move-object v0, v6

    invoke-direct/range {v0 .. v5}, Lcb/g;-><init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V

    sput-object v6, Lcb/g;->j:Lcb/g;

    new-instance v0, Lcb/g;

    const-string v13, "TABLET"

    const/4 v14, 0x1

    new-instance v15, Landroid/graphics/Point;

    const/4 v1, 0x5

    invoke-direct {v15, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    const/16 v16, 0x0

    new-instance v2, Landroid/graphics/Point;

    invoke-direct {v2, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v2}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    move-object v12, v0

    invoke-direct/range {v12 .. v17}, Lcb/g;-><init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V

    sput-object v0, Lcb/g;->k:Lcb/g;

    new-instance v2, Lcb/g;

    const-string v19, "FOLD_MAIN"

    const/16 v20, 0x2

    new-instance v3, Landroid/graphics/Point;

    invoke-direct {v3, v8, v8}, Landroid/graphics/Point;-><init>(II)V

    const/16 v22, 0x1

    new-array v4, v9, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v10

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v8, v8}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v11

    invoke-static {v4}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    move-object/from16 v18, v2

    move-object/from16 v21, v3

    invoke-direct/range {v18 .. v23}, Lcb/g;-><init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V

    sput-object v2, Lcb/g;->l:Lcb/g;

    new-instance v3, Lcb/g;

    const-string v13, "FOLD_COVER"

    const/4 v14, 0x3

    new-instance v15, Landroid/graphics/Point;

    invoke-direct {v15, v8, v8}, Landroid/graphics/Point;-><init>(II)V

    const/16 v16, 0x1

    new-array v4, v9, [Landroid/graphics/Point;

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v7, v8}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v10

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v8, v8}, Landroid/graphics/Point;-><init>(II)V

    aput-object v5, v4, v11

    invoke-static {v4}, Luh/a;->P([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    move-object v12, v3

    invoke-direct/range {v12 .. v17}, Lcb/g;-><init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V

    sput-object v3, Lcb/g;->m:Lcb/g;

    new-instance v4, Lcb/g;

    const-string v19, "DEX"

    const/16 v20, 0x4

    new-instance v5, Landroid/graphics/Point;

    invoke-direct {v5, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    const/16 v22, 0x0

    new-instance v12, Landroid/graphics/Point;

    invoke-direct {v12, v1, v7}, Landroid/graphics/Point;-><init>(II)V

    invoke-static {v12}, Luh/a;->O(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    move-object/from16 v18, v4

    move-object/from16 v21, v5

    invoke-direct/range {v18 .. v23}, Lcb/g;-><init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V

    sput-object v4, Lcb/g;->n:Lcb/g;

    new-array v1, v1, [Lcb/g;

    aput-object v6, v1, v10

    aput-object v0, v1, v11

    aput-object v2, v1, v9

    aput-object v3, v1, v7

    aput-object v4, v1, v8

    sput-object v1, Lcb/g;->o:[Lcb/g;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILandroid/graphics/Point;ZLjava/util/List;)V
    .locals 0

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcb/g;->e:Landroid/graphics/Point;

    iput-boolean p4, p0, Lcb/g;->h:Z

    iput-object p5, p0, Lcb/g;->i:Ljava/util/List;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcb/g;
    .locals 1

    const-class v0, Lcb/g;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcb/g;

    return-object p0
.end method

.method public static values()[Lcb/g;
    .locals 1

    sget-object v0, Lcb/g;->o:[Lcb/g;

    invoke-virtual {v0}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcb/g;

    return-object v0
.end method
