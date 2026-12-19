.class public final Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$ActiveChanged;
.super Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "ActiveChanged"
.end annotation


# instance fields
.field private final active:Z

.field private final sessionId:I


# direct methods
.method public constructor <init>(IZ)V
    .locals 1

    const/4 v0, 0x0

    invoke-direct {p0, v0}, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent;-><init>(Lkotlin/jvm/internal/f;)V

    iput p1, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$ActiveChanged;->sessionId:I

    iput-boolean p2, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$ActiveChanged;->active:Z

    return-void
.end method


# virtual methods
.method public final getActive()Z
    .locals 0

    iget-boolean p0, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$ActiveChanged;->active:Z

    return p0
.end method

.method public final getSessionId()I
    .locals 0

    iget p0, p0, Lcom/honeyspace/sdk/source/entity/PackageInstallerSessionEvent$ActiveChanged;->sessionId:I

    return p0
.end method
