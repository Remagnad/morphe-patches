.class public final Lcom/android/systemui/shared/navigationbar/NavBarEvents;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/android/systemui/shared/navigationbar/NavBarEvents$CREATOR;,
        Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;,
        Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    }
.end annotation


# static fields
.field public static final CREATOR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$CREATOR;


# instance fields
.field private appearance:I

.field private eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

.field private hiddenByKnox:Z

.field private iconBitmapBundle:Landroid/os/Bundle;

.field private iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

.field private insetsBundle:Landroid/os/Bundle;

.field private orderDefault:Z

.field private pluginBundle:Landroid/os/Bundle;

.field private position:I

.field private remoteViewBundle:Landroid/os/Bundle;

.field private rotationLocked:Z

.field private transientShowing:Z


# direct methods
.method public static constructor <clinit>()V
    .locals 2

    new-instance v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents$CREATOR;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$CREATOR;-><init>(Lkotlin/jvm/internal/f;)V

    sput-object v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->CREATOR:Lcom/android/systemui/shared/navigationbar/NavBarEvents$CREATOR;

    return-void
.end method

.method public constructor <init>()V
    .locals 15

    .line 1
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

    const/16 v13, 0xfff

    const/4 v14, 0x0

    move-object v0, p0

    invoke-direct/range {v0 .. v14}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;ILkotlin/jvm/internal/f;)V

    return-void
.end method

.method public constructor <init>(Landroid/os/Parcel;)V
    .locals 16

    const-string v0, "parcel"

    move-object/from16 v1, p1

    invoke-static {v1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    .line 16
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    if-eqz v0, :cond_0

    invoke-static {v0}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;->valueOf(Ljava/lang/String;)Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    move-result-object v0

    move-object v4, v0

    goto :goto_0

    :cond_0
    move-object v4, v2

    .line 17
    :goto_0
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    invoke-static {v0}, Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;->valueOf(Ljava/lang/String;)Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    move-result-object v2

    :cond_1
    move-object v5, v2

    .line 18
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v6

    .line 19
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v7

    .line 20
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readByte()B

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    move v8, v0

    .line 21
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v9

    .line 22
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v10

    .line 23
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v11

    .line 24
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readInt()I

    move-result v12

    .line 25
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v13

    .line 26
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBoolean()Z

    move-result v14

    .line 27
    invoke-virtual/range {p1 .. p1}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object v15

    move-object/from16 v3, p0

    .line 28
    invoke-direct/range {v3 .. v15}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)V

    return-void
.end method

.method public constructor <init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)V
    .locals 0

    .line 2
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 3
    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    .line 4
    iput-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    .line 5
    iput-object p3, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    .line 6
    iput-object p4, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    .line 7
    iput-boolean p5, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    .line 8
    iput p6, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    .line 9
    iput-boolean p7, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    .line 10
    iput-boolean p8, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    .line 11
    iput p9, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    .line 12
    iput-object p10, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    .line 13
    iput-boolean p11, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    .line 14
    iput-object p12, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    return-void
.end method

.method public synthetic constructor <init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;ILkotlin/jvm/internal/f;)V
    .locals 14

    move/from16 v0, p13

    and-int/lit8 v1, v0, 0x1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    move-object v1, p1

    :goto_0
    and-int/lit8 v3, v0, 0x2

    if-eqz v3, :cond_1

    move-object v3, v2

    goto :goto_1

    :cond_1
    move-object/from16 v3, p2

    :goto_1
    and-int/lit8 v4, v0, 0x4

    if-eqz v4, :cond_2

    move-object v4, v2

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v0, 0x8

    if-eqz v5, :cond_3

    move-object v5, v2

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v0, 0x10

    if-eqz v6, :cond_4

    const/4 v6, 0x1

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v0, 0x20

    const/4 v8, 0x0

    if-eqz v7, :cond_5

    move v7, v8

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v9, v0, 0x40

    if-eqz v9, :cond_6

    move v9, v8

    goto :goto_6

    :cond_6
    move/from16 v9, p7

    :goto_6
    and-int/lit16 v10, v0, 0x80

    if-eqz v10, :cond_7

    move v10, v8

    goto :goto_7

    :cond_7
    move/from16 v10, p8

    :goto_7
    and-int/lit16 v11, v0, 0x100

    if-eqz v11, :cond_8

    move v11, v8

    goto :goto_8

    :cond_8
    move/from16 v11, p9

    :goto_8
    and-int/lit16 v12, v0, 0x200

    if-eqz v12, :cond_9

    move-object v12, v2

    goto :goto_9

    :cond_9
    move-object/from16 v12, p10

    :goto_9
    and-int/lit16 v13, v0, 0x400

    if-eqz v13, :cond_a

    goto :goto_a

    :cond_a
    move/from16 v8, p11

    :goto_a
    and-int/lit16 v0, v0, 0x800

    if-eqz v0, :cond_b

    goto :goto_b

    :cond_b
    move-object/from16 v2, p12

    :goto_b
    move-object p1, v1

    move-object/from16 p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v9

    move/from16 p8, v10

    move/from16 p9, v11

    move-object/from16 p10, v12

    move/from16 p11, v8

    move-object/from16 p12, v2

    .line 15
    invoke-direct/range {p0 .. p12}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)V

    return-void
