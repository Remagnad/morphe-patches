.class public final Lcom/honeyspace/transition/utils/SurfaceTransaction;
.super Ljava/lang/Object;
.source "SourceFile"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;,
        Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    }
.end annotation


# instance fields
.field private final tmpValues:[F

.field private final transaction:Lcom/android/systemui/shared/launcher/ScTransactionCompat;


# direct methods
.method public constructor <init>()V
    .locals 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    invoke-direct {v0}, Lcom/android/systemui/shared/launcher/ScTransactionCompat;-><init>()V

    iput-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction;->transaction:Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    const/16 v0, 0x9

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction;->tmpValues:[F

    return-void
.end method

.method public static final synthetic access$getTmpValues$p(Lcom/honeyspace/transition/utils/SurfaceTransaction;)[F
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction;->tmpValues:[F

    return-object p0
.end method


# virtual methods
.method public final forSurface(Landroid/view/SurfaceControl;)Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;
    .locals 1

    const-string v0, "surface"

    invoke-static {p1, v0}, Lgi/k;->m(Ljava/lang/Object;Ljava/lang/String;)V

    invoke-virtual {p1}, Landroid/view/SurfaceControl;->isValid()Z

    move-result v0

    if-eqz v0, :cond_0

    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;

    invoke-direct {v0, p0, p1}, Lcom/honeyspace/transition/utils/SurfaceTransaction$SurfaceProperties;-><init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;Landroid/view/SurfaceControl;)V

    goto :goto_0

    :cond_0
    new-instance v0, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;

    invoke-direct {v0, p0}, Lcom/honeyspace/transition/utils/SurfaceTransaction$MockProperties;-><init>(Lcom/honeyspace/transition/utils/SurfaceTransaction;)V

    :goto_0
    return-object v0
.end method

.method public final getTransaction()Lcom/android/systemui/shared/launcher/ScTransactionCompat;
    .locals 0

    iget-object p0, p0, Lcom/honeyspace/transition/utils/SurfaceTransaction;->transaction:Lcom/android/systemui/shared/launcher/ScTransactionCompat;

    return-object p0
.end method
