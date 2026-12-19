.class public final Lcom/honeyspace/ui/common/minusonepage/ResourceData;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field private appName:Ljava/lang/String;

.field private final appPrevResFilePath:Ljava/lang/String;

.field private appPrevResId:I

.field private final componentName:Landroid/content/ComponentName;

.field private embeddedPreview:Z


# direct methods
.method public constructor <init>(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)V
    .locals 1

    const-string v0, "componentName"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appName"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "appPrevResFilePath"

    invoke-static {p3, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    iput-object p2, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    iput-object p3, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    iput p4, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    iput-boolean p5, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/minusonepage/ResourceData;Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZILjava/lang/Object;)Lcom/honeyspace/ui/common/minusonepage/ResourceData;
    .locals 3

    and-int/lit8 p7, p6, 0x1

    if-eqz p7, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    :cond_0
    and-int/lit8 p7, p6, 0x2

    if-eqz p7, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    :cond_1
    move-object p7, p2

    and-int/lit8 p2, p6, 0x4

    if-eqz p2, :cond_2

    iget-object p3, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    :cond_2
    move-object v0, p3

    and-int/lit8 p2, p6, 0x8

    if-eqz p2, :cond_3

    iget p4, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    :cond_3
    move v1, p4

    and-int/lit8 p2, p6, 0x10

    if-eqz p2, :cond_4

    iget-boolean p5, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    :cond_4
    move v2, p5

    move-object p2, p0

    move-object p3, p1

    move-object p4, p7

    move-object p5, v0

    move p6, v1

    move p7, v2

    invoke-virtual/range {p2 .. p7}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->copy(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final component2()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public final component3()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public final component4()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    return p0
.end method

.method public final component5()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    return p0
.end method

.method public final copy(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)Lcom/honeyspace/ui/common/minusonepage/ResourceData;
    .locals 6

    const-string p0, "componentName"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "appName"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "appPrevResFilePath"

    invoke-static {p3, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v3, p3

    move v4, p4

    move v5, p5

    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/ui/common/minusonepage/ResourceData;-><init>(Landroid/content/ComponentName;Ljava/lang/String;Ljava/lang/String;IZ)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    iget-object v3, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3

    return v2

    :cond_3
    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4

    return v2

    :cond_4
    iget v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    iget v3, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    if-eq v1, v3, :cond_5

    return v2

    :cond_5
    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    iget-boolean p1, p1, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    if-eq p0, p1, :cond_6

    return v2

    :cond_6
    return v0
.end method

.method public final getAppName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    return-object p0
.end method

.method public final getAppPrevResFilePath()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    return-object p0
.end method

.method public final getAppPrevResId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    return p0
.end method

.method public final getComponentName()Landroid/content/ComponentName;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    return-object p0
.end method

.method public final getEmbeddedPreview()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    return p0
.end method

.method public hashCode()I
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    invoke-virtual {v0}, Landroid/content/ComponentName;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    const/16 v2, 0x1f

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResFilePath:Ljava/lang/String;

    invoke-static {v1, v0, v2}, Li4/e;->f(Ljava/lang/String;II)I

    move-result v0

    iget v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    invoke-static {v1, v0, v2}, Li4/e;->e(III)I

    move-result v0

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    :cond_0
    add-int/2addr v0, p0

    return v0
.end method

.method public final setAppName(Ljava/lang/String;)V
    .locals 1

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    return-void
.end method

.method public final setAppPrevResId(I)V
    .locals 0

    iput p1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    return-void
.end method

.method public final setEmbeddedPreview(Z)V
    .locals 0

    iput-boolean p1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 5

    iget-object v0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->componentName:Landroid/content/ComponentName;

    iget-object v1, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appName:Ljava/lang/String;

    iget v2, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->appPrevResId:I

    iget-boolean p0, p0, Lcom/honeyspace/ui/common/minusonepage/ResourceData;->embeddedPreview:Z

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "ResourceData{"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", "

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string p0, "}"

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
