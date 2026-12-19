.class public interface abstract Lcom/honeyspace/sdk/source/DeviceStatusSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;,
        Lcom/honeyspace/sdk/source/DeviceStatusSource$DefaultImpls;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;


# direct methods
.method public static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/DeviceStatusSource;->Companion:Lcom/honeyspace/sdk/source/DeviceStatusSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getCurrentApplicationDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;
.end method

.method public abstract getCurrentDensity()I
.end method

.method public abstract getCurrentDisplay()Lcom/honeyspace/sdk/database/field/DisplayType;
.end method

.method public abstract getCurrentDisplayType(Z)Lcom/honeyspace/sdk/database/field/DisplayType;
.end method

.method public abstract getSupportDisplayList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/database/field/DisplayType;",
            ">;"
        }
    .end annotation
.end method

.method public abstract isCoverState(Z)Z
.end method

.method public abstract isMainState(Z)Z
.end method

.method public abstract setCurrentApplicationDisplay(Lcom/honeyspace/sdk/database/field/DisplayType;)V
.end method

.method public abstract setCurrentDensity(I)V
.end method

.method public abstract setCurrentDisplay(Lcom/honeyspace/sdk/database/field/DisplayType;)V
.end method
