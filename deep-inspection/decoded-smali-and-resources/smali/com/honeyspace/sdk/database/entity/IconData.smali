.class public final Lcom/honeyspace/sdk/database/entity/IconData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private final componentName:Ljava/lang/String;

.field private icon:Landroid/graphics/Bitmap;

.field private iconColor:I

.field private label:Ljava/lang/String;

.field private lastUpdated:J

.field private final profileId:I

.field private systemState:Ljava/lang/String;

.field private theme:Ljava/lang/String;

.field private version:J


# direct methods
.method public constructor <init>(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    invoke-static {p9, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemState"

    invoke-static {p10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "theme"

    invoke-static {p11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    iput p2, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    iput-wide p3, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    iput-wide p5, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    iput-object p7, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    iput p8, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    iput-object p9, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    iput-object p10, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    iput-object p11, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/sdk/database/entity/IconData;Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Object;)Lcom/honeyspace/sdk/database/entity/IconData;
    .locals 12

    move-object v0, p0

    move/from16 v1, p12

    and-int/lit8 v2, v1, 0x1

    if-eqz v2, :cond_0

    iget-object v2, v0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    goto :goto_0

    :cond_0
    move-object v2, p1

    :goto_0
    and-int/lit8 v3, v1, 0x2

    if-eqz v3, :cond_1

    iget v3, v0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    goto :goto_1

    :cond_1
    move v3, p2

    :goto_1
    and-int/lit8 v4, v1, 0x4

    if-eqz v4, :cond_2

    iget-wide v4, v0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    goto :goto_2

    :cond_2
    move-wide v4, p3

    :goto_2
    and-int/lit8 v6, v1, 0x8

    if-eqz v6, :cond_3

    iget-wide v6, v0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    goto :goto_3

    :cond_3
    move-wide/from16 v6, p5

    :goto_3
    and-int/lit8 v8, v1, 0x10

    if-eqz v8, :cond_4

    iget-object v8, v0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    goto :goto_4

    :cond_4
    move-object/from16 v8, p7

    :goto_4
    and-int/lit8 v9, v1, 0x20

    if-eqz v9, :cond_5

    iget v9, v0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    goto :goto_5

    :cond_5
    move/from16 v9, p8

    :goto_5
    and-int/lit8 v10, v1, 0x40

    if-eqz v10, :cond_6

    iget-object v10, v0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    goto :goto_6

    :cond_6
    move-object/from16 v10, p9

    :goto_6
    and-int/lit16 v11, v1, 0x80

    if-eqz v11, :cond_7

    iget-object v11, v0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    goto :goto_7

    :cond_7
    move-object/from16 v11, p10

    :goto_7
    and-int/lit16 v1, v1, 0x100

    if-eqz v1, :cond_8

    iget-object v1, v0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    goto :goto_8

    :cond_8
    move-object/from16 v1, p11

    :goto_8
    move-object p1, v2

    move p2, v3

    move-wide p3, v4

    move-wide/from16 p5, v6

    move-object/from16 p7, v8

    move/from16 p8, v9

    move-object/from16 p9, v10

    move-object/from16 p10, v11

    move-object/from16 p11, v1

    invoke-virtual/range {p0 .. p11}, Lcom/honeyspace/sdk/database/entity/IconData;->copy(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/IconData;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    return p0
.end method

.method public final component3()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    return-wide v0
.end method

.method public final component4()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    return-wide v0
.end method

.method public final component5()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final component6()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    return p0
.end method

.method public final component7()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final component8()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    return-object p0
.end method

.method public final component9()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/honeyspace/sdk/database/entity/IconData;
    .locals 13

    const-string v0, "componentName"

    move-object v2, p1

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "label"

    move-object/from16 v10, p9

    invoke-static {v10, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "systemState"

    move-object/from16 v11, p10

    invoke-static {v11, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "theme"

    move-object/from16 v12, p11

    invoke-static {v12, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance v0, Lcom/honeyspace/sdk/database/entity/IconData;

    move-object v1, v0

    move v3, p2

    move-wide/from16 v4, p3

    move-wide/from16 v6, p5

    move-object/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v12}, Lcom/honeyspace/sdk/database/entity/IconData;-><init>(Ljava/lang/String;IJJLandroid/graphics/Bitmap;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 7

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/sdk/database/entity/IconData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/sdk/database/entity/IconData;

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    if-eq v1, v3, :cond_3

    return v2

    :cond_3
    iget-wide v3, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    iget-wide v5, p1, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_4

    return v2

    :cond_4
    iget-wide v3, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    iget-wide v5, p1, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    cmp-long v1, v3, v5

    if-eqz v1, :cond_5

    return v2

    :cond_5
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_6

    return v2

    :cond_6
    iget v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    iget v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    if-eq v1, v3, :cond_7

    return v2

    :cond_7
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_8

    return v2

    :cond_8
    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_9

    return v2

    :cond_9
    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    iget-object p1, p1, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    return v2

    :cond_a
    return v0
.end method

.method public final getComponentName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    return-object p0
.end method

.method public final getIcon()Landroid/graphics/Bitmap;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method public final getIconColor()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    return p0
.end method

.method public final getLabel()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    return-object p0
.end method

.method public final getLastUpdated()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    return-wide v0
.end method

.method public final getProfileId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    return p0
.end method

.method public final getSystemState()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    return-object p0
.end method

.method public final getTheme()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    return-object p0
.end method

.method public final getVersion()J
    .locals 2

    iget-wide v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    return-wide v0
.end method

.method public hashCode()I
    .locals 4

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-wide v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    const/16 v3, 0x1f

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-wide v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    invoke-static {v1, v2, v0, v3}, Landroid/support/v4/media/e;->h(JII)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    if-nez v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_0
    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public final setIcon(Landroid/graphics/Bitmap;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    return-void
.end method

.method public final setIconColor(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    return-void
.end method

.method public final setLabel(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    return-void
.end method

.method public final setLastUpdated(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    return-void
.end method

.method public final setSystemState(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    return-void
.end method

.method public final setTheme(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    return-void
.end method

.method public final setVersion(J)V
    .locals 0

    iput-wide p1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 13

    iget-object v0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->componentName:Ljava/lang/String;

    iget v1, p0, Lcom/honeyspace/sdk/database/entity/IconData;->profileId:I

    iget-wide v2, p0, Lcom/honeyspace/sdk/database/entity/IconData;->lastUpdated:J

    iget-wide v4, p0, Lcom/honeyspace/sdk/database/entity/IconData;->version:J

    iget-object v6, p0, Lcom/honeyspace/sdk/database/entity/IconData;->icon:Landroid/graphics/Bitmap;

    iget v7, p0, Lcom/honeyspace/sdk/database/entity/IconData;->iconColor:I

    iget-object v8, p0, Lcom/honeyspace/sdk/database/entity/IconData;->label:Ljava/lang/String;

    iget-object v9, p0, Lcom/honeyspace/sdk/database/entity/IconData;->systemState:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/sdk/database/entity/IconData;->theme:Ljava/lang/String;

    const-string v10, "IconData(componentName="

    const-string v11, ", profileId="

    const-string v12, ", lastUpdated="

    invoke-static {v10, v0, v11, v1, v12}, Landroid/support/v4/media/e;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v0

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", version="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", icon="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", iconColor="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", label="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", systemState="

    const-string v2, ", theme="

    invoke-static {v0, v8, v1, v9, v2}, Landroid/support/v4/media/e;->A(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, ")"

    invoke-static {v0, p0, v1}, Lcom/honeyspace/ui/common/parser/a;->m(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
