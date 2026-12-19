.class public interface abstract Lcom/honeyspace/sdk/source/GamePackageSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/GamePackageSource$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

.field public static final HIDDEN_OFF:I = 0x2

.field public static final HIDDEN_ON:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/GamePackageSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/GamePackageSource;->Companion:Lcom/honeyspace/sdk/source/GamePackageSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getGameAppList()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/honeyspace/sdk/source/entity/PackageKey;",
            ">;"
        }
    .end annotation
.end method

.method public abstract getGamePackageEvent()Lkotlinx/coroutines/flow/Flow;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lkotlinx/coroutines/flow/Flow<",
            "Lmm/n;",
            ">;"
        }
    .end annotation
.end method

.method public abstract initGameObserver()V
.end method
