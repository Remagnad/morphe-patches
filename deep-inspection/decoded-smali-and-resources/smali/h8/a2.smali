.class public final Lh8/a2;
.super Lh8/p2;
.source "SourceFile"


# direct methods
.method public constructor <init>()V
    .locals 20
    .annotation runtime Ljavax/inject/Inject;
    .end annotation

    new-instance v1, Lcom/honeyspace/sdk/source/entity/IconStyle;

    move-object v0, v1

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

    const/16 v16, 0x7fff

    const/16 v17, 0x0

    const/16 v18, 0x0

    move-object/from16 v19, v1

    move/from16 v1, v18

    invoke-direct/range {v0 .. v17}, Lcom/honeyspace/sdk/source/entity/IconStyle;-><init>(IZIIIIFZFFFILandroid/graphics/Point;ZZILkotlin/jvm/internal/f;)V

    const/4 v0, 0x0

    move-object/from16 v1, p0

    move-object/from16 v2, v19

    invoke-direct {v1, v2, v0}, Lh8/p2;-><init>(Ljava/lang/Object;I)V

    return-void
.end method
