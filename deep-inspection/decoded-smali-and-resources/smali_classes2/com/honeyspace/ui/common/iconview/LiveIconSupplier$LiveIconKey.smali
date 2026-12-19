.class public final Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/ui/common/iconview/LiveIconSupplier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "LiveIconKey"
.end annotation


# instance fields
.field private final type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

.field private final userHandle:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)V
    .locals 1

    const-string v0, "type"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "userHandle"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    iput-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    return-void
.end method

.method public static synthetic copy$default(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;ILjava/lang/Object;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;
    .locals 0

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_0

    iget-object p1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    :cond_0
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_1

    iget-object p2, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    :cond_1
    invoke-virtual {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->copy(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    return-object p0
.end method

.method public final component2()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final copy(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;
    .locals 0

    const-string p0, "type"

    invoke-static {p1, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string p0, "userHandle"

    invoke-static {p2, p0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    new-instance p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    invoke-direct {p0, p1, p2}, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;-><init>(Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;Landroid/os/UserHandle;)V

    return-object p0
.end method

.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    instance-of v1, p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    const/4 v2, 0x0

    if-nez v1, :cond_1

    return v2

    :cond_1
    check-cast p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;

    iget-object v1, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    iget-object v3, p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    if-eq v1, v3, :cond_2

    return v2

    :cond_2
    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    iget-object p1, p1, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    invoke-static {p0, p1}, Lgi/k;->d(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    return v2

    :cond_3
    return v0
.end method

.method public final getType()Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    return-object p0
.end method

.method public final getUserHandle()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    return-object p0
.end method

.method public hashCode()I
    .locals 1

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    invoke-virtual {p0}, Landroid/os/UserHandle;->hashCode()I

    move-result p0

    add-int/2addr p0, v0

    return p0
.end method

.method public toString()Ljava/lang/String;
    .locals 3

    iget-object v0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->type:Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$Type;

    iget-object p0, p0, Lcom/honeyspace/ui/common/iconview/LiveIconSupplier$LiveIconKey;->userHandle:Landroid/os/UserHandle;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "LiveIconKey(type="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ", userHandle="

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, ")"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
