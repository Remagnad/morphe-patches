.class public final Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;
.super Lcom/honeyspace/sdk/source/entity/PackageOperation;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Suspended"
.end annotation


# instance fields
.field private final isSuspend:Z

.field private final packageNames:[Ljava/lang/String;

.field private final user:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>([Ljava/lang/String;Landroid/os/UserHandle;Z)V
    .locals 1

    const-string v0, "packageNames"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "user"

    invoke-static {p2, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->packageNames:[Ljava/lang/String;

    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->user:Landroid/os/UserHandle;

    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->isSuspend:Z

    return-void
.end method


# virtual methods
.method public final getPackageNames()[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->packageNames:[Ljava/lang/String;

    return-object p0
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->user:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final isSuspend()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Suspended;->isSuspend:Z

    return p0
.end method
