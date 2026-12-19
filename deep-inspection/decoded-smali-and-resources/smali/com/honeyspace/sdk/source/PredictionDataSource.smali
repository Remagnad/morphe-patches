.class public interface abstract Lcom/honeyspace/sdk/source/PredictionDataSource;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/sdk/source/PredictionDataSource$Companion;
    }
.end annotation


# static fields
.field public static final Companion:Lcom/honeyspace/sdk/source/PredictionDataSource$Companion;

.field public static final TYPE_SUGGESTED_APPS:I = 0x0

.field public static final TYPE_SUGGESTED_WIDGETS:I = 0x1


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, Lcom/honeyspace/sdk/source/PredictionDataSource$Companion;->$$INSTANCE:Lcom/honeyspace/sdk/source/PredictionDataSource$Companion;

    sput-object v0, Lcom/honeyspace/sdk/source/PredictionDataSource;->Companion:Lcom/honeyspace/sdk/source/PredictionDataSource$Companion;

    return-void
.end method


# virtual methods
.method public abstract getPredictionData(I)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Landroid/app/prediction/AppTarget;",
            ">;"
        }
    .end annotation
.end method

.method public abstract initAllPredictionData()V
.end method

.method public abstract sendSuggestedAppsLaunchTarget(Landroid/content/ComponentName;)V
.end method

.method public abstract updateAllPredictionData()V
.end method

.method public abstract updatePredictionData(I)V
.end method
