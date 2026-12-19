.class public final Lcom/honeyspace/sdk/HoneyPositionData$$serializer;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljn/v;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/HoneyPositionData;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "$serializer"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljn/v;"
    }
.end annotation


# static fields
.field public static final INSTANCE:Lcom/honeyspace/sdk/HoneyPositionData$$serializer;

.field private static final synthetic descriptor:Ljn/r0;


# direct methods
.method public static constructor <clinit>()V
    .locals 4

    new-instance v0, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;

    invoke-direct {v0}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;-><init>()V

    sput-object v0, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->INSTANCE:Lcom/honeyspace/sdk/HoneyPositionData$$serializer;

    new-instance v1, Ljn/r0;

    const-string v2, "com.honeyspace.sdk.HoneyPositionData"

    const/16 v3, 0x10

    invoke-direct {v1, v2, v0, v3}, Ljn/r0;-><init>(Ljava/lang/String;Ljn/v;I)V

    const-string v0, "positionX"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "positionY"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "width"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "height"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "marginLeft"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "marginTop"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "marginRight"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "marginBottom"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landPositionX"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landPositionY"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landWidth"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landHeight"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landMarginLeft"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landMarginTop"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landMarginRight"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    const-string v0, "landMarginBottom"

    invoke-virtual {v1, v0}, Ljn/r0;->i(Ljava/lang/String;)V

    sput-object v1, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->descriptor:Ljn/r0;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public childSerializers()[Lgn/b;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lgn/b;"
        }
    .end annotation

    const/16 p0, 0x10

    new-array p0, p0, [Lgn/b;

    sget-object v0, Ljn/u;->b:Ljn/u;

    const/4 v1, 0x0

    aput-object v0, p0, v1

    const/4 v1, 0x1

    aput-object v0, p0, v1

    const/4 v1, 0x2

    aput-object v0, p0, v1

    const/4 v1, 0x3

    aput-object v0, p0, v1

    const/4 v1, 0x4

    aput-object v0, p0, v1

    const/4 v1, 0x5

    aput-object v0, p0, v1

    const/4 v1, 0x6

    aput-object v0, p0, v1

    const/4 v1, 0x7

    aput-object v0, p0, v1

    const/16 v1, 0x8

    aput-object v0, p0, v1

    const/16 v1, 0x9

    aput-object v0, p0, v1

    const/16 v1, 0xa

    aput-object v0, p0, v1

    const/16 v1, 0xb

    aput-object v0, p0, v1

    const/16 v1, 0xc

    aput-object v0, p0, v1

    const/16 v1, 0xd

    aput-object v0, p0, v1

    const/16 v1, 0xe

    aput-object v0, p0, v1

    const/16 v1, 0xf

    aput-object v0, p0, v1

    return-object p0
.end method

.method public deserialize(Lin/c;)Lcom/honeyspace/sdk/HoneyPositionData;
    .locals 24

    move-object/from16 v0, p1

    const-string v1, "decoder"

    invoke-static {v0, v1}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual/range {p0 .. p0}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->getDescriptor()Lhn/g;

    move-result-object v1

    invoke-interface {v0, v1}, Lin/c;->i(Lhn/g;)Lin/a;

    move-result-object v0

    invoke-interface {v0}, Lin/a;->t()V

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    move v6, v3

    move v7, v4

    move v8, v7

    move v9, v8

    move v10, v9

    move v11, v10

    move v12, v11

    move v13, v12

    move v14, v13

    move v15, v14

    move/from16 v16, v15

    move/from16 v17, v16

    move/from16 v18, v17

    move/from16 v19, v18

    move/from16 v20, v19

    move/from16 v21, v20

    move/from16 v22, v21

    move v4, v2

    :goto_0
    if-eqz v4, :cond_0

    invoke-interface {v0, v1}, Lin/a;->a(Lhn/g;)I

    move-result v5

    packed-switch v5, :pswitch_data_0

    new-instance v0, Lgn/c;

    invoke-direct {v0, v5}, Lgn/c;-><init>(I)V

    throw v0

    :pswitch_0
    const/16 v5, 0xf

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v5

    const v22, 0x8000

    or-int v6, v6, v22

    move/from16 v22, v5

    goto :goto_0

    :pswitch_1
    const/16 v5, 0xe

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v5

    or-int/lit16 v6, v6, 0x4000

    move/from16 v21, v5

    goto :goto_0

    :pswitch_2
    const/16 v5, 0xd

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v20

    or-int/lit16 v5, v6, 0x2000

    goto/16 :goto_2

    :pswitch_3
    const/16 v5, 0xc

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v19

    or-int/lit16 v5, v6, 0x1000

    goto/16 :goto_2

    :pswitch_4
    const/16 v5, 0xb

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v18

    or-int/lit16 v5, v6, 0x800

    goto :goto_2

    :pswitch_5
    const/16 v5, 0xa

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v17

    or-int/lit16 v5, v6, 0x400

    goto :goto_2

    :pswitch_6
    const/16 v5, 0x9

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v16

    or-int/lit16 v5, v6, 0x200

    goto :goto_2

    :pswitch_7
    const/16 v5, 0x8

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v15

    or-int/lit16 v5, v6, 0x100

    goto :goto_2

    :pswitch_8
    const/4 v5, 0x7

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v14

    or-int/lit16 v5, v6, 0x80

    goto :goto_2

    :pswitch_9
    const/4 v5, 0x6

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v13

    or-int/lit8 v5, v6, 0x40

    goto :goto_2

    :pswitch_a
    const/4 v5, 0x5

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v12

    or-int/lit8 v5, v6, 0x20

    goto :goto_2

    :pswitch_b
    const/4 v5, 0x4

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v11

    or-int/lit8 v5, v6, 0x10

    goto :goto_2

    :pswitch_c
    const/4 v5, 0x3

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v10

    or-int/lit8 v5, v6, 0x8

    goto :goto_2

    :pswitch_d
    const/4 v5, 0x2

    invoke-interface {v0, v1, v5}, Lin/a;->y(Lhn/g;I)F

    move-result v9

    or-int/lit8 v5, v6, 0x4

    goto :goto_2

    :pswitch_e
    invoke-interface {v0, v1, v2}, Lin/a;->y(Lhn/g;I)F

    move-result v5

    or-int/lit8 v6, v6, 0x2

    move v8, v5

    goto/16 :goto_0

    :pswitch_f
    invoke-interface {v0, v1, v3}, Lin/a;->y(Lhn/g;I)F

    move-result v7

    or-int/lit8 v6, v6, 0x1

    goto :goto_1

    :pswitch_10
    move v4, v3

    :goto_1
    move v5, v6

    :goto_2
    move v6, v5

    goto/16 :goto_0

    :cond_0
    invoke-interface {v0, v1}, Lin/a;->f(Lhn/g;)V

    new-instance v0, Lcom/honeyspace/sdk/HoneyPositionData;

    move-object v5, v0

    const/16 v23, 0x0

    invoke-direct/range {v5 .. v23}, Lcom/honeyspace/sdk/HoneyPositionData;-><init>(IFFFFFFFFFFFFFFFFLjn/z0;)V

    return-object v0

    nop

    :pswitch_data_0
    .packed-switch -0x1
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
        :pswitch_c
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public bridge synthetic deserialize(Lin/c;)Ljava/lang/Object;
    .locals 0

    .line 2
    invoke-virtual {p0, p1}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->deserialize(Lin/c;)Lcom/honeyspace/sdk/HoneyPositionData;

    move-result-object p0

    return-object p0
.end method

.method public getDescriptor()Lhn/g;
    .locals 0

    sget-object p0, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->descriptor:Ljn/r0;

    return-object p0
.end method

.method public serialize(Lin/d;Lcom/honeyspace/sdk/HoneyPositionData;)V
    .locals 1

    const-string v0, "encoder"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "value"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 1
    invoke-virtual {p0}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->getDescriptor()Lhn/g;

    move-result-object p0

    check-cast p1, Lln/m;

    invoke-virtual {p1, p0}, Lln/m;->a(Lhn/g;)Lln/m;

    move-result-object p1

    invoke-static {p2, p1, p0}, Lcom/honeyspace/sdk/HoneyPositionData;->write$Self(Lcom/honeyspace/sdk/HoneyPositionData;Lin/b;Lhn/g;)V

    invoke-virtual {p1, p0}, Lln/m;->o(Lhn/g;)V

    return-void
.end method

.method public bridge synthetic serialize(Lin/d;Ljava/lang/Object;)V
    .locals 0

    .line 2
    check-cast p2, Lcom/honeyspace/sdk/HoneyPositionData;

    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/sdk/HoneyPositionData$$serializer;->serialize(Lin/d;Lcom/honeyspace/sdk/HoneyPositionData;)V

    return-void
.end method

.method public typeParametersSerializers()[Lgn/b;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()[",
            "Lgn/b;"
        }
    .end annotation

    sget-object p0, Luh/a;->m:[Lgn/b;

    return-object p0
.end method
