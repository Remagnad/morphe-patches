.class public final Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;
.super Lcom/honeyspace/sdk/source/entity/PackageOperation;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Unavailable"
.end annotation


# instance fields
.field private final packageNames:[Ljava/lang/String;

.field private final reason:Ljava/lang/String;

.field private final replacing:Z

.field private final user:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;)V
    .locals 1

    const-string v0, "reason"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2
    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation;-><init>(Lkotlin/jvm/internal/f;)V

    .line 3
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->packageNames:[Ljava/lang/String;

    .line 4
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->user:Landroid/os/UserHandle;

    .line 5
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->replacing:Z

    .line 6
    iput-object p4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->reason:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;ILkotlin/jvm/internal/f;)V
    .locals 0

    and-int/lit8 p5, p5, 0x8

    if-eqz p5, :cond_0

    const-string p4, ""

    .line 1
    :cond_0
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;-><init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;)V

    return-void
.end method


# virtual methods
.method public final getPackageNames()[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->packageNames:[Ljava/lang/String;

    return-object p0
.end method

.method public final getReason()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->reason:Ljava/lang/String;

    return-object p0
.end method

.method public final getReplacing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->replacing:Z

    return p0
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Unavailable;->user:Landroid/os/UserHandle;

    return-object p0
.end method
