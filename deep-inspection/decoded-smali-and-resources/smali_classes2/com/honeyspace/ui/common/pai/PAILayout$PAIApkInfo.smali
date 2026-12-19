.class public final Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/pai/PAILayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "PAIApkInfo"
.end annotation


# instance fields
.field private packageName:Ljava/lang/String;

.field private resources:Landroid/content/res/Resources;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/res/Resources;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;Ljava/lang/String;Landroid/content/res/Resources;ILjava/lang/Object;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->copy(Ljava/lang/String;Landroid/content/res/Resources;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final component2()Landroid/content/res/Resources;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    return-object p0
.end method

.method public final copy(Ljava/lang/String;Landroid/content/res/Resources;)Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;
    .locals 0

    new-instance p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;-><init>(Ljava/lang/String;Landroid/content/res/Resources;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;

    iget-object v1, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    iget-object v3, p1, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    invoke-static {v1, v3}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    iget-object p1, p1, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getPackageName()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    return-object p0
.end method

.method public final getResources()Landroid/content/res/Resources;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    return-object p0
.end method

.method public hashCode()I
    .locals 2

    iget-object v0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    move v0, v1

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    :goto_0
    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    if-nez p0, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {p0}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1
    add-int/2addr v0, v1

    return v0
.end method

.method public final setPackageName(Ljava/lang/String;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    return-void
.end method

.method public final setResources(Landroid/content/res/Resources;)V
    .locals 0

    iput-object p1, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    return-void
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->packageName:Ljava/lang/String;

    iget-object p0, p0, Lcom/honeyspace/ui/common/pai/PAILayout$PAIApkInfo;->resources:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "PAIApkInfo(packageName="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", resources="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
