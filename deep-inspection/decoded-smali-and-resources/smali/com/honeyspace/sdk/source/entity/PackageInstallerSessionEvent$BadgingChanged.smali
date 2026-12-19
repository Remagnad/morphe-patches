.class public final Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$BadgingChanged;
.super Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "BadgingChanged"
.end annotation


# instance fields
.field private final sessionInfo:Landroid/content/pm/PackageInstaller$SessionInfo;


# direct methods
.method public constructor <init>(Landroid/content/pm/PackageInstaller$SessionInfo;)V
    .locals 1

    const-string v0, "sessionInfo"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;-><init>(Lkotlin/jvm/internal/f;)V

    iput-object p1, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$BadgingChanged;->sessionInfo:Landroid/content/pm/PackageInstaller$SessionInfo;

    return-void
.end method


# virtual methods
.method public final getSessionInfo()Landroid/content/pm/PackageInstaller$SessionInfo;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$BadgingChanged;->sessionInfo:Landroid/content/pm/PackageInstaller$SessionInfo;

    return-object p0
.end method