.end method

.method public static synthetic copy$default(Lcom/android/systemui/shared/navigationbar/NavBarEvents;Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;ILjava/lang/Object;)Lcom/android/systemui/shared/navigationbar/NavBarEvents;
    .locals 13

    move-object v0, p0

    move/from16 v1, p13

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget-object v3, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    goto :goto_1

    :cond_1
    move-object v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-object v4, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    goto :goto_2

    :cond_2
    move-object/from16 v4, p3

    :goto_2
    and-int/lit8 v5, v1, 0x8

    if-eqz v5, :cond_3

    iget-object v5, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    goto :goto_3

    :cond_3
    move-object/from16 v5, p4

    :goto_3
    and-int/lit8 v6, v1, 0x10

    if-eqz v6, :cond_4

    iget-boolean v6, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    goto :goto_4

    :cond_4
    move/from16 v6, p5

    :goto_4
    and-int/lit8 v7, v1, 0x20

    if-eqz v7, :cond_5

    iget v7, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    goto :goto_5

    :cond_5
    move/from16 v7, p6

    :goto_5
    and-int/lit8 v8, v1, 0x40

    if-eqz v8, :cond_6

    iget-boolean v8, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    goto :goto_6

    :cond_6
    move/from16 v8, p7

    :goto_6
    and-int/lit16 v9, v1, 0x80

    if-eqz v9, :cond_7

    iget-boolean v9, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    goto :goto_7

    :cond_7
    move/from16 v9, p8

    :goto_7
    and-int/lit16 v10, v1, 0x100

    if-eqz v10, :cond_8

    iget v10, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    goto :goto_8

    :cond_8
    move/from16 v10, p9

    :goto_8
    and-int/lit16 v11, v1, 0x200

    if-eqz v11, :cond_9

    iget-object v11, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    goto :goto_9

    :cond_9
    move-object/from16 v11, p10

    :goto_9
    and-int/lit16 v12, v1, 0x400

    if-eqz v12, :cond_a

    iget-boolean v12, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    goto :goto_a

    :cond_a
    move/from16 v12, p11

    :goto_a
    and-int/lit16 v1, v1, 0x800

    if-eqz v1, :cond_b

    iget-object v1, v0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    goto :goto_b

    :cond_b
    move-object/from16 v1, p12

    :goto_b
    move-object p1, v2

    move-object p2, v3

    move-object/from16 p3, v4

    move-object/from16 p4, v5

    move/from16 p5, v6

    move/from16 p6, v7

    move/from16 p7, v8

    move/from16 p8, v9

    move/from16 p9, v10

    move-object/from16 p10, v11

    move/from16 p11, v12

    move-object/from16 p12, v1

    invoke-virtual/range {p0 .. p12}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->copy(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    return-object p0
.end method

.method public final component10()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final component11()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    return p0
.end method

.method public final component12()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final component2()Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-object p0
.end method

.method public final component3()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final component4()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    return p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    return p0
.end method

.method public final component7()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    return p0
.end method

.method public final component8()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    return p0
.end method

.method public final component9()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    return p0
.end method

.method public final copy(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)Lcom/android/systemui/shared/navigationbar/NavBarEvents;
    .locals 14

    new-instance v13, Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    move-object v0, v13

    move-object v1, p1

    move-object/from16 v2, p2

    move-object/from16 v3, p3

    move-object/from16 v4, p4

    move/from16 v5, p5

    move/from16 v6, p6

    move/from16 v7, p7

    move/from16 v8, p8

    move/from16 v9, p9

    move-object/from16 v10, p10

    move/from16 v11, p11

    move-object/from16 v12, p12

    invoke-direct/range {v0 .. v12}, Lcom/android/systemui/shared/navigationbar/NavBarEvents;-><init>(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;Landroid/os/Bundle;Landroid/os/Bundle;ZIZZILandroid/os/Bundle;ZLandroid/os/Bundle;)V

    return-object v13
.end method

.method public describeContents()I
    .locals 0

    const/4 p0, 0x0

    return p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;

    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    iget-object v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    iget-object v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    iget-object v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    iget-object v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_5

    return v2

    :cond_5
    iget-boolean v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    iget-boolean v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    if-eq v1, v3, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    iget v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-boolean v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    iget-boolean v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    if-eq v1, v3, :cond_8

    return v2

    :cond_8
    iget-boolean v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    iget-boolean v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    if-eq v1, v3, :cond_9

    return v2

    :cond_9
    iget v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    iget v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    if-eq v1, v3, :cond_a

    return v2

    :cond_a
    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    iget-object v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_b

    return v2

    :cond_b
    iget-boolean v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    iget-boolean v3, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    if-eq v1, v3, :cond_c

    return v2

    :cond_c
    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    iget-object p1, p1, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_d

    return v2

    :cond_d
    return v0
.end method

.method public final getAppearance()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    return p0
.end method

.method public final getEventType()Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    return-object p0
.end method

.method public final getHiddenByKnox()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    return p0
.end method

.method public final getIconBitmapBundle()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final getIconType()Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-object p0
.end method

.method public final getInsetsBundle()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final getOrderDefault()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    return p0
.end method

.method public final getPluginBundle()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final getPosition()I
    .locals 0

    iget p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    return p0
.end method

.method public final getRemoteViewBundle()Landroid/os/Bundle;
    .locals 0

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    return-object p0
.end method

.method public final getRotationLocked()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    return p0
.end method

.method public final getTransientShowing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    return p0
.end method

.method public hashCode()I
    .locals 5

    iget-object v0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    if-nez v2, :cond_1

    move v2, v1

    goto :goto_1

    :cond_1
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_1
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    if-nez v2, :cond_2

    move v2, v1

    goto :goto_2

    :cond_2
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_2
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-object v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    if-nez v2, :cond_3

    move v2, v1

    goto :goto_3

    :cond_3
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_3
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    const/4 v3, 0x1

    if-eqz v2, :cond_4

    move v2, v3

    :cond_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    const/16 v4, 0x1f

    invoke-static {v2, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget-boolean v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    if-eqz v2, :cond_5

    move v2, v3

    :cond_5
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    if-eqz v2, :cond_6

    move v2, v3

    :cond_6
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    const/16 v4, 0x1f

    invoke-static {v2, v0, v4}, Li4/e;->e(III)I

    move-result v0

    iget-object v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    if-nez v2, :cond_7

    move v2, v1

    goto :goto_4

    :cond_7
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v2

    :goto_4
    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x1f

    iget-boolean v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    if-eqz v2, :cond_8

    goto :goto_5

    :cond_8
    move v3, v2

    :goto_5
    add-int/2addr v0, v3

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    if-nez p0, :cond_9

    goto :goto_6

    :cond_9
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_6
    add-int/2addr v0, v1

    return v0
.end method

.method public final setAppearance(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    return-void
.end method

.method public final setEventType(Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    return-void
.end method

.method public final setHiddenByKnox(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    return-void
.end method

.method public final setIconBitmapBundle(Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    return-void
.end method

.method public final setIconType(Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    return-void
.end method

.method public final setInsetsBundle(Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    return-void
.end method

.method public final setOrderDefault(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    return-void
.end method

.method public final setPluginBundle(Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    return-void
.end method

.method public final setPosition(I)V
    .locals 0

    iput p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    return-void
.end method

.method public final setRemoteViewBundle(Landroid/os/Bundle;)V
    .locals 0

    iput-object p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    return-void
.end method

.method public final setRotationLocked(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    return-void
.end method

.method public final setTransientShowing(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget-object v0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    iget-object v1, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    iget-object v2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    iget-object v3, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    iget-boolean v4, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    iget v5, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    iget-boolean v6, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    iget-boolean v7, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    iget v8, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    iget-object v9, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    iget-boolean v10, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "NavBarEvents(eventType="

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", iconType="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", remoteViewBundle="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", iconBitmapBundle="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", orderDefault="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", position="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", rotationLocked="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", transientShowing="

    const-string v1, ", appearance="

    invoke-static {v11, v6, v0, v7, v1}, Li4/e;->v(Ljava/lang/StringBuilder;ZLjava/lang/String;ZLjava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", pluginBundle="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", hiddenByKnox="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, ", insetsBundle="

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v11, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
    .locals 1

    const-string p2, "parcel"

    invoke-static {p1, p2}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->eventType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$EventType;

    const/4 v0, 0x0

    if-eqz p2, :cond_0

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    move-object p2, v0

    :goto_0
    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconType:Lcom/android/systemui/shared/navigationbar/NavBarEvents$IconType;

    if-eqz p2, :cond_1

    invoke-virtual {p2}, Ljava/lang/Enum;->name()Ljava/lang/String;

    move-result-object v0

    :cond_1
    invoke-virtual {p1, v0}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->remoteViewBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    iget-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->iconBitmapBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    iget-boolean p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->orderDefault:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeByte(B)V

    iget p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->position:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-boolean p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->rotationLocked:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    iget-boolean p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->transientShowing:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    iget p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->appearance:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    iget-object p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->pluginBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    iget-boolean p2, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->hiddenByKnox:Z

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeBoolean(Z)V

    iget-object p0, p0, Lcom/android/systemui/shared/navigationbar/NavBarEvents;->insetsBundle:Landroid/os/Bundle;

    invoke-virtual {p1, p0}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    return-void
.end method
