.class public final Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$Finished;
.super Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Finished"
.end annotation


# instance fields
.field private final packageKey:Lcom/honeyspace/sdk/source/entity/PackageKey;

.field private final success:Z


# direct methods
.method public constructor <init>(Lcom/honeyspace/sdk/source/entity/PackageKey;Z)V
    .locals 1

    const-string v0, "packageKey"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$Finished;->packageKey:Lcom/honeyspace/sdk/source/entity/PackageKey;

    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$Finished;->success:Z

    return-void
.end method


# virtual methods
.method public final getPackageKey()Lcom/honeyspace/sdk/source/entity/PackageKey;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$Finished;->packageKey:Lcom/honeyspace/sdk/source/entity/PackageKey;

    return-object p0
.end method

.method public final getSuccess()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$Finished;->success:Z

    return p0
.end method
