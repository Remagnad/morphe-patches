.class public final Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;
.super Lcom/honeyspace/sdk/source/entity/PackageOperation;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageOperation;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Available"
.end annotation


# instance fields
.field private infoList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;"
        }
    .end annotation
.end field

.field private final packageNames:[Ljava/lang/String;

.field private final reason:Ljava/lang/String;

.field private final replacing:Z

.field private final user:Landroid/os/UserHandle;


# direct methods
.method public constructor <init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([",
            "Ljava/lang/String;",
            "Landroid/os/UserHandle;",
            "Z",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "reason"

    invoke-static {p4, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const-string v0, "infoList"

    invoke-static {p5, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 3
    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageOperation;-><init>(Lkotlin/jvm/internal/f;)V

    .line 4
    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->packageNames:[Ljava/lang/String;

    .line 5
    iput-object p2, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->user:Landroid/os/UserHandle;

    .line 6
    iput-boolean p3, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->replacing:Z

    .line 7
    iput-object p4, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->reason:Ljava/lang/String;

    .line 8
    iput-object p5, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->infoList:Ljava/util/List;

    return-void
.end method

.method public synthetic constructor <init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;Ljava/util/List;ILkotlin/jvm/internal/f;)V
    .locals 6

    and-int/lit8 p7, p6, 0x8

    if-eqz p7, :cond_0

    const-string p4, ""

    :cond_0
    move-object v4, p4

    and-int/lit8 p4, p6, 0x10

    if-eqz p4, :cond_1

    .line 1
    sget-object p5, Lnm/o;->e:Lnm/o;

    :cond_1
    move-object v5, p5

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    .line 2
    invoke-direct/range {v0 .. v5}, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;-><init>([Ljava/lang/String;Landroid/os/UserHandle;ZLjava/lang/String;Ljava/util/List;)V

    return-void
.end method


# virtual methods
.method public final getInfoList()Ljava/util/List;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;"
        }
    .end annotation

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->infoList:Ljava/util/List;

    return-object p0
.end method

.method public final getPackageNames()[Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->packageNames:[Ljava/lang/String;

    return-object p0
.end method

.method public final getReason()Ljava/lang/String;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->reason:Ljava/lang/String;

    return-object p0
.end method

.method public final getReplacing()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->replacing:Z

    return p0
.end method

.method public getUser()Landroid/os/UserHandle;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->user:Landroid/os/UserHandle;

    return-object p0
.end method

.method public final setInfoList(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Landroid/content/pm/LauncherActivityInfo;",
            ">;)V"
        }
    .end annotation

    const-string v0, "<set-?>"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageOperation$Available;->infoList:Ljava/util/List;

    return-void
.end method
